//
// Created by Phil on 19.10.26.
//

#include <stdio.h>

#include "ganz_gleitkomma.h"

int ganz_gleitkomma(void) {
    int a = 7, b = 2;
    double x = 7.0, y = 2.0;
    printf("a/b = %d\n", a/b);  //gibt 3 zurück, weil ein int ausgegeben wird bzw. mit int gerechnet wird
                                // und int eben 3.5 nicht darstellen kann bzw. 3 die näherung ist.
    printf("x/y = %lf\n", x/y);
    printf("a%%b = %d\n", a%b);
    return 1;

}
