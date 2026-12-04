; user interaction
; Js some copy & paste bs.
; very long

key: ; signalize for input detection
    in al, 0x64 ; keyboard port
    test al, 1
    jz key
    in al, 0x60

    cmp al, 0x1E ; A
    je _A

    cmp al, 0x30 ; B
    je _B

    cmp al, 0x2E ; C
    je _C

    cmp al, 0x20 ; D
    je _D

    cmp al, 0x12 ; E
    je _E

    cmp al, 0x21 ; F
    je _F

    cmp al, 0x22 ; G
    je _G

    cmp al, 0x23 ; H
    je _H

    cmp al, 0x17 ; I
    je _I

    cmp al, 0x24 ; J
    je _J

    cmp al, 0x25 ; K
    je _K

    cmp al, 0x26 ; L
    je _L

    cmp al, 0x32 ; M
    je _M

    cmp al, 0x31 ; N
    je _N

    cmp al, 0x18 ; O
    je _O

    cmp al, 0x19 ; P
    je _P

    cmp al, 0x10 ; Q
    je _Q

    cmp al, 0x13 ; R
    je _R

    cmp al, 0x1F ; S
    je _S

    cmp al, 0x14 ; T
    je _T

    cmp al, 0x16 ; U
    je _U

    cmp al, 0x2F ; V
    je _V

    cmp al, 0x11 ; W
    je _W

    cmp al, 0x2D ; X
    je _X

    cmp al, 0x15 ; Y
    je _Y

    cmp al, 0x2C ; Z
    je _Z

    cmp al, 0x0B ; 0
    je _0

    cmp al, 0x02 ; 1
    je _1

    cmp al, 0x03 ; 2
    je _2

    cmp al, 0x04 ; 3
    je _3

    cmp al, 0x05 ; 4
    je _4

    cmp al, 0x06 ; 5
    je _5

    cmp al, 0x07 ; 6
    je _6

    cmp al, 0x08 ; 7
    je _7

    cmp al, 0x09 ; 8
    je _8

    cmp al, 0x0A ; 9
    je _9

    cmp al, 0x39 ; Space
    je _SPC

    cmp al, 0x1C ; Enter
    je _ENT

    cmp al, 0x0E ; Backspace
    je _BSP

    ; genuin hell copy pasting ts.

    jmp key

_A:
    mov byte [uib], 0x41
    mov al, 0x41
    call disincluded_endl_printf
    call append
    ret

_B:
    mov byte [uib], 0x42
    mov al, 0x42
    call disincluded_endl_printf
    call append
    ret

_C:
    mov byte [uib], 0x43
    mov al, 0x43
    call disincluded_endl_printf
    call append
    ret

_D:
    mov byte [uib], 0x44
    mov al, 0x44
    call disincluded_endl_printf
    call append
    ret

_E:
    mov byte [uib], 0x45
    mov al, 0x45
    call disincluded_endl_printf
    call append
    ret

_F:
    mov byte [uib], 0x46
    mov al, 0x46
    call disincluded_endl_printf
    call append
    ret

_G:
    mov byte [uib], 0x47
    mov al, 0x47
    call disincluded_endl_printf
    call append
    ret

_H:
    mov byte [uib], 0x48
    mov al, 0x48
    call disincluded_endl_printf
    call append
    ret

_I:
    mov byte [uib], 0x49
    mov al, 0x49
    call disincluded_endl_printf
    call append
    ret

_J:
    mov byte [uib], 0x4A
    mov al, 0x4A
    call disincluded_endl_printf
    call append
    ret

_K:
    mov byte [uib], 0x4B
    mov al, 0x4B
    call disincluded_endl_printf
    call append
    ret

_L:
    mov byte [uib], 0x4C
    mov al, 0x4C
    call disincluded_endl_printf
    call append
    ret

_M:
    mov byte [uib], 0x4D
    mov al, 0x4D
    call disincluded_endl_printf
    call append
    ret

_N:
    mov byte [uib], 0x4E
    mov al, 0x4E
    call disincluded_endl_printf
    call append
    ret

_O:
    mov byte [uib], 0x4F
    mov al, 0x4F
    call disincluded_endl_printf
    call append
    ret

_P:
    mov byte [uib], 0x50
    mov al, 0x50
    call disincluded_endl_printf
    call append
    ret

_Q:
    mov byte [uib], 0x51
    mov al, 0x51
    call disincluded_endl_printf
    call append
    ret

_R:
    mov byte [uib], 0x52
    mov al, 0x52
    call disincluded_endl_printf
    call append
    ret

_S:
    mov byte [uib], 0x53
    mov al, 0x53
    call disincluded_endl_printf
    call append
    ret

_T:
    mov byte [uib], 0x54
    mov al, 0x54
    call disincluded_endl_printf
    call append
    ret

_U:
    mov byte [uib], 0x55
    mov al, 0x55
    call disincluded_endl_printf
    call append
    ret

_V:
    mov byte [uib], 0x56
    mov al, 0x56
    call disincluded_endl_printf
    call append
    ret

_W:
    mov byte [uib], 0x57
    mov al, 0x57
    call disincluded_endl_printf
    call append
    ret

_X:
    mov byte [uib], 0x58
    mov al, 0x58
    call disincluded_endl_printf
    call append
    ret

_Y:
    mov byte [uib], 0x59
    mov al, 0x59
    call disincluded_endl_printf
    call append
    ret

_Z:
    mov byte [uib], 0x5A
    mov al, 0x5A
    call disincluded_endl_printf
    call append
    ret

_0:
    mov byte [uib], 0x30
    mov al, 0x30
    call disincluded_endl_printf
    call append
    ret

_1:
    mov byte [uib], 0x31
    mov al, 0x31
    call disincluded_endl_printf
    call append
    ret

_2:
    mov byte [uib], 0x32
    mov al, 0x32
    call disincluded_endl_printf
    call append
    ret

_3:
    mov byte [uib], 0x33
    mov al, 0x33
    call disincluded_endl_printf
    call append
    ret

_4:
    mov byte [uib], 0x34
    mov al, 0x34
    call disincluded_endl_printf
    call append
    ret

_5:
    mov byte [uib], 0x35
    mov al, 0x35
    call disincluded_endl_printf
    call append
    ret

_6:
    mov byte [uib], 0x36
    mov al, 0x36
    call disincluded_endl_printf
    call append
    ret

_7:
    mov byte [uib], 0x37
    mov al, 0x37
    call disincluded_endl_printf
    call append
    ret

_8:
    mov byte [uib], 0x38
    mov al, 0x38
    call disincluded_endl_printf
    call append
    ret

_9:
    mov byte [uib], 0x39
    mov al, 0x39
    call disincluded_endl_printf
    call append
    ret

_SPC:
    mov byte [uib], 0x20
    mov al, 0x20
    call disincluded_endl_printf
    call append
    ret

_BSP:
    cmp dword [kac], 0
    je key

    dec dword [kac]
    mov esi, [kac]
    mov byte [kal + esi], 0

    sub ebx, 2
    sub dword [global_column], 2
    mov byte [ebx], 0x20
    ret


_ENT: ; dl is the mode
; 1 is the Pencil script
    ; mov dl, 1

    call endl

    mov dl, 1
    cmp dl, 1
    je .m_cil_send

    mov dword [kal], 0
    mov dword [kac], 0
    jmp continue
    ; ret

.m_cil_send:
    mov dl, 0
    call cil_init
    mov dword [kal], 0
    mov dword [kac], 0
    ret

append:
    mov esi, [kac]
    mov al, [uib]
    mov [kal + esi], al
    inc dword [kac]
    ret
