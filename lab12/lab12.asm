; R0: ASCII Value
; R1: 
; R2: 
; R3: Holds memory
; R4: Holds offset
; R5: Holds height
; R6: Holds width



		.ORIG x3000		
;INITIALIZATION
		LD  R3, INDEX		;Set R3 to x4000
		ADD R4, R4, #2		;Set R4 to 2 for CALC
		LD  R5, HEIGHT		;Set R5 to Height
;INPUT
		GETC   ;Get background char
		ST  R0, BACK
		GETC   ;Get foreground char
		ST  R0, FORE
		GETC   ;Get bitfield char
	;	LD R0, CHAR_A		;Testing
		

		BRz ROWLOOP
FIND_OFFSET
		AND R4, R4, #0
		ADD R4, R4, #2
		ADD R4, R4, R4
		ADD R4, R4, R4
		ADD R4, R4, R4
		ADD R3, R3, R4
		ADD R0, R0, #-1
		BRz ROWLOOP
		BRnzp FIND_OFFSET



ROWLOOP
		LD  R6, WIDTH
                ADD R5,R5, #-1
                BRn DONE
SHIFT

		LDR R4, R3, #0     ;Stores value bitline at R3 at R4
	        BRzp OUTBACK        ;Check if MSB is 0
                BRn  OUTFORE        ;Check if MSB is 1

COLLOOP
		ADD R4, R4, R4
		BRzp OUTBACK   	    ;Check if MSB is 0
		BRn  OUTFORE        ;Check if MSB is 1

OUTBACK
                LD  R0, BACK
                OUT
                BRnzp DEC_COL
OUTFORE
                LD R0, FORE
		OUT

DEC_COL
		ADD R6, R6, #-1
		BRp COLLOOP
		LD R0, TEST_A
		OUT

	        ADD R3, R3, #1		;next line
		BRnzp ROWLOOP




BACK		.FILL x002E
FORE		.FILL x0040
HEIGHT		.FILL #16
WIDTH		.FILL #8
INDEX		.FILL x4000
TEST_A		.FILL x000A
CHAR_A		.FILL x0041
DONE 		HALT
		.END
