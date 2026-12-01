cmake_minimum_required(VERSION 3.15)
project(quickjs C)

file(READ ${SOURCE_DIR}/VERSION QUICKJS_VERSION_STRING)
string(STRIP "${QUICKJS_VERSION_STRING}" QUICKJS_VERSION_STRING)

add_library(quickjs
  ${SOURCE_DIR}/quickjs.c
  ${SOURCE_DIR}/libregexp.c
  ${SOURCE_DIR}/libunicode.c
  ${SOURCE_DIR}/cutils.c
  ${SOURCE_DIR}/dtoa.c
  ${SOURCE_DIR}/quickjs-libc.c
)
target_include_directories(quickjs PUBLIC $<BUILD_INTERFACE:${SOURCE_DIR}> $<INSTALL_INTERFACE:include>)
target_compile_definitions(quickjs PRIVATE _GNU_SOURCE CONFIG_VERSION="${QUICKJS_VERSION_STRING}")
set_target_properties(quickjs PROPERTIES C_STANDARD 11 POSITION_INDEPENDENT_CODE ON)
if(UNIX)
  find_library(QUICKJS_DL_LIBRARY dl)
  find_package(Threads)
  target_link_libraries(quickjs PRIVATE m)
  if(QUICKJS_DL_LIBRARY)
    target_link_libraries(quickjs PRIVATE ${QUICKJS_DL_LIBRARY})
  endif()
  if(Threads_FOUND)
    target_link_libraries(quickjs PRIVATE Threads::Threads)
  endif()
endif()

install(TARGETS quickjs ARCHIVE DESTINATION lib LIBRARY DESTINATION lib RUNTIME DESTINATION bin)
install(FILES ${SOURCE_DIR}/quickjs.h ${SOURCE_DIR}/quickjs-libc.h DESTINATION include)
