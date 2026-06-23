#!/bin/bash

git clone --depth 1 --branch main https://github.com/EVerest/EVerest.git
git clone --depth 1 --branch v0.6.0 https://github.com/EVerest/everest-cmake.git

mkdir build
cd build

cmake -S ../EVerest/ -B . -DEVEREST_LIBS_ONLY=ON -DEVEREST_INCLUDE_LIBS="util"
cmake --build .

