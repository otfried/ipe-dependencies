#
# Common definitions
#

IPEDEPS ?= $(abspath ../emscripten)
CHOST   = wasm32-unknown-linux
ax_cv_c_float_words_bigendian = no
MESON_CROSS = $(abspath ../emscripten-cross.txt)
