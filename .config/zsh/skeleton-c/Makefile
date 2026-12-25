
CC			:= gcc
STD			?= -std=c11

SRC_DIR		:= source
BLD_DIR		:= build

# Installation directories
DESTDIR		?=
PREFIX		?= /usr/local
BINDIR		?= $(PREFIX)/bin
INSTALL		?= install

OPT			?= -Og
DBG			?= -g3 -fno-omit-frame-pointer

WARN		:= \
	-Wall -Wextra -Wpedantic \
	-Wshadow -Wformat=2 -Wconversion -Wsign-conversion \
	-Wnull-dereference -Wdouble-promotion -Wimplicit-fallthrough

SANITIZE	?= -fsanitize=address,undefined
SAN_FLAGS	:= $(if $(SANITIZE),$(SANITIZE) -fno-sanitize-recover=all,)

PKG_CONFIG	?= pkg-config
PKGS		:= lua5.1 sdl3

PKG_CFLAGS	:= $(shell $(PKG_CONFIG) --cflags $(PKGS))
PKG_LIBS	:= $(shell $(PKG_CONFIG) --libs $(PKGS))

CPPFLAGS	?= -Iinclude
CPPFLAGS	+= -MMD -MP $(PKG_CFLAGS)
CFLAGS		?= $(STD) $(OPT) $(DBG) $(WARN) $(SAN_FLAGS)
LDFLAGS		?= $(SAN_FLAGS)
LDLIBS		?=
LDLIBS		+= $(PKG_LIBS)

SRCS		:= ${shell find ${SRC_DIR} -name '*.c'}
OBJS		:= ${patsubst ${SRC_DIR}/%.c, ${BLD_DIR}/%.c.o, ${SRCS}}
DEPS		:= $(OBJS:.o=.d)

TARGET		:= ${BLD_DIR}/main
BIN_NAME	:= main

.PHONY: all clean debug-o0 tsan release check-deps cdb install release-install uninstall

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $(CPPFLAGS) $(OBJS) -o $@ $(LDFLAGS) $(LDLIBS)

${BLD_DIR}/%.c.o: ${SRC_DIR}/%.c
	@mkdir -p ${dir $@}
	$(CC) $(CFLAGS) $(CPPFLAGS) -c $< -o $@

install: $(TARGET)
	$(INSTALL) -d $(DESTDIR)$(BINDIR)
	$(INSTALL) -m 755 $(TARGET) $(DESTDIR)$(BINDIR)/$(BIN_NAME)

# Builds a clean release binary and installs it
release-install:
	$(MAKE) release
	$(MAKE) install

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/$(BIN_NAME)

check-deps:
	$(PKG_CONFIG) --exists --print-errors $(PKGS)

# Quick override for gdb when variables get optimized out
debug-o0:
	$(MAKE) OPT=-O0

# Separate target because ThreadSan cannot share a binary with AddressSan
tsan:
	$(MAKE) clean
	$(MAKE) SANITIZE=-fsanitize=thread,undefined

# Optimized release build without debug info or sanitizers
release:
	$(MAKE) clean
	$(MAKE) OPT="-O2 -DNDEBUG" DBG="" SANITIZE="" LDFLAGS="-s"

cdb:
	bear -- $(MAKE) -B

clean:
	rm -rf ${BLD_DIR}

-include $(DEPS)
