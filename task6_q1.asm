[org 0x0100]

mov ax, 0              ; reset accumulator
mov cx, 8              ; set counter to 8 readings
mov bx, readings       ; set BX to address of first reading

outerloop:
    add ax, [bx]       ; add current reading to AX
    add bx, 2          ; move BX to next word

    sub cx, 1          ; decrease counter
    jnz outerloop      ; repeat while CX is not zero

mov [sum], ax           ; store final sum

mov ax, 0x4c00
int 0x21

readings: dw 5, 15, 25, 35, 45, 55, 65, 75
sum:      dw 0