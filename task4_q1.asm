[org 0x0100]


;Prediction
;Instruction                 AX      BX
;mov ax, [data]              3412    -
;mov bx, [data+1]            3412    5634
;add ax, bx                   8A46    5634
;mov bx, [data+2]            8A46    0056
;add ax, bx                   8A9C    0056

;After mov [data+3], ax:
;data through data+4 = 12 34 56 9C 8A

;the code is using ax and bx which are 16 bit registers and 8086 is based on little endian 
;so the mov instruction reads 2 bytes and load them into the registers
;in mov [data+3], ax stores 2 bytes instead of 1

;the low byte is correct because the lower 8 bits of
;the addition are 12 + 34 + 56 = 9C.

mov al, [data]          ; AL = 12
mov bl, [data+1]        ; BL = 34
add al, bl              ; AL = 46

mov bl, [data+2]        ; BL = 56
add al, bl              ; AL = 9C

mov [data+3], al        ; Store only one byte: 9C

mov ax, 0x4c00
int 0x21

data: db 0x12, 0x34, 0x56, 0