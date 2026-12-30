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
            CLR.W (PILL1EATEN)
	 CLR.W (PILL2EATEN)
	 CLR.W (PILL3EATEN)
	 
            RTS	

; ---------------------------------------------------------
MAPUPDT
; UPDATE THE MAP
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	MOVE.L	 D0,-(A7)           ; STORE REGISTERS
	MOVE.L	 (PLPOSY),D0
	SWAP	 D0                 ; GET REAL Y POS
	CMP.W   #0,D0
	BLT	.CHUP               ; POSY < 0 -> MAP UP
	CMP.L	#SCRHEIGH,D0
	BGE	.CHDW               ; POSY >= SCRH -> MAP DW
	BRA 	.END
	
.CHDW
	CLR.W	D0                  ; UPDATE POSY
	SUBQ.B	#1,(CUMAP)          ; UPDATE CURRENT MAP
	BRA	.UPDT
	
.CHUP
	MOVEM.L	D1-D3/D7/A0/A1,-(A7) ; STORE REGISTERS 
	CMP.B  #4,(CUMAP)
	BEQ	.END
	MOVE.W	D0,D3
	ADD.W  #SCRHEIGH,D3         ; UPDATE POSY
	ADDQ.B	#1,(CUMAP)          ; UPDATE CURRENT MAP
	LEA	CORNERS,A0          ; TAKE OFFSETS DIRECTION
	MOVE.W #3,D2
	
.CHUP_LOOP
	MOVE.W (PLPOSX),D0           ; TAKE ACTUAL POSX	
	ADD.W	(A0)+,D0             ; ADD CORNERS OFFSET IN CORRECT REGISTER
	MOVE.W	D3,D1
	ADD.W	(A0)+,D1             ; ADD CORNERS OFFSET IN CORRECT REGISTER
	JSR 	CHECK                ; CHECK THE CORNERS IN THE NEW MAP
	BNE	.CHUP_HIT            ; THE CHARACTER CAN'T GO
	DBRA	D2,.CHUP_LOOP
	
	CLR.L	D0                   ; THE CHARACTER CAN GO
	MOVE.W	D3,D0                ; STORE POS IN THE CORRECT REGISTER
	MOVEM.L	(A7)+,D1-D3/D7/A0/A1 ; RESTORE REGISTERS
	BRA    .UPDT                 ; UPDATE POS
	
.CHUP_HIT
	SUBQ.B 	#1,(CUMAP)
	CLR.L	(PLPOSY)
	CLR.L	(PLVELY)
	MOVEM.L	(A7)+,D1-D3/D7/A0/A1	; RESTORE REGISTERS
	BRA .END
	
.UPDT
	SWAP   D0                  ; RESTORE CORRECT FORMAT
	MOVE.L D0,(PLPOSY)         ; SAVE NEW POSY
	MOVE.L D0,(PLLSTY)         ; LASTPOS = NEWPOS (AVOID DELETE CH ERRORS)
	MOVE.W (PLPOSX),(PLLSTX)
	MOVE.B	#1,(CHMAP)          ; THE MAP WILL CHANGE
	JSR	SCRCLR              ; CLEAR THE SCREEN
	
.END
	MOVE.L	  (A7)+,D0          ; RESTORE REGISTERS
	RTS

; ---------------------------------------------------------
MAPPLOT
; PLOT THE MAP AND EXTRAS (PILLS AND SPRITES)
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
 	MOVEM.L	  D0-D7/A0/A2,-(A7)       ; STORE REGISTERS
 	
 	MOVE.B	  #0,(CHMAP)
 	MOVE.B	  #1,(FPSREDRAW)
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
	
	;DRAWS SPRITE FROM LEVEL 1 (CHARACTER CLOSED IN A CELL)
	CMP.B	#1,(CUMAP)
	BNE	.SKIP_SPRITE 
	
	MOVEM.L	D6/D7,-(A7)
	MOVE.L	#47,D6			
	MOVE.L	#160,D7
	JSR	DRAW_SPRITE_2
	MOVEM.L	(A7)+,D6/D7

.SKIP_SPRITE
	;DRAWS PILL FROM LEVEL 1 IF IT HASN'T BEEN CONSUMED
	CMP.B	#1,(CUMAP)
	BNE	.PILL2
	CMP.W	#1,(PILL1EATEN)
	BEQ	.END

	LEA	PILL,A2 
	MOVE.L	#224,D5			
	MOVE.L	#64,D6
	JSR	DRAWSR
	BRA	.END

	;DRAWS PILL FROM LEVEL 2 IF IT HASN'T BEEN CONSUMED
.PILL2	CMP.B	#2,(CUMAP)
	BNE	.PILL3
	CMP.W	#1,(PILL2EATEN)
	BEQ	.END
	
	LEA	PILL,A2 
	MOVE.L	#32,D5			
	MOVE.L	#0,D6
	JSR	DRAWSR
	BRA	.END
	
	;DRAWS PILL FROM LEVEL 3 IF IT HASN'T BEEN CONSUMED
.PILL3	CMP.B	#3,(CUMAP)
	BNE	.END
	CMP.W	#1,(PILL3EATEN)
	BEQ	.END
	
	LEA	PILL,A2 
	MOVE.L	#32,D5			
	MOVE.L	#96,D6
	JSR	DRAWSR

.END	
	MOVEM.L (A7)+,D0-D7/A0/A2
	RTS
	
	
; ---------------------------------------------------------
MAPCELLS
; REDRAW SOME CELLS OF A ROW
; INPUT    - D5.W - X, D6.W - Y, D4.W - NUM OF CELLS
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	
	MOVEM.L D0/D4-D7/A0/A2,-(A7)	; STORE REGISTERS
	
;	GETS WHICH IS THE CURRENT MAP	
	CMP.B #1,(CUMAP)		
	BNE   .MAP2
	LEA   MAP1DATA,A0
	BRA   .DRAW
.MAP2
	CMP.B #2,(CUMAP)
	BNE   .MAP3
	LEA   MAP2DATA,A0
	BRA   .DRAW
.MAP3
	CMP.B #3,(CUMAP)
	BNE   .MAP4
	LEA   MAP3DATA,A0
	BRA   .DRAW
.MAP4
	LEA   MAP4DATA,A0

; CALCULATE STARTING CELL ANDRESS IN MATRIX	
.DRAW
	CLR.L D0	; CLR D0 - PREPARATE FOR DIVU
	MOVE.W D6,D0	; SET COORDY IN D0
	DIVU.W #32,D0	; ROWINDEX = COORDY/32
;
	MULU.W #40,D0	; ROWOFFSET = ROWINDEX * 20 COLMN * 2B/CELL
	ADDA.L D0,A0	; A0 -> START OF THE ROW
	CLR.L  D0	; CLR D0 AGAIN
	MOVE.W D5,D0	; SET COORDX IN D0
	DIVU.W #32,D0	; COLINDEX = COORDY/32
	ADD.W  D0,D0	; COLOFFSET = COLINDEX * 2
	ADDA.W D0,A0	; A0 -> EXACT POS
	SUBQ.W #1,D4	; DBRA COUNTER (NUM OF CELLS - 1)
	
.LOOP
	LEA CLEAR,A2	; DELETE ALL IN CURRENT POS (D5,D6)
	JSR DRAWSR
	MOVE.W (A0)+,D7	; CHECK CELL
	BEQ .NEXT	; IF CELL = 0 -> SKIP
	JSR DRAWFIRST	; IF NOT -> REDRAW
.NEXT
	ADD.W #GRDCWIDTH,D5	; ADVANCE ONE CELL
	DBRA D4,.LOOP	; CONTINUE UNTIL THERES NO MORE CELLS TO REDRAW
	
	MOVEM.L (A7)+,D0/D4-D7/A0/A2	; RESTORE REGISTERS
	
	RTS
	
		

		
		
	





























*~Font name~Courier New~
*~Font size~12~
*~Tab type~0~
*~Tab size~12~
