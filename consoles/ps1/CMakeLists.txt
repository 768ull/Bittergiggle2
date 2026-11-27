cmake_minimum_required(VERSION 3.21)
project(BittergigglePS1 LANGUAGES C VERSION 0.1.0)
psn00bsdk_add_executable(Bittergiggle GPREL src/main.c)
psn00bsdk_add_cd_image(BittergiggleDisc Bittergiggle iso.xml DEPENDS Bittergiggle system.cnf)
