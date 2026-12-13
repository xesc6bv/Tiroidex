; ==========================================================
; PILL OF TITLE SCREEN MANAGEMENT
; ==========================================================

; ---------------------------------------------------------
PILLINIT
; INITIALIZES THE PILL
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	MOVE.W #PILLXINIT,(PILLPOSX)
	MOVE.W #PILLYINIT,(PILLPOSY)
	MOVE.B #1,(PILLDIRE)
	
	RTS
	

; ---------------------------------------------------------
PILLUPDT
; UPDATE THE PILL BY ADDING 1 PIXEL TO X AND APPLYING THE
; FUNCTION THAT DEFINES ITS PATH (MANUALLY CALCULATED FROM
; SPECIFIC POINTS). THE DECIMAL NUMBER 0.19 IS 
; PRE-MULTIPLIED BY 256 TO CONVERT IT INTO AN INTEGER
; THAT 68K CAN HANDLE
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - D0
; ---------------------------------------------------------		
	TST.B (PILLDIRE)
	BEQ .DW
	
.UP
;	UPDATE PILL POS
	MOVE.B	#1, PILLDIRE
	ADDQ 	#1,(PILLPOSX)
	CMP.W 	#PILLIMITR,PILLPOSX 	; COMPARE POS WITH LIMIT
	BGT 	.DW	; SWITCH TO DW MOVEMENT IF LIMIT IS REACHED
	MOVE.W (PILLPOSX),D0
	
;          CALCULATE POSY AT POSX (y = 0.19(x-257)^2+201)
	SUB.W 	#257,D0
	MULS.W 	D0,D0
	MULU.W 	#49,D0                ; 49 = 0.19 * 256 (APROX)
	ASR.L 	#8,D0                 ; RESTORE REAL VALUES
	ADD.W 	#201,D0
	MOVE.W	D0,(PILLPOSY)
	CLR.W	D0
	
	RTS
	
.DW
;	UPDATE PILL POS
	MOVE.B	#0,(PILLDIRE)
	SUBQ 	#1,(PILLPOSX)
	CMP.W 	#PILLIMITL,PILLPOSX 	; COMPARE POS WITH LIMIT
	BLO 	.UP 	; SWITCH TO UP MOVEMENT IF LIMIT IS REACHED
	MOVE.W (PILLPOSX),D0
	
;          CALCULATE POSY AT POSX (y = -0.19(x-257)^2+326)
	SUB.W 	#257,D0
	MULS.W 	D0,D0
	MULU.W 	#49,D0                ; 49 = 0.19 * 256 (APROX)
	ASR.L 	#8,D0                 ; RESTORE REAL VALUES
	NEG.W 	D0
	ADD.W 	#325,D0
	
	MOVE.W 	D0,(PILLPOSY)
	CLR.W 	D0
		
	RTS
	

; ---------------------------------------------------------
PILLPLOT
; PLOT THE PILL WITH XOR DRAWING MODE TO DELETE CORRECTLY
; THE LATEST PILL BEFORE DRAWING THE NEW ONE
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	MOVEM.W D0-D6,-(A7)
;	ACTIVATE XOR DRAWING
           MOVE.B #92,D0 
           MOVE.B #14,D1
           TRAP   #15
	
	
;	DRAWING PILL
	MOVE.L #MHEADCOL,D1
	MOVE.W #80,D0
	TRAP   #15
	
	MOVE.W #81,D0
	TRAP   #15
	
	MOVE.W PILLPOSX,D1	; POSX 1
	MOVE.W PILLPOSY,D2	; POSY 1
	
;	APPLY RADIUS OFFSET X
	MOVE.W PILLPOSX,D5
	MOVE.W #PILLDIAMT,D6
	ADD.W	D6,D5
	
	MOVE.W D5,D3	; POSX 2
	
;	APPLY RADIUS OFFSET Y
	MOVE.W PILLPOSY,D5
	MOVE.W #PILLDIAMT,D6
	ADD.W	D6,D5
  
	MOVE.W D5,D4	; POSY 2
	
	MOVE.W #88,D0
	TRAP   #15
	
	; DRAWING THE LINE OF THE PILL
	MOVE.L #MHEADCOS,D1
	MOVE.W #80,D0
	TRAP   #15
	
	MOVE.W PILLPOSX,D1
	LSR.W #1,D6
	ADD.W  D6,D2
	MOVE.W D2,D4
	
	MOVE.W #84,D0
	TRAP   #15
	MOVEM.W (A7)+,D0-D6
	
	RTS
	
		
	














*~Font name~Courier New~
*~Font size~12~
*~Tab type~0~
*~Tab size~12~
