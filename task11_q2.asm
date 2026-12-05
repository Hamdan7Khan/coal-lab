[org 0x0100]
jmp start

pattern: db 0xB6
ones: db 0

start:
    mov al,[pattern]    ;copy so pattern stays unchanged
    mov cl,8

checkbit:
    shr al,1
    jnc skip
    add byte[ones],1

skip:
    dec cl
    jnz checkbit

mov ax,0x4c00
int 0x21
