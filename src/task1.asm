%include "asm_io.inc"    ; provides the I/O functions
segment .data
    integer1    dd 15        ; first int
    integer2    dd 6         ; second int

segment .bss
    result      resd 1       ; result

segment .text
    global asm_main
asm_main:
    enter 0,0
    pusha
    mov eax, [integer1]      ; eax = int1
    add eax, [integer2]      ; eax = int1 + int2
    mov [result], eax        ; result = int1 + int2

    call print_int    ; prints the answer
    call print_nl     ; moves to a new line

    popa
    mov eax, 0
    leave
    ret
