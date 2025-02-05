#include <stdio.h>

int
main ()
{
    /* Declare variables needed for our program. */
    float x1;		/* X position of point 1     */
    float y1;		/* Y position of point 1     */
    float x2;		/* X position of point 2     */
    float y2;		/* Y position of point 2     */
    float xdiff;	/* difference in X positions */
    float x_p;		/* X position of point P     */
    float y_p;		/* Y position of point P     */

    /* Get the points defining the line from the user. */
    printf ("Enter the X and Y coordinates of a point on the line: ");
    if (2 != scanf ("%f%f", &x1, &y1)) {
        printf ("Please enter two valid coordinate values.\n");
	return 2;
    }
    printf ("And X and Y coordinates of a second point on the line: ");
    if (2 != scanf ("%f%f", &x2, &y2)) {
        printf ("Please enter two valid coordinate values.\n");
	return 2;
    }

    /* Sanity check. */
    xdiff = x2 - x1;
    if (0 == xdiff) {
        printf ("That line is not acceptable.\n");
	return 2;
    }

    /* Get the X position of the point P from the user. */
    printf ("Now enter the X coordinate of the point P: ");
    if (1 != scanf ("%f", &x_p)) {
        printf ("Please enter a valid coordinate value.\n");
	return 2;
    }

    /* Calculate the corresponding Y position on the given line. */
    y_p = y1 + (y2 - y1) * (x_p- x1) / xdiff;

    /* Tell the user the answer. */
    printf ("The point P has coordinates (%f,%f).\n", x_p, y_p);

    /* Return success. */
    return 0;
}
