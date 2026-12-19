#
# Makefile for building the dependencies of Ipe in emscripten/wasm
#

IPEDEPS ?= $(shell pwd)/emscripten

subdirs = \
	libpng \
	freetype \
	pixman \
	cairo \
	lua \
	spiro \
	gsl

.PHONY: setup $(subdirs)

all: $(subdirs)

setup:
	mkdir -p $(IPEDEPS)/bin
	mkdir -p $(IPEDEPS)/lib
	mkdir -p $(IPEDEPS)/include
	embuilder build zlib
	embuilder build libjpeg

$(subdirs):
	$(MAKE) --directory=$@ $(GOAL)

clean:
	rm -fr $(IPEDEPS)
	$(MAKE)	GOAL=clean

clean-staging:
	rm -fr libpng/libpng
	rm -fr freetype/freetype
	rm -fr pixman/pixman
	rm -fr cairo/cairo
	rm -fr lua/lua
	rm -fr spiro/libspiro
	rm -fr gsl/gsl
