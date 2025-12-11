function(simpl3_projects_preset use_static_msvc_runtime_library)
    message(STATUS "ARGN => ${ARGN}")
    if(MSVC)
        add_compile_options(/fp:fast)
        #add_compile_options(/JMC-)
        add_compile_options($<$<CONFIG:Debug>:/MP>)
        #add_compile_options(/openmp)
        add_compile_options(/permissive-)
        add_compile_options(/sdl)
        add_compile_options(/utf-8)
        #add_compile_options(/Wall)
        add_compile_options(${ARGN})
        #add_compile_options(/WX)
        add_compile_options(/Zc:__cplusplus)
        add_compile_options(/Zc:char8_t-)
        add_compile_options(/Zc:preprocessor)
        
        if(use_static_msvc_runtime_library)
            set(SIMPL3_USE_STATIC_MSVC_RUNTIME_LIBRARY ON)
            add_compile_options(/MT$<$<CONFIG:Debug>:d>)
            #set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
        else()
            set(SIMPL3_USE_STATIC_MSVC_RUNTIME_LIBRARY OFF)
            #add_compile_options(/MD$<$<CONFIG:Debug>:d>)
            #set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>DLL")
        endif()
    endif()
    
    add_compile_definitions($<$<CXX_COMPILER_ID:MSVC>:_CRT_SECURE_NO_WARNINGS>)
    add_compile_definitions($<$<CXX_COMPILER_ID:MSVC>:_SILENCE_ALL_CXX17_DEPRECATION_WARNINGS>)
    #add_compile_definitions($<$<CXX_COMPILER_ID:MSVC>:_USE_MATH_DEFINES>)
    #add_compile_definitions($<$<CXX_COMPILER_ID:MSVC>:NOMINMAX>)
    
    add_compile_definitions(PROJECT_NAME=${PROJECT_NAME})
    add_compile_definitions(CMAKE_PROJECT_NAME=${CMAKE_PROJECT_NAME})
    
    #set(CMAKE_CONFIGURATION_TYPES "Debug;Release")
    #set_property(GLOBAL PROPERTY USE_FOLDERS ON)
endfunction()

function(simpl3_option option_name option_value)
    if(ARGC GREATER 2)
        set(option_desc "${ARGV2}")
    else()
        set(option_desc "desc...")
    endif()
    
    option(${option_name} ${option_desc} ${option_value})
    if(${option_name})
        message(STATUS "`${option_name}` is 1, ${option_desc}")
        add_definitions(-D"${option_name}=1")
    else()
        add_definitions(-D"${option_name}=0")
        message(STATUS "`${option_name}` is 0, ${option_desc}")
    endif()
endfunction()

function(simpl3_add_subdirectory external_path targets)
    get_filename_component(base_name ${external_path} NAME_WE)
    add_subdirectory(${external_path} "${base_name}-binary.dir")
    foreach(target ${targets})
        set_property(TARGET "${target}" PROPERTY FOLDER "third-party-simpl3")
    endforeach()
endfunction()

function(simpl3_copy_file_to_target_file_dir srcfile target)
    add_custom_command(TARGET ${target} POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E echo "${srcfile} => $<TARGET_FILE_DIR:${target}>"
        COMMAND ${CMAKE_COMMAND} -E copy_if_different ${srcfile} "$<TARGET_FILE_DIR:${target}>"
        COMMENT "Copying ${srcfile} to ${target}'s executable directory"
    )
endfunction()

function(simpl3_copy_lib_to_target_file_dir srclib target)
    add_custom_command(TARGET ${target} POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E echo "$<TARGET_FILE:${srclib}> => $<TARGET_FILE_DIR:${target}>"
        COMMAND ${CMAKE_COMMAND} -E copy_if_different "$<TARGET_FILE:${srclib}>" "$<TARGET_FILE_DIR:${target}>"
        COMMENT "Copying ${srclib} to ${target}'s executable directory"
    )
endfunction()

function(simpl3_set_project_properties target is_startup_project args working_dir vs_props)
    set_target_properties(${target} PROPERTIES VS_DEBUGGER_COMMAND_ARGUMENTS "${args}")
    set_target_properties(${target} PROPERTIES VS_DEBUGGER_WORKING_DIRECTORY "${working_dir}")
    set_target_properties(${target} PROPERTIES VS_PROJECT_IMPORT "${vs_props}")
    if(is_startup_project)
        set_property(DIRECTORY ${CMAKE_SOURCE_DIR} PROPERTY VS_STARTUP_PROJECT ${target})
    endif()
endfunction()