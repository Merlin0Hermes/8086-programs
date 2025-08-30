; Exchange 1KB of data between location 58000 and 23000 
; (without string instructions)

.model small

.code
start:
    MOV AX, 5000H
    MOV DS, AX
    MOV AX, 2000H
    MOV ES, AX

    MOV SI, 8000H
    MOV DI, 3000H

    MOV CX, 0200H

back:
    MOV AX, DS:[SI]
    MOV BX, ES:[DI]

    MOV DS:[SI], BX
    MOV ES:[DI], AX

    ADD SI, 2
    ADD DI, 2

    LOOP back

    MOV AH, 4CH
    INT 21H

end start
    