.model small
.stack 64H

.data
A DW 7542
B DW 1234
result DW ?

.code
start:
    MOV AX, @data
    MOV DS, AX

    MOV AX, A
    SUB AX, B
    MOV result, AX

    MOV AH, 4CH
    INT 21H

end start