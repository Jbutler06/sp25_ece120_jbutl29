#include <stdio.h>
int main ()
{
    int A, B, C, D;
    printf ("Please enter three numbers: ");
    if (3 != scanf ("%d%d%d", &A, &B, &C)) {
        printf ("Invalid input.\n");
	return 3;
    }
    if (A < B) {
        D = A;
	A = B;
	B = D;
    }
    if (A < C) {
        D = A;
	A = C;
	C = D;
    }
    if (B < C) {
        D = B;
	B = C;
	C = D;
    }
    printf ("The numbers are %d, %d, and %d.\n",
            A, B, C);
    return 0;
}
