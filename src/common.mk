TARGET = tamatool

LIB_FOLDER = lib
LIB_SRCS = $(LIB_FOLDER)/tamalib.c $(LIB_FOLDER)/cpu.c $(LIB_FOLDER)/hw.c

# Speed up the emulation using the OP codes lookup table (4 KB is not a concern here)
CFLAGS += -DOP_LOOKUP_TABLE=1

SRCS = tamatool.c program.c image.c state.c mem_edit.c
SRCS += $(LIB_SRCS)
OBJECTS = $(SRCS:.c=.o)
