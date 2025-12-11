simpl3_add_subdirectory("${CMAKE_CURRENT_LIST_DIR}/fmt" "fmt")
set_target_properties(fmt PROPERTIES
    PUBLIC_HEADER ""
)
if(MSVC)
    target_compile_definitions(fmt PRIVATE $<$<CONFIG:Debug>:_ITERATOR_DEBUG_LEVEL=1>)
endif()