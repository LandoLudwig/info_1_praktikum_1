//
// Created by Phil on 19.10.26.
//

#include "umrechner_tabelle.h"

#include <stdio.h>

int umrechner_tabelle(void) {
    float celsius = -20;
    float fahrenheit = 0;
    printf("Celsius Fahrenheit\n");
    for (celsius = -20; celsius < 101; celsius = celsius + 10) {
        fahrenheit = celsius * 1.8 + 32.1;
        printf("%7.2f", celsius);
        printf("%11.2f\n", fahrenheit);
    }
    return 0;
}
