CC := gcc
CFLAGS := -Wall -Wextra -std=c11
TARGET := parking_manager
SRCS := main.c menu.c func.c

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(SRCS) estruturas.h funcoes.h menu.h
	$(CC) $(CFLAGS) $(SRCS) -o $(TARGET)

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(TARGET) $(TARGET).exe
