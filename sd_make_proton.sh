#!/usr/bin/env bash

# ─── CONFIG ─────────────────────────────────────────────────────────────────────

export PATH="$PATH:$HOME/tc/proton-clang/bin"
export CC="$HOME/tc/proton-clang/bin/clang"
export HOSTCC="$HOME/tc/proton-clang/bin/clang"

export LLVM=1
export LLVM_IAS=1

export LD="$HOME/tc/proton-clang/bin/ld.lld"
export AR="$HOME/tc/proton-clang/bin/llvm-ar"
export NM="$HOME/tc/proton-clang/bin/llvm-nm"
export OBJCOPY="$HOME/tc/proton-clang/bin/llvm-objcopy"
export STRIP="$HOME/tc/proton-clang/bin/llvm-strip"

OUT_DIR="out"
DEFCONFIG="peridot_defconfig"
JOBS=$(nproc)

ARGS=(
    ARCH=arm64
    O="$OUT_DIR"
    CLANG_TRIPLE=aarch64-linux-gnu-
    CROSS_COMPILE=aarch64-linux-gnu-
    CROSS_COMPILE_COMPAT=arm-linux-gnueabi-
    -j"$JOBS"
)

# ─── BUILD ──────────────────────────────────────────────────────────────────────

make "${ARGS[@]}" "$DEFCONFIG"
make -C "$OUT_DIR" "${ARGS[@]}" HOSTCC="ccache gcc" HOSTCXX="ccache g++" olddefconfig
make "${ARGS[@]}" Image.gz

