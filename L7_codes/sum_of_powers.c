#include <stdio.h>

int
main ()
{
    /* Declare variables needed for our program. */
    int number;		/* number to print as powers of two */
    int power;		/* a power of two (loop index)      */


    /* Get the number from the user. */
    printf ("Enter an integer from 1 to 65535: ");
    if (              scanf ("%d", &number)) {
        printf ("Please enter a valid number.\n");
	return 2;
    }

    /* Sanity checks. */
    if (1 > number) {
        printf ("The number must be positive.\n");
	return 2;
    }
    if (0x10000 <= number) {
        printf ("The number must be less than 65536.\n");
	return 2;
    }



    /* Print the number and an equals sign. */



    /* Print the powers of two in the number. */














    /* Return success. */
    return 0;
}
