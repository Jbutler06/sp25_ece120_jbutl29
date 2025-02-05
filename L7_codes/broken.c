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

    /* Do the counting. */
    for (index = 0; 4 >= index; index = index + 1) {
        if (0 == (copy & 1)) {
	    count = count + 1;
	}
	copy = (copy >> 1);
    }

    /* Tell the user the results. */
    printf ("The low nibble of %d has %d of them!\n", copy, count);

    /* Return success. */
    return 0;
}
