; output stuff

printf:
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
    ret
