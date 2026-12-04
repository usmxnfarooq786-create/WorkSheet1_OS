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

![Task1_2 output](Task1_2.png)

I entered 5 and 7 and it printed "The sum of 5 and 7 is 12", which is correct.

When I first ran this program it read both numbers but then didn't print anything. I found that I had only copied the first half of the slide code, so the adding, printing and the ret instruction were missing. Without ret the program doesn't return back to driver.c properly. After adding the rest of the code from the slide it worked.

## Task 2

The worksheet asks to translate some C programs into assembly, but the C code was not included in the worksheet. Instead I used the C examples from the Control Flow lecture slides, an if/else and a loop, and translated them into full programs. After that I wrote the three programs described in the worksheet.

### task2_if.asm

This is the if/else example from the Control Flow slides. The C version is:

```c
if (eax > 5) {
    result = 10;
} else {
    eax = 20;
    result = eax;
}
```

In assembly there is no if statement, so it is done with cmp and jumps:

```nasm
cmp eax, 5
jle else_part
mov dword [result], 10
jmp end_if
else_part:
mov eax, 20
mov dword [result], eax
end_if:
```

cmp compares eax with 5 and sets the CPU flags. jle then jumps to else_part if eax is less than or equal to 5. This is the opposite of the C condition, because in assembly you jump away when the condition is false. The jmp end_if is needed so the if part doesn't carry on into the else part.

To test both branches I ran the program twice with different values of eax.

With eax = 7 (7 > 5, so the if part runs) it prints 10:

(paste screenshot here)

With eax = 2 (2 is not > 5, so the else part runs) it prints 20:

(paste screenshot here)

Both results are correct, so both paths of the if/else work.

### task2_loop.asm

This is the loop example from the Control Flow slides. It adds up the numbers from 10 down to 1. In C it would be:

```c
sum = 0;
for (i = 10; i > 0; i--) {
    sum += i;
}
```

Assembly has no for loop, so it is made from a label, a cmp, and jumps:

```nasm
mov eax, 0
mov ecx, 10
loop_start:
cmp ecx, 0
jle loop_end
add eax, ecx
dec ecx
jmp loop_start
loop_end:
```

eax holds the sum and ecx is the counter i. Each time round, cmp checks if ecx has reached 0, and jle leaves the loop if it has. Otherwise ecx is added to the sum, dec takes 1 off the counter, and jmp goes back to the top.

![loop outcome ](image-1.png)

The output is 55, which is correct because 10 + 9 + 8 + ... + 1 = 55.

### task2_welcome.asm

This program asks the user for their name and how many times to print a welcome message. The number has to be greater than 50 and less than 100, so the valid numbers are 51 to 99. If the number is outside this range an error message is printed instead.

The asm_io library only has read_char for reading text, which reads one character at a time. So to read the name I used a loop that keeps reading characters and storing them until the user presses Enter (ASCII code 10):

```nasm
read_name_loop:
call read_char
cmp al, 10
je name_done
mov [name + esi], al
inc esi
jmp read_name_loop
name_done:
mov byte [name + esi], 0
```

esi counts how many letters have been stored. After the loop a 0 is added to the end of the name, because print_string needs a 0 to know where the string ends.

To check the number is in range I used two comparisons:

```nasm
cmp eax, 50
jle too_small
cmp eax, 100
jge too_big
```

If the number is 50 or less it jumps to the too small error, and if it is 100 or more it jumps to the too big error. If neither jump happens the number is valid and the welcome message is printed in a loop. I also printed a line number at the start of each message so it is easy to check it printed the right number of times.

#### Testing

Normal value, 60. It printed 60 messages:
![welcome output 1](image.png)

Boundary value, 50. This is not greater than 50, so the error is shown:

![welcome output 2](image-2.png)

Boundary value, 100. This is not less than 100, so the error is shown:

![welcome output 3](image-3.png)

Lowest valid value, 51. It printed 51 messages:

![welcome output 4](image-4.png)

Highest valid value, 99. It printed 99 messages:

![welcome output 5 ](image-5.png)

All five tests gave the expected result. Testing 50, 51, 99 and 100 shows that the boundaries are correct, so values right on the edge are handled properly.

### task2_array.asm

This program makes an array of 100 numbers, fills it with the numbers 1 to 100, and then adds them all up.

The array is made in the .bss section. I used %define for the size so the number 100 is only written once:

```nasm
%define SIZE 100
array resd SIZE
```

resd reserves double words, which are 4 bytes each, so the array is 400 bytes.

To fill the array I used a loop with ecx as the index:

```nasm
mov eax, ecx
inc eax
mov [array + ecx*4], eax
```

Because each element is 4 bytes, element i is at the address array + i*4. This is how array[i] works in assembly. The value stored is i + 1, so the array holds 1 to 100.

A second loop then goes through the array and adds each element to the total:

```nasm
add eax, [array + ecx*4]
```

![output](image-6.png)

The output is 5050, which is correct because 1 + 2 + ... + 100 = 5050.

### task2_range.asm

This program extends task2_array. It fills the same array, then asks the user for a start and end position and adds up only that part of the array.

The range is checked before doing the sum. It is valid only if start is at least 1, end is at most 100, and start is not bigger than end:

```nasm
cmp eax, 1
jl invalid
cmp ebx, SIZE
jg invalid
cmp eax, ebx
jg invalid
```

The user types positions from 1 to 100, but the array index starts at 0, so position start is array[start - 1]. This is why 1 is taken off before the loop:

```nasm
mov ecx, eax
dec ecx
```

#### Testing

Range 1 to 10. Expected 55:

![output](image-7.png)

Range 1 to 100, the whole array. Expected 5050, the same as task2_array:

![output](image-8.png)

Range 50 to 50, a single element. Expected 50:

![output](image-9.png)

Start of 0, below the minimum. Expected error:

![output](image-10.png)

Start bigger than end, 10 to 5. Expected error:

![output](image-11.png)

End of 101, above the maximum. Expected error:

![output](image-12.png)

All six tests gave the expected result. The valid tests show the sum is correct for a small range, the full array and a single element, and the invalid tests show each of the three checks works.

## Task 3

For this task I made a Makefile in the main folder of the repo, so all the programs can be built with one command instead of typing the nasm and gcc commands for each one.

Each rule has a target, the files it needs, and the command to build it. For example:

```makefile
src/task1: src/task1.o src/driver.o src/asm_io.o
	gcc -m32 src/driver.o src/task1.o src/asm_io.o -o src/task1

src/task1.o: src/task1.asm
	nasm -f elf -I src/ src/task1.asm -o src/task1.o
```

The first rule links the program, and the second rule assembles the .asm file into a .o file. There is a rule like this for every program.

The all rule is at the top, so it is the default when you just type make, and it builds every program. The clean rule deletes all the .o files and executables. .PHONY tells make that all and clean are not real files.

When I first ran make I got an error saying it could not find asm_io.inc. This was because make runs from the main folder, but asm_io.inc is in src, and nasm looks for include files in the folder it is run from. I fixed it by adding -I src/ to the nasm commands, which tells nasm to also look in src.

#### Testing

make clean deletes everything, then make builds all the programs from nothing:

![output](image-13.png)

Running make again straight away does nothing, because nothing has changed:

![output](image-14.png)

After changing only task1.asm, make only rebuilds task1 and leaves the other programs alone:

![output](image-15.png)

This shows make only rebuilds what has changed, by comparing the file times.

## Problems and Fixes

- task1_2 read both numbers but printed nothing. Only half of the slide code had been copied, so there was no adding, printing or ret. Adding the rest of the code fixed it.
- nasm could not find a file I had made. The file had been created in the main folder instead of src, so I moved it into src with mv.
- make could not find asm_io.inc, because nasm looks for include files in the folder it is run from. Adding -I src/ fixed it.

## Conclusion

This worksheet helped me understand how assembly works at a low level, especially how registers and memory are used, the difference between an address and a value, and how if statements and loops are built from cmp and jumps. I also learned how to call assembly from C and how a Makefile builds programs automatically. This will be useful for Worksheet 2, where these skills are used to start building an operating system.

## Acknowledgements

- task1.asm and task1_2.asm are from the week 8 lecture slides (slides 18 and 22).
- task2_if.asm and task2_loop.asm are based on the examples in the Control Flow lecture slides.
- asm_io.asm, asm_io.inc and driver.c were provided on Blackboard and in the worksheet.
- I used the PC Assembly Language book (Paul Carter) for reference.
- I used Claude (AI) to help explain the concepts, help write the Task 2 programs and the Makefile.