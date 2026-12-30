; ==========================================================
; MESSAGES MANAGEMENT
; ==========================================================

; ---------------------------------------------------------
MESSAGESINIT
; MARKS THE MESSAGES AS NOT SHOWN YET
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------
    	CLR.B   (FIRSTTIME)
    	RTS

; ---------------------------------------------------------
MESSAGESPLOT
; SHOWS THE TUTORIAL MESSAGES (ONLY ONCE, IN MAP 1).
; EACH PAIR STAYS ON SCREEN UNTIL ENTER IS PRESSED
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - NONE
; ---------------------------------------------------------
    	TST.B   (FIRSTTIME)        ; ONLY IF ITS FIRSTTIME
    	BNE     .END
    	CMP.B   #1,(CUMAP)         ; AND ITS THE FIRST MAP
    	BNE     .END
    	
    	MOVEM.L D0-D7/A0-A6,-(A7)   ; STORE REGISTERS

    	JSR     SCRUPDT             ; SHOW THE SCENE FIRST
    	CLR.B   (SCRINTCT)
.PAUSE
    	CMP.B   #40,(SCRINTCT)
    	BLO     .PAUSE

    	LEA     MSGTABLE,A0
    	MOVEQ   #7,D6              ; 8 PAIRS OF MESSAGES
.NEXT
;   	BOX: GREY BORDER AND WHITE FILL (ALSO TEXT COLORS)
    	MOVE.L	 #$00000000,D1      ; SET BLACK LETTERS
    	MOVE.L	 #$01090000,D2      ; DEFAULT TYPO
    	MOVE.B  #21,D0
    	TRAP 	 #15
;	DRAW RECTANGLE
    	MOVE.L  #SLPBACKGR,D1
    	MOVE.B  #80,D0
    	TRAP    #15
    	MOVE.L  #$00FFFFFF,D1
    	MOVE.B  #81,D0
    	TRAP    #15
    	MOVE.W  #165,D1
    	MOVE.W  #380,D2
    	MOVE.W  #470,D3
    	MOVE.W  #430,D4 
    	MOVE.B  #87,D0
    	TRAP    #15

;   	FIRST LINE
    	MOVEA.L (A0)+,A1            ; STRING
    	MOVE.W  (A0)+,D1            ; CENTERED X
    	MOVE.W  #388,D2             ; SAME Y
    	MOVE.B  #95,D0              ; TASK 95 TO GET MAX PRECISION
    	TRAP    #15
;   	SECOND LINE
    	MOVEA.L (A0)+,A1            ; STRING
    	MOVE.W  (A0)+,D1            ; CENTRED X
    	MOVE.W  #406,D2             ; SAME Y
    	MOVE.B  #95,D0              ; TASK 95 TO GET MAX PRECISION
    	TRAP    #15
    	JSR     SCRUPDT

;   	WAIT FOR A NEW PRESS OF ENTER
.WAIT
    	JSR     KBDUPDATES
    	BTST.B  #4,(KBDEDGE)
   	BEQ     .WAIT
    	DBRA    D6,.NEXT

    	MOVE.B  #1,(FIRSTTIME)

    	MOVE.L	 #$00FFFFFF,D1        ; WHITE LETTERS AGAIN
    	MOVE.L	 #$01090000,D2
    	MOVE.B  #21,D0
    	TRAP	 #15

;   	REDRAW THE SCENE TO ERASE THE BOX
    	JSR     SCRCLR
    	JSR     MAPPLOT
    	JSR     PLAYERPLOT
    	JSR     SLPBARPLOT
    	MOVE.B  #1,(FPSREDRAW)
    	JSR     FPSPLOT

    	MOVEM.L (A7)+,D0-D7/A0-A6	; RESTORE REGISTERS
.END
    	RTS

; ---------------------------------------------------------
; FOR EACH PAIR: STRING, X - X = 320 - LENGTH * 8/2
; 1 CHAR = 8 PIXELS
; ---------------------------------------------------------
MSGTABLE
    DC.L    S12STR		; STRING 1
    DC.W    216		; x 1
    DC.L    S13STR		; STRING 1
    DC.W    216		; x 1 - CONTINUE
    
    DC.L    S14STR		; STRING 2
    DC.W    220		; x 2
    DC.L    S15STR		; STRING 2 - CONTINUE
    DC.W    192		; x 2 - CONTINUE
    
    DC.L    S16STR		; STRING 3
    DC.W    216		; x 3 
    DC.L    S17STR		; STRING 3 - CONTINUE
    DC.W    216		; x 3 - CONTINUE 
 
    DC.L    S18STR		; STRING 4
    DC.W    212		; x 4
    DC.L    S19STR		; STRING 4 - CONTINUE
    DC.W    220		; x 4 - CONTINUE
    
    DC.L    S20STR		; STRING 5
    DC.W    220		; x 5
    DC.L    S21STR		; STRING 5 - CONTINUE
    DC.W    228		; x 5 - CONTINUE 
    
    DC.L    S22STR		; STRING 6
    DC.W    232		; x 6
    DC.L    S23STR		; STRING 6 - CONTINUE
    DC.W    212		; x 6 - CONTINUE 
    
    DC.L    S24STR		; STRING 7
    DC.W    252		; x 7
    DC.L    S25STR		; STRING 7 - CONTINUE
    DC.W    256		; x 7 - CONTINUE
    
    DC.L    S26STR		; STRING 8
    DC.W    188		; x 8
    DC.L    S27STR		; STRING 8 - CONTINUE
    DC.W    192		; x 8 - CONTINUE
; ---------------------------------------------------------

*~Font name~Courier New~
*~Font size~12~
*~Tab type~0~
*~Tab size~12~
