[org 0x0100]

xor ax,ax ;zf=1
mov bx,temps
mov ax,[bx]
add bx,1
add ax,[bx]
add bx,1
add ax,[bx]
add bx,1
add ax,[bx] ;zf=0


ages: db 18, 21, 19, 12
total_age: db 0