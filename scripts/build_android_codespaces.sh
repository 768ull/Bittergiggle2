#!/usr/bin/env bash
set -Eeuo pipefail

KEY_REPO="${BITTERGIGGLE_KEY_REPO:-768ull/Bittergiggle}"
TARGET_REPO="${GITHUB_REPOSITORY:-768ull/Bittergiggle2}"
VERSION="1.4.6"
VERSION_CODE="12"
CERT_SHA256="bbce40fd0aa0ca559a1dc5c59d7ba61c5fb933179d156c95ea00ba0aae050bcc"
PUBLISH=0

for arg in "$@"; do
  case "$arg" in
    --publish) PUBLISH=1 ;;
    --help|-h) echo "Usage: bash scripts/build_android_codespaces.sh [--publish]"; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; exit 2 ;;
  esac
done

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"
fail() { echo "ERROR: $*" >&2; exit 1; }

for tool in java gradle sdkmanager gh python3 ffmpeg 7z keytool; do
  command -v "$tool" >/dev/null || fail "Missing tool: $tool. Rebuild the Codespaces container."
done

JAVA_LINE="$(java -version 2>&1 | head -n 1)"
JAVA_SPEC_VERSION="$(java -XshowSettings:properties -version 2>&1 | awk -F'= ' '/java.specification.version =/ {print $2; exit}')"
GRADLE_VERSION="$(gradle --version | awk '/^Gradle / {print $2; exit}')"
echo "$JAVA_LINE"
echo "Java specification version: $JAVA_SPEC_VERSION"
echo "Gradle $GRADLE_VERSION"
[[ "$JAVA_SPEC_VERSION" == "17" ]] || fail "JDK 17 is required for the Android Gradle Plugin 9.5 build."
[[ "$GRADLE_VERSION" == "9.8.2" ]] || fail "Gradle 9.8.2 is required."

ANDROID_HOME="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-}}"
[[ -n "$ANDROID_HOME" && -d "$ANDROID_HOME" ]] || fail "Android SDK path was not found."
AAPT="$ANDROID_HOME/build-tools/36.0.0/aapt"
APKSIGNER="$ANDROID_HOME/build-tools/36.0.0/apksigner"
[[ -x "$AAPT" && -x "$APKSIGNER" ]] || fail "Android Build Tools 36.0.0 are not installed."

echo "Accepting Android SDK licenses and checking packages..."
yes | sdkmanager --licenses >/dev/null 2>&1 || true
sdkmanager --install "platforms;android-36" "build-tools;36.0.0" platform-tools >/dev/null

echo "Preparing artwork, soundtrack, and launcher icons..."
for source in \
  "BITTERGIGGLE.zip" \
  "Bittergiggle - BITG.wad" \
  "BittergigglePSP.zip (1)" \
  "bittergiggle (1).vpk" \
  "bittergigglePS3 (1).pkg"; do
  [[ -s "original-console-sources/$source" ]] || fail "Missing original source package: original-console-sources/$source"
  install -m 0644 -- "original-console-sources/$source" "./$source"
done
(cd original-console-sources && sha256sum --check SHA256SUMS.txt) || fail "Original package checksum verification failed."
python3 scripts/extract_media.py
python3 scripts/extract_console_launcher_icon.py
python3 scripts/create_launcher_icons.py
test -n "$(find app/src/main/res/drawable-nodpi -maxdepth 1 -name 'bittergiggle_background.*' -print -quit)" || fail "Background image was not generated."
test -n "$(find app/src/main/res/raw -maxdepth 1 -name 'bittergiggle_theme.*' -print -quit)" || fail "Soundtrack was not generated."
test -s media-report.txt || fail "Media report was not generated."

gh auth status --hostname github.com >/dev/null 2>&1 || fail "GitHub CLI is not authenticated in this Codespace."

KEY_DIR="$(mktemp -d "${TMPDIR:-/tmp}/bittergiggle-keys.XXXXXX")"
trap 'rm -rf "$KEY_DIR"' EXIT
chmod 700 "$KEY_DIR"

echo "Getting the original APK and Play signing keys from private repository releases..."
gh release download bittergiggle-android-signing-key --repo "$KEY_REPO" \
  --pattern bittergiggle-release.p12 --pattern ANDROID_KEYSTORE_PASSWORD.txt --dir "$KEY_DIR"
gh release download bittergiggle-android-play-upload-key --repo "$KEY_REPO" \
  --pattern bittergiggle-play-upload.p12 --pattern ANDROID_PLAY_UPLOAD_KEYSTORE_PASSWORD.txt --dir "$KEY_DIR"

APK_PASS="$(tr -d '\r\n' < "$KEY_DIR/ANDROID_KEYSTORE_PASSWORD.txt")"
PLAY_PASS="$(tr -d '\r\n' < "$KEY_DIR/ANDROID_PLAY_UPLOAD_KEYSTORE_PASSWORD.txt")"
test -s "$KEY_DIR/bittergiggle-release.p12" || fail "APK keystore missing."
test -s "$KEY_DIR/bittergiggle-play-upload.p12" || fail "Play keystore missing."
test -n "$APK_PASS" && test -n "$PLAY_PASS" || fail "Keystore password missing."

keytool -list -keystore "$KEY_DIR/bittergiggle-release.p12" -storetype PKCS12 \
  -storepass "$APK_PASS" -alias bittergiggle-release >/dev/null || fail "APK signing key is invalid."
keytool -list -keystore "$KEY_DIR/bittergiggle-play-upload.p12" -storetype PKCS12 \
  -storepass "$PLAY_PASS" -alias bittergiggle-play-upload >/dev/null || fail "Play signing key is invalid."

