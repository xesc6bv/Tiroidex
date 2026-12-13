; ==========================================================
; GAME VARIABLE
; ==========================================================

; - FILE RELATED VARIABLES --------------------------------- 

FILEDIRECTION1  DC.B 'IMG\walk1.bin',0   ; CH FILE DIRECTION
                DS.W 0
                
BUFFER1         DS.B 516                 ; CH FILE SIZE
				DS.W 0

; - PLAYER RELATED VARIABLES --------------------------------

PLPOSX	 		DS.W 1 					 ; PLAYER X COORDINATE
PLPOSY			DS.W 1					 ; PLAYER Y COORDINATE

; - TITLE SCREEN RELATED VARIABLES --------------------------

PILLPOSX 		DS.W 1 					 ; PILL X COORDINATE
PILLPOSY		DS.W 1					 ; PILL Y COORDINATE
UPICOUNT		DS.W 1					 ; UP ITERATION COUNTER
DWICOUNT		DS.W 1					 ; DW INTERATION COUNTER
PILLDIRE		DS.W 1					 ; 0 = DW | 1 = UP







*~Font name~Courier New~
*~Font size~12~
*~Tab type~1~
*~Tab size~4~
