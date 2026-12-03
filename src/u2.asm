; user interaction

key: ; signalize for input detection
    in al, 0x64 ; keyboard port
    test al, 1
    jz key
    in al, 0x60

    cmp al, 0x1E ; A
    je _A

    cmp al, 0x30 ; B
    je _B

    cmp al, 0x2E ; Enter
    je _ENT

    jmp key

_A:
    mov byte [uib], 0x41
    mov al, 0x41
    call disincluded_endl_printf
    call append
    ret

_B:
    mov byte [uib], 0x42
    mov al, 0x42
    call disincluded_endl_printf
    call append
    ret

_ENT: ; dl is the mode
; 1 is the Pencil script
    ; mov dl, 1
    cmp dl, 1
    je .m_cil_send

    mov dword [kal], 0
    mov dword [kac], 0
    jmp continue
    ; ret

.m_cil_send:
    mov dl, 0
    call cil_init
    mov dword [kal], 0
    mov dword [kac], 0
    ret

append:
    mov esi, [kac]
    mov al, [uib]
    mov [kal + esi], al
    inc dword [kac]
    ret
