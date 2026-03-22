COMPILER ?= arm-none-eabi-gcc
ARCHIVER ?= arm-none-eabi-ar

CP=cp
RM=rm -rf

COMPILER_FLAGS=-c
EXTRA_COMPILER_FLAGS=
LIB=libxil.a

RELEASEDIR=../../../lib
INCLUDEDIR=../../../include
INCLUDES=-I. -I$(INCLUDEDIR)

# Proper wildcard expansion
INCLUDEFILES=$(wildcard *.h)
LIBSOURCES=$(wildcard *.c)
OUTS=$(LIBSOURCES:.c=.o)

libs:
	@echo Compiling mlp_accel...
	$(COMPILER) $(COMPILER_FLAGS) $(EXTRA_COMPILER_FLAGS) $(INCLUDES) $(LIBSOURCES)
	$(ARCHIVER) rcs $(RELEASEDIR)/$(LIB) $(OUTS)
	$(MAKE) clean

include:
	$(CP) $(INCLUDEFILES) $(INCLUDEDIR)

clean:
	$(RM) $(OUTS)