;Iteration   DL after shr   CF   Added?   result   BL after shl
;    1            04        1     yes       11          22
;    2            02        0     no        11          44
;    3            01        0     no        11          88
;    4            00        1     yes       99          176
;(DL is in hex, result and BL are in decimal)

[org 0x0100]
jmp start

multiplicand: db 11
multiplier: db 9
result: db 0

start:
    mov cl,4
    mov bl,[multiplicand]
    mov dl,[multiplier]

checkbit:
    shr dl,1
    jnc skip
    add [result],bl

skip:
    shl bl,1
    dec cl
    jnz checkbit

mov ax,0x4c00
int 0x21
