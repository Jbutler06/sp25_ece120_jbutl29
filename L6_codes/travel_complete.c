#include <stdio.h>

int
main ()
{
    /* Declare variables needed for our program. */
    int distance;	/* distance traveled in miles   */
    int speed;		/* average speed in miles/hour  */
    int travel_time;	/* total travel time in seconds */
    int hours;		/* hours of travel time         */
    int minutes;	/* minutes of travel time       */
    int seconds;	/* seconds of travel time       */

    /* Get the distance from the user. */
    printf ("Enter distance in miles (as an integer): ");
    if (1 != scanf ("%d", &distance)) {
        printf ("Please enter a valid distance.\n");
	return 2;
    }

    /* Get the speed from the user. */
    printf ("Enter average speed in mph (as an integer): ");
    if (1 != scanf ("%d", &speed)) {
        printf ("Please enter a valid speed.\n");
	return 2;
    }

    /* Calculate total travel time in seconds. */
    travel_time = (3600 * distance) / speed;

    /* Break total time into hours, minutes, and seconds. */
    hours = travel_time / 3600;
    minutes = (travel_time - hours * 3600) / 60;
    seconds = travel_time - hours * 3600 - minutes * 60;

    /* Tell the user the answer. */
    printf ("Travel time is %d hours, %d minutes, and %d seconds.\n",
	    hours, minutes, seconds);

    /* Return success. */
    return 0;
}
