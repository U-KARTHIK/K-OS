
bits 16
org 0x7C00

start:
    ; Initialize segments and stack
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00

    ; Save BIOS boot drive
    mov [boot_drive], dl

    ; Load kernel from sector 2 into 0000:8000
    mov bx, 0x8000
    mov ah, 0x02
    mov al, 1
    mov ch, 0
    mov cl, 2
    mov dh, 0
    mov dl, [boot_drive]

    int 0x13
    jc disk_error

    ; Kernel loaded: transfer execution
    jmp 0x0000:0x8000

disk_error:
    mov si, error_message
    call print_string

halt:
    cli
    hlt
    jmp halt

; Print null-terminated string
print_string:
    lodsb
    test al, al
    jz print_done

    mov ah, 0x0E
    int 0x10
    jmp print_string

print_done:
    ret

boot_drive:
    db 0

error_message:
    db "Kernel disk read failed!", 0

; Pad to 512 bytes
times 510 - ($ - $$) db 0
dw 0xAA55

