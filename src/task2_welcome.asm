%include "asm_io.inc"

segment .data
    prompt_name db "Enter your name: ", 0
    prompt_num  db "How many times to welcome you (51-99)? ", 0
    welcome     db ": Welcome, ", 0
    err_small   db "Error: number too small (must be greater than 50).", 0
    err_big     db "Error: number too large (must be less than 100).", 0

segment .bss
    name    resb 64             ; room for 63 letters + the 0 at the end
    count   resd 1              ; how many times to print

segment .text
    global asm_main
asm_main:
    pusha

    ; ---------- 1. read the name, one character at a time ----------
    mov eax, prompt_name
    call print_string
    mov esi, 0                  ; esi = how many letters stored so far

read_name_loop:
    call read_char              ; one character -> al
    cmp al, 10                  ; was it Enter (newline)?
    je name_done                ; yes -> name finished
    cmp eax, -1                 ; end of input? (safety check)
    je name_done
    cmp esi, 63                 ; buffer full?
    jge read_name_loop          ;   yes -> ignore extra letters
    mov [name + esi], al        ; store letter at name[esi]
    inc esi                     ; esi++
    jmp read_name_loop

name_done:
    mov byte [name + esi], 0    ; put 0 at the end so print_string knows where to stop

    ; ---------- 2. read the number ----------
    mov eax, prompt_num
    call print_string
    call read_int               ; number -> eax
    mov [count], eax

    ; ---------- 3. check 50 < count < 100 ----------
    cmp eax, 50
    jle too_small               ; if count <= 50 -> error
    cmp eax, 100
    jge too_big                 ; if count >= 100 -> error

    ; ---------- 4. print the welcome count times ----------
    mov edi, 1                  ; edi = line number, starts at 1
print_loop:
    mov eax, edi
    call print_int              ; print line number
    mov eax, welcome
    call print_string           ; ": Welcome, "
    mov eax, name
    call print_string           ; the name
    call print_nl
    inc edi                     ; next line number
    cmp edi, [count]
    jle print_loop              ; keep going while edi <= count
    jmp done

too_small:
    mov eax, err_small
    call print_string
    call print_nl
    jmp done

too_big:
    mov eax, err_big
    call print_string
    call print_nl

done:
    popa
    mov eax, 0
    ret