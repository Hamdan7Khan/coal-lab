[org 0x0100]

;mov [x], [y]    ;invalid instruction
;memory to memory mov is not allowed in 8086
;atleast one operand to be a register when using mov

mov ax, [x]      ;ax = 1
mov bx, [y]      ;bx = 2
mov [x], bx      ;x = 2
mov bx, [z]      ;bx = 3
mov [y], bx      ;y = 3
mov [z], ax      ;z = 1

mov ax, 0x4c00
int 0x21

x: dw 1
y: dw 2
z: dw 3