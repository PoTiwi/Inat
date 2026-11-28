[org 0x7c00]

[bits 16]

    cli
    xor ax, ax
    mov ds, ax
    lgdt [gdt_desc]
    mov eax, cr0
    or eax, 1
    mov cr0, eax
    jmp 0x08:a

gdt:
    dq 0
    dq 0x00cf9a000000ffff
    dq 0x00cf92000000ffff
gdt_desc:
    dw 23
    dd gdt

[bits 32]
; include containers
%include "u1.asm"
%include "u2.asm"

a:
    mov ax, 0x10
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov esp, 0x90000
    call clrs

main:
    mov byte [ebx], 0x41
    add ebx, 2
    mov byte [ebx], 0x42
    call sig
    add ebx, 2
    mov byte [ebx], 0x44

hng:
    hlt
    jmp hng

times 510 - ($ - $$) db 0
dw 0xaa55
