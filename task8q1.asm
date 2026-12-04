[org 0x0100]
;jmp start

tickets: dw 8, 12, 5, 9, 14, 7
total: dw 0

start:
    mov ax,0
    mov bx,0

addloop:
    mov ax,[tickets+bx]
    add [total],ax
    add bx,2
    cmp bx,12 ;comparing with 12 because 6 elements and each element is 2 bytes
    jne addloop

mov ax,0x4c00
int 0x21

;when assembled without the jmp start, the first instruction is or the second is also or
;then add ax,0900and so only

;this happens because the processor takes those memory data address ad instructions
;because the processor doesnt know they are data.