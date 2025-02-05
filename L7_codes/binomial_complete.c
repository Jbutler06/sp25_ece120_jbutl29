#include <stdio.h>

int
main ()
{
    /* Declare variables needed for our program. */
    int row_num;	/* row number   */
    int index;		/* loop index   */
    int c;	        /* output value */

    /* Get the row number from the user. */
    printf ("Enter the row number: ");
    if (1 != scanf ("%d", &row_num)) {
        printf ("Please enter a valid row number.\n");
	return 2;
    }

    /* Sanity check. */
    if (0 > row_num) {
        printf ("The row number must be non-negative.\n");
	return 2;
    }

    /* Initialize our value. */
    c = 1;

    /* Do our thing... */
    for (index = 0; row_num >= index; index = index + 1) {
        printf ("%d\n", c);
	c = (c * (row_num - index)) / (index + 1);
    }

    /* Return success. */
    return 0;
}
