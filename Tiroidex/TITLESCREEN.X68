; ==========================================================
; TITLE SCREEN MANAGEMENT
; ==========================================================

; ---------------------------------------------------------
TITLESCRINIT
; INITIALIZES THE TITLESCR
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
;	PLOT OF THE TITLE (NO REDRAWING)	
	MOVEM.L D0/D1/D5/D6/A0/A2,-(A7)
	
	MOVE.B	#1,(FPSREDRAW)
	MOVE.L #$00000000,D1
	MOVE.B #81,D0
	TRAP #15

	MOVE.B #11,D0           ; SET FIRST SUBHEADING POS
	MOVE.W #S1COORD,D1
	TRAP   #15

	LEA	S1STR,A1         ; PRINT FIRST SUBHEADING
	MOVE.L #42,D1
	MOVE.B #0,D0
	TRAP   #15
	
	MOVE.B #11,D0           ; SET SECOND SUBHEADING POS
	MOVE.W #S2COORD, D1
	TRAP   #15
	
	LEA	S2STR,A1         ; PRINT SECOND SUBHEADING
	MOVE.L #22,D1
	MOVE.B #0,D0
	TRAP   #15
	
	CLR.W 	D5               ; NO OFFSET NEEDED
	CLR.W 	D6               ; NO OFFSET NEEDED
	LEA	DRAWTITLELST,A0  ; TAKE THE LIST DIRECTION
	MOVE.L (A0)+,A2          ; PUT THE FIRST OBJECT IN A0 AND UPDATE
	JSR DRAWSR
	MOVE.L (A0),A2           ; PUT THE SECOND OBJECT IN A0
	JSR DRAWSR
	
	
	JSR PILLINIT             ; INIT THE PILL
	JSR PILLPLOT             ; DRAW THE PILL HIDDEN BUFFER
	JSR SCRUPDT              ; SWITCH BUFFERS	
		
	MOVEM.L (A7)+,A0/A2/D5/D6/D0/D1
	
	RTS


; ---------------------------------------------------------
TITLESCRUPDT
; UPDATES THE TITLESCRPILL
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------		
	JSR PILLPLOT              ; DELETE LAST PILL HIDDEN BUFFER
	JSR PILLUPDT              ; UPDATE PILL POS
	JSR PILLPLOT              ; DRAW THE NEW PILL HIDDEN BUFFER
	
	
	RTS
	

; ---------------------------------------------------------
TITLESCRPLOT
; UPDATES AND PLOT THE TITLESCRPILL
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	JSR SCRUPDT               ; SWITCH BUFFERS TO SHOW CHANGES

	RTS
	
		
	




















*~Font name~Courier New~
*~Font size~12~
*~Tab type~0~
*~Tab size~12~
