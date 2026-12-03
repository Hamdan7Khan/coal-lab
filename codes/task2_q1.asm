[org 0x0100]

mov ax,[month1]
add ax,[month2]
add ax,[month3]
mov [total],ax
mov ax,[month3]
sub ax,[month1]
mov [increase],ax

mov ax, 0x4c00
int 0x21


month1: dw 120
month2: dw 95
month3: dw 140
total: dw 0
increase: dw 0
