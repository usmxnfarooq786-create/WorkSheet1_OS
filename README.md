# UFCFWK-15-2 Operating Systems - Worksheet 1: An Echo of Assembler

Name: Usman Farooq
Student ID: 25021792

## Introduction

This repository contains my work for Worksheet 1 of the Operating Systems module. The aim of this worksheet was to learn the basics of x86 assembly using NASM, before building a simple operating system in Worksheet 2.

I wrote several 32-bit assembly programs which are called from a small C program, driver.c. The programs cover reading input and printing output with the asm_io library, turning C if statements and loops into assembly using cmp and jump instructions, and using arrays in memory. I also made a Makefile so all the programs can be built with one command.

All the work was done and tested on the university server csctcloud.uwe.ac.uk.

## Repository Structure

```
WorkSheet1_Os/
    README.md
    Makefile
    .gitignore
    src/
        driver.c
        asm_io.asm
        asm_io.inc
        task1.asm
        task1_2.asm
        task2_if.asm
        task2_loop.asm
        task2_welcome.asm
        task2_array.asm
        task2_range.asm
```

- src contains all the assembly files, driver.c and the asm_io files from Blackboard.
- Makefile builds all the programs.
- .gitignore stops the .o files and executables from being uploaded, because they can be rebuilt with make.

## How to Build and Run

To build everything, run this from the main WorkSheet1_Os folder:

```bash
make
```

To delete all the built files:

```bash
make clean
```

To run a program, for example:

```bash
./src/task1
```

The programs are 32-bit but the server is 64-bit, so gcc uses -m32 and nasm uses -f elf to make 32-bit files.

When linking, there are some warnings like "missing .note.GNU-stack section" and "creating DT_TEXTREL in a PIE". These are only warnings and the programs still build and run correctly.

## Task 1

### task1.asm

This program is from slide 18 of the week 8 lecture. It adds two numbers that are stored in memory and prints the answer. The numbers are in the .data section and the answer is saved in the .bss section. driver.c calls asm_main, which runs the code.

```nasm
mov eax, [integer1]
add eax, [integer2]
mov [result], eax
call print_int
```

The square brackets mean the value stored at that memory address, not the address itself. print_int prints whatever is in eax, so the answer has to be in eax before calling it.

![Task 1 output](Task_1.png)

The output is 21, which is correct because 15 + 6 = 21.

### task1_2.asm

This program is from slide 22. It asks the user for two numbers using read_int, adds them together and prints the result as a sentence.

```nasm
mov eax, msg1
call print_string
call read_int
mov [integer1], eax
```

For print_string I give it the address of the message, so there are no brackets. For print_int I give it the actual number, so brackets are used when loading the values.

(paste screenshot here)

I entered 5 and 7 and it printed "The sum of 5 and 7 is 12", which is correct.

When I first ran this program it read both numbers but then didn't print anything. I found that I had only copied the first half of the slide code, so the adding, printing and the ret instruction were missing. Without ret the program doesn't return back to driver.c properly. After adding the rest of the code from the slide it worked.