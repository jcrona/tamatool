TARGET = tamatool

LIB_FOLDER = lib
LIB_SRCS = $(LIB_FOLDER)/tamalib.c $(LIB_FOLDER)/cpu.c $(LIB_FOLDER)/hw.c

BUILD_FOLDER = build

# The version comes from the git tags (vX.Y), e.g. "v1.0" on a tagged commit or "v1.0-3-gabc1234" in between
VERSION := $(shell git describe --tags --always --dirty 2>/dev/null)
ifeq ($(VERSION),)
VERSION := unknown
endif
APP_VERSION := $(patsubst v%,%,$(VERSION))

# Numerical major/minor version, taken from the latest tag (0.0 if there is none)
TAG_VERSION := $(patsubst v%,%,$(shell git describe --tags --abbrev=0 2>/dev/null))
VERSION_MAJOR := $(or $(word 1,$(subst ., ,$(TAG_VERSION))),0)
VERSION_MINOR := $(or $(word 2,$(subst ., ,$(TAG_VERSION))),0)

CFLAGS += -DAPP_VERSION=\"$(APP_VERSION)\"

# Speed up the emulation using the OP codes lookup table (4 KB is not a concern here)
CFLAGS += -DOP_LOOKUP_TABLE=1

SRCS = tamatool.c program.c image.c state.c mem_edit.c
SRCS += $(LIB_SRCS)
OBJECTS = $(SRCS:.c=.o)

# Rules below must not become the default goal of the including Makefile
.DEFAULT_GOAL := all

# Rebuild whatever embeds the version when it changes
$(BUILD_FOLDER)/version.stamp: FORCE
	@mkdir -p $(BUILD_FOLDER)
	@echo '$(APP_VERSION)' | cmp -s - $@ || echo '$(APP_VERSION)' > $@

$(BUILD_FOLDER)/tamatool.o: $(BUILD_FOLDER)/version.stamp

FORCE:

.PHONY: FORCE
