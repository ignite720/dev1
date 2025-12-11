set(TMXLITE_STATIC_LIB TRUE CACHE BOOL "Build tmxlite as static" FORCE)
simpl3_add_subdirectory("${CMAKE_CURRENT_LIST_DIR}/tmxlite-1.4.4/tmxlite" "tmxlite")