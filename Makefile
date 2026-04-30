ASM     = nasm
ASMFLAGS= -f elf64
LD      = ld

SRC     = src
OBJ     = obj
BIN     = bin

SRCS    = $(SRC)/main.asm $(SRC)/analyze.asm $(SRC)/output.asm $(SRC)/data.asm
OBJS    = $(patsubst $(SRC)/%.asm, $(OBJ)/%.o, $(SRCS))

all: dirs $(BIN)/passcheck

dirs:
	@mkdir -p $(OBJ) $(BIN)

$(BIN)/passcheck: $(OBJS)
	$(LD) $^ -o $@

$(OBJ)/%.o: $(SRC)/%.asm
	$(ASM) $(ASMFLAGS) $< -o $@

clean:
	rm -rf $(OBJ) $(BIN)

.PHONY: all clean dirs
