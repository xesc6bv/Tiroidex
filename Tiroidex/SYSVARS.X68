; =========================================================
; SYSTEM VARIABLE
; =========================================================

; - KEYBOARD RELATED VARIABLES ----------------------------

KBDVAL	DS.B	1	; KEY STATE 
KBDEDGE	DS.B	1	; KEY EDGE
	DS.W 	0
	
; - GAME RELATED VARIABLE ---------------------------------

GAMESTATE	DS.B	1	; 0 = TITLESCR | 1 = GAME
SCRINTCT	DS.B	1	; INTERRUPT COUNTER
	DS.W 	0



*~Font name~Courier New~
*~Font size~12~
*~Tab type~0~
*~Tab size~12~
