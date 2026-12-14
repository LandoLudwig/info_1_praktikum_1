cmake_minimum_required(VERSION 4.3)
project(praktikum_1 C)

set(CMAKE_C_STANDARD 99)

add_executable(praktikum_1
        main.c
        hallo.c
        hallo.h
        umrechner.c
        umrechner.h
        umrechner_tabelle.c
        umrechner_tabelle.h
        ganz_gleitkomma.c
        ganz_gleitkomma.h)
