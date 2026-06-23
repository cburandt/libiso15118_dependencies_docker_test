#!/bin/bash

git clone --depth 1 --branch main https://github.com/EVerest/EVerest.git
sed -i 's/set(EVEREST_LIB_DEPS_iso15118 "cbv2g")/set(EVEREST_LIB_DEPS_iso15118 "cbv2g;util")/' ./EVerest/cmake/ev-lib-dependencies.cmake

git clone --depth 1 --branch v0.6.0 https://github.com/EVerest/everest-cmake.git

mkdir build

cmake -S EVerest/ -B build/ -DEVEREST_LIBS_ONLY=ON -DEVEREST_INCLUDE_LIBS="iso15118"
cmake --build build/
