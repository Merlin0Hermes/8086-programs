; Exchange 1KB of data between location 58000 and 23000 
; using a buffer from location 65000. (without string instructions)

.model small

.code
start:
    MOV AX, 5000H
    MOV DS, AX
    MOV AX, 2000H
    MOV ES, AX

    MOV SI, 8000H
    MOV DI, 3000H

    MOV CX, 0400H

back:
    MOV AX, DS:[SI]
    MOV BX, ES:[DI]

    MOV DS:[SI], BX
    MOV ES:[DI], AX

    INC SI
    INC DI

    LOOP back

end start
    