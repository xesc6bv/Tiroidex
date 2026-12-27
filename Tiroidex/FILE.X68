; =========================================================
; FILE MANAGEMENT
; =========================================================
; -----------------------------------------------------------------------------
FILE MACRO
; OPENS A FILE AND GETS ITS CONTENT IN A BUFFER
; INPUT    - NONE
; OUTPUT   - NONE
; MODIFIES - D4,D7
; -----------------------------------------------------------------------------

           MOVEM.L	D0-D2/A1,-(A7)

			;LOAD FILE ADDRESS AND OPEN IT
			LEA		\1,A1
			MOVE.B	#51,D0
			TRAP	#15

			;MOVE FILE CONTENT TO DESIRED BUFFER WITH DESIRED LENGTH
			LEA		\2,A1
			MOVE.L	#\3,D2
			MOVE.B	#53,D0
			TRAP	#15

			;CLOSE FILE
			MOVE.B	#56,D0
			TRAP	#15

			MOVEM.L	(A7)+,D0-D2/A1
			ENDM           
         













*~Font name~Courier New~
*~Font size~12~
*~Tab type~1~
*~Tab size~4~
