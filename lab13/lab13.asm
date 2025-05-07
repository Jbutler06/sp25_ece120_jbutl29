; R0: ASCII Value
; R1:
; R2: Holds address of char in string 
; R3: Holds memory
; R4: Holds offset/temp reg
; R5: Holds height
; R6: Holds width



		.ORIG x3000		

;INITIALIZATION
		AND R1, R1, #0		;Set R1 to 0
		LEA R2, STRING
		LD  R3, INDEX		;Set R3 to x4000
		LD  R5, HEIGHT		;Set R5 to Height
		AND R6, R6, #0		;Set R6 to 0

;INPUT

		GETC   			;Get background char
		ST  R0, BACK
		GETC   			;Get foreground char
		ST  R0, FORE

STR_FIND
		GETC   			;Get bitfield char
		ADD R1, R0, #-10	;Check if [Enter]
		BRz NULLEND
		STR R0, R2, #0		;Store in string address set 
		ADD R2, R2, #1		;Next char address

		BRnzp STR_FIND
NULLEND

                ADD R2, R2, #1          ;Next char address
		STR R6, R2, #0		;Store NUL
		LD  R4, STRING		;Get first char in string
		AND R1, R1, #0


ROWLOOP
		LEA R2, STRING		;Location TBD, Reset string index
		LD  R6, WIDTH		;Initialize R6

                ADD R5,R5, #-1		;Decrement height counter
                BRn DONE
		LD R0, STRING		;Get first letter





		
	FIND_OFFSET

                AND R4, R4, #0
                ADD R4, R4, #2
                ADD R4, R4, R4
                ADD R4, R4, R4
                ADD R4, R4, R4
                ADD R3, R3, R4
                ADD R0, R0, #-1

                BRz SHIFT
		BRnzp FIND_OFFSET

	SHIFT
			ADD R3, R3, R1	   ;Adjust offset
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
				BRp COLLOOP		;Check if end of char
		NEXT_CHUNK
				LD  R6, WIDTH
				ADD R2, R2, #1		;Increment string index
				LD R3, INDEX
				LDR R0, R2, #0  		;Next char in string
				BRnp FIND_OFFSET		;Check if [NUL]
				
				LD  R0, TEST_A
				OUT

	        		ADD R1, R1, #1	;next line offset counter
				BRnzp ROWLOOP











BACK		.FILL x002E
FORE		.FILL x0040
HEIGHT		.FILL #16
WIDTH		.FILL #8
INDEX		.FILL x4000
TEST_A		.FILL x000A
CHAR_A		.FILL x0041
DONE 		HALT
STRING          .FILL x0000

		.END
