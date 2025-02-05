    int row_num;
    int index;
    int c = 1;

    /* Omitted code here initializes row_num to a non-negative value. */

    for (index = 0; row_num >= index; index = index + 1) {
        printf ("%d\n", c);
	c = (c * (row_num - index)) / (index + 1);
    }
