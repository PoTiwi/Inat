; user interaction

key: ; signalize for input detection
    in al, 0x64 ; keyboard port
    test al, 1
    jz key
    in al, 0x60

    cmp al, 0x1E ; A
    je EA

    cmp al, 0x30 ; B
    je EB

    cmp al, 0x2E ; Enter
    je EEN

    jmp key

EA:
    add ebx, 2
    mov [uib], 0x41
    ; mov byte [ebx], 0x41 - idk
    call append
    ;xor al, al
    ret

EB:
    add ebx, 2
    mov [uib], 0x42
    ; mov byte [ebx], 0x42 - idk
    call append
    ;xor al, al
    ret

EEN:
    mov dl, 1
    cmp dl, 1
    je .m_cil_send
    call .m_cil_send

    mov dword [kal], 0
    mov dword [kac], 0
    ;xor al, al
    ret
.m_cil_send:
    mov dl, 0
    call cil_chk
    mov dword [kal], 0
    mov dword [kac], 0
    ret

append:
    mov esi, [kac]
    mov al, [uib]
    mov [kal + esi], al
    inc dword [kac]

    ;xor al, al
    ret
