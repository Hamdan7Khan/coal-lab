[org 0x0100]

mov ax, 0          ; AX = sum, initially 0
mov cx, [n]        ; CX = N

outerloop:
    add ax, cx     ; add current value of CX to sum

    sub cx, 1      ; CX = CX - 1
    jnz outerloop  ; repeat until CX = 0

mov [result], ax

mov ax, 0x4c00
int 0x21

n: dw 10
result: dw 0