%include "asm_io.inc"
%define SIZE 100

segment .data
    prompt_start db "Enter start of range (1-100): ", 0
    prompt_end   db "Enter end of range (1-100): ", 0
    err_range    db "Error: invalid range. Need 1 <= start <= end <= 100.", 0
    msg1         db "Sum of array from ", 0
    msg2         db " to ", 0
    msg3         db " is ", 0

segment .bss
    array       resd SIZE       ; int array[100];
    range_start resd 1
    range_end   resd 1

segment .text
    global asm_main
asm_main:
    pusha

    ; ---------- 1. fill array with 1..100 (same as task2_array) ----------
    mov ecx, 0
fill_loop:
    cmp ecx, SIZE
    jge fill_done
    mov eax, ecx
    inc eax
    mov [array + ecx*4], eax    ; array[i] = i + 1
    inc ecx
    jmp fill_loop
fill_done:

    ; ---------- 2. ask for the range ----------
    mov eax, prompt_start
    call print_string
    call read_int
    mov [range_start], eax

    mov eax, prompt_end
    call print_string
    call read_int
    mov [range_end], eax

    ; ---------- 3. check the range is valid ----------
    mov eax, [range_start]
    mov ebx, [range_end]
    cmp eax, 1
    jl invalid                  ; start < 1      -> error
    cmp ebx, SIZE
    jg invalid                  ; end > 100      -> error
    cmp eax, ebx
    jg invalid                  ; start > end    -> error

    ; ---------- 4. sum array[start-1] .. array[end-1] ----------
    mov ecx, eax
    dec ecx                     ; index = start - 1
    mov esi, 0                  ; sum = 0
sum_loop:
    cmp ecx, ebx                ; stop when index reaches end
    jge sum_done
    add esi, [array + ecx*4]    ; sum += array[index]
    inc ecx
    jmp sum_loop
sum_done:

    ; ---------- 5. print "Sum of array from X to Y is Z" ----------
    mov eax, msg1
    call print_string
    mov eax, [range_start]
    call print_int
    mov eax, msg2
    call print_string
    mov eax, [range_end]
    call print_int
    mov eax, msg3
    call print_string
    mov eax, esi
    call print_int
    call print_nl
    jmp done

invalid:
    mov eax, err_range
    call print_string
    call print_nl

done:
    popa
    mov eax, 0
    ret