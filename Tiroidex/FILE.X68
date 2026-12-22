; =========================================================
; FILE MANAGEMENT
; =========================================================

FILE MACRO
           MOVEM.L	D0-D2/A1,-(A7)

			
			LEA		\1,A1
			MOVE.B	#51,D0
			TRAP	#15

			
			LEA		\2,A1
			MOVE.L	#\3,D2
			MOVE.B	#53,D0
			TRAP	#15

			
			MOVE.B	#56,D0
			TRAP	#15

			MOVEM.L	(A7)+,D0-D2/A1
			ENDM           
         












*~Font name~Courier New~
*~Font size~12~
*~Tab type~1~
*~Tab size~4~
