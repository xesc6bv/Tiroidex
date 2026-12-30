; ===========================================================
; TITLE    : TIROIDEX
; AUTHOR 1 : FRANCESC BRUQUETAS VERA
; AUTHOR 2 : ALEJANDRO CASTILLA CUELLAR
; ===========================================================

    ORG    $1000
    
; - CONSTANTS INCLUDES -------------------------------------  
	
	INCLUDE "SYSCONSTS.X68"				; SYSTEM CONSTANTS
    INCLUDE "CONSTANTS.X68"             ; GENERAL CONSTANTS
    
; - DATA INCLUDES -------------------------------------------  

    INCLUDE "DATA/DRAWINGDATA.X68"		; DATA ABOUT DRAW
    INCLUDE "DATA/TEXTDATA.X68"			; DATA ABOUT TXT
    INCLUDE "DATA/GRIDDATA.X68"			; DATA ABOUT GRID
    
; - CODE INCLUDES -------------------------------------------    

    INCLUDE "FILE.X68"                  ; FILE MANAGEMENT
    INCLUDE "INIT.X68"                  ; INITIALIZATION MANAGEMENT
    INCLUDE "DRAW.X68"					; DRAWING MANAGEMENTNT
    INCLUDE "SPRITE.X68"				; SPRITES MANAGEMEN   
	INCLUDE "PILL.X68"					; PILL MANAGEMENT
    INCLUDE "TITLESCREEN.X68"           ; TITLESCR MANAGEMENT
    INCLUDE "MAP.X68"					; MAP MANAGEMENT
    INCLUDE "PLAYER.X68"                ; PLAYER MANAGEME
    INCLUDE "SLEEPBAR.X68"				; SLEEPBAR MANAGEMENT
    INCLUDE "FINAL.X68"					; FINAL MANAGEMENT
    INCLUDE "FPS.X68"					; FPS PLOT MANAGEMENT
    INCLUDE	"MESSAGES.X68"				; MESSAGES MANAGEMENT
    
START

; - INITIALIZATION -----------------------------------------

	ORI.W	#$0700,SR                  ; BLOCK INTERRUPTIONS
	JSR     INIT
	CLR.B 	(GAMESTATE)
	
	JSR		TITLESCRINIT
	JSR		MAPINIT
	JSR		PLAYERINIT
	JSR		SLPBARINIT
	JSR		MESSAGESINIT
	
.LOOP
	
; - UPDATE -------------------------------------------------	

    JSR 	KBDUPDATES 				    ; READ INPUT DEVICES
    
    TST.B 	(GAMESTATE)				    ; CHECK GAMESTATE 
    BNE   	.UPDT_GAME				    ; 0 = TITLE (T) | 1 = GAME (G)
    
.UPDT_TITLE
	BTST.B 	#4,(KBDVAL)				    ; CHECK IF ENTER IS PRESSED
	BEQ 	.RUN_TITLE				    ; IF NOT, GO TO TITLE (T)
	
;	TRANSITION TO THE GAME (G)
	MOVE.B  #1,(GAMESTATE)
	JSR MAPINIT							; INITS ALWAYS TO AVOID ERRORS WHEN PLAYING AFTER LOSING\WINNING
	JSR PLAYERINIT						; INITS ALWAYS TO AVOID ERRORS WHEN PLAYING AFTER LOSING\WINNING
	JSR SLPBARINIT						; INITS ALWAYS TO AVOID ERRORS WHEN PLAYING AFTER LOSING\WINNING

	MOVE.B  #92,D0                      ; ACTIVATE PEN DRAW MODE (G)
	MOVE.B  #4,D1
	TRAP    #15
	
	JSR		SCRCLR 
	BRA 	.UPDT_GAME					; SKIP TITLE DRAWING (G)
    
.RUN_TITLE        
	JSR 	TITLESCRUPDT				; RUN TITLE LOGIC (T)
	BRA 	.SYNC
	
.UPDT_GAME
;	GAME RELATED SUBROUTINES (WITHOUT PLOT)
	JSR 	PLAYERUPDT
	JSR 	MAPUPDT
	JSR 	SLPBARUPDT
    
; - SYNC ---------------------------------------------------

.SYNC
	JSR		FPSUPDT
    
; - PLOT ---------------------------------------------------
 
	TST.B 	(GAMESTATE)					; CHECK GAMESTATE
	BNE   	.PLOT_GAME
 
.PLOT_TITLE
	JSR		FPSPLOT
	JSR 	TITLESCRPLOT				; RUN TITLE PLOT (T)
	BRA 	.LOOP   
	
.PLOT_GAME
	TST.B 	(CHMAP)						
	BEQ 	.PLOT_DFLT					; IF THE MAP DOESN'T CHANGE
.PLOT_FIRST								; DON'T PLOT IT
	JSR 	MAPPLOT
.PLOT_DFLT
	JSR		PLAYERPLOT
	JSR 	SLPBARPLOT
	JSR		FPSPLOT
	JSR		MESSAGESPLOT
	JSR 	SCRUPDT
	BRA 	.LOOP						; RUN GAME PLOT (G)
	
    SIMHALT
    
; - VARIABLES INCLUDES -------------------------------------
    
    INCLUDE "VARS.X68"                 	 ; GENERAL VARIABLES
    INCLUDE "SYSVARS.X68"                ; SYSTEM VARIABLES
    
    END    START       


















*~Font name~Courier New~
*~Font size~12~
*~Tab type~1~
*~Tab size~4~
