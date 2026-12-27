; ==========================================================
; SPRITES MANAGEMENT
; ==========================================================
; ----------------------------------------------------------
DRAW_SPRITE MACRO

; DRAWS A .BIN SPRITE CODIFIED WITH RLELIB (ANTONI BURGERA'S VERSION)
; EACH SPRITE IS DRAWN 2 TIMES LARGER (16 x 16 --> 32 x 32)
;
; INPUT    - D6 GETS X WHERE SPRITE WILL BE DRAWN
;          - D7 GETS Y WHERE SPRITE WILL BE DRAWN
; OUTPUT   - NONE
; MODIFIES - NONE
; ----------------------------------------------------------
			MOVEM.L	D6/D7/A0,-(A7)
			LEA \1,A0
			MOVE.W	(A0)+,D6	; IMAGE WIDTH
			MOVE.W	(A0)+,D7	; IMAGE HEIGHT
			
			MOVE.L	#0,D4		; D4 USED TO CONTROL CURRENT WIDTH
			MOVE.L	#0,D3		; D3 USED TO CONTROL CURRENT HEIGHT
			
HEIGHT2\@	
			CMP.W D7,D3
			BHS FINAL2\@						
			MOVE.L	#0,D4		; D4 USED TO CONTROL CURRENT WIDTH

NEXT2\@			
			MOVE.L	(A0)+,D0	; COLORS AND NUMBER OF REPETITIONS
			MOVE.L	D0,D1		; D1 GETS COLOR
			LSR.L	#8,D1		; BITS MOVED TO GET CORRECT FORMAT			
			MOVE.L	D0,D5		; D5 GETS REPETITIONS
			AND.L #$FF,D5		; MASK TO GET CORRECT FORMAT

;			SKIP THE COLOR IF IT IS BACKGROUND:
;			THE PROGRAM THAT CREATES THE .BIN
;			LEAVES SOME COLOR BYTES AS #01
;			INSTEAD OF #00, SO THE AND CLEARS
;			THE LAST BIT OF EACH BYTE
			MOVE.L	D1,D2      
			AND.L	#$00FEFEFE, D2 
			
			BEQ	NOPAINT\@         ;DOESN'T PAINT IF COLOR IS BACKGROUND
			CLR D0              
			MOVE.B #80,D0       ;GETS COLOR AND FILL
			TRAP #15
			MOVE.B #81,D0       ;GETS COLOR AND FILL
			TRAP #15
			
			; NEEDED D1.W = LX, D2.W = UY, D3.W = RX, D4.W = LY
		
			MOVEM.L D3-D6,-(A7)         ;MOVES D3/D4/D5 TO STACK
			LSL #1,D4                   ;LSL TO DRAW IMAGE 2 TIMES BIGGER
			LSL #1,D3                   ;LSL TO DRAW IMAGE 2 TIMES BIGGER
			MOVE.L  D4,D1               
			MOVE.L  D3,D2               
			
			
			MOVE.L D4,D3 
			ADDQ.L	#1,D5
			LSL.L	#1,D5           
			ADD.L   D5,D3              ;DRAWS RECTANGLE WITH ALL PIXELS
                                       ; WITH THE NEEDED COLOR
			SUBQ.L	#1,D3
			      
			MOVE.L  D2,D4           
       		ADDQ.L	#1,D4
       		
       		MOVE.L	20(A7),D5
       		MOVE.L	16(A7),D6
	
			ADD.L	D5,D1
			ADD.L	D5,D3
			ADD.L	D6,D2
			ADD.L	D6,D4
	
			MOVE.B	#87,D0
			TRAP #15
			MOVEM.L (A7)+,D3-D6    ;GET REGISTERS BACK FROM STACK
			
NOPAINT\@			
			ADD.L	D5,D4             ;ADD ALL PIXELS DRAWN
			ADDQ.L	#1,D4             
			CMP.W D4,D6               ;CMP TO SEE IF ALL THE COL WERE DRAWN
			BEQ HEIGHT_CHECK2\@         ;BEQ IF ALL THE ROWS WERE DRAWN
			BNE NEXT2\@                 ;GO NEXT IF NOT
			
HEIGHT_CHECK2\@
			ADDQ.W #1,D3              ;IF ALL THE ROWS ARE DRAWN GO TO NEXT ROW
			BRA	HEIGHT2\@
			
FINAL2\@  	
		MOVEM.L (A7)+,D6/D7/A0
		ENDM


; ----------------------------------------------------------
DRAW_SPRITE_2

; SAME AS ABOVE MACRO BUT DRAWS SPRITES 3 TIMES LARGER INSTEAD
; OF ONLY TWO TIMES LARGE
;
; INPUT    - D6 GETS X WHERE SPRITE WILL BE DRAWN
;          - D7 GETS Y WHERE SPRITE WILL BE DRAWN
; OUTPUT   - NONE
; MODIFIES - NONE
; ----------------------------------------------------------




			MOVEM.L	D6/D7/A0,-(A7)
			LEA BUFFER4,A0
			MOVE.W	(A0)+,D6	; IMAGE WIDTH
			MOVE.W	(A0)+,D7	; IMAGE HEIGHT
			
			MOVE.L	#0,D4		; D4 USED TO CONTROL CURRENT WIDTH
			MOVE.L	#0,D3		; D3 USED TO CONTROL CURRENT HEIGHT
			
.HEIGHT2	
			CMP.W D7,D3
			BHS .FINAL2						
			MOVE.L	#0,D4		; D4 USED TO CONTROL CURRENT WIDTH

.NEXT2		
			MOVE.L	(A0)+,D0	; COLORS AND NUMBER OF REPETITIONS
			MOVE.L	D0,D1		; D1 GETS COLOR
			LSR.L	#8,D1		; BITS MOVED TO GET CORRECT FORMAT			
			MOVE.L	D0,D5		; D5 GETS REPETITIONS
			AND.L #$FF,D5		; MASK TO GET CORRECT FORMAT

;			SKIP THE COLOR IF IT IS BACKGROUND:
;			THE PROGRAM THAT CREATES THE .BIN
;			LEAVES SOME COLOR BYTES AS #01
;			INSTEAD OF #00, SO THE AND CLEARS
;			THE LAST BIT OF EACH BYTE
			MOVE.L	D1,D2      
			AND.L	#$00FEFEFE, D2 
			
			;DOESN'T PAINT IF COLOR IS BACKGROUND
			BEQ	.NOPAINT         
							
			CLR D0              
			MOVE.B #80,D0       ;GETS COLOR AND FILL
			TRAP #15
			MOVE.B #81,D0       ;GETS COLOR AND FILL
			TRAP #15
			
			; NEEDED D1.W = LX, D2.W = UY, D3.W = RX, D4.W = LY
		
			MOVEM.L D3-D6,-(A7)         ;MOVES D3/D4/D5 TO STACK
			MULU #3,D4                   ;MULU TO DRAW IMAGE 3 TIMES BIGGER
			MULU #3,D3                   ;LSL TO DRAW IMAGE  3 TIMES BIGGER

			MOVE.L  D4,D1               
			MOVE.L  D3,D2               
			
			
			MOVE.L D4,D3 
			ADDQ.L	#1,D5
			MULU	#3,D5           
			ADD.L   D5,D3              ;DRAWS RECTANGLE WITH ALL PIXELS
                                       ; WITH THE NEEDED COLOR
			SUBQ.L	#1,D3
			      
			MOVE.L  D2,D4           
       		ADDQ.L	#3,D4
       		
       		MOVE.L	20(A7),D5
       		MOVE.L	16(A7),D6
	
			ADD.L	D5,D1
			ADD.L	D5,D3
			ADD.L	D6,D2
			ADD.L	D6,D4
	
			MOVE.B	#87,D0
			TRAP #15
			MOVEM.L (A7)+,D3-D6    ;GET REGISTERS BACK FROM STACK
			
.NOPAINT			
			ADD.L	D5,D4             ;ADD ALL PIXELS DRAWN
			ADDQ.L	#1,D4             
			CMP.W D4,D6               ;CMP TO SEE IF ALL THE COL WERE DRAWN
			;BEQ IF ALL THE ROWS WERE DRAWN
			BEQ .HEIGHT_CHECK2  
			 ;GO NEXT IF NOT       
			BNE .NEXT2               
			
.HEIGHT_CHECK2
			ADDQ.W #1,D3              ;IF ALL THE ROWS ARE DRAWN GO TO NEXT ROW
			BRA	.HEIGHT2
			
.FINAL2	
		MOVEM.L (A7)+,D6/D7/A0
		RTS















*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
