; user interaction

sig: ; signalize for input detection
    in al, 0x60 ; keyboard port
    cmp al, 0x1E
    je EA

    jmp sig

EA:
    add ebx, 2
    mov byte [ebx], 0x41
    ret
