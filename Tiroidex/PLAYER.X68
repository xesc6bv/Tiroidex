; ==========================================================
; PLAYER MANAGEMENT
; ==========================================================

; ---------------------------------------------------------
PLAYERINIT
; INITIALIZES THE PLAYER
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	MOVE.W	#PLPOSXI,(PLPOSX)
	MOVE.L #PLPOSYI<<16,(PLPOSY)
	CLR.L (PLVELY)
	CLR.W (CHARGING)
	CLR.W (PLVELX)
	CLR.W (ON_GROUND)
	CLR.W (PLYCHARGEY)
	CLR.W (ANIMTIMER)
	CLR.W (ANIMFRAME)
	CLR.W (LASTMOVE)
	RTS
	
	
; ------------------------------------------------------------
PLAYERGRAVITY

; APPLIES GRAVITY TO AGENT.
; INPUT    - A2 POINTER TO AGENT DATA BLOCK
; OUTPUT   - THE AGENT DATA IS PROPERLY UPDATED
; MODIFIES - NONE
; -----------------------------------------------------------------------------	
	MOVEM.L  D0/D1,-(A7)
	JSR PLAYERACC        ;ACCELERATE
	MOVE.W PLPOSX,D0
	MOVE.L PLPOSY,D1
	SWAP D1
	
	JSR CHECK
	MOVEM.L  (A7)+,D0/D1
	RTS
; -----------------------------------------------------------------------------	
PLAYERACC
; APPLIES VERTICAL ACCELERATION TO AN AGENT AND CHECKS OBSTACLES UP AND DOWN.
; INPUT    - A2 POINTER TO AGENT DATA BLOCK
; OUTPUT   - D7.B = 0        -> NO COLLISION
;            D7.B = KBDMSKUP -> TOP COLLISION
;            D7.B = KBDMSKDN -> BOTTOM COLLISION
; MODIFIES - D4,D7
; -----------------------------------------------------------------------------	
	 ADD.L   #GRAVITY,(PLVELY)       
            CMP.L   #MAXFALL,(PLVELY)       
            BLT     .NOMAX
            MOVE.L  #MAXFALL,(PLVELY)       

.NOMAX
            RTS


; ---------------------------------------------------------
PLAYERUPDT
; UPDATE THE PLAYER POSITION WHEN ITS POSSIBLE
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	MOVE.W (PLPOSX),(PLLSTX)
	MOVE.L (PLPOSY),(PLLSTY)
	MOVEM.L D0-D2/D5/D7/A0,-(A7)
	MOVE.W (PLPOSX),(PLNEWX)
	CMP #0,(ON_GROUND)
	BEQ  .ON_GROUND
	
	MOVE.W (PLVELX),D5
	ADD.W   D5,(PLNEWX)
	CLR     D5
	
.ON_GROUND	
	MOVE.L (PLPOSY),(PLNEWY)
	JSR     PLAYERGRAVITY           
           MOVE.L  (PLPOSY),D0              
           ADD.L   (PLVELY),D0              
           MOVE.L  D0,(PLNEWY) 

; ESTO ES LO QUE TE HE DICHO Q GEMINI ME HA DICHO Q FUERA, YA ME DIRAS Q CONSIDERAS
            
            ;CMP.L   #416<<16,(PLNEWY)
            ;BLT     .NOFLOOR
            ;CLR.L   (PLVELY)
            ;CLR.W (ON_GROUND)
            
; PENE PENE PENE PENE  PENE PENE  PENE PENE  PENE PENE  PENE PENE  PENE PENE  PENE
  
.NOFLOOR	JSR 	KBDUPDATES          ; READ INPUT DEVICES
	BTST.B #0,(KBDVAL)
	BEQ 	.GO_LEFT
.GO_RIGHT
;	IF MOVING TO RIGHT
           CMP.W #1,(CHARGING)
           BEQ  .GO_UP
           CMP.W #1,(ON_GROUND)
           BEQ  .GO_UP
	ADDQ 	#PLWSPEED,(PLNEWX)
	BRA 	.GO_UP
.GO_LEFT
;	IF MOVING TO LEFT
	BTST.B 	#2,(KBDVAL)
	BEQ 	.GO_UP
	CMP.W #1,(CHARGING)
           BEQ  .GO_UP
           CMP.W #1,(ON_GROUND)
           BEQ  .GO_UP
	SUBQ 	#PLWSPEED,(PLNEWX)
.GO_UP
;	IF MOVING UP
	BTST.B 	#6,(KBDVAL)
	BEQ .NOT_PRESSED
	 
            
	CMP.W	#0,(ON_GROUND)
	BNE	.EVALUATE_X
	MOVE.W  #1,(CHARGING)
	CMP.L #11,(PLYCHARGEY)
           BGE .NOINIT
           MOVE.L  #11,(PLYCHARGEY)
.NOINIT	
	ADD.L	#1,(PLYCHARGEY)
	MOVE.B 	#23,D0	;SLEEP 20MS
	MOVE.L 	#2,D1 						
	TRAP   	#15
	BRA	.EVALUATE_X
	
