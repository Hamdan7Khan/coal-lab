[org 0x0100]
jmp start

multiplicand: dw 250
multiplier: db 180
result: dw 0

start:
    mov cl,8
    mov dl,[multiplier]

checkbit:
    shr dl,1
    jnc skip

    mov ax,[multiplicand]
    add byte[result],al     ;extended addition
    adc byte[result+1],ah

skip:
    shl byte[multiplicand],1    ;extended shift
    rcl byte[multiplicand+1],1

    dec cl
    jnz checkbit

mov ax,0x4c00
int 0x21

;multiplicand is a word even though 250 fits in a byte because it is shifted left
;8 times, in a byte the bits that go out on the left would be lost
;the second byte catches them
