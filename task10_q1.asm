[org 0x0100]
jmp start

marks: dw 72, 45, 90, 61, 38, 84
;marks: dw 38, 45, 61, 72, 84, 90   ;already sorted array for part c
swapped: db 0
passes: db 0

start:
    xor ax,ax
    xor dx,dx

outerloop:
    mov bx,0
    mov byte[swapped],0
    ;mov word[swapped],0    ;for part d
    add byte[passes],1

innerloop:
    mov ax,[marks+bx]
    mov dx,[marks+bx+2]
    cmp ax,dx
    jbe noswap
    mov [marks+bx],dx
    mov [marks+bx+2],ax
    mov byte[swapped],1

noswap:
    add bx,2
    cmp bx,10
    jne innerloop
    cmp byte[swapped],1
    je outerloop

mov ax,0x4c00
int 0x21

;(b) passes = 5

;(c) with the already sorted array passes = 1
;the last pass never does a swap because the loop only stops when swapped stays 0,
;it is the pass that checks that everything is already in order

;(d) with mov word[swapped],0 passes = 1 (the array is still sorted)
;a word is 2 bytes so it clears swapped and also the next byte which is passes
;so passes becomes 0 at the start of every pass and only the last add is left
