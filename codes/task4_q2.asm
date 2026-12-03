[org 0x0100]


; First addition:
; 200 + 90 = 290
; AL can only hold 0-255
; AL = 34 decimal = 22h
; CF = 1

mov al, [items]       ; AL = 200
mov bl, [items+1]     ; BL = 90
add al, bl            ; AL = 34 (22h), CF = 1

; Second addition:
; 34 + 40 = 74
; AL = 74 decimal = 4Ah
; CF = 0

mov bl, [items+2]     ; BL = 40
add al, bl            ; AL = 74 (4Ah), CF = 0

mov [result], al      ; result = 74

; Real sum = 330
; AL can only store 8 bits (0-255).
; 290 = 256 + 34, so the extra 256 is carried
; into CF during the first addition.
; Since CF is not added to the next operation,
; the final result is 74 instead of 330.

mov ax, 0x4c00
int 0x21

items:  db 200, 90, 40
result: db 0