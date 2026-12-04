all: src/task1 src/task1_2 src/task2_if src/task2_loop src/task2_welcome src/task2_array src/task2_range

src/task1: src/task1.o src/driver.o src/asm_io.o
	gcc -m32 src/driver.o src/task1.o src/asm_io.o -o src/task1

src/task1_2: src/task1_2.o src/driver.o src/asm_io.o
	gcc -m32 src/driver.o src/task1_2.o src/asm_io.o -o src/task1_2

src/task2_if: src/task2_if.o src/driver.o src/asm_io.o
	gcc -m32 src/driver.o src/task2_if.o src/asm_io.o -o src/task2_if

src/task2_loop: src/task2_loop.o src/driver.o src/asm_io.o
	gcc -m32 src/driver.o src/task2_loop.o src/asm_io.o -o src/task2_loop

src/task2_welcome: src/task2_welcome.o src/driver.o src/asm_io.o
	gcc -m32 src/driver.o src/task2_welcome.o src/asm_io.o -o src/task2_welcome

src/task2_array: src/task2_array.o src/driver.o src/asm_io.o
	gcc -m32 src/driver.o src/task2_array.o src/asm_io.o -o src/task2_array

src/task2_range: src/task2_range.o src/driver.o src/asm_io.o
	gcc -m32 src/driver.o src/task2_range.o src/asm_io.o -o src/task2_range

src/task1.o: src/task1.asm
	nasm -f elf -I src/ src/task1.asm -o src/task1.o

src/task1_2.o: src/task1_2.asm
	nasm -f elf -I src/ src/task1_2.asm -o src/task1_2.o

src/task2_if.o: src/task2_if.asm
	nasm -f elf -I src/ src/task2_if.asm -o src/task2_if.o

src/task2_loop.o: src/task2_loop.asm
	nasm -f elf -I src/ src/task2_loop.asm -o src/task2_loop.o

src/task2_welcome.o: src/task2_welcome.asm
	nasm -f elf -I src/ src/task2_welcome.asm -o src/task2_welcome.o

src/task2_array.o: src/task2_array.asm
	nasm -f elf -I src/ src/task2_array.asm -o src/task2_array.o

src/task2_range.o: src/task2_range.asm
	nasm -f elf -I src/ src/task2_range.asm -o src/task2_range.o

src/asm_io.o: src/asm_io.asm
	nasm -f elf -I src/ src/asm_io.asm -o src/asm_io.o

src/driver.o: src/driver.c
	gcc -m32 -c src/driver.c -o src/driver.o

clean:
	rm -f src/*.o src/task1 src/task1_2 src/task2_if src/task2_loop src/task2_welcome src/task2_array src/task2_range

.PHONY: all clean