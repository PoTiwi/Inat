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

a:
    mov ax, 0x10
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov esp, 0x90000
    call clrs

main:
    call key
    call key
    call key

    add ebx, 16
    mov byte [ebx], 'E'
    add ebx, 2
    mov byte [ebx], 'W'
    add ebx, 2
    mov byte [ebx], 'R'

    jmp hng

hng:
    hlt
    jmp hng

uib db 2
kal times 256 db 0
kac dd 256

; include containers
%include "./src/u1.asm"
%include "./src/u2.asm"
%include "./src/cil.asm"

times 514- ($ - $$) db 0
dw 0xaa55
