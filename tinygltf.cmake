option(TINYGLTF_BUILD_LOADER_EXAMPLE "Build loader_example(load glTF and dump infos)" OFF)
option(TINYGLTF_INSTALL "Install tinygltf files during install step." OFF)
simpl3_add_subdirectory("${CMAKE_CURRENT_LIST_DIR}/tinygltf" "tinygltf")
add_library(tinygltf::tinygltf ALIAS tinygltf)