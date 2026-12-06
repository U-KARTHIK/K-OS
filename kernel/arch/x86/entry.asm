
bits 16
org 0x8000

start:
    cli

    ; Initialize real-mode segments and stack
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00

    ; Load the GDT
    lgdt [gdt_descriptor]

    ; Enable protected mode
    mov eax, cr0
    or eax, 1
    mov cr0, eax

    ; Far jump into 32-bit code
    jmp CODE_SEG:protected_mode_start

bits 32

protected_mode_start:
    cld
    ; Initialize 32-bit data segments
    mov ax, DATA_SEG
    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    mov ss, ax

    ; Initialize 32-bit stack
    mov esp, 0x90000

    ; Print directly to VGA text memory
    mov edi, 0xB8000
    mov esi, protected_message

print_loop:
    lodsb
    test al, al
    jz halt

    mov ah, 0x0F
    mov [edi], ax
    add edi, 2
    jmp print_loop

halt:
    cli
    hlt
    jmp halt

protected_message:
    db "K-OS: Protected Mode Activated!", 0

; Include our GDT definitions
%include "kernel/arch/x86/gdt.inc"
