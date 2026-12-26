# The test program: look.cpp here with what every game needs, from bare/test of rust-amiga, and the emulator from the folder VAMIGA.
cmake_minimum_required(VERSION 3.16)
project(kit-look CXX)
if(NOT BARE)
  find_package(Python3 REQUIRED COMPONENTS Interpreter)
  execute_process(COMMAND ${Python3_EXECUTABLE} ${CMAKE_CURRENT_SOURCE_DIR}/../make.py bare
                  OUTPUT_VARIABLE BARE OUTPUT_STRIP_TRAILING_WHITESPACE COMMAND_ERROR_IS_FATAL ANY)
endif()
set(LOOK ${CMAKE_CURRENT_SOURCE_DIR}/look.cpp)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR})
add_subdirectory(${BARE}/test bare)
