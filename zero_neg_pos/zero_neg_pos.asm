; Count zeros, positives, and negatives in a series of 100 numbers.
; starting at location 42000H
; Store the result after the series in pos, neg, zero order

.model small

.code
start:
    MOV AX, 4000H
    MOV DS, AX
    MOV SI, 2000H
    MOV CX, 0064H
    MOV BX, 0000H
    MOV DL, 00H

back:
    MOV AL, [SI]
    CMP AL, 00H
    JE zero
    JL negative
    INC BL
    JMP next
negative:
    INC BH
    JMP next
zero:
    INC DL
next:
    INC SI
    LOOP back
    
    MOV [SI],  BL
    MOV [SI+1], BH
    MOV [SI+2], DL

    MOV AH, 4CH
    INT 21H

end start