#include <stdio.h>

int
main ()
{
    /* Declare variables needed for our program. */
    int number;		/* number to print as powers of two */
    int power;		/* a power of two (loop index)      */
    int first;          /* first power of two found?        */

    /* Get the number from the user. */
    printf ("Enter an integer from 1 to 65535: ");
    if (1 != scanf ("%d", &number)) {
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

    /* Initialize first to true. */
    first = 1;

    /* Print the number and an equals sign. */
    printf ("%d = ", number);

    /* Print the powers of two in the number. */
    for (power = 0x8000; 0 != power; power = (power >> 1)) {
	if (0 != (power & number)) {
	    if (first) {
	        first = 0;
	    } else {
	        printf (" + ");
	    }
	    printf ("%d", power);
	}
    }

    /* End the printed line. */
    printf ("\n");

    /* Return success. */
    return 0;
}
