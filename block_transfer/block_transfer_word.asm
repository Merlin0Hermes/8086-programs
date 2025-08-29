; transfer 1KB from 24000H to 32000H
.model small

.code
start:
    MOV AX, 2000H
    MOV DS, AX
    MOV SI, 4000H

    MOV AX, 3000H
    MOV ES, AX
    MOV DI, 2000H

    MOV CX, 0200H
    CLD

    REP MOVSW

    MOV AH, 4CH
    INT 21H

end start