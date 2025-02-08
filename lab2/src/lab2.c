#include <stdio.h>
#include <math.h>

int main() {   
    int a = 65536;
    while ( a > 1) {    
        a = sqrt(a);
        printf("%d\n",a);
    }

    printf("%d\n", 1);
    
    return 0;
}
