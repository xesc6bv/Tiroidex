; =========================================================
; GAME AND BLOCKS CONSTANTS
; =========================================================

; - FILE RELATED CONSTANTS -------------------------------- 

FILEDIRECTION1  DC.B 'IMG\walk1.bin',0   ; CH FILE DIRECTION
                DS.W 0
                
BUFFER1         DS.B 516                 ; CH FILE SIZE
				DS.W 0
				
FILEDIRECTION2  DC.B 'IMG\walk2.bin',0   ; CH FILE DIRECTION
                DS.W 0
                
BUFFER2         DS.B 512                ; CH FILE SIZE
				DS.W 0
				
FILEDIRECTION3  DC.B 'IMG\walk3.bin',0   ; CH FILE DIRECTION
                DS.W 0
                
BUFFER3         DS.B 488                ; CH FILE SIZE
				DS.W 0	
					
FILEDIRECTION4  DC.B 'IMG\marco.bin',0   ; CH FILE DIRECTION
                DS.W 0
                
BUFFER4         DS.B 476               ; CH FILE SIZE
				DS.W 0					

					
FILEDIRECTION5  DC.B 'IMG\charge.bin',0   ; CH FILE DIRECTION
                DS.W 0
                
BUFFER5        DS.B 472              ; CH FILE SIZE
				DS.W 0

					
FILEDIRECTION6  DC.B 'IMG\air.bin',0   ; CH FILE DIRECTION
                DS.W 0
                
BUFFER6         DS.B 496               ; CH FILE SIZE
				DS.W 0		
				
				
FILEDIRECTION1R  DC.B 'IMG\walk1r.bin',0   ; CH FILE DIRECTION
                DS.W 0
                
BUFFER1R         DS.B 516                 ; CH FILE SIZE
				DS.W 0
				
FILEDIRECTION2R  DC.B 'IMG\walk2r.bin',0   ; CH FILE DIRECTION
                DS.W 0
                
BUFFER2R         DS.B 512                ; CH FILE SIZE
				DS.W 0
				
FILEDIRECTION3R  DC.B 'IMG\walk3r.bin',0   ; CH FILE DIRECTION
                DS.W 0
                
BUFFER3R         DS.B 488                ; CH FILE SIZE
				DS.W 0	
					
					
FILEDIRECTION5R  DC.B 'IMG\charger.bin',0   ; CH FILE DIRECTION
                DS.W 0
                
BUFFER5R        DS.B 472              ; CH FILE SIZE
				DS.W 0

					
FILEDIRECTION6R  DC.B 'IMG\airr.bin',0   ; CH FILE DIRECTION
                DS.W 0
                
BUFFER6R         DS.B 496               ; CH FILE SIZE
				DS.W 0		
						
				
IMG1LENGTH		EQU 516
IMG2LENGTH		EQU 512
IMG3LENGTH		EQU 488
IMG4LENGTH		EQU 476
IMG5LENGTH		EQU 472
IMG6LENGTH		EQU 496

; - GRID RELATED CONSTANTS --------------------------------   

GRDWPOW     EQU    4             ; BASE 2 EXPONENT OF GRID WIDTH
GRDCPOW     EQU    4             ; BASE 2 EXPONENT OF CELL SIZE
GRDWIDTH    EQU    20            ; GRID WIDTH (CELLS)
GRDHEIGH    EQU    15            ; GRID HEIGT (CELLS)   
GRDCWIDTH   EQU    32            ; CELL WIDTH (640/20)
GRDCHEIGHT  EQU    32            ; CELL WIDTH (480/15)  

; - DRAWING IN GAME RELATED CONSTANTS ---------------------

LENGTH1		EQU 2		  ;
LENGTH2		EQU 13		  ;
BLOCK1PEN   EQU $00000000 ; 
BLOCK1FILL  EQU $009EA7B5 ; 
 
BLOCK1C0	EQU $00336699 ;
BLOCK1C1	EQU $00000000 ;
BLOCK1C2	EQU	$000E95FF ;

BLOCK2C0	EQU $006F4B1F ;
BLOCK2C1	EQU $00000000 ;
BLOCK2C2	EQU	$00FF9999 ;

LLITCO0		EQU $0015567D ; WOOD COLOR 1
LLITCO1		EQU $00124868 ;	WOOD COLOR 2
LLITCO2		EQU $00FFFFFF ;	WHITE
LLITCO3		EQU $00B67700 ;	BLUE 1
LLITCO4		EQU $008A3E02 ;	BLUE 2


REJASCO0	EQU	$00424242 ;GREY

BLOCK3C0	EQU	$00FCFAF5
BLOCK3C1	EQU $00D3B8D1	LIGHT PINK

BLOCK4C0	EQU	$00DDDDDD ;WHITTER/GREY

BLOCK5C0	EQU	$00314CC3 ;RED1	
BLOCK5C1	EQU	$002F3FB4 ;RED2		

BLOCK7C0	EQU	$0029EDFF ;YELLOW
BLOCK7C1	EQU	$0017B1FB ;RED3


BLOCK8C0	EQU	$005793F2 ;ORANGE
BLOCK8C1	EQU	$005B8AC5 ;RED
	
; - DRAWING TITLE SCREEN RELATED CONSTANTS ----------------

MHEADCOL 	EQU $00FFFFFF      ; MAIN HEADING COLOR
MHEADCOS 	EQU $00808080      ; MAIN HEADING COLOR SHADOW

S1COORD		EQU $0101          ; SUBHEADING1 COORD
S2COORD		EQU (((SCRWIDTH/16)-(22/2))<<8)|((SCRHEIGH/32)+(150/16))         ; SUBHEADING2 COORD

PILLDIAMT	EQU 15			   ; RADIUS OF THE PILL
PILLIMITR	EQU 275			   ; COORD X MAX 
PILLIMITL	EQU 239			   ; COORD X MIN
PILLXINIT	EQU 239			   ; INIT X OF THE PILL
PILLYINIT	EQU	259		   	   ; INIT Y OF THE PILL
PILXINITS	EQU 242			   ; INIT X OF THE PILL SHADOW
PILYINITS	EQU	262			   ; INIT Y OF THE PILL SHADOW

; - PLAYER RELATED CONSTANTS ------------------------------

PLAYERSZ	 EQU 32			  ; PLAYER SIZE (16	 x	16)
PLWSPEED	 EQU 4            ; PROVISIONAL WALKING SPEED
PLPOSXI		 EQU 400		  ; PLAYER POS X INIT
PLPOSYI		 EQU 416		  ; PLAYER POS Y INIT
MAXFALL		 EQU 10<<16		  ; MAX FALL SPEED
FINDBLOCK    EQU 32<<16       ; USED TO SEE Y VARIABLE
GRAVITY		 EQU 5<<16		  ; GRAVITY
MAXJUMP      EQU 24
JUMPSPDX     EQU 8
MAXJUMPSPEED EQU (-36)<<16	  ;	TESTING JUMPSPEED
MINJUMPSPEED EQU (-12)<<16    ;	TESTING JUMPSPEED

; - ANIMATION RELATED CONSTANTS ------------------------------

ANIM_DELAY  EQU     6         ; ANIMATIONS CHANGES EVERY 3 FRAMES
NUM_FRAMES  EQU     3         ; 3 SPRITES























*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
