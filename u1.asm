; display
;

clrs:
    mov byte [ebx], 0x2007
    add ebx, 2
    dec ecx
    jnz 1

    mov ebx, 0xB8000
    mov ecx, 0
    jmp stackpos
