[org 0x0100]

mov ax,[prices]
mov [total],ax

mov  ax, [prices + 2]
add  [total], ax

mov  ax, [prices + 4]
add  [total], ax

mov  ax, 0x4c00
int  0x21

prices: dw 100, 250, 75
total: dw 0

;we need a register even though the sum is kept in memory
;because memory to memory operations are not allowed and
;when performed gives an error
