option(JSON_MultipleHeaders "Use non-amalgamated version of the library." ON)
option(JSON_Install "Install CMake targets during install step." OFF)
simpl3_add_subdirectory("${CMAKE_CURRENT_LIST_DIR}/json" "")