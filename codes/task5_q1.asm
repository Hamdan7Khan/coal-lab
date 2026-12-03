[org 0x0100]

mov bx, temps

xor ax, ax
; ZF = 1 because AX becomes 0000h (result is zero)

add ax, [bx]          ; AX = 30
add bx, 2             ; Move BX to next word

add ax, [bx]          ; AX = 62
add bx, 2             ; Move BX to next word

add ax, [bx]          ; AX = 91
add bx, 2             ; Move BX to next word

add ax, [bx]          ; AX = 126
; ZF = 0 because the final add gives 126 andnot zero

mov [sum], ax

mov ax, 0x4c00
int 0x21

temps: dw 30, 32, 29, 35
sum:   dw 0