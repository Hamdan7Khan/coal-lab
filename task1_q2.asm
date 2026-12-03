[org 0x0100]
mov ax, 7
mov bx, 19

xor ax,bx       ;ax xor bx -> 7 xor 19 = 20 so ax =20
xor bx,ax       ;bx xor ax -> 19 xor (7 xor 19) -> (19 xor 19)xor 7 -> (0) xor 7 = 7 so bx=7
xor ax,bx       ;ax xor bx -> 7 xor 19 xor (7) -> (7xor 7)xor 19 -> (0) xor 19 = 19 so ax=19

mov ax, 0x4c00
int 0x21