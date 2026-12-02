; Pencil scripting language on Knit - Bare ig

; Pencil Check
cil_init:
    mov al, [kal]
    cmp al, 0x41
    jne .ex

    mov al, [kal+1]
    cmp al, 0x42
    je puts
    ret

.ex:
    mov dword [kac], 0
    ret

puts:
    mov dword [kac], 0

    add ebx, 2
    mov byte [ebx], 'H'

    ret
