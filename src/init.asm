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
    cmp dword [icnt], 0
    je continue
    mov dword [icnt], 1

.input
    call key
    jmp .input
continue:
    mov byte [ebx], '#'
    add ebx, 2
    mov byte [ebx], ' '

    jmp main

hng:
    hlt
    jmp hng

uib db 2
kal times 128 db 0 ; character input list
kac dd 0 ; character counter (amount of characters inputted)
icnt dd 0 ; counter if # should print

; include containers
%include "./src/u1.asm"
%include "./src/u2.asm"
%include "./src/u3.asm"
%include "./src/cil.asm"

times 510- ($ - $$) db 0
dw 0xaa55
