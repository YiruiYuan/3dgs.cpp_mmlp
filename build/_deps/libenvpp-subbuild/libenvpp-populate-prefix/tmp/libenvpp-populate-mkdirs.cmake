# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

file(MAKE_DIRECTORY
  "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-src"
  "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-build"
  "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-subbuild/libenvpp-populate-prefix"
  "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-subbuild/libenvpp-populate-prefix/tmp"
  "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-subbuild/libenvpp-populate-prefix/src/libenvpp-populate-stamp"
  "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-subbuild/libenvpp-populate-prefix/src"
  "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-subbuild/libenvpp-populate-prefix/src/libenvpp-populate-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-subbuild/libenvpp-populate-prefix/src/libenvpp-populate-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-subbuild/libenvpp-populate-prefix/src/libenvpp-populate-stamp${cfgdir}") # cfgdir has leading slash
endif()
