; ==========================================================
; PLAYER MANAGEMENT
; ==========================================================

; ---------------------------------------------------------
PLAYERINIT
; INITIALIZES THE PLAYER
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	MOVE.W	#PLPOSXI,(PLPOSX)
	MOVE.W	#PLPOSYI,(PLPOSY)
	RTS
	

; ---------------------------------------------------------
PLAYERUPDT
; UPDATE THE PLAYER POSITION WHEN ITS POSSIBLE
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	MOVEM.L D0-D1,-(A7)
	
	MOVE.W (PLPOSX),(PLNEWX)
	MOVE.W (PLPOSY),(PLNEWY)
	JSR 	KBDUPDATES          ; READ INPUT DEVICES
	BTST.B #0,(KBDVAL)
	BEQ 	.GO_LEFT
.GO_RIGHT
;	IF MOVING TO RIGHT
	ADDQ 	#3,(PLNEWX)
	BRA 	.GO_UP
.GO_LEFT
;	IF MOVING TO LEFT
	BTST.B 	#2,(KBDVAL)
	BEQ 	.GO_UP
	SUBQ 	#3,(PLNEWX)
.GO_UP
;	IF MOVINIG UP
	BTST.B 	#4,(KBDVAL)
	BEQ 	.GO_DW
	SUBQ 	#3,(PLNEWY)
.GO_DW
;	IF MOVING DOWN
	BTST.B 	#6,(KBDVAL)
	BEQ 	.EVALUATE
	ADDQ 	#3,(PLNEWY)
	
;	EVALUATE IF ITS POSIBLE MOVING
.EVALUATE	
	LEA 	CORNERS,A0 	; TAKE THE X, Y CORNERS OFFSETS
	MOVE.W #3,D2
	
.LOOP
;	CALCULATE PROVISIONAL NEW POSX,Y FOR EACH CORNER
	MOVE.W 	(PLNEWX),D0
	ADD.W	(A0)+,D0
	MOVE.W	(PLNEWY),D1
	ADD.W	(A0)+,D1
	BSR 	CHECK
	BNE 	.END
	DBRA	D2,.LOOP
	
;	IF MOVMENT IS POSSIBLE, UPDATE
	MOVE.W (PLNEWX),(PLPOSX)
	MOVE.W (PLNEWY),(PLPOSY)
.END
	MOVEM.L (A7)+,D0-D1
	RTS
	
; ---------------------------------------------------------
CHECK
; CHECK IF THE PLAYER CAN GO TO THE NEW POSITION
; INPUT    - D0 = POSX, D1 = POSY
; OUTPUT   - FLAG Z
; MODIFIES - D0, D1, A1
; ---------------------------------------------------------	
	AND.L 	#$0000FFFF,D0        ; CLEAN THE HIGH WORD
	DIVU.W 	#32,D0               ; POSX / BOX SIZE (32x32) (COLUMN)
	AND.L 	#$0000FFFF,D1        ; CLEAN THE HIGH WORD
	DIVU.W 	#32,D1               ; POSY / BOX SIZE (32x32) (ROW)
	MULU.W	#40,D1               ; ROW * 20 CELLS * 2 BYTES
	ADD.W	D0,D0                ; COLUMN * 2 BYTES
	ADD.W	D0,D1                ; ADD THE ROW ELEMENTS UNTIL REACH THE POS
	LEA 	MAP1DATA,A1
	TST.W 	(A1,D1.W)            ; IF >= 1, NOT POSSIBLE
	RTS

; ---------------------------------------------------------
PLAYERPLOT
; PLOT THE PLAYER
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	MOVEM.W D6-D7,-(A7)	

	MOVE.W	(PLPOSY),D6
	MOVE.W	(PLPOSX),D7
	JSR	SPRITEDRAWINGDEF
	
	MOVEM.W (A7)+,D6-D7
	
	RTS
	
; ---------------------------------------------------------		
; X, Y OFFSETS FOR EACH CORNER
CORNERS
	DC.W	0,0	; TOP LEFT
	DC.W	31,0	; TOP RIGHT
	DC.W 	0,31	; BOTTOM LEFT
	DC.W	31,31	; BOTTOM RIGHT
; ---------------------------------------------------------	
	




*~Font name~Courier New~
*~Font size~12~
*~Tab type~0~
*~Tab size~12~
