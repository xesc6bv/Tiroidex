; ==========================================================
; INITIALIZATION MANAGEMENT
; ==========================================================

; ----------------------------------------------------------
INIT
; INITIALIZES SYSTEM AND SETS USER MODE
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; -----------------------------------------------------------
			MOVE.L #SCRTIM,($64)
			MOVE.L #SNDPLAY,($80 + SNDPLTN*4) ; SOUND TRAP (0)
			;SPRITES INITILIZATIONS
    		FILE FILEDIRECTION1,BUFFER1,IMG1LENGTH
			FILE FILEDIRECTION2,BUFFER2,IMG2LENGTH
			FILE FILEDIRECTION3,BUFFER3,IMG3LENGTH
			FILE FILEDIRECTION4,BUFFER4,IMG4LENGTH
			FILE FILEDIRECTION5,BUFFER5,IMG5LENGTH
			FILE FILEDIRECTION6,BUFFER6,IMG6LENGTH
			FILE FILEDIRECTION7,BUFFER7,IMG7LENGTH
			
			FILE FILEDIRECTION1R,BUFFER1R,IMG1LENGTH
			FILE FILEDIRECTION2R,BUFFER2R,IMG2LENGTH
			FILE FILEDIRECTION3R,BUFFER3R,IMG3LENGTH
			FILE FILEDIRECTION5R,BUFFER5R,IMG5LENGTH
			FILE FILEDIRECTION6R,BUFFER6R,IMG6LENGTH
        	
			JSR KBDINIT	; KEYBOARD INIT
        	JSR SCRINIT ; SCREEN INIT
        	JSR	SNDINIT ; SOUND INIT
       		JSR FPSINIT	; TIMER INIT
        
       		MOVE.W SR,-(A7)  				; SAVE SR IN STACK
      	 	ANDI.W #$D8FF,(A7)              ; SET USER MODE AND ENABLE INTERRUMPTIONS 
      	 	
     	  	RTE
; ----------------------------------------------------------     	  	
SNDINIT     	  	
; SOUND INIT
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ----------------------------------------------------------- 
			MOVEM.L	D0-D1/A0-A1,-(A7)
			CLR.B D1
			;LOAD ALL SOUNDS ON A0
			LEA	.SNDLIST,A0 	
.LOOPSND	MOVE.L	(A0)+,D0
			BEQ	.DONE
		
			MOVE.L	D0,A1
			MOVE.B #71,D0
			TRAP #15
			ADDQ.B	#1,D1
			;LOOP TO GET ALL SOUNDS
			BRA	.LOOPSND
		
.DONE 	MOVEM.L	(A7)+,D0-D1/A0-A1
		RTS
.SNDWALL	DC.B	'SND/WALL.wav',0
.SNDJUMP	DC.B	'SND/JUMP.wav',0
.SNDWALK	DC.B	'SND/walk.wav',0			
.SNDLIST	DC.L	.SNDWALL,.SNDJUMP,.SNDWALK,0	
	
; ----------------------------------------------------------  
SNDPLAY
; SOUND PLAYER
; INPUT    - D6	SOUNDID
; OUTPUT   - NONE
; MODIFIES - NONE
; ----------------------------------------------------------- 
		MOVEM.L	D0-D1,-(A7)
		MOVE.B	#72,D0
		MOVE.B	D6,D1
		TRAP #15
		MOVEM.L	(A7)+,D0-D1

   	  	RTE
   
; ----------------------------------------------------------
SCRINIT
; INITIALIZES THE SCREEN, ACTIVATES DOUBLE BUFFER AND ENABLES
; TIMED INTERRUPT
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; -----------------------------------------------------------
			MOVEM.L D0-D3,-(A7)
			
            MOVE.B  #33,D0					  ; SET SCREEN RESOLUTION
            MOVE.L  #SCRWIDTH<<16|SCRHEIGH,D1 ; WIDTH (HIGH) | HEIGHT (LOW)
            TRAP    #15
            
            MOVE.L  #1,D1                     ; SET WINDOWED MODE
            TRAP    #15
            
            MOVE.B #11, D0				      ; CLEAR SCREEN
            MOVE.W #$FF00, D1
            TRAP   #15
            
            MOVE.B #92,D0                     ; ACTIVATE DOUBLE BUFFER
            MOVE.B #17,D1
            TRAP   #15
            
            MOVE.B #32,D0					  ; ENABLE TIMED INTERRUPT  
            MOVE.B #6,D1
            MOVE.B #$81,D2
            MOVE.L #FRAMEMSW,D3
            TRAP   #15
            
            CLR.B (SCRINTCT)				  ; CLEAR INTERRUPT COUNTER 
            
            MOVEM.L (A7)+,D0-D3
            
            RTS
; ----------------------------------------------------------
SCRUPDT
; SWITCHES THE DOUBLE BUFFER
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; -----------------------------------------------------------
			MOVE.L D0,-(A7)
			
			MOVE.B #94,D0
			TRAP   #15
		
			MOVE.L (A7)+,D0
				
			RTS  
; ----------------------------------------------------------
SCRTIM
; TIMED INTERRUPT SERVICE ROUTINE
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; -----------------------------------------------------------
			ADDQ.B #1,(SCRINTCT)			
	
			RTE   
 
; ----------------------------------------------------------
SCRCLR 
; CLEAN THE WHOLE SCREEN
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; -----------------------------------------------------------
			MOVEM.L D0-D1,-(A7)
			
			MOVE.B #11,D0
			MOVE.L #$FF00,D1
			TRAP #15
			
			MOVEM.L (A7)+,D1-D0
			
			RTS
            
; ----------------------------------------------------------
KBDINIT
; INITIALIZES THE KEYBOARD
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; -----------------------------------------------------------
			CLR.B (KBDVAL)
            CLR.B (KBDEDGE)
			RTS		
; ----------------------------------------------------------
KBDUPDATES ; (!trap o no?)
; UPDATES KEYBOARD INFO: ALL THE INFORMATION WILL FINALLY
; BE STORED IN 2 BITS -> 01 = PRESSED | 00 = NOT PRESSED
; 0-1 (BTST,0): D
; 2-3 (BTST,2): A
; 4-5 (BTST,4): ENTER
; 6-7 (BTST,6): SPACE
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; -----------------------------------------------------------
			MOVEM.L D0-D3,-(A7)
			CLR.B D2
			; READ FIRST PART (SECOND DON'T NEEDED)
			MOVE.B #19,D0
			MOVE.L #KBDSPACE<<24|KBDENTER<<16|KBDA<<8|KBDD,D1
			TRAP   #15
			
			MOVE.W #3,D3
.LOOP1		LSL.B #1,D2
			LSL.L #8,D1
			ROXL.B #1,D2
			DBRA.W D3,.LOOP1

			; CALCULATE KBDEDGE 
			MOVE.B (KBDVAL),D0
			NOT.B D0
			AND.B D2,D0
			MOVE.B D0,(KBDEDGE)
			
			; STORE KBDVAL
			MOVE.B D2,(KBDVAL)
			
			MOVEM.L (A7)+,D0-D3
			
			RTS
			


; ----------------------------------------------------------
FILEINIT
; CLOSES ALL THE OPENED FILE
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; -----------------------------------------------------------
			MOVE.L D0,-(A7)

		    MOVE.B #50,D0
      		TRAP    #15
        
    		MOVE.L (A7)+,D0
        
        	RTS    

   





























*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
