#!/bin/bash

cd /root/build

# cmake /root/llvm-project-llvmorg-22.1.8/llvm \
#     -DCMAKE_C_COMPILER=/root/cmusee-linux-arm64/bin/cmc \
#     -DCMAKE_CXX_COMPILER=/root/cmusee-linux-arm64/bin/cmc++ \
#     -DCMAKE_ASM_COMPILER=/root/cmusee-linux-arm64/bin/cmc \
#     -DCMAKE_BUILD_TYPE=Release \
#     -DLLVM_TARGETS_TO_BUILD=AArch64 \
#     -DLLVM_PARALLEL_COMPILE_JOBS=16 \
#     -DLLVM_PARALLEL_LINK_JOBS=1 \
#     -DLLVM_ENABLE_ASSERTIONS=ON \
#     -DLLVM_ENABLE_ZLIB=OFF \
#     -DLLVM_INCLUDE_TESTS=OFF \
#     -DLLVM_INCLUDE_BENCHMARKS=OFF \
#     -DLLVM_INCLUDE_EXAMPLES=OFF \
#     -DLLVM_INCLUDE_DOCS=OFF \
#     -DLLVM_ENABLE_BINDINGS=OFF
# /root/cmusee-linux-arm64/bin/cmbuild -- make -j4 opt

/root/cmusee-linux-arm64/bin/cmusee --external --project-dir /root/llvm-project-llvmorg-22.1.8 -- /root/build/bin/opt -passes=default<O2> -S /root/sample.ll -o -
