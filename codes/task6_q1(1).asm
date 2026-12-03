[org 0x0100]

xor ax,ax
mov cx,8
mov bx,readings

outerloop: 
    add ax,[bx]
    add bx,2
    sub cx,1
    jnz outerloop

mov [sum],ax

mov ax,0x4c00
int 0x21

readings: dw 5, 15, 25, 35, 45, 55, 65, 75
sum: dw 0