[org 0x0100]
jmp start

val: dw 0x5678, 0x1234      ;0x12345678

start:
    mov cx,2

shiftloop:
    shl word[val],1
    rcl word[val+2],1
    sub cx,1
    jnz shiftloop

mov ax,0x4c00
int 0x21
