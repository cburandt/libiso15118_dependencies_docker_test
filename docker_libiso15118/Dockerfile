FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Combine update, install, and cleanup into a single layer
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    clang \
    cmake \
    make \
    python3-dev \
    python3-venv \
    libboost-all-dev \
    git \
    libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# python3-dev: Required by CMake FindPython3 (Development components) for EVerest C++ bindings
# python3-venv: build uses VENV
# libboost-all-dev: required? - TODO: Which part exactly?
# git: to pull in dependencies
# libssl-dev: required for libiso (?)

# Set Clang as the default compiler for CMake and build tools
ENV CC=clang
ENV CXX=clang++

# Verify the installations when the container runs (optional default command)
CMD ["sh", "-c", "clang --version && cmake --version"]

# initialize working directory
WORKDIR /workspace
COPY . .
RUN chmod +x build.sh && ./build.sh

