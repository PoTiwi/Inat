; Pencil

; check for specified tokens
cil_chk:
    mov al, [kal]
    cmp al, 0x42
    jne .ex

    mov al, [kal+1]
    cmp al, 0x43
    je ABC

.ex:
    mov dword [kac], 0
    add ebx, 10
    mov byte [ebx], 'N'
    add ebx, 2
    mov byte [ebx], 'E'
    ret

ABC:
    mov dword [kac], 0
    add ebx, 6
    mov byte [ebx], 'S'
    add ebx, 2
    mov byte [ebx], 'A'

    ret
