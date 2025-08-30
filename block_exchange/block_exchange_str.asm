; Exchange 1KB of data between location 48000 and 57000 
; with 65000 as buffer (using string instructions)

.model small

.code
start:
    MOV AX, 4000H
    MOV DS, AX
    MOV AX, 6000H
    MOV ES, AX
    MOV SI, 8000H
    MOV DI, 5000H
    MOV CX, 0200H
    CLD
    REP MOVSW

    MOV AX, 5000H
    MOV DS, AX
    MOV AX, 4000H
    MOV ES, AX
    MOV SI, 7000H
    MOV DI, 8000H
    MOV CX, 0200H
    CLD
    REP MOVSW

    MOV AX, 6000H
    MOV DS, AX
    MOV AX, 5000H
    MOV ES, AX
    MOV SI, 5000H
    MOV DI, 7000H
    MOV CX, 0200H
    CLD
    REP MOVSW

    MOV AH, 4CH
    INT 21H

end start