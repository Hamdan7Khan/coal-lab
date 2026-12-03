[org 0x0100]
jmp start

theory: dw 18, 22, 15, 20, 25
lab: dw 9, 7, 10, 8, 6
total: dw 0, 0, 0, 0, 0

start:
    mov bx,0
    mov cx,5
addloop:
    mov ax,0
    add ax,[theory+bx]
    add ax,[lab+bx]
    mov [total+bx],ax
    add bx,2
    sub cx,1
    jnz addloop

mov ax,0x4c00
int 0x21

;we can use a single bx because we want to add and save elements
;of the same respective index ie. store theory[i] + lab[i] into total[i]
