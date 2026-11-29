; user interaction

key: ; signalize for input detection
    in al, 0x60 ; keyboard port
    test al, 1
    jz key

    cmp al, 0x1E ; A
    je EA

    cmp al, 0x30 ; B
    je EB

    cmp al, 0x1C ; Enter
    je EEN

    jmp key

EA:
    add ebx, 2
    mov byte [uib], 0x41
    mov byte [ebx], 0x41
    call append
    xor al, al
    ret

EB:
    add ebx, 2
    mov byte [uib], 0x42
    mov byte [ebx], 0x42
    call append
    xor al, al
    ret

EEN:
    call cil_chk
    xor al, al
    ret

append:
    mov esi, [kac]
    mov al, [uib]
    mov [kal + esi], al
    add dword [kac], 2

    xor al, al
    ret
