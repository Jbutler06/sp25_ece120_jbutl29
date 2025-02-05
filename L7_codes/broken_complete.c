#include <stdio.h>

int
main ()
{
    /* Declare variables needed for our program. */
    int number;		/* number provided by user */
    int index;		/* loop index              */
    int copy;	        /* copy of user's number   */ 
    int count;	        /* count found in number   */

    /* Get an integer from the user. */
    printf ("Please enter an integer: ");
    if (1 != scanf ("%d", &number)) {
        printf ("Please enter a valid integer.\n");
	return 2;
    }

    /* Initialize counter and copy. */
    count = 0;
    copy = number;

    /* Do the counting. */ /* BUG 1: loop should execute only 4 times. */
    for (index = 0; 4 > index; index = index + 1) {
        if (0 == (copy & 1)) {
	    count = count + 1;
	}
	copy = (copy >> 1);
    }

    /* Tell the user the results. */ /* BUG 2: Print number, not copy. */
    printf ("The low nibble of %d has %d of them!\n", number, count);

    /* Return success. */
    return 0;
}
