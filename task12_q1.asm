[org 0x0100]
jmp start

num1: dw 0xF0A0, 0x0012     ;0x0012F0A0
num2: dw 0x2F80, 0x0003     ;0x00032F80
sum: dw 0, 0

start:
    mov ax,[num1]
    add ax,[num2]       ;low words
    mov [sum],ax

    mov ax,[num1+2]
    adc ax,[num2+2]     ;high words with carry
    mov [sum+2],ax

mov ax,0x4c00
int 0x21

;if add is used for the high words then sum = 0x2020, 0x0015 (0x00152020)
;it is 1 less in the high word because add ignores the carry from the low words
;adc adds that carry flag too, so we get 0x0016
