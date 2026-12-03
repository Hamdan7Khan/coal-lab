[org 0x0100]

; AX → AL because ages contains bytes (db), not words (dw).
; BX moves by 1 instead of 2 because each byte occupies 1 byte.

mov bx, ages

xor al, al
; ZF = 1 because AL = 00h

add al, [bx]          ; AL = 18
add bx, 1             ; Move to next byte

add al, [bx]          ; AL = 39
add bx, 1             ; Move to next byte

add al, [bx]          ; AL = 58
add bx, 1             ; Move to next byte

add al, [bx]          ; AL = 80
; ZF = 0 because the result is 80 and not zero

mov [total_age], al

mov ax, 0x4c00
int 0x21


ages: db 18, 21, 19, 22
total_age: db 0