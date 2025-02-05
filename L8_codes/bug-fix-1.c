    for (idx = 0; C > idx; idx = idx + 1) {
	/* In C, '0' is the ASCII code for the digit 0. */
        printf ("%c", '0' + (0 != (T & (1 << (C - 1 - idx)))));
    }
