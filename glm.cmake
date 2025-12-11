simpl3_add_subdirectory("${CMAKE_CURRENT_LIST_DIR}/glm" "glm")
target_compile_definitions(glm INTERFACE
    #GLM_FORCE_AVX2
    GLM_FORCE_DEPTH_ZERO_TO_ONE
    GLM_FORCE_RADIANS
)