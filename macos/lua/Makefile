#
# Compile and install lua
#

include ../common.mak

.PHONY: all clean

all:
	tar xzvf ../../pkg/lua-*.tar.gz
	mv lua-* lua
	cd lua && $(MAKE) macosx \
		ALL=a \
		CC=cc \
		MYCFLAGS="$(OSXTARGET)" \
		MYLDFLAGS="$(OSXTARGET) -dynamiclib -Wl,-dylib_install_name,@executable_path/../Frameworks/liblua55.dylib" \
		LUA_A=liblua55.dylib \
		AR='$$(CC) $$(LDFLAGS) -o' \
		RANLIB=echo
	cp lua/src/liblua55.dylib $(IPEDEPS)/lib
	mkdir -p $(IPEDEPS)/include/lua
	cd lua/src && cp lua.h luaconf.h lualib.h lauxlib.h $(IPEDEPS)/include/lua
	cd $(IPEDEPS)/lib && \
		$(NAMETOOL) -id @executable_path/../Frameworks/liblua55.dylib liblua55.dylib

clean:
	rm -fr lua
