add_library(im3d
    "${CMAKE_CURRENT_LIST_DIR}/im3d/im3d.cpp"
)
add_library(im3d::im3d ALIAS im3d)

if(MSVC)
    target_compile_definitions(im3d PRIVATE $<$<CONFIG:Debug>:_ITERATOR_DEBUG_LEVEL=1>)
endif()
target_include_directories(im3d PUBLIC
    "${CMAKE_CURRENT_LIST_DIR}/im3d"
)