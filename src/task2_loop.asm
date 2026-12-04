%include "asm_io.inc"

segment .text
    global asm_main
asm_main:
    pusha                   ; save registers

    ; ---- C: sum = 0; for (i = 10; i > 0; i--) sum += i; ----
    mov eax, 0              ; sum = 0
    mov ecx, 10             ; i = 10

loop_start:
    cmp ecx, 0              ; compare i with 0 (sets flags)
    jle loop_end            ; if i <= 0, leave the loop

    add eax, ecx            ; sum += i
    dec ecx                 ; i--
    jmp loop_start          ; go back and check again

loop_end:
    call print_int          ; print sum (it's already in eax)
    call print_nl

    popa                    ; restore registers
    mov eax, 0              ; return 0 to driver.c
    ret