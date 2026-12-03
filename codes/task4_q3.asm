[org 0x0100]

mov bx, items   ; pointing BX to items array

; First item: 200
mov al, [bx]    
mov ah, 0       ; Clear AH so AX = 00C8h (200)
add [total], ax ; Add to our 16-bit total variable
add bx, 1       ; Move pointer to next item

mov al, [bx]
mov ah, 0       ; Clear AH so AX = 005Ah (90)
add [total], ax ; Add to total (total is now 290)
add bx, 1       ; Move pointer

mov al, [bx]
mov ah, 0       ;Clear AH so AX = 0028h (40)
add [total], ax ; total = 330 / 0x014A

mov ax, 0x4c00
int 0x21

; an 8-bit memory value cant be added directly to a 16-bit variable or register without 
; so we first load the byte into AL and then clear AH (mov ah, 0)


items db 200, 90, 40
total dw 0  