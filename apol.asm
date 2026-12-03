[org 0x0100]

mov ax, 0x0003
int 0x10
mov ax, 0xb800
mov es, ax
mov di, 1
mov cx, 2000
colourloop:
    mov byte [es:di], 0x1E
    add di, 2
    sub cx, 1
    jnz colourloop
mov dx, message
mov ah, 9
int 0x21
mov ah, 0
int 0x16
mov ax, 0x0003
int 0x10
mov ax, 0x4c00
int 0x21

message:
    db 0x0d, 0x0a
    db 0x0d, 0x0a, "             ########    ######    ########    ########    ##      ##"
    db 0x0d, 0x0a, "             ########    ######    ########    ########    ##      ##"
    db 0x0d, 0x0a, "           ##          ##      ##  ##      ##  ##      ##    ##  ##  "
    db 0x0d, 0x0a, "           ##          ##      ##  ##      ##  ##      ##    ##  ##  "
    db 0x0d, 0x0a, "             ######    ##      ##  ########    ########        ##    "
    db 0x0d, 0x0a, "             ######    ##      ##  ########    ########        ##    "
    db 0x0d, 0x0a, "                   ##  ##      ##  ##    ##    ##    ##        ##    "
    db 0x0d, 0x0a, "                   ##  ##      ##  ##    ##    ##    ##        ##    "
    db 0x0d, 0x0a, "           ########      ######    ##      ##  ##      ##      ##    "
    db 0x0d, 0x0a, "           ########      ######    ##      ##  ##      ##      ##    "
    db 0x0d, 0x0a
    db 0x0d, 0x0a, "                         ########  ##########  ########  "
    db 0x0d, 0x0a, "                       ##              ##      ##      ##"
    db 0x0d, 0x0a, "                         ######        ##      ########  "
    db 0x0d, 0x0a, "                               ##      ##      ##    ##  "
    db 0x0d, 0x0a, "                       ########    ##########  ##      ##"
    db 0x0d, 0x0a
    db 0x0d, 0x0a, "                            I spoke harshly"
    db 0x0d, 0x0a, "                           Please forgive me"
    db '$'