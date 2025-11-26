PLATFORM_CPP_DEFINES ?= 
ifndef PLATFORM
UNAME_S := $(shell uname -s 2>/dev/null || echo Unknown)
ifneq (,$(findstring CYGWIN,$(UNAME_S)))
PLATFORM := unix
PLATFORM_CPP_DEFINES := -D_POSIX_C_SOURCE=200809L 
else ifeq ($(OS),Windows_NT)
PLATFORM := win32
else ifneq (,$(findstring mingw,$(CC)))
PLATFORM := win32
else ifeq ($(UNAME_S),Linux)
PLATFORM := unix
else ifeq ($(UNAME_S),Darwin)
PLATFORM := mac
else
PLATFORM := unix
endif
endif # !defined(PLATFORM)

ifeq ($(PLATFORM),win32)
    BOCFEL_PLATFORM := win32
    GLULXE_OSFLAG := -DOS_WINDOWS
else ifeq ($(PLATFORM),mac)
    BOCFEL_PLATFORM := unix
    GLULXE_OSFLAG := -DOS_MAC
else ifeq ($(PLATFORM),dos)
    BOCFEL_PLATFORM := dos
    GLULXE_OSFLAG := -DOS_UNIX
else
    BOCFEL_PLATFORM := unix
    GLULXE_OSFLAG := -DOS_UNIX
endif

EXTRA_DEFINES ?= -DDETERMINISTIC

SUBDIRS = remglk glulxe bocfel tads
.PHONY: all $(SUBDIRS) clean remglk_makeinclude remglk_clean glulxe_clean bocfel_clean tads_clean
all: $(SUBDIRS)
clean: remglk_clean glulxe_clean bocfel_clean tads_clean

remglk_clean:
	$(MAKE) -C remglk clean
remglk_makeinclude: # We need this for Glulxe's make clean to work.
	$(MAKE) -C remglk Make.remglk
glulxe_clean: remglk_makeinclude
	$(MAKE) -C glulxe clean
bocfel_clean:
	$(MAKE) -C bocfel clean
tads_clean:
	$(MAKE) -C tads clean

remglk:
	$(MAKE) -C remglk
glulxe: remglk
	$(MAKE) -C glulxe OSFLAG=$(GLULXE_OSFLAG) EXTRA_DEFINES=$(EXTRA_DEFINES)
bocfel: remglk
	$(MAKE) -C bocfel PLATFORM=$(BOCFEL_PLATFORM) PLATFORM_CPP_DEFINES=$(PLATFORM_CPP_DEFINES) EXTRA_DEFINES=$(EXTRA_DEFINES)
tads: remglk
	$(MAKE) -C tads EXTRA_DEFINES=$(EXTRA_DEFINES)
