FROM ubuntu:22.04

WORKDIR /root

COPY ./cmusee-linux-x64 /root/cmusee-linux-x64
RUN echo "export PATH=\$PATH:/root/cmusee-linux-x64/bin" >> /root/.bashrc

RUN apt-get update \
 && apt-get install -y build-essential cmake python3 \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/*

COPY ./run.sh /root/run.sh
COPY ./sample.ll /root/sample.ll
COPY ./llvm-project-llvmorg-22.1.8 /root/llvm-project-llvmorg-22.1.8

RUN mkdir build
WORKDIR /root/build

RUN cmake /root/llvm-project-llvmorg-22.1.8/llvm \
     -DCMAKE_C_COMPILER=/root/cmusee-linux-x64/bin/cmc \
     -DCMAKE_CXX_COMPILER=/root/cmusee-linux-x64/bin/cmc++ \
     -DCMAKE_ASM_COMPILER=/root/cmusee-linux-x64/bin/cmc \
     -DCMAKE_BUILD_TYPE=Release \
     -DLLVM_TARGETS_TO_BUILD=X86 \
     -DLLVM_PARALLEL_COMPILE_JOBS=16 \
     -DLLVM_PARALLEL_LINK_JOBS=1 \
     -DLLVM_ENABLE_ASSERTIONS=ON \
     -DLLVM_ENABLE_ZLIB=OFF \
     -DLLVM_INCLUDE_TESTS=OFF \
     -DLLVM_INCLUDE_BENCHMARKS=OFF \
     -DLLVM_INCLUDE_EXAMPLES=OFF \
     -DLLVM_INCLUDE_DOCS=OFF \
     -DLLVM_ENABLE_BINDINGS=OFF

RUN /root/cmusee-linux-x64/bin/cmbuild -- make -j$(nproc) opt \
 && find . -name "*.o" -delete \
 && find . -name "*.a" -delete

WORKDIR /root

CMD ["/root/cmusee-linux-x64/bin/cmusee", "--external", "--project-dir", "/root/llvm-project-llvmorg-22.1.8", "--", "/root/build/bin/opt", "-passes=default<O2>", "-S", "/root/sample.ll", "-o", "-"]
