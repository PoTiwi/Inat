; Pencil scripting language on Knit - Bare ig

; Pencil Check
cil_init:
    cmp dword [kal], "PUTS"
    je puts

    jmp ex

ex:
    mov dword [kac], 0
    call main

puts:
    cmp dword [kal+1], "UTS "
    jne ex

    mov esi, [kac]
    mov byte [kal + esi], 0
    mov dword [kac], 0

    lea esi, [kal + 5]
    call printf

    mov esi, [kac]
    mov byte [kal + esi], 0
    mov dword [kac], 0

    call ex
