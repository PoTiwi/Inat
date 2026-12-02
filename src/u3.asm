; output stuff

endl:
    mov [ebx + 5], 0 ; by 5 cause the VGA address is 5 bits long
    add ebx, 156
    ret

ctab:
    add ebx, 8
    ret
