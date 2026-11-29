# View

# Try
  https://veefuse.com/en/cmusee/playground/sqlite

# Download & Self-deployment
  X64
  ``` bash
  wget https://veefuse.com/release/cmusee-sqlite-x64-3.1.2.tar.xz
  docker load -i ./cmusee-sqlite-x64-3.1.2.tar.xz
  docker run -it -p 8890:8890 cmusee_sqlite:3.1.2 /bin/bash
  /root/run.sh # run inside the container
  ```

# Build image yourself
  X64
  ``` bash
  wget https://veefuse.com/release/cmusee-linux-x64-3.1.2.tar.xz
  tar xavf cmusee-linux-x64-3.1.2.tar.xz # extract
  wget https://sqlite.org/2026/sqlite-autoconf-3540100.tar.gz
  tar xavf sqlite-autoconf-3540100.tar.gz # extract

  docker build -t cmusee_sqlite:3.1.2 .
  docker run -it -p 8890:8890 cmusee_sqlite:3.1.2 /bin/bash
  /root/run.sh # run inside the container
  ```
  
  Arm64
  ``` bash
  wget https://veefuse.com/release/cmusee-linux-arm64-3.1.2.tar.xz
  tar xavf cmusee-linux-arm64-3.1.2.tar.xz # extract
  wget https://sqlite.org/2026/sqlite-autoconf-3540100.tar.gz
  tar xavf sqlite-autoconf-3540100.tar.gz # extract

  docker build -f ./Dockerfile-arm64 -t cmusee_sqlite:3.1.2 .
  docker run -it -p 8890:8890 cmusee_sqlite:3.1.2 /bin/bash
  /root/run.sh # run inside the container
  ```
