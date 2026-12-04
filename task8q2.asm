[org 0x0100]
jmp start

temps: dw 31, 38, 29, 42, 35, 40
max: dw 0
hot_days: dw 0

start:
    mov ax,0
    mov bx,0
    mov cx,6

savemax:

max:
    mov ax,[temps+bx]
    cmp ax,[max]
    jbe check
    mov [max],ax

check:
    cmp ax,35
    jbe next
    add [hot_days],1

next:
    add bx,2
    cmp bx,12
    jne max

mov ax,0x4c00
int0x21