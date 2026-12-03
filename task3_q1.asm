[org 0x0100]

;we move the offset by 2 because we use dw which means define word and a word is 2 bytes

mov ax,[marks]
add ax,[marks+2]
add ax,[marks+4]
add ax,[marks+6]
add ax,[marks+8]
mov [marks+10],ax

mov ax,0x4c00
int 0x21

marks: dw 40, 35, 50, 45, 30, 0