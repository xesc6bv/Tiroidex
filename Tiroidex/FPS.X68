; ==========================================================
; FPS PLOT MANAGEMENT
; ==========================================================

; ---------------------------------------------------------	
FPSINIT
; GETS INIT TIMER
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	MOVEM.L D0-D1,-(A7)
	MOVE.B 	 #8,D0
	TRAP	 #15
	MOVE.L   D1,(LASTTIME)
	MOVEM.L (A7)+,D0-D1
    	RTS
; ---------------------------------------------------------	
FPSUPDT
; WAITS FOR THE NEXT THICK AND MEASURES REAL FPS
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
    	MOVEM.L D0-D1,-(A7)
.SYNC
    	TST.B   (SCRINTCT)          ; IF NOT THICK SINCE LAST TIME
    	BEQ     .SYNC               ; KEEP KAITING
    	CLR.B   (SCRINTCT)          ; IF THICK, CLEAR
    	ADDQ.B  #1,(FRAMECNT)       ; NEW FRAME

    	MOVE.B  #8,D0               ; GET HOUR
    	TRAP    #15
    	MOVE.L  D1,D0               ; PUT IN D0 ACTUALTIME
    	SUB.L   (LASTTIME),D0       ; SUB LASTIME TO ACTUALTIME
    	CMP.L   #100,D0             ; IF NOT 1 SECOND -> END
    	BLO     .END

;	IF 1 SECOND, UPDT ACTUAL FPS, RESET FRAME COUNTER AND GET NEW HOUR
    	MOVE.B  (FRAMECNT),(ACTFRAMERATE)
    	CLR.B   (FRAMECNT)
    	MOVE.L  D1,(LASTTIME)
    	MOVE.B	#1,(FPSREDRAW)
.END
    	MOVEM.L (A7)+,D0-D1
    	RTS


; ---------------------------------------------------------
FPSPLOT
; PLOTS THE FPS (MAX AND ACTUAL)
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	TST.B 	(FPSREDRAW)
	BEQ	.END
	CLR.B   (FPSREDRAW)
	
	MOVEM.L D0-D1/A1,-(A7)
	
   	MOVE.L  #MHEADCOL,D1    ; WHITE LETTERS
    	MOVE.B  #80,D0
    	TRAP    #15
    	CLR.L   D1              ; BLACK BACKGROUND
    	MOVE.B  #81,D0
    	TRAP    #15

	MOVE.B  #11,D0
    	MOVE.W  #$001F,D1       ; POSX | POSY
    	TRAP    #15

  	LEA     S5STR,A1        ; FIRST TXT
    	MOVE.B  #14,D0
   	TRAP    #15

   	CLR.L   D1
    	MOVE.B  #MAXFRAMERATE,D1 ; MAX FPS
    	MOVE.B  #3,D0
    	TRAP    #15

  	LEA     S6STR,A1        ; SECOND TXT
    	MOVE.B  #14,D0
   	TRAP    #15
   	
  	LEA     S7STR,A1        ; THIRD TXT
    	MOVE.B  #14,D0
   	TRAP    #15

   	CLR.L   D1
    	MOVE.B  (ACTFRAMERATE),D1 ; ACTUAL FPS
    	MOVE.B  #3,D0
    	TRAP    #15
    	
    	LEA     S8STR,A1        ; FOURTH TXT
    	MOVE.B  #14,D0
   	TRAP    #15

    	MOVEM.L (A7)+,D0-D1/A1
.END
    	RTS

*~Font name~Courier New~
*~Font size~12~
*~Tab type~0~
*~Tab size~12~
