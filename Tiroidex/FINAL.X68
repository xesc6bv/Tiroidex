; ==========================================================
; FINAL MANAGEMENT
; ==========================================================

; ---------------------------------------------------------
WINPLOT
; ITERATIONS WAITED WHEN PLAYER WON THE GAME
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	MOVEM.L	D0/D5-D6/A0/A2,-(A7)

;	CLEAR OF ALL PIXELS NEAR THE END
	LEA		CLEAR,A2
	MOVE.L	#480,D5         
	MOVE.L	#32,D6          
	JSR		DRAWSR
	MOVE.L	#448,D5        
	JSR		DRAWSR
	MOVE.L	#416,D5         
	JSR		DRAWSR
	MOVE.L	#0,D6          
	JSR		DRAWSR
	MOVE.L	#480,D5
	MOVE.L	#0,D6
	JSR		DRAWSR
	MOVE.L	#512,D5
	MOVE.L	#0,D6
	JSR		DRAWSR
	MOVE.L	#480,D5
	MOVE.L	#24,D6
	JSR		DRAWSR
	MOVE.L	#480,D5
	MOVE.L	#16,D6
	JSR		DRAWSR


	MOVE.L	#480,D5
	MOVE.L	#0,D6
	JSR		DRAWSR
	

	
	LEA	S3STR,A1         ; PRINT FIRST MESSAGE
	MOVE.L #60,D1
	MOVE.B #0,D0
	TRAP   #15
	
	MOVE.B #11,D0           ; SET SECOND MESSAGE
	MOVE.W #S4COORD, D1
	TRAP   #15
	
	LEA	S4STR,A1         ; PRINT SECOND SUBHEADING
	MOVE.L #50,D1
	MOVE.B #0,D0
	TRAP   #15
	MOVE.B #1,(FPSREDRAW)
	JSR FPSPLOT
	
	JSR SCRUPDT
	
.LOOP	
	JSR		KBDUPDATES
	BTST.B 	#6,(KBDVAL)				    ; CHECK IF ENTER IS PRESSED
	BEQ	.LOOP				    		; IF NOT PRESSED KEEP LOOPING TO START

	
	JSR SCRCLR
	JSR TITLESCRINIT
	MOVE.B #0,(GAMESTATE)
	MOVEM.L	(A7)+,D0/D5-D6/A0/A2
	RTS
	
	
	
	
; ---------------------------------------------------------	

LOSEPLOT
	MOVEM.L	D0/D5-D7/A0/A2,-(A7)
	
	LEA    CLEAR,A2
	MOVE.W (PLLSTX),D5
	MOVE.L (PLLSTY),D6
	SWAP   D6
	JSR    DRAWSR
	
	MOVE.L (PLPOSY),D6
	SWAP	D6
	MOVE.W (PLPOSX),D7
	DRAW_SPRITE BUFFER7
	MOVE.B  #1,(FPSREDRAW)
	JSR		FPSPLOT
	JSR		SCRUPDT

.WAIT
	JSR KBDUPDATES
	BTST.B #6,KBDVAL
	BEQ	.WAIT

	JSR		SCRCLR
	JSR		TITLESCRINIT
	MOVE.B	#0,(GAMESTATE)
	MOVEM.L	(A7)+,D0/D5-D7/A0/A2
	RTS


		




*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
