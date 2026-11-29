FROM ubuntu:22.04

WORKDIR /root

COPY ./cmusee-linux-x64 /root/cmusee-linux-x64
RUN echo "export PATH=\$PATH:/root/cmusee-linux-x64/bin" >> /root/.bashrc

RUN apt-get update \
 && apt-get install -y build-essential \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/*

COPY ./run.sh /root/run.sh
COPY ./sqlite-autoconf-3540100 /root/sqlite-autoconf-3540100

RUN mkdir build
WORKDIR /root/build

RUN /root/sqlite-autoconf-3540100/configure --disable-readline

RUN /root/cmusee-linux-x64/bin/cmbuild -- make -j$(nproc) sqlite3 && find . -name "*.o" -delete

WORKDIR /root

CMD ["/root/cmusee-linux-x64/bin/cmusee", "--external", "--project-dir", "/root/sqlite-autoconf-3540100", "--", "/root/build/sqlite3", ":memory:", "SELECT 1;"]
