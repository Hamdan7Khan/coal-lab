[org 0x0100]

jmp start
steps: dw 4500, 6200, 3800, 7100, 5400, 6900, 8000
weekly: dw 0

start:
    mov bx,0
    mov ax,0
    mov cx,7
    
addloop:
    add ax, [steps+bx]
    add bx,2
    sub cx,1
    jnz addloop

mov [weekly],ax

mov ax,0x4c00
int 0x21

;bx starts with 0 because we are using bx as an offset to access
;elemnts in the steps array with a separation of 2
;in lab 6 we loaded the initial address of the array and then accessed 
;it by adding 2 for each element