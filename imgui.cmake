set(IMGUI_SOURCES
    "backends/imgui_impl_sdl2.cpp"
    "misc/cpp/imgui_stdlib.cpp"
    "imgui.cpp"
    "imgui_draw.cpp"
    "imgui_tables.cpp"
    "imgui_widgets.cpp"
    "imgui_demo.cpp"
)
list(TRANSFORM IMGUI_SOURCES PREPEND "${CMAKE_CURRENT_LIST_DIR}/imgui/")

add_library(imgui STATIC ${IMGUI_SOURCES})
set_target_properties(imgui PROPERTIES POSITION_INDEPENDENT_CODE ON)
target_include_directories(imgui PUBLIC
    "${CMAKE_CURRENT_LIST_DIR}/imgui/backends"
    "${CMAKE_CURRENT_LIST_DIR}/imgui"
)

if(BUILD_SHARED_LIBS)
    target_link_libraries(imgui PUBLIC
        SDL2::SDL2
    )
else()
    target_link_libraries(imgui PUBLIC
        SDL2::SDL2-static
    )
endif()

add_library(imgui::imgui ALIAS imgui)