.model small

.data 
msg DB 'Hello, World!$'
newline DB 0DH, 0AH, '$'

.code
start:
    MOV AX, @data
    MOV DS, AX

    MOV AH, 09H
    LEA DX, msg
    INT 21H
    LEA DX, newline
    INT 21H

    MOV AH, 4CH
    MOV AL, 00H
    INT 21H

end start