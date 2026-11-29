#!/bin/bash

cd /root/build

# /root/sqlite-autoconf-3540100/configure --disable-readline
# /root/cmusee-linux-arm64/bin/cmbuild -- make -j4 sqlite3

/root/cmusee-linux-arm64/bin/cmusee --external --project-dir /root/sqlite-autoconf-3540100 -- /root/build/sqlite3 :memory: "SELECT 1;"
