bits 16
org 0x8000

kernel_start:
    mov si, kernel_message
    call print_string

halt:
    hlt
    jmp halt

print_string:
    lodsb
    test al, al
    jz print_done

    mov ah, 0x0E
    int 0x10
    jmp print_string

print_done:
    ret

kernel_message:
    db "Welcome to K-OS Kernel!", 0
