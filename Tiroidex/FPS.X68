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
	MOVEM.L D0-D1,-(A7)	; STORE REGISTER
	MOVE.B 	 #8,D0	; GET ACTUAL TIME
	TRAP	 #15
	MOVE.L   D1,(LASTTIME)
	MOVEM.L (A7)+,D0-D1	; RESTORE REGISTER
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
    	BEQ     .SYNC               ; KEEP WAITING
    	CLR.B   (SCRINTCT)          ; IF THICK, CLEAR
    	ADDQ.B  #1,(FRAMECNT)       ; NEW FRAME

    	MOVE.B  #8,D0               ; GET ACTUAL TIME
    	TRAP    #15
    	MOVE.L  D1,D0               ; PUT IN D0 ACTUAL TIME
    	SUB.L   (LASTTIME),D0       ; SUB LAST TIME TO ACTUAL TIME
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
	TST.B 	(FPSREDRAW)      ; ONLY PLOT IF ITS NECESSARY
	BEQ	.END
	CLR.B   (FPSREDRAW)
	
	MOVEM.L D0-D1/A1,-(A7)  ; STORE REGISTERS
	
   	MOVE.L  #MHEADCOL,D1    ; WHITE LETTERS
    	MOVE.B  #80,D0
    	TRAP    #15
    	TST.B	GAMESTATE        ; BLACK BACKGROUND IF TITTLESCREEN
    	BEQ	.TITLEBCKGR
    	MOVE.L  #SLPBACKGR,D1   ; NORMAL BACKGROUND
    	BRA	.PLOT
.TITLEBCKGR
	CLR.L	D1
.PLOT
    	MOVE.B  #81,D0
    	TRAP    #15

	MOVE.B  #11,D0          ; SET THE CURSOR
    	MOVE.W  #S5COORD,D1    ; POS OF THE CURSOR
    	TRAP    #15

  	LEA     S5STR,A1        ; FIRST TXT
    	MOVE.B  #14,D0          ; TXT -> TASK 14
   	TRAP    #15

   	CLR.L   D1
    	MOVE.B  #MAXFRAMERATE,D1 ; MAX FPS
    	MOVE.B  #3,D0            ; NUMBER -> TASK 3
    	TRAP    #15

  	LEA     S6STR,A1        ; SECOND TXT
    	MOVE.B  #14,D0          ; TXT -> TASK 14
   	TRAP    #15
   	
  	LEA     S7STR,A1        ; THIRD TXT
    	MOVE.B  #14,D0          ; TXT -> TASK 14
   	TRAP    #15

   	CLR.L   D1
    	MOVE.B  (ACTFRAMERATE),D1 ; ACTUAL FPS
    	MOVE.B  #3,D0             ; NUMBER -> TASK 3
    	TRAP    #15
    	
    	LEA     S8STR,A1        ; FOURTH TXT
    	MOVE.B  #14,D0          ; TXT -> TASK 14
   	TRAP    #15

    	MOVEM.L (A7)+,D0-D1/A1  ; RESTORE REGISTERS
.END
    	RTS





*~Font name~Courier New~
*~Font size~12~
*~Tab type~0~
*~Tab size~12~
