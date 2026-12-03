[org 0x0100]

mov ax,[list]        ; AX = 9
mov bx,[list+8]      ; BX = 5
mov [list],bx        ; list[0] = 5
mov [list+8],ax      ; list[4] = 9

mov ax,[list+2]      ; AX = 8
mov bx,[list+6]      ; BX = 6
mov [list+2],bx      ; list[1] = 6
mov [list+6],ax      ; list[3] = 8

mov ax,0x4c00
int 0x21

list: dw 9, 8, 7, 6, 5

;the middle element doesnt need any instructions because it will be in the same position after reversing