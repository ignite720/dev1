option(INSTALL_CMAKE_PACKAGE_MODULE "Install CMake package configiguration module" OFF)
simpl3_add_subdirectory("${CMAKE_CURRENT_LIST_DIR}/vorbis" "vorbis;vorbis_test;vorbisenc;vorbisfile")
add_library(vorbis::vorbis ALIAS vorbis)
add_library(vorbis::vorbisfile ALIAS vorbisfile)