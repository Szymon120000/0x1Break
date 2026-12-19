# Host-side SPTM GAPF static-semantics model.
# Strict C11.  This builds and runs host test binaries only; it contains no
# device code, kernel headers, or live kernel access.

CC ?= gcc
CFLAGS ?= -std=c11 -Wall -Wextra -Werror -pedantic -O2
SAN_CFLAGS ?= -std=c11 -Wall -Wextra -Werror -pedantic -O1 -g \
	-fsanitize=address,undefined -fno-sanitize-recover=all \
	-fno-omit-frame-pointer
CPPFLAGS ?= -Iinclude

# Theos can put an Apple-target as/ld first in PATH.  Prefer the host
# binutils directory when present so host GCC assembles/links normally.
HOST_BINUTILS ?= /usr/bin
ifneq ($(wildcard $(HOST_BINUTILS)/as),)
TOOLCHAIN_FLAGS := -B$(HOST_BINUTILS)
else
TOOLCHAIN_FLAGS :=
endif

BUILD_DIR := build
TARGET := $(BUILD_DIR)/test_gapf_model
SAN_TARGET := $(BUILD_DIR)/test_gapf_model_san

SRCS := \
	src/sptm_fill.c \
	src/sptm_krw.c \
	src/sptm_sim_mem.c \
	src/sptm_gapf_model.c
TEST_SRCS := tests/test_gapf_model.c

.PHONY: all test test-san clean

all: test test-san

$(TARGET): $(SRCS) $(TEST_SRCS) $(wildcard include/*.h)
	@mkdir -p $(BUILD_DIR)
	$(CC) $(TOOLCHAIN_FLAGS) $(CPPFLAGS) $(CFLAGS) -o $@ $(SRCS) $(TEST_SRCS)

$(SAN_TARGET): $(SRCS) $(TEST_SRCS) $(wildcard include/*.h)
	@mkdir -p $(BUILD_DIR)
	$(CC) $(TOOLCHAIN_FLAGS) $(CPPFLAGS) $(SAN_CFLAGS) -o $@ $(SRCS) $(TEST_SRCS)

test: $(TARGET)
	./$(TARGET)

test-san: $(SAN_TARGET)
	ASAN_OPTIONS=detect_leaks=1 UBSAN_OPTIONS=halt_on_error=1:print_stacktrace=1 \
		./$(SAN_TARGET)

clean:
	rm -rf $(BUILD_DIR)
