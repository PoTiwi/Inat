; Pencil

; check for specified tokens
cil_chk:
    mov al, [kal]

    cmp al, 'ab'
    je ABC

    ret

ABC:
    add ecx, 6
    mov byte [ebx], 'S'
    add ecx, 2
    mov byte [ebx], 'A'
