IDEAL
MODEL small
STACK 100h
DATASEG
    numbers dd 3.5, 2.7, 8.1, 4.9, 6.3
    count dw 5
    average dd ?
    exitCode db 0
CODESEG
start:
    mov ax, @data
    mov ds, ax
    finit
    fldz
    mov cx, [count]
    xor si, si
sum_loop:
    fadd [dword ptr numbers+si]
    add si, 4
    loop sum_loop
    fild [count]
    fdiv
    fstp [average]
exit:
    mov ah, 04Ch
    mov al, [exitCode]
    int 21h
END start