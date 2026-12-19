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

## Windows

We compile on Linux or in WSL using the mingw64 toolchain.
```
sudo apt install gcc-mingw-w64-x86-64 g++-mingw-w64-x86-64 \
     mingw-w64-tools meson
```

Clone this repository:
```
git clone https://github.com/otfried/ipe-dependencies.git
```

Setup target (64-bit Windows):
```
export IPECROSS=x86_64
```

Then compile all libraries one by one:
```
cd windows
make setup
make zlib
make lua
make spiro
make qhull
make gsl
make libpng
make freetype
make pixman
make cairo
```

Archive the libraries and store them safely.
```
tar czvf mingwlibs-x86_64.tar.gz mingwlibs-x86_64
```

## MacOS

On a MacOS computer with Apple silicon, install homebrew using
```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Add to your path and install `pkg-config` and `meson` using homebrew:
```
export PATH="$PATH:/opt/homebrew/bin"
brew update
brew install pkg-config
brew install meson
```

Clone this repository:
```
git clone https://github.com/otfried/ipe-dependencies.git
```

Select the right target, e.g.
```
export OSXTARGET="-mmacosx-version-min=11.00 -target arm64-apple-macos11"
```

Then compile all libraries one by one:
```
cd macos
make setup
make libpng
make freetype
make pixman
make cairo
make lua
make spiro
make qhull
make gsl
```

Archive the libraries and store them safely.
```
tar czvf osxlibs-arm.tar.gz osxlibs
```

## Notes

* https://mesonbuild.com/Cross-compilation.html
