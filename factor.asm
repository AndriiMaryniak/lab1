IDEAL
MODEL small
STACK 100h
DATASEG
    num dw 5
    result dw ?
    exitCode db 0
CODESEG
start:
    mov ax, @data
    mov ds, ax
    mov cx, 5          
    mov ax, 1
    cmp cx, 0
    je save_result
calculate:
    mul cx
    loop calculate
save_result:
    mov [result], ax
exit:
    mov ah, 04Ch
    mov al, [exitCode]
    int 21h
END start