[org 0x0100]

xor ax,ax ;zf=1
mov bx,temps
mov ax,[bx]
add bx,2
add ax,[bx]
add bx,2
add ax,[bx]
add bx,2
add ax,[bx] ;zf=0

mov [sum],ax

temps: dw 30, 32, 29, 35
sum: dw 0