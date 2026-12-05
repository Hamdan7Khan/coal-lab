;stack frame just after sub sp,2
;Location     What is stored there
;[bp + 8]     address of prices
;[bp + 6]     count (6)
;[bp + 4]     threshold (60)
;[bp + 2]     return address
;[bp + 0]     old value of bp
;[bp - 2]     local variable for the counter

[org 0x0100]
jmp start

prices: dw 45, 80, 62, 91, 30, 77
above: dw 0

count_above:
    push bp
    mov bp,sp
    sub sp,2
    push bx
    push cx
    push si

    mov word[bp-2],0
    mov bx,[bp+8]       ;address of array
    mov cx,[bp+6]       ;count
    mov si,0

countloop:
    mov ax,[bx+si]
    cmp ax,[bp+4]       ;threshold
    jbe next
    add word[bp-2],1

next:
    add si,2
    sub cx,1
    jnz countloop

    mov ax,[bp-2]       ;return value

    pop si
    pop cx
    pop bx
    mov sp,bp
    pop bp
    ret 6

start:
    mov ax,prices
    push ax
    mov ax,6
    push ax
    mov ax,60
    push ax
    call count_above
    mov [above],ax

mov ax,0x4c00
int 0x21
