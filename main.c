#include <stdio.h>
#include "hallo.h"
#include "umrechner.h"
#include "umrechner_tabelle.h"
#include "ganz_gleitkomma.h"

int main(void) {
    int l = 1;
    int m = 1;

    hallo();
    umrechner_tabelle();
    ganz_gleitkomma();

    //umrechner();

    while (l == 1 && m < 12) {
        l = umrechner();
        m++;
    }


    return 0;
}

// cd /Users/landoludwig/CLionProjects/info_1_praktikum/praktikum_1
// gcc -Wall -Wextra -std=c11 -o programm main.c umrechner.c  hallo.c umrechner_tabelle.c ganz_gleitkomma.c
// gcc -Wall -Wextra -std=c11 -o programm *c
// ./programm