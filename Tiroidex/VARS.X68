; ==========================================================
; GAME VARIABLE
; ==========================================================

; - PLAYER RELATED VARIABLES --------------------------------

PLPOSX	 		DS.W 1 					 ; PLAYER X COORDINATE
PLPOSY			DS.L 1					 ; PLAYER Y COORDINATE
PLNEWX	 		DS.W 1 					 ; NEW X COORDINATE
PLNEWY			DS.L 1					 ; NEW Y COORDINATE
PLLSTX			DS.W 1					 ; LAST X COORDINATE
PLLSTY			DS.L 1					 ; LAST Y COORDINATE
PLVELY			DS.L 1					 ; PLAYER VELOCITY
PLVELX          DS.W 1					 ; PLAYER VELOCITY
PLYCHARGEY		DS.L 1					 ; PLAYER CHARGING POTENCY
CHARGING        DS.W 1					 ; CHARGING STATUS (IF CHARGING OR NOT)
ON_GROUND		DS.W 1					 ; FLAG TO SEE IF PLAYER IS ON GROUND
FIRSTSPAWN		DS.W 1					 ; 0 = NO | 1 = YES

; - TITLE SCREEN RELATED VARIABLES --------------------------

PILLPOSX 		DS.W 1 					 ; PILL X COORDINATE
PILLPOSY		DS.W 1					 ; PILL Y COORDINATE
UPICOUNT		DS.W 1					 ; UP ITERATION COUNTER
DWICOUNT		DS.W 1					 ; DW INTERATION COUNTER
PILLDIRE		DS.B 1					 ; 0 = DW | 1 = UP

; - GAME RELATED VARIABLES ----------------------------------

GAMESTATE		DS.B 1					 ; 0 = TITLESCR | 1 = GAME
CHMAP			DS.B 1					 ; 0 = NO CH | 1 = CH
CUMAP			DS.B 1					 ; CURRENT MAP:	 1 = MAP1 |
				DS.W 0					 ; 2 = MAP2 | 3 = MAP3 | 4 = MAP4
				
ANIMTIMER   	DS.W 1              	 ; FRAME COUNTER
ANIMFRAME   	DS.W 1                	 ; 0, 1 or 2	
LASTMOVE		DS.W 1					 ; LAST MOVE RIGHT OR LEFT

PILL1EATEN		DS.W 1					 ; PILL FROM LEVEL 1
PILL2EATEN		DS.W 1					 ; PILL FROM LEVEL 2
PILL3EATEN		DS.W 1					 ; PILL FROM LEVEL 3

FIRSTTIME		DS.B 1					 ; 0 = NO | 1 = YES

COLORFADE		DS.L 1					 ; FADE COLOR (LOSE)

GAMELOST		DS.B 1					 ; 0 -> NOT YET | 1 -> GAME LOST
				DS.W 0

; - SLEEPBAR RELATEV VARIABLES -------------------------------

SLPBPOSX		DS.W 1					   ; SLEEPBAR POS X
SLPBPOSY		DS.W 1					   ; SLEEPBAR POS Y
SLPBLSTX		DS.W 1
SLPBLSTY		DS.W 1
SLPLASTH		DS.L 1					   ; TIME OF THE LAST SLEEPBAR UPDATE
SLPALIVE		DS.W 1					   ; SLEEPBAR ACTUAL CAPACITY
SLPBOOST		DS.B 1					   ; BOOST IF PILL CONSUMED
SLPBPOS			DS.B 1					   ;  0 -> UR | 1 -> UL | 2 -> LR | 3 -> LL
										   ;  U, L, R, L = UPPER, LOWER, RIGHT, LEFT
SLPPPOS			DS.B 1					   ; PREVIOUS BAR POSITION
SLPBCH			DS.B 1					   ; 1 -> BARPOS CHANGED | 0 -> NO
				DS.W 0























*~Font name~Courier New~
*~Font size~12~
*~Tab type~1~
*~Tab size~4~
