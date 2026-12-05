;pass 1: 3,7,1,9 swaps = 3
;pass 2: 3,1,7,9 swaps = 1
;pass 3: 1,3,7,9 swaps = 1
;pass 4: 1,3,7,9 swaps = 0

[org 0x0100]
jmp start
data: dw 9, 3, 7, 1
swap: db 0

start:
    xor ax,ax
    xor dx,dx
outerloop:
    mov bx,0
    mov byte[swap],0

innerloop:
    mov ax,[data+bx]
    mov dx,[data+bx+2]
    cmp ax,dx
    jbe noswap
    mov [data+bx],dx
    mov[data+bx+2],ax
    add byte[swap],1

noswap:
    add bx,2
    cmp bx,6
    jne innerloop
    cmp byte[swap],4
    jne outerloop

mov ax,0x4c00
int 0x21
