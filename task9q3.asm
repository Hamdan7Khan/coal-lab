[org 0x0100]
marks: dw 72, 45, 90, 61, 38, 84
swap: db 0
start:
    xor ax,ax
    xor dx,dx
outerloop:
    mov bx,0
    mov byte[swap],0

innerloop:
    mov ax,[marks+bx]
    mov dx,[marks+bx+2]
    ;cmp ax,dx
    cmp dx,ax  ;it will now be checking if dx is lower than ax
    jbe noswap
    mov [marks+bx],dx
    mov[marks+bx+2],ax
    mov byte[swap],1

noswap:
    add bx,2
    cmp bx,10
    jne innerloop
    cmp byte[swap],1
    je outerloop

mov ax,0x4c00
int 0x21