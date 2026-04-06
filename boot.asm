[org 0x7C00]
cli
xor ax, ax
mov ds, ax
mov es, ax
mov ss, ax
mov sp, 0x7C00

mov si, hello
print_char:
    lodsb
    cmp al, 0
    je done
    mov ah, 0x0E
    int 0x10
    jmp print_char
done:
    hlt
    jmp done
hello db 'Hello, World from MyOS!',0

times 510-($-$$) db 0
dw 0xAA55