[org 0x7c00]
[bits 16]

    cli
    lgdt [gdt_desc]
    mov eax, cr0
    or eax, 1
    mov cr0, eax
    jmp 0x08:1f

gdt:
    dq 0
    dq 0x00cf9a000000ffff
    dq 0x00cf92000000ffff
gdt_desc:
    dw 23
    dd gdt

[bits 32]
%define vga 0xB8000

1:
    mov ax, 0x10
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov esp, 0x90000
    jmp 2f

2:
    call clrs

.hang:
    hlt
    jmp .hang

%include "u1.asm"

times 510 - ($ - $$) db 0
dw 0xaa55
