[org 0x0100]
jmp start

readings: dw 14, 52, 7, 33, 49
highest: dw 0

max_array:
    push cx
    push dx
    push si

    mov ax,0
    mov si,0

maxloop:
    mov dx,[bx+si]
    cmp dx,ax
    jbe next
    mov ax,dx

next:
    add si,2
    sub cx,1
    jnz maxloop

    pop si
    pop dx
    pop cx
    ret

start:
    mov dx,0x1234
    mov si,0x5678
    mov bx,readings
    mov cx,5
    call max_array
    mov [highest],ax

mov ax,0x4c00
int 0x21

;after the call: cx = 5, dx = 0x1234, si = 0x5678

;(c) if the pops are in the same order as the pushes (pop cx, pop dx, pop si)
;then cx = 0x5678, si = 0x0005 and dx = 0x1234
;the stack is last in first out, so cx gets the value of si and si gets the value of cx
;dx is correct only because it is in the middle
