#include <stdio.h>

int
main ()
{
    int index; 

    for (index = 1; 3 >= index; index = index + 1) {
         printf ("%d\n", index);
    }

    return 0;
}

