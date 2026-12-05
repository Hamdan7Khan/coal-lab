[org 0x0100]
marks: dw 72, 45, 90, 61, 38, 84
swap: db 0
start:
    xor ax,ax
    xor dx,dx
outerloop:
    mov bx,0
    mov byte[swap],0

innerloop:
    mov ax,[marks+bx]
    mov dx,[marks+bx+2]
    cmp ax,dx
    jbe noswap
    mov [marks+bx],dx
    mov[marks+bx+2],ax
    mov byte[swap],1

noswap:
    add bx,2
    cmp bx,10
    jne innerloop
    cmp byte[swap],1
    je outerloop

mov ax,0x4c00
int 0x21

;we compare bx with 10 because its a word and its 2 bytes and there are 
;6 elements so in total 12 bytes, we only have to compare side by side elements
;so only 5 comparisons are needed so we only go till 10 bytes in the marks array

;or another explanation is that the last element is at marks+10