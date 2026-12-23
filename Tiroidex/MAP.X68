; ==========================================================
; MAP MANAGEMENT
; ==========================================================

; ---------------------------------------------------------
MAPINIT
; INITIALIZES THE MAP
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	 MOVEM.L D0/A0,-(A7)             ; STORE REGISTERS
	 MOVE.B  #1,(CHMAP)
	 MOVE.B  #1,(CUMAP)
            MOVE.W  #GRDWIDTH*GRDHEIGH-1,D0 ; GRID ITERATOR
            LEA     GRDDATA,A0              ; GRID POINTER
            
.LOOP       CLR.B   (A0)+                   ; CLEAR CELL AND GO TO THE NEXT ONE
            DBRA.W  D0,.LOOP                ; LOOP FOR ALL CELLS
            MOVEM.L (A7)+,D0/A0             ; RESTORE REGISTERS
            
            RTS	

; ---------------------------------------------------------
MAPUPDT
; UPDATE THE MAP
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	MOVE.L	  D0,-(A7)          ; STORE REGISTERS
	MOVE.L	(PLPOSY),D0
	SWAP	D0                  ; GET REAL Y POS
	CMP.W  #0,D0
	BLE	.CHUP               ; POSY <= 0 -> MAP UP
	CMP.L	#SCRHEIGH,D0
	BGE	.CHDW               ; POSY >= SCRH -> MAP DW
	BRA 	.END
	
.CHDW
	SUB.W	#SCRHEIGH,D0        ; UPDATE POSY
	SUB.B	#1,(CUMAP)          ; UPDATE CURRENT MAP
	BRA	.UPDT
	
.CHUP
	ADD.W  #SCRHEIGH,D0         ; UPDATE POSY
	ADD.B	#1,(CUMAP)          ; UPDATE CURRENT MAP
	BRA    .UPDT
	
.UPDT
	SWAP   D0                  ; RESTORE CORRECT FORMAT
	MOVE.L D0,(PLPOSY)         ; SAVE NEW POSY
	MOVE.L D0,(PLLSTY)         ; LASTPOS = NEWPOS (AVOID DELETE CH ERRORS)
	MOVE.W (PLPOSX),(PLLSTX)
	MOVE.B	#1,(CHMAP)          ; THE MAP WILL CHANGE
	JSR	SCRCLR              ; CLEAR THE SCREEN
	
.END
	MOVE.L	  (A7)+,D0          ; STORE REGISTERS
	RTS

; ---------------------------------------------------------
MAPPLOT
; PLOT THE MAP
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
 	MOVEM.L	  D0-D6/A0,-(A7)          ; STORE REGISTERS
 	MOVE.B	  #0,(CHMAP)
	MOVE.W	  #GRDWIDTH*GRDHEIGH-1,D0 ; GRID ITERATOR
	MOVE.W	  #GRDWIDTH,D1	    ; MAX WIDTH
	MOVE.W	  #GRDHEIGH,D2	    ; MAX HEIGHT
	MOVE.W	  #0,D3	    ; INITIAL WIDTH
	MOVE.W	  #0,D4	    ; INITIAL HEIGHT
	MOVE.W	  #0,D5	    ; X OFFSET
	MOVE.W	  #0,D6	    ; Y OFFSET
	 
	MOVE.B   (CUMAP),D7	   ; OBTAIN CURRENT MAP
	CMP.B    #1,D7
	BNE	 .MAP2
	
; EVALUATE WICH MAP WILL BE DRAWN
.MAP1
           LEA	  MAP1DATA,A0            ; GRID POINTER
           BRA	  .LOOP
.MAP2
           	CMP.B    #2,D7
	BNE	 .MAP3 
	LEA	  MAP2DATA,A0	   ; GRID POINTER
	BRA	 .LOOP
.MAP3
           LEA	  MAP3DATA,A0	   ; GRID POINTER 3
           CMP.B    #3,D7
	BNE	 .MAP4 
	LEA	  MAP3DATA,A0	   ; GRID POINTER
	BRA	 .LOOP
.MAP4
           LEA	  MAP4DATA,A0	   ; GRID POINTER
            
.LOOP      MOVE.W  (A0)+,D7                 ; GET VALOR OF GRID
   	BEQ     .CONT                    ; IF 0 DONT DRAW
            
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
