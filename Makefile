# Compiler and flags
CC = gcc
CFLAGS = -Wall -g -Iinclude

# Source and binary paths
SRC = src/main.c src/shell.c src/execute.c
OBJ = $(SRC:.c=.o)
BIN = bin/myshell

# Default target
all: $(BIN)

$(BIN): $(OBJ)
	mkdir -p bin
	$(CC) $(CFLAGS) -o $(BIN) $(OBJ)

# Rule for object files
src/%.o: src/%.c
	$(CC) $(CFLAGS) -c -o $@ $<

# Clean target
clean:
	rm -f src/*.o
	rm -rf bin
