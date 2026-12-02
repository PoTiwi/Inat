; display

clrs:
    mov ebx, 0xB8000
    mov ecx, 2000

.slp:
    mov byte [ebx], 0x20
    mov byte [ebx + 1], 0x07
    add ebx, 2
    dec ecx
    jnz .slp

    mov ebx, 0xB8000
    mov ecx, 0
    ret

endl:
    mov [ebx + 5], 0 ; by 5 cause the VGA address is 5 bits long
    add ebx, 156
    ret
