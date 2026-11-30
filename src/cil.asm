; Pencil

; check for specified tokens
cil_chk:
    cmp dword [kac], 2
    jne .ex

    mov al, [kal]
    cmp al, 'A'
    jne .ex

    mov al, [kal+1]
    cmp al, 'A'
    je ABC

.ex:
    ret

ABC:

    add ebx, 6
    mov byte [ebx], 'S'
    add ebx, 2
    mov byte [ebx], 'A'

    ret
