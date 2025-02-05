#include <stdio.h>

int
main ()
{
    /* Declare variables needed for our program. */

    float radius;	/* the circle's radius    */
    float perimeter;	/* the circle's perimeter */
    float area;		/* the circle's area      */

    /* Step 1: Ask the user for information. */

    printf ("Please enter the circle's radius: ");

    /* Step 2: Wait for the user to answer (by typing). */

    if (1 != scanf ("%f", &radius)) {
        printf ("Please enter a valid radius.\n");
	return 2;
    }

    /* Step 3: Calculate a value based on user input. */ 

    perimeter = 2 * 3.1416 * radius;
    area = 3.1416 * radius * radius;

    /* Step 4: Print the result to the monitor. */

    printf ("The perimeter is %f.\n", perimeter);
    printf ("The area is %f.\n", area);

    /* 
     * Step 5: Indicate that the program finished 
     * successfully (0 by convention). 
     */
    return 0;
}
