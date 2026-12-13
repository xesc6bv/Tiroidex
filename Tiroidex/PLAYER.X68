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
; UPDATE THE PLAYER
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	JSR 	KBDUPDATES          ; READ INPUT DEVICES
	BTST.B #0,(KBDVAL)
	BEQ .EVALUATE_LEFT
.GO_RIGHT
	ADDQ #5,(PLPOSX)
	BRA .END
.EVALUATE_LEFT
	BTST.B #2,(KBDVAL)
	BEQ .END
.GO_LEFT
	SUBQ #5,(PLPOSX)
.END
	RTS
	

; ---------------------------------------------------------
PLAYERPLOT
; PLOT THE PLAYER
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	MOVE.W	(PLPOSY),D6
	MOVE.W	(PLPOSX),D7
	JSR	SPRITEDRAWINGDEF
	RTS
	
		
	



*~Font name~Courier New~
*~Font size~12~
*~Tab type~0~
*~Tab size~12~
