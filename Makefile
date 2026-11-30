CC     = gcc
CFLAGS = -Wall -Wextra

all: process_creation output_program simple_program

process_creation: src/process_creation.c
	$(CC) $(CFLAGS) $< -o $@

output_program: src/file1.c src/file2.c
	$(CC) $(CFLAGS) $^ -o $@

simple_program: src/simple_program.c
	$(CC) $(CFLAGS) $< -o $@

run: all
	./process_creation
	./output_program
	./simple_program
	ldd simple_program

clean:
	rm -f process_creation output_program simple_program

.PHONY: all run clean
