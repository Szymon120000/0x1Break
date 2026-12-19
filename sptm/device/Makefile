# Host-side build for the SPTM device-side C skeleton.
# Strict C11, no OS kernel headers, no assembly.

CC = gcc
CFLAGS ?= -std=c11 -Wall -Wextra -Werror -pedantic -O2
CPPFLAGS ?= -Iinclude

# Theos puts an Apple-target as/ld first in PATH in this workspace.  Use the
# host binutils directory when present so the host gcc can assemble and link.
HOST_BINUTILS ?= /usr/bin
ifneq ($(wildcard $(HOST_BINUTILS)/as),)
TOOLCHAIN_FLAGS := -B$(HOST_BINUTILS)
else
TOOLCHAIN_FLAGS :=
endif

BUILD_DIR := build
TARGET := $(BUILD_DIR)/test_sptm_device

SRCS := \
	src/sptm_krw.c \
	src/sptm_profile.c \
	src/sptm_fill.c \
	src/sptm_probe.c \
	src/sptm_exploit.c \
	src/sptm_adapter_0x1break.c
TEST_SRCS := tests/test_sptm_device.c

.PHONY: all test clean

all: test

$(TARGET): $(SRCS) $(TEST_SRCS) $(wildcard include/*.h)
	@mkdir -p $(BUILD_DIR)
	$(CC) $(TOOLCHAIN_FLAGS) $(CPPFLAGS) $(CFLAGS) -o $@ $(SRCS) $(TEST_SRCS)

test: $(TARGET)
	./$(TARGET)

clean:
	rm -rf $(BUILD_DIR)
