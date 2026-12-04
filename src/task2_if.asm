%include "asm_io.inc"

segment .bss
    result  resd 1              ; space for one 32-bit int (like: int result;)

segment .text
    global asm_main
asm_main:
    pusha                       ; save registers

    ; ---- C: if (eax > 5) result = 10; else { eax = 20; result = eax; } ----
    mov eax, 7                 ; eax = 2
    cmp eax, 5                  ; compare eax with 5 (sets the CPU flags)
    jle else_part               ; if eax <= 5, jump to the else part

    mov dword [result], 10      ; IF part: result = 10
    jmp end_if                  ; skip over the else part

else_part:
    mov eax, 20                 ; ELSE part: eax = 20
    mov dword [result], eax     ; result = eax

end_if:
    mov eax, [result]           ; load result so we can print it
    call print_int              ; print it
    call print_nl               ; new line

    popa                        ; restore registers
    mov eax, 0                  ; return 0 to driver.c
    ret