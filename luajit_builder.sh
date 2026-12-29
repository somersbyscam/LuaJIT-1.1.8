#!/usr/bin/env bash
# Cross-build LuaJIT 1.1.8 for 32-bit Windows
set -euo pipefail
cd "$(dirname "$0")"

CROSS=i686-w64-mingw32-gcc

make -C src clean
make -C src luajit.exe \
  CC="$CROSS" \
  LUA_A=lua51.dll \
  LUA_T=luajit.exe \
  AR="$CROSS -shared -static-libgcc -s -o" \
  RANLIB=true \
  MYCFLAGS="-DLUA_BUILD_AS_DLL -march=i686" \
  MYLDFLAGS="-s -static-libgcc" \
  MYLIBS=

mkdir -p dist
cp src/lua51.dll src/luajit.exe COPYRIGHT dist/
cp -r jit dist/
