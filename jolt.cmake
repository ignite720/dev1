if(NOT CMAKE_BUILD_TYPE OR
    CMAKE_BUILD_TYPE STREQUAL "Debug" OR
    CMAKE_BUILD_TYPE STREQUAL "RelWithDebInfo")
    option(GENERATE_DEBUG_SYMBOLS "Generate debug symbols" ON)
else()
    option(GENERATE_DEBUG_SYMBOLS "Generate debug symbols" OFF)
endif()
option(OVERRIDE_CXX_FLAGS "Override CMAKE_CXX_FLAGS_DEBUG/RELEASE" OFF)
option(ENABLE_ALL_WARNINGS "Enable all warnings and warnings as errors" OFF)
option(USE_STATIC_MSVC_RUNTIME_LIBRARY "Use the static MSVC runtime library" ${SIMPL3_USE_STATIC_MSVC_RUNTIME_LIBRARY})
option(DEBUG_RENDERER_IN_DISTRIBUTION "Enable debug renderer in Distribution builds" ON)
simpl3_add_subdirectory("${CMAKE_CURRENT_LIST_DIR}/JoltPhysics-5.4.0/Build" "Jolt")
if(MSVC)
    target_compile_definitions(Jolt PUBLIC
        $<$<CONFIG:Debug>:_ITERATOR_DEBUG_LEVEL=1>
    )
endif()