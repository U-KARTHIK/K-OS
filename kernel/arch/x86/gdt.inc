
; K-OS Global Descriptor Table

gdt_start:

; Entry 0: Null descriptor
gdt_null:
    dq 0

; Entry 1: 32-bit Code segment
gdt_code:
    dw 0xFFFF
    dw 0x0000
    db 0x00
    db 10011010b
    db 11001111b
    db 0x00

; Entry 2: 32-bit Data segment
gdt_data:
    dw 0xFFFF
    dw 0x0000
    db 0x00
    db 10010010b
    db 11001111b
    db 0x00

gdt_end:

; GDT Descriptor
gdt_descriptor:
    dw gdt_end - gdt_start - 1
    dd gdt_start

; Segment selectors
CODE_SEG equ 0x08
DATA_SEG equ 0x10
