#!/bin/bash

if [[ $(uname) == Linux ]]; then
  export CFLAGS="-I$PREFIX/include $CFLAGS"
elif [[ $(uname) == Darwin ]]; then
  export CFLAGS="-Wl,-U,_MO_syslog -I$PREFIX/include $CFLAGS" 
fi

 
# GCC 15 defaults to C23, where "true" is a keyword (used as a parameter name upstream)
export CFLAGS="-std=gnu99 $CFLAGS"

mkdir build && cd build

cmake ${CMAKE_ARGS} -D CMAKE_INSTALL_PREFIX=$PREFIX \
      -D CMAKE_INSTALL_LIBDIR:PATH=$PREFIX/lib \
      -D CMAKE_POLICY_VERSION_MINIMUM=3.5 \
      $SRC_DIR

make -j$CPU_COUNT
if [[ "${CONDA_BUILD_CROSS_COMPILATION:-}" != "1" ]]; then
  make test
fi
make install
