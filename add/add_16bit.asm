data segment
A       dw 1234H
B       dw 2468H
sum     dw ?
carry   db 00H
data ends

code segment
assume cs:code, DS:data

start:
    MOV AX, data
    MOV DS, AX

    MOV AX, A
    ADD AX, B
    JNC skip

    INC carry
skip:  
    MOV sum, AX

    MOV AH, 4CH
    INT 21H


code ends
end start
