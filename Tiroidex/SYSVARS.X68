; =========================================================
; SYSTEM VARIABLE
; =========================================================

; - KEYBOARD RELATED VARIABLES ----------------------------

KBDVAL	  DS.B	1	; KEY STATE 
KBDEDGE	  DS.B	1	; KEY EDGE
	  DS.W 	0
	
; - FPS RELATED VARIABLE ---------------------------------

SCRINTCT	  DS.B	1	; INTERRUPT COUNTER
FRAMECNT	  DS.B	1	; FRAMES COUNTER
ACTFRAMERATE DS.B  1	; ACTUAL FRAMERATE
FPSREDRAW	  DS.B	1	; 0 -> NO | 1 -> REDRAW
	  DS.W	0
LASTTIME	  DS.L 	1








*~Font name~Courier New~
*~Font size~12~
*~Tab type~0~
*~Tab size~12~
