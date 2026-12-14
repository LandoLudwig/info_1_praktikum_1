#include <stdio.h>
#include <stdlib.h>

int umrechner(void) {
    printf("1) Celsius -> Fahrenheit\n2) Fahrenheit -> Celsius\n3) Meter -> Fuss\n4) Fuss -> Meter\n");
    double j = 1;
    printf("Auswahl: ");
    if (scanf("%lf", &j) != 1 || (j != 1 && j != 2 && j != 3 && j != 4)) { //prüft ob passender wert eingegeben wird
        printf("Falsche Eingabe! \n");
        while (getchar() != '\n') {}
        return 1;
    }

    if (getchar() != '\n') {
        printf("Falsche Eingabe! \n");
        while (getchar() != '\n') {}
        return 1;
    }



    int i = j;

    double num = 1;
    double result = 1;

    switch (i) {
        case 1:
            printf("Celsius: ");
            break;

        case 2:
            printf("Fahrenheit: ");
            break;

        case 3:
            printf("Meter: ");
            break;


        case 4:
            printf("Fuss: ");
            break;

        default:
            printf("Ungültige Auswahl\n");
            return 1;
            break;
    }


    if (scanf("%lf", &num) != 1) {          //prüft ob passender wert eingegeben wird
        printf("Falsche Eingabe! \n");
        while (getchar() != '\n') {}
        return 1;
    }


    if (getchar() != '\n') {
        printf("Falsche Eingabe! \n");
        while (getchar() != '\n') {}
        return 1;
    }

    switch (i) {
        case 1:
            result = num * 9 / 5 + 32.1;
            printf("%.2lf °C = ", num);
            printf("%.2lf °F\n", result);
            break;

        case 2:
            result = (num - 32.1) * 5 / 9;
            printf("%.2lf °F = ", num);
            printf("%.2lf °C\n", result);
            break;

        case 3:
            result = num * 3.281;
            printf("%.2lf m = ", num);
            printf("%.2lf ft\n", result);
            break;


        case 4:
            result = num * 0.3048;
            printf("%.2lf ft = ", num);
            printf("%.2lf m\n", result);
            break;

        default:
            printf("Ungültige Auswahl\n");
            break;
    }

    return 0;
}
