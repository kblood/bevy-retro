# The test program, with the emulator from the folder VAMIGA (its Core).
cmake_minimum_required(VERSION 3.16)
project(look CXX)
set(CMAKE_BUILD_TYPE Release)
add_subdirectory(${VAMIGA}/Core core EXCLUDE_FROM_ALL)
add_executable(look look.cpp)
set_target_properties(look PROPERTIES CXX_STANDARD 20)
target_link_libraries(look VACore)