.NOT_PRESSED
	
	CMP.W	#1,(CHARGING)
	BEQ.S	.JUMP
	BRA	.EVALUATE_X
	
.JUMP      CLR.W (PLVELX)
           CMP.L    #MAXJUMP,(PLYCHARGEY) 
           BHI      .MAXJUMP 
           MOVE.L   (PLYCHARGEY),D5     
          
           NEG.L   D5
           ASL.L   #8,D5
           ASL.L   #8,D5
         
           
           MOVE.L   D5,(PLVELY)
           MOVE.W  #0,(CHARGING)
           MOVE.W #1,(ON_GROUND)
           CLR.L (PLYCHARGEY)
           BRA .EVALUATE_LR


.MAXJUMP   
	CLR.W (PLVELX)
           MOVE.W  #0,(CHARGING)
          	MOVE.L  #MAXJUMPSPEED,(PLVELY)
          	MOVE.W #1,(ON_GROUND)
          	CLR.L (PLYCHARGEY)
          	
          	
.EVALUATE_LR
	BTST.B #0,(KBDVAL)
          	BEQ 	.LEFT
          	MOVE.W #JUMPSPDX,(PLVELX)
          	
.LEFT     
	BTST.B 	#2,(KBDVAL)
           BEQ .EVALUATE_X
          	MOVE.W #-JUMPSPDX,(PLVELX)
          	
          	
	
;	EVALUATE IF ITS POSIBLE MOVING
.EVALUATE_X	
            
	LEA 	CORNERS,A0 	; TAKE THE X, Y CORNERS OFFSETS
	MOVE.W #3,D2
	
.LOOP
;	CALCULATE PROVISIONAL NEW POSX,Y FOR EACH CORNER
	MOVE.W 	(PLNEWX),D0
	ADD.W	(A0)+,D0
	MOVE.L (PLPOSY),D1
	SWAP	D1
	ADD.W	(A0)+,D1
	BSR 	CHECK
	BNE 	.STOP_X
	DBRA	D2,.LOOP
	
;	IF MOVMENT IS POSSIBLE, UPDATE
	MOVE.W (PLNEWX),(PLPOSX)
	BRA  .EVALUATE_Y
	
.STOP_X
           NEG.W   (PLVELX)	
	
.EVALUATE_Y    
           
	LEA 	CORNERS,A0 	; TAKE THE X, Y CORNERS OFFSETS
	MOVE.W #3,D2
	
.LOOP2
;	CALCULATE PROVISIONAL NEW POSX,Y FOR EACH CORNER
	MOVE.W 	(PLPOSX),D0
	
	ADD.W	(A0)+,D0
	MOVE.L (PLNEWY),D1
	SWAP	D1
	ADD.W	(A0)+,D1
	BSR 	CHECK
	BNE 	.HIT_Y
	DBRA	D2, .LOOP2

           MOVE.L (PLNEWY),(PLPOSY)
           BRA.S .END
           
.HIT_Y
	TST.L	(PLVELY)
	BMI.S	.END			; Si sub�a (velocidad negativa), solo frena techo
	CLR.L	(PLVELY)
	CLR.W	(ON_GROUND)
	CLR.W (PLVELX)

.END	MOVEM.L (A7)+,D0-D2/D5/D7/A0
	RTS
	
; ---------------------------------------------------------
CHECK
; CHECK IF THE PLAYER CAN GO TO THE NEW POSITION
; INPUT    - D0 = POSX, D1 = POSY
; OUTPUT   - Z = 1 -> FREE | Z = 0 -> SOLID
; MODIFIES - D0, D1, D7, A1
; ---------------------------------------------------------	
	TST.W	D1                  
	BMI	.FREE                ; POSY < -1 IMPOSSIBLE
	CMP.W	#SCRHEIGH,D1
	BGE	.FREE                ; POSY > SCREHEIGH IMPOSSIBLE
	AND.L 	#$0000FFFF,D0        ; CLEAN THE HIGH WORD
	DIVU.W 	#32,D0               ; POSX / BOX SIZE (32x32) (COLUMN)
	AND.L 	#$0000FFFF,D1        ; CLEAN THE HIGH WORD
	DIVU.W 	#32,D1               ; POSY / BOX SIZE (32x32) (ROW)
	MULU.W	#40,D1               ; ROW * 20 CELLS * 2 BYTES
	ADD.W	D0,D0                ; COLUMN * 2 BYTES
	ADD.W	D0,D1                ; ADD THE ROW ELEMENTS UNTIL REACH THE POS
	
	MOVE.B   (CUMAP),D7          ; OBTAIN THE CURRENT MAP
	CMP.B    #1,D7
	BNE	 .MAP2
	
; EVALUATE WICH COLLISIONS WILL BE CONSDIERED
.MAP1
           LEA	  MAP1DATA,A1            ; GRID POINTER
           BRA	  .UPDT
.MAP2
           	CMP.B    #2,D7
	BNE	 .MAP3 
	LEA	  MAP2DATA,A1	   ; GRID POINTER
	BRA	 .UPDT
.MAP3
           LEA	  MAP3DATA,A1	   ; GRID POINTER 3
           CMP.B    #3,D7
	BNE	 .MAP4 
	LEA	  MAP3DATA,A1	   ; GRID POINTER
	BRA	 .UPDT
