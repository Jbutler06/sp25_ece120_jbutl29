    N = N - C;

    if (0 < N) {
	printf (".");
	F = (P % Q);
	for (idx = 0; N > idx; idx = idx + 1) {
	    F = F * 2;
	    if (Q <= F) {
	        printf ("1");
		F = F - Q;
	    } else {
	        printf ("0");
	    }
	}
    }

    printf ("\n");

    return 0;
}

