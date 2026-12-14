#include <stdio.h> // error: call to undeclared library function 'printf'

int hallo(void) {
    printf("Hallo, Philipp!\n");// error: call to undeclared function 'print';
    return 0;// error: expected ';' after expression
}