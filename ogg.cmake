option(INSTALL_DOCS "Install documentation" OFF)
option(INSTALL_PKG_CONFIG_MODULE "Install ogg.pc file" OFF)
option(INSTALL_CMAKE_PACKAGE_MODULE "Install CMake package configuration module" OFF)
simpl3_add_subdirectory("${CMAKE_CURRENT_LIST_DIR}/ogg" "ogg")
set_target_properties(ogg PROPERTIES
    PUBLIC_HEADER ""
)