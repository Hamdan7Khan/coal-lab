[org 0x0100]
jmp start

ages: db 34, 19, 27, 45, 22, 30
swapped: db 0

start:
    xor ax,ax
    xor dx,dx

outerloop:
    mov bx,0
    mov byte[swapped],0

innerloop:
    mov al,[ages+bx]
    mov dl,[ages+bx+1]
    cmp al,dl
    jbe noswap
    mov [ages+bx],dl
    mov [ages+bx+1],al
    mov byte[swapped],1

noswap:
    add bx,1
    cmp bx,5
    jne innerloop
    cmp byte[swapped],1
    je outerloop

mov ax,0x4c00
int 0x21

;changes from the word version:
;1. the array is db instead of dw because each age is one byte
;2. al and dl are used instead of ax and dx so only one byte is moved
;3. the next element is at +1 instead of +2
;4. bx goes up by 1 instead of 2
;5. bx is compared with 5 instead of 10 because 6 elements need 5 comparisons
;   and each element is 1 byte
