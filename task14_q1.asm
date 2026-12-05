[org 0x0100]
jmp start

data: dw 3, 7, 11, 15

scale_array:
    push bp
    mov bp,sp
    push bx
    push cx
    push si

    mov bx,[bp+6]       ;address of array
    mov cx,[bp+4]       ;count
    mov si,0

scaleloop:
    shl word[bx+si],1
    add si,2
    sub cx,1
    jnz scaleloop

    pop si
    pop cx
    pop bx
    pop bp
    ret 4

start:
    mov ax,data
    push ax
    mov ax,4
    push ax
    call scale_array

mov ax,0x4c00
int 0x21

;(b) sp before pushing the parameters = FFFE, sp after the call returns = FFFE
;they are equal because the 2 pushes take sp down by 4 and ret 4 removes those 4 bytes
;after popping the return address, and every push inside has its own pop

;(c) with ret instead of ret 4, sp = FFFA because the 2 parameters stay on the stack
