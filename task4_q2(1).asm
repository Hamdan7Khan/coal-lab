[org 0x0100]

mov al,[items] ;al=0xC8
add al,[items+1] ;al=0x22 cf=1
add al,[items+2] ;al=0x4A cf=0
mov [result],al ;result = 74

mov ax,0x4c00
int 0x21


items: db 200, 90, 40
result: db 0