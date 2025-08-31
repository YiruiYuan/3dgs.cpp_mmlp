# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

if(EXISTS "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-subbuild/libenvpp-populate-prefix/src/libenvpp-populate-stamp/libenvpp-populate-gitclone-lastrun.txt" AND EXISTS "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-subbuild/libenvpp-populate-prefix/src/libenvpp-populate-stamp/libenvpp-populate-gitinfo.txt" AND
  "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-subbuild/libenvpp-populate-prefix/src/libenvpp-populate-stamp/libenvpp-populate-gitclone-lastrun.txt" IS_NEWER_THAN "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-subbuild/libenvpp-populate-prefix/src/libenvpp-populate-stamp/libenvpp-populate-gitinfo.txt")
  message(STATUS
    "Avoiding repeated git clone, stamp file is up to date: "
    "'/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-subbuild/libenvpp-populate-prefix/src/libenvpp-populate-stamp/libenvpp-populate-gitclone-lastrun.txt'"
  )
  return()
endif()

execute_process(
  COMMAND ${CMAKE_COMMAND} -E rm -rf "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-src"
  RESULT_VARIABLE error_code
)
if(error_code)
  message(FATAL_ERROR "Failed to remove directory: '/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-src'")
endif()

# try the clone 3 times in case there is an odd git clone issue
set(error_code 1)
set(number_of_tries 0)
while(error_code AND number_of_tries LESS 3)
  execute_process(
    COMMAND "/usr/bin/git"
            clone --no-checkout --config "advice.detachedHead=false" "https://github.com/ph3at/libenvpp.git" "libenvpp-src"
    WORKING_DIRECTORY "/home/eric/Desktop/3DGS.cpp_0520/build/_deps"
    RESULT_VARIABLE error_code
  )
  math(EXPR number_of_tries "${number_of_tries} + 1")
endwhile()
if(number_of_tries GREATER 1)
  message(STATUS "Had to git clone more than once: ${number_of_tries} times.")
endif()
if(error_code)
  message(FATAL_ERROR "Failed to clone repository: 'https://github.com/ph3at/libenvpp.git'")
endif()

execute_process(
  COMMAND "/usr/bin/git"
          checkout "v1.0.0" --
  WORKING_DIRECTORY "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-src"
  RESULT_VARIABLE error_code
)
if(error_code)
  message(FATAL_ERROR "Failed to checkout tag: 'v1.0.0'")
endif()

set(init_submodules TRUE)
if(init_submodules)
  execute_process(
    COMMAND "/usr/bin/git" 
            submodule update --recursive --init 
    WORKING_DIRECTORY "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-src"
    RESULT_VARIABLE error_code
  )
endif()
if(error_code)
  message(FATAL_ERROR "Failed to update submodules in: '/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-src'")
endif()

# Complete success, update the script-last-run stamp file:
#
execute_process(
  COMMAND ${CMAKE_COMMAND} -E copy "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-subbuild/libenvpp-populate-prefix/src/libenvpp-populate-stamp/libenvpp-populate-gitinfo.txt" "/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-subbuild/libenvpp-populate-prefix/src/libenvpp-populate-stamp/libenvpp-populate-gitclone-lastrun.txt"
  RESULT_VARIABLE error_code
)
if(error_code)
  message(FATAL_ERROR "Failed to copy script-last-run stamp file: '/home/eric/Desktop/3DGS.cpp_0520/build/_deps/libenvpp-subbuild/libenvpp-populate-prefix/src/libenvpp-populate-stamp/libenvpp-populate-gitclone-lastrun.txt'")
endif()
