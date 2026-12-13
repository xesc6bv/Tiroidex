; ===========================================================
; TITLE    : TIROIDEX
; AUTHOR 1 : FRANCESC BRUQUETAS VERA
; AUTHOR 2 : ALEJANDRO CASTILLA CU�LLAR
; ===========================================================

    ORG    $1000
    
; - CONSTANTS INCLUDES -------------------------------------  
	
	INCLUDE "SYSCONSTS.X68"				; SYSTEM CONSTANTS
    INCLUDE "CONSTANTS.X68"             ; GENERAL CONSTANTS
    
; - DATA INCLUDES ------------------------------------------   

    INCLUDE "DATA/DRAWINGDATA.X68"		; DATA ABOUT DRAW
    INCLUDE "DATA/TEXTDATA.X68"			; DATA ABOUT TXT
    INCLUDE "DATA/GRIDDATA.X68"			; DATA ABOUT GRID
    
; - CODE INCLUDES -------------------------------------------    

    INCLUDE "FILE.X68"                  ; FILE MANAGEMENT
    INCLUDE "INIT.X68"                  ; INITIALIZATION MANAGEMENT
    INCLUDE "DRAW.X68"					; DRAWING MANAGEMENT
    INCLUDE "SPRITE.X68"				; SPRITES MANAGEMENT
    INCLUDE "PILL.X68"					; PILL MANAGEMENT
    INCLUDE "TITLESCREEN.X68"           ; TITLESCR MANAGEMENT
    INCLUDE "MAP.X68"					; MAP MANAGEMENT
    INCLUDE "PLAYER.X68"                ; PLAYER MANAGEMENT
    INCLUDE "SLEEPBAR.X68"				; SLEEPBAR MANAGEMENT
    
START

; - INITIALIZATION -----------------------------------------

	JSR     INIT
	JSR		FILE	
	CLR.B 	(GAMESTATE)
	
	JSR		TITLESCRINIT
	JSR		MAPINIT
	JSR		PLAYERINIT
	JSR		SLPBARINIT
	
.LOOP
	
; - UPDATE -------------------------------------------------	

    JSR 	KBDUPDATES 				    ; READ INPUT DEVICES
    
    TST.B 	(GAMESTATE)				    ; CHECK GAMESTATE (! TUTORIAL IS NOT CONSIDERED YET)
    BNE   	.UPDT_GAME				    ; 0 = TITLE (T) | 1 = GAME (G)
    
.UPDT_TITLE
	BTST.B 	#6,(KBDVAL)				    ; CHECK IF SPACEBAR IS PRESSED
	BEQ 	.RUN_TITLE				    ; IF NOT, GO TO TITLE (T)
	
	; TRANSITION TO THE GAME (G)
	MOVE.B  #1,(GAMESTATE)
	MOVE.B  #92,D0                      ; ACTIVATE PEN DRAW MODE (G)
	MOVE.B  #4,D1
	TRAP    #15
	JSR		SCRCLR 
	BRA 	.UPDT_GAME					; SKIP TITLE DRAWING (G)
    
.RUN_TITLE        
	JSR 	TITLESCRUPDT				; RUN TITLE LOGIC (T)
	BRA 	.SYNC
	
.UPDT_GAME
	JSR PLAYERUPDT
	; GAME RELATED SUBROUTINES (WITHOUT PLOT)
    
; - SYNC ---------------------------------------------------

.SYNC
    MOVE.B 	#23,D0
	MOVE.L 	#1,D1 						; THIS STRATEGY IS WRONG!!!
	TRAP   	#15
    
; - PLOT ---------------------------------------------------
 
	TST.B 	(GAMESTATE)					; CHECK GAMESTATE
	BNE   	.PLOT_GAME
 
.PLOT_TITLE
	JSR 	TITLESCRPLOT				; RUN TITLE PLOT (T)
	BRA 	.LOOP   
	
.PLOT_GAME
	TST.B 	(CHMAP)						
	BEQ 	.PLOT_DFLT					; IF THE MAP DOESN'T CHANGE
.PLOT_FIRST								; DON'T PLOT IT
	JSR 	MAPPLOT
	MOVE.B  #0,(CHMAP)
.PLOT_DFLT
	JSR		PLAYERPLOT
	JSR 	SCRUPDT
	BRA 	.LOOP						; RUN GAME PLOT (G)
	
    SIMHALT
    
; - VARIABLES INCLUDES -------------------------------------
    
    INCLUDE "VARS.X68"                 	 ; GENERAL VARIABLES
    INCLUDE "SYSVARS.X68"                ; SYSTEM VARIABLES
    
    END    START       













































<<<<<<< Updated upstream
=======


>>>>>>> Stashed changes


*~Font name~Courier New~
*~Font size~12~
*~Tab type~1~
*~Tab size~4~
