MODEL small
STACK 100h
DATASEG
    color db 15
CODESEG
start:
    mov ax, @data
    mov ds, ax
    mov ah, 00h
    mov al, 13h
    int 10h
    mov cx, 100
    mov dx, 50
    mov al, [color]
draw_rectangle:
    mov ah, 0Ch
    int 10h
    inc cx
    cmp cx, 200
    jne draw_rectangle
    mov cx, 100
    inc dx
    cmp dx, 100
    jne draw_rectangle
wait_key:
    mov ah, 01h
    int 16h
    jz wait_key
    mov ah, 00h
    int 16h
    mov ah, 00h
    mov al, 03h
    int 10h
exit:
    mov ah, 04Ch
    mov al, 00h
    int 21h
END start