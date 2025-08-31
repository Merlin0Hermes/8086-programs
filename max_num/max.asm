; find highest number in a series of 100 numbers 
; starting from 42000H. Store the result at end of series.

.model small

.code
start:
    MOV AX, 4000H
    MOV DS, AX
    MOV SI, 2000H
    MOV CX, 0064H
    MOV AL, 00H

back:
    CMP AL, [SI]
    JNC skip
    MOV AL, [SI]
    
skip:
    INC SI
    LOOP back
    MOV [SI], AL

    MOV AH, 4CH
    INT 21H

end start

    