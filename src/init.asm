[org 0x7c00]
[bits 16]

    mov [boot_drive], dl

    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7c00

    mov bx, _psk
    mov ah, 0x02
    mov al, 15
    mov ch, 0
    mov cl, 2
    mov dh, 0
    mov dl, [boot_drive]
    int 0x13
    jc disk_err

    cli
    lgdt [gdt_desc]
    mov eax, cr0
    or eax, 1
    mov cr0, eax
    jmp 0x08:a

disk_err:
    hlt
    jmp disk_err

gdt:
    dq 0
    dq 0x00cf9a000000ffff
    dq 0x00cf92000000ffff
gdt_desc:
    dw 23
    dd gdt

boot_drive db 0

[bits 32]
a:
    mov ax, 0x10
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov esp, 0x90000
    jmp _psk ; das Process Start Kernel

times 510 - ($ - $$) db 0
dw 0xaa55

_psk:
    call clrs

main:
    call _execute_on_os_begin
    mov dword [icnt], 2 ; execute main

    cmp dword [icnt], 0
    jne continue

    cmp dword [icnt], 1
    je test_bs

maininput:
    call key
    jmp maininput
continue:
    call execute_on_next_input

    mov al, '#'
    call single_char_printf
    mov al, ' '
    call disincluded_endl_printf

    cmp dword [icnt], 1
    jmp maininput

hng:
    hlt
    jmp hng

uib db 2
kal times 64 db 0 ; character input list
kac dd 0 ; character counter (amount of characters inputted)
icnt dd 0 ; counter if # should print

printf_cnt dd 0 ; used to print the content from this
global_column dd 0 ; stores the current column
fli dd 0 ; for loop count, for, for loops

text db "LIGMA", 10, 0

; include containers
%include "./src/u1.asm"
%include "./src/u2.asm"
%include "./src/u3.asm"
%include "./src/u4.asm"
%include "./src/cil.asm"