.MAP4
           LEA	  MAP3DATA,A1	   ; GRID POINTER

.UPDT
	TST.W 	(A1,D1.W)          	   ; IF >= 1, NOT POSSIBLE
	RTS	

.FREE
	MOVEQ	#0,D1
	RTS

; ---------------------------------------------------------
PLAYERPLOT
; PLOT THE PLAYER
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------	
	MOVEM.L	D0-D7/A0,-(A7)	

	MOVE.L #$00000000,D1
	MOVE.B #80,D0
	TRAP #15
	MOVE.B #81,D0
	TRAP #15
	MOVE.W (PLLSTX),D1
	MOVE.L	(PLLSTY),D2
	SWAP D2
	MOVE.W D1,D3
	ADD.W #31,D3
	MOVE.W D2,D4
	ADD.W #31,D4
	MOVE.B #87,D0
	TRAP #15
		
	
	TST.W	(ON_GROUND)
	BNE	GROUND
	TST.W	(CHARGING)
	BNE CHARGE
	
	BTST.B	#0,(KBDVAL)
	BNE	.SET_RIGHT
	BTST.B	#2,(KBDVAL)
	BNE	.SET_LEFT
	BRA	.NO_WALK_ANIM
	
.SET_RIGHT	
	MOVE.W	#1,(LASTMOVE)
	BRA	.ADV_TIMER


.SET_LEFT
	MOVE.W	#0,(LASTMOVE)
	BRA	.ADV_TIMER


.SELECT_FRAME
	MOVE.L (PLPOSY),D6
	SWAP D6
	MOVE.W (PLPOSX),D7


	CMP.W	#0,(ANIMFRAME)
	BEQ		DRAW_F0
	CMP.W	#1,(ANIMFRAME)
	BEQ		DRAW_F1
	BRA		DRAW_F2
	
.NO_WALK_ANIM
	CLR.W	(ANIMTIMER)
	CLR.W	(ANIMFRAME)
	BRA	.SELECT_FRAME	

.ADV_TIMER
	ADDQ.W	#1,(ANIMTIMER)
	CMP.W	#ANIM_DELAY,(ANIMTIMER)
	BLT	.SELECT_FRAME
	CLR.W	(ANIMTIMER)

	ADDQ.W	#1,(ANIMFRAME)
	CMP.W	#NUM_FRAMES,(ANIMFRAME)
	BLT	.SELECT_FRAME
	CLR.W	(ANIMFRAME)
	BRA .SELECT_FRAME

GROUND
	MOVE.L	(PLPOSY),D6
	SWAP	D6
	MOVE.W	(PLPOSX),D7
	CMP.W #0,(LASTMOVE)
	BNE GROUND_R
	DRAW_SPRITE BUFFER6
	CLR.W	(ANIMTIMER)
	CLR.W	(ANIMFRAME)
	BRA	DONE_PLOT

GROUND_R
	DRAW_SPRITE BUFFER6R
	CLR.W	(ANIMTIMER)
	CLR.W	(ANIMFRAME)
	BRA	DONE_PLOT


CHARGE
	MOVE.L	(PLPOSY),D6
	SWAP	D6
	MOVE.W	(PLPOSX),D7
	CMP.W #0,(LASTMOVE)
	BNE CHARGE_R

	DRAW_SPRITE BUFFER5
	CLR.W	(ANIMTIMER)
	CLR.W	(ANIMFRAME)
	BRA	DONE_PLOT

CHARGE_R
	DRAW_SPRITE BUFFER5R
	CLR.W	(ANIMTIMER)
	CLR.W	(ANIMFRAME)
	BRA	DONE_PLOT


DRAW_F0
	CMP.W #0,(LASTMOVE)
	BNE DRAW_F0R
	DRAW_SPRITE BUFFER1
	BRA	DONE_PLOT




DRAW_F1
	CMP.W #0,(LASTMOVE)
	BNE DRAW_F1R
	DRAW_SPRITE BUFFER2
	BRA	DONE_PLOT

DRAW_F2
	CMP.W #0,(LASTMOVE)
	BNE DRAW_F2R
	DRAW_SPRITE BUFFER3
	BRA DONE_PLOT
	
	
DRAW_F0R
	DRAW_SPRITE BUFFER1R
	BRA	DONE_PLOT




DRAW_F1R
	
	DRAW_SPRITE BUFFER2R
	BRA	DONE_PLOT

DRAW_F2R
	DRAW_SPRITE BUFFER3R	
	

DONE_PLOT
	MOVEM.L	(A7)+,D0-D7/A0
	RTS	
		
; ---------------------------------------------------------		
; X, Y OFFSETS FOR EACH CORNER
CORNERS
	DC.W	0,0	; TOP LEFT
	DC.W	31,0	; TOP RIGHT
	DC.W 	0,31	; BOTTOM LEFT
	DC.W	31,31	; BOTTOM RIGHT
; ---------------------------------------------------------	
	


















*~Font name~Courier New~
*~Font size~12~
*~Tab type~0~
*~Tab size~12~