export ANDROID_KEYSTORE_FILE="$KEY_DIR/bittergiggle-release.p12"
export ANDROID_KEYSTORE_PASSWORD="$APK_PASS"
export ANDROID_PLAY_UPLOAD_KEYSTORE_FILE="$KEY_DIR/bittergiggle-play-upload.p12"
export ANDROID_PLAY_UPLOAD_KEYSTORE_PASSWORD="$PLAY_PASS"
unset APK_PASS PLAY_PASS

echo "Building APK and Play AAB with Gradle..."
gradle --no-daemon --max-workers=2 --stacktrace clean :app:assembleDebug :app:bundlePlay

APK="app/build/outputs/apk/debug/app-debug.apk"
IDSIG="$APK.idsig"
AAB="app/build/outputs/bundle/play/app-play.aab"
test -s "$APK" || fail "APK output was not created."
test -s "$IDSIG" || fail "V4 idsig sidecar was not created."
test -s "$AAB" || fail "Play AAB output was not created."
(( $(stat -c '%s' "$APK") >= 2000000 )) || fail "APK file is unexpectedly small."

BADGING="$(mktemp)"
REPORT="$(mktemp)"
trap 'rm -f "$BADGING" "$REPORT"; rm -rf "$KEY_DIR"' EXIT
"$AAPT" dump badging "$APK" > "$BADGING"
grep -Fq "package: name='com.bittergiggle.android' versionCode='$VERSION_CODE' versionName='$VERSION'" "$BADGING" \
  || fail "Package name/version does not match the planned Android release."

unzip -t "$APK" >/dev/null
"$APKSIGNER" verify --verbose --print-certs "$APK" > "$REPORT" 2>&1 || fail "APK signature verification failed."
for scheme in \
  "Verified using v1 scheme (JAR signing): true" \
  "Verified using v2 scheme (APK Signature Scheme v2): true" \
  "Verified using v3 scheme (APK Signature Scheme v3): true"; do
  grep -Fq "$scheme" "$REPORT" || fail "Missing required APK signature: $scheme"
done
grep -Fqi "Signer #1 certificate SHA-256 digest: $CERT_SHA256" "$REPORT" \
  || fail "APK certificate differs from the installed 1.4.4 certificate; refusing to publish."

jarsigner -verify "$AAB" >/dev/null 2>&1 || fail "Play AAB signature verification failed."
unzip -t "$AAB" >/dev/null
unzip -Z1 "$AAB" | grep -Fxq "base/manifest/AndroidManifest.xml" || fail "Play AAB manifest is missing."

mkdir -p downloads
install -m 0644 "$APK" downloads/Bittergiggle-Android.apk
install -m 0644 "$IDSIG" downloads/Bittergiggle-Android.apk.idsig
install -m 0644 "$AAB" downloads/Bittergiggle-Android.aab
sha256sum downloads/Bittergiggle-Android.apk downloads/Bittergiggle-Android.apk.idsig \
  downloads/Bittergiggle-Android.aab > downloads/SHA256SUMS.txt

echo "APK signatures and certificate verified:"
cat "$REPORT"
ls -lh downloads/Bittergiggle-Android.apk downloads/Bittergiggle-Android.apk.idsig \
  downloads/Bittergiggle-Android.aab downloads/SHA256SUMS.txt

if (( PUBLISH )); then
  git fetch origin main
  git merge-base --is-ancestor origin/main HEAD || fail "Update this Codespace branch from main before publishing."
  GH_LOGIN="$(gh api user --jq .login)"
  GH_ID="$(gh api user --jq .id)"
  git config user.name "$GH_LOGIN"
  git config user.email "$GH_ID+$GH_LOGIN@users.noreply.github.com"
  git add downloads/Bittergiggle-Android.apk downloads/Bittergiggle-Android.apk.idsig \
    downloads/Bittergiggle-Android.aab downloads/SHA256SUMS.txt
  if ! git diff --cached --quiet; then
    git commit -m "Publish Bittergiggle Android $VERSION build"
    git push origin HEAD:main
  fi

  NOTES="$(mktemp)"
  cat > "$NOTES" <<'EOF'
## Bittergiggle for the Android — 1.4.6

- Native Android build with the in-app audio speed panel.
- Playback speed options from 0.5x to 2.0x; preference is saved.
- APK signed with the same persistent certificate as version 1.4.4.
- APK V1/V2/V3 verified, V4 idsig included.
- Google Play AAB signed with the dedicated Play upload key.
- Built in GitHub Codespaces, outside GitHub Actions.
EOF
  if gh release view "v$VERSION" --repo "$TARGET_REPO" >/dev/null 2>&1; then
    gh release upload "v$VERSION" downloads/Bittergiggle-Android.apk \
      downloads/Bittergiggle-Android.apk.idsig downloads/Bittergiggle-Android.aab \
      --repo "$TARGET_REPO" --clobber
    gh release edit "v$VERSION" --repo "$TARGET_REPO" --title "Bittergiggle for the Android $VERSION" \
      --notes-file "$NOTES" --latest
  else
    gh release create "v$VERSION" downloads/Bittergiggle-Android.apk \
      downloads/Bittergiggle-Android.apk.idsig downloads/Bittergiggle-Android.aab \
      --repo "$TARGET_REPO" --title "Bittergiggle for the Android $VERSION" \
      --notes-file "$NOTES" --latest
  fi
  rm -f "$NOTES"
else
  echo "Local Codespaces build complete. Re-run with --publish to commit to main and update Release v$VERSION."
fi

echo "SUCCESS: $ROOT/downloads/Bittergiggle-Android.apk"
