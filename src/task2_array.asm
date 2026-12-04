%include "asm_io.inc"
%define SIZE 100

segment .data
    msg     db "Sum of array (1 to 100): ", 0

segment .bss
    array   resd SIZE           ; int array[100];  (100 x 4 bytes)

segment .text
    global asm_main
asm_main:
    pusha

    ; ---- C: for (i = 0; i < SIZE; i++) array[i] = i + 1; ----
    mov ecx, 0                  ; i = 0
fill_loop:
    cmp ecx, SIZE
    jge fill_done               ; if i >= 100, stop
    mov eax, ecx
    inc eax                     ; eax = i + 1
    mov [array + ecx*4], eax    ; array[i] = i + 1
    inc ecx                     ; i++
    jmp fill_loop
fill_done:

    ; ---- C: sum = 0; for (i = 0; i < SIZE; i++) sum += array[i]; ----
    mov eax, 0                  ; sum = 0
    mov ecx, 0                  ; i = 0
sum_loop:
    cmp ecx, SIZE
    jge sum_done
    add eax, [array + ecx*4]    ; sum += array[i]
    inc ecx
    jmp sum_loop
sum_done:

    mov ebx, eax                ; keep the sum safe in ebx
    mov eax, msg
    call print_string
    mov eax, ebx                ; put sum back in eax to print it
    call print_int
    call print_nl

    popa
    mov eax, 0
    ret