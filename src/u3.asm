; output stuff

printf:
    mov al, [printf_cnt]
    mov [ebx], al
    add ebx, 2
    inc dword [global_column]
    call endl
    ret

disincluded_endl_printf:
    mov al, [printf_cnt]
    mov [ebx], al
    add ebx, 2
    inc dword [global_column]
    ret

endl:
    add ebx, 160
    ret

ctab:
    add ebx, 8
    ret