%include "asm_io.inc"

segment .data
    msg1    db      "Enter a number: ", 0
    msg2    db      "The sum of ", 0
    msg3    db      " and ", 0
    msg4    db      " is ", 0

segment .bss
    integer1    resd    1    ; first integer
    integer2    resd    1    ; second integer
    result      resd    1    ; result

segment .text
    global asm_main
asm_main:

    pusha

    mov eax, msg1        ; note that this is a pointer!
    call print_string
    call read_int        ; read the first integer
    mov [integer1], eax  ; store it in memory

    mov eax, msg1        ; note that this is a pointer!
    call print_string
    call read_int        ; read the second integer
    mov [integer2], eax  ; store it in memory
        mov eax, [integer1]   ; eax = first number
    add eax, [integer2]   ; eax = first + second
    mov [result], eax     ; save the answer

    mov eax, msg2         ; print "The sum of "
    call print_string
    mov eax, [integer1]   ; print first number
    call print_int
    mov eax, msg3         ; print " and "
    call print_string
    mov eax, [integer2]   ; print second number
    call print_int
    mov eax, msg4         ; print " is "
    call print_string
    mov eax, [result]     ; print the answer
    call print_int
    call print_nl         ; new line

    popa                  ; restore registers saved by pusha
    mov eax, 0            ; return 0 to main() in driver.c
    ret                   ; go back to driver.c