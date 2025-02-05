#include <stdio.h>

int
main ()
{
    int start;	/* first letter to print */
    int end;	/* last letter to print  */
    int i;	/* loop index            */

    /* Read two numbers from the user. */
    printf ("Enter two numbers in the range [1,26]: ");
    if (2 != scanf ("%d%d", &start, &end)) {
        printf ("Please enter the values as integers.\n");
	return 2;
    }

    /* Check that the numbers are reasonably chosen. */
    if (1 > start) {
        printf ("The first number must be at least 1.\n");
	return 2;
    }
    if (26 < start) {
        printf ("The first number must be at most 26.\n");
	return 2;
    }
    if (start > end) {
        printf ("The second number must be at least as large as the first.\n");
	return 2;
    }
    if (26 < end) {
        printf ("The second number must be at most 26.\n");
	return 2;
    }

    /* Print the capital letters. */
    for (i = start; end >= i; i++) {
        printf ("%c ", 'A' + i - 1);
    }
    printf ("\n");

    /* Print the lower case letters. */
    for (i = start; end >= i; i++) {
        printf ("%c ", 'a' + i - 1);
    }
    printf ("\n");

    /* Return success. */
    return 0;
}

