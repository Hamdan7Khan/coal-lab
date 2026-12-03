[org 0x0100]


mov ax, 0          ; AX = product, initially 0
mov bx, [a]        ; BX = 13
mov cx, [b]        ; CX = 7

outerloop:
    add ax, bx     ; product += 13

    sub cx, 1      ; decrease counter
    jnz outerloop  ; repeat until CX = 0

mov [product], ax
mov ax, 0x4c00
int 0x21

a: dw 13
b: dw 7
product: dw 0