; ==========================================================
; MAP MANAGEMENT
; ==========================================================

; ---------------------------------------------------------
MAPINIT
; INITIALIZES THE MAP
; INPUT    -
; OUTPUT   -
; MODIFIES -
; ---------------------------------------------------------	
	 MOVE.B  #1,(CHMAP)
	 MOVEM.L D0/A0,-(A7)             ; STORE REGISTERS
            MOVE.W  #GRDWIDTH*GRDHEIGH-1,D0 ; GRID ITERATOR
            LEA     GRDDATA,A0              ; GRID POINTER
.LOOP       CLR.B   (A0)+                   ; CLEAR CELL AND GO TO THE NEXT ONE
            DBRA.W  D0,.LOOP                ; LOOP FOR ALL CELLS
            MOVEM.L (A7)+,D0/A0             ; RESTORE REGISTERS
            
            RTS

	

; ---------------------------------------------------------
MAPUPDT
; UPDATE THE MAP
; INPUT    -
; OUTPUT   -
; MODIFIES -
; ---------------------------------------------------------	

	
; -----------------------------------------------------------------------------
MAPGTSCA
; GETS THE INITIAL ADDRESS OF THE CURRENT SCREEN
; INPUT    - NONE
; OUTPUT   - NONE. UPDATES (MAPSCPTR)
; MODIFIES - NONE
; -----------------------------------------------------------------------------



	RTS

; ---------------------------------------------------------
MAPPLOT
; PLOT THE MAP
; INPUT    -
; OUTPUT   -
; MODIFIES -
; ---------------------------------------------------------	

 	 MOVEM.L D0-D6/A0,-(A7)          ;STORE REGISTERS
	 MOVE.W  #GRDWIDTH*GRDHEIGH-1,D0 ;GRID ITERATOR
	 MOVE.W	  #GRDWIDTH,D1	   ;MAX WIDTH
	 MOVE.W	  #GRDHEIGH,D2	   ;MAX HEIGHT
	 MOVE.W	  #0,D3	   ;INITIAL WIDTH
	 MOVE.W	  #0,D4	   ;INITIAL HEIGHT
	 MOVE.W	  #0,D5	   ;X OFFSET
	 MOVE.W	  #0,D6	   ;Y OFFSET
	 
	 
            LEA     MAP3DATA,A0              ; GRID POINTER
.LOOP       MOVE.W  (A0)+,D7                ; GET VALOR OF GRID
   	 BEQ     .CONT                   ; IF 0 DONT DRAW
            
            JSR	 DRAWFIRST
              
.CONT       
	ADDQ.W	#1,D3
	ADD.W	#GRDCWIDTH,D5
	
	CMP.W	D1,D3
	BEQ	.HEIGHTSUM
	DBRA  D0,.LOOP                  ; LOOP FOR ALL CELLS

.HEIGHTSUM
	MOVE.W  #0,D3                   ; RESTART WIDTH
   	MOVE.W  #0,D5                   ; RESTART X OFFSET
	ADDQ.W	#1,D4
	ADD.W	#GRDCHEIGHT,D6
	CMP.W	D2,D4
	BNE	.LOOP
	
	MOVEM.L (A7)+,D0-D6/A0 
	RTS

		
		
	














*~Font name~Courier New~
*~Font size~12~
*~Tab type~0~
*~Tab size~12~
