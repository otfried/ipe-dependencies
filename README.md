# ipe-dependencies

This repository contains everything needed to compile the dependencies
needed for Ipe for

- MacOS
- Windows
- web assembly.

There are Github workflows that build package with all dependencies
for each of the platforms.

To build locally, instructions are below.

## Web assembly

One needs to setup the emscripten SDK - just follow the instructions
on https://emscripten.org/, up to activate and set up of the
environment: ``` ./emsdk activate latest source ./emsdk_env.sh ```

Clone this repository:
```
git clone https://github.com/otfried/ipe-dependenciesgit
```

Then compile all libraries one by one:
```
cd wasm
make setup
make libpng
make freetype
make pixman
make cairo
make lua
make spiro
make gsl
#make qhull
```

Archive the libraries and store them safely.
```
tar czvf emscripten.tar.gz emscripten
```

## Notes

* https://mesonbuild.com/Cross-compilation.html
