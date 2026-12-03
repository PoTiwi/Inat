; test when i wanna do

test_bs:
    mov al, 0x42
    call disincluded_endl_printf
    mov al, 0x42
    call disincluded_endl_printf

    mov al, 0x42
    call printf
