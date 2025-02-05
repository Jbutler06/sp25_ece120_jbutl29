#include <stdio.h>

int
main ()
{
    int P;
    int Q;
    int N;
    int C;
    int neg;
    int T;
    int idx;
    int F;

    printf ("Enter P, Q, and N: ");
    if (3 != scanf ("%d%d%d", &P, &Q, &N)) {
        printf ("Please enter the values as integers.\n");
	return 2;
    }

    if (0 >= Q) {
        printf ("Q must be positive.\n");
	return 2;
    }

    neg = 0;
    if (0 > P) {
        neg = 1;
	P = -P;
    }

    T = P / Q;
    for (C = 0; 0 < T; C = C + 1) {
        T = (T >> 1);
    }

    if (C > N) {
        printf ("N must be at least %d.\n", C);
	return 2;
    }

    if (0 != neg) {
        printf ("-");
    }

    T = P / Q;
    for (idx = 0; C > idx; idx = idx + 1) {
	/* In C, '0' is the ASCII code for the digit 0. */
        printf ("%c", '0' + (0 != (T & (1 << (C - 1 - idx)))));
    }

    N = N - C;

    if (0 < N) {
	printf (".");
	F = (P % Q);
	for (idx = 0; N > idx; idx = idx + 1) {
	    F = F * 2;
	    if (Q <= F) {
	        printf ("1");
		F = F - Q;
	    } else {
	        printf ("0");
	    }
	}
    }

    printf ("\n");

    return 0;
}

