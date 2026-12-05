[org 0x0100]

jmp start

ids: dw 1021, 1044, 1009, 1077, 1050
key: dw 1077
;key: dw 1100 ;found stays 0 because no match is found and je match is instruction is not run
found: dw 0
position: dw 0

start:
    mov bx, 0
    mov cx, 0

searchloop:
    mov ax,[ids+bx]
    cmp ax,[key]
    je match
    add bx,2
    add cx,1
    cmp bx,10
    jne searchloop

mov ax, 0x4c00
int 0x21

match:
    mov word [found],1
    mov [position],cx