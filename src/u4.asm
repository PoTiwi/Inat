; function stuff based on executing

execute_on_next_input:
    ret

_execute_on_os_begin:
    ; mov esi, text
    ; call printf
    ret

test_bs:
    mov al, 'A'
    call disincluded_endl_printf
    mov al, 'A'
    call disincluded_endl_printf

    mov al, 'A'
    call single_char_printf
