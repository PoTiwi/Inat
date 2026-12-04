printf:
.fl:
    mov al, [esi]
    cmp al, 0
    je .end

    cmp al, 10
    je .nl

    cmp al, 9
    je .tab

    call disincluded_endl_printf
    jmp .next

.nl:
    call endl
    jmp .next

.tab:
    call ctab

.next:
    inc esi
    jmp .fl

.end:
    ret

single_char_printf:
    call endl
    call disincluded_endl_printf
    ret

disincluded_endl_printf:
    mov byte [ebx], al
    add ebx, 2
    add dword [global_column], 2

    ret

endl:
    add ebx, 160
    sub ebx, [global_column]
    mov dword [global_column], 0
    ret

ctab:
    add ebx, 8
    add dword [global_column], 8
    ret
