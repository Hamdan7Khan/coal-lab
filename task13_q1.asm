[org 0x0100]
jmp start

jan: dw 10, 20, 30
feb: dw 5, 15, 25, 35
jan_total: dw 0
feb_total: dw 0

sum_array:
    mov ax,0
    mov si,0

addloop:
    add ax,[bx+si]
    add si,2
    sub cx,1
    jnz addloop
    ret

start:
    mov bx,jan
    mov cx,3
    call sum_array
    mov [jan_total],ax

    mov bx,feb
    mov cx,4
    call sum_array
    mov [feb_total],ax

mov ax,0x4c00
int 0x21
