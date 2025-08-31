; program to count the odd and even numbers in a series of 100
; numbers stored at 42000H. Store the even and odd count at the 
; end of series
.model small

.code
start:

    MOV AX, 4000H
    MOV DS, AX
    MOV SI, 2000H
    MOV CX, 0064H
    MOV BX, 0000H

back:
    MOV AL, [SI]
    ROR AL, 1
    JC odd
    INC BL ; BL stores even count
    JMP next
odd: ; BH stores odd count
    INC BH
next:
    INC SI
    LOOP back

    MOV [SI], BX

    MOV 4CH, AH
    INT 21H

end start