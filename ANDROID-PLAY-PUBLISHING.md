# Publicar Bittergiggle for the Android no Google Play

## Identidade fixa

- Nome: **Bittergiggle for the Android**
- Package: `com.bittergiggle.android`
- SHA-256 da chave dos APKs sideload: `bbce40fd0aa0ca559a1dc5c59d7ba61c5fb933179d156c95ea00ba0aae050bcc`

Não altere o `applicationId` depois de criar o app no Play Console.

## AAB

O arquivo `Bittergiggle-Android.aab` é assinado com a chave separada `bittergiggle-play-upload`. O APK de instalação direta continua usando a chave persistente `bittergiggle-release`.

No Play Console, envie o AAB em Testing ou Production. Antes do primeiro lançamento, defina cuidadosamente a estratégia do Play App Signing: a chave usada pelo Google para assinar os APKs entregues é distinta da upload key. Uma chave de assinatura da Play diferente da chave dos APKs instalados manualmente pode impedir a atualização direta da instalação sideload.

## Verificações

- [ ] Package: `com.bittergiggle.android`
- [ ] Nome exibido: Bittergiggle for the Android
- [ ] Verificação da identidade do desenvolvedor concluída
- [ ] Estratégia Play App Signing escolhida considerando a compatibilidade
- [ ] AAB validado e enviado
- [ ] Ficha, classificação etária, política e capturas de tela preenchidas
