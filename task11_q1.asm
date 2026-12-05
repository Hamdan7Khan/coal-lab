[org 0x0100]
jmp start

val: db 23
times8: db 0
quarter: db 0

start:
    mov al,[val]    ;al = 00010111
    shl al,1        ;al = 00101110 cf = 0
    shl al,1        ;al = 01011100 cf = 0
    shl al,1        ;al = 10111000 cf = 0
    mov [times8],al

    mov al,[val]    ;al = 00010111
    shr al,1        ;al = 00001011 cf = 1
    shr al,1        ;al = 00000101 cf = 1
    mov [quarter],al

mov ax,0x4c00
int 0x21

;the bits that fell out of shr are the remainder of the division
;both were 1 so the remainder is 1 + 2 = 3, and 23 = 4 x 5 + 3
