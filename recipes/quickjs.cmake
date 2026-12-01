function(_recipe_quickjs_system)
  cl_format_pkgconfig_req("quickjs" "${CL_VERSION_REQ}" PKG_SPEC)
  find_package(PkgConfig QUIET)
  if(PkgConfig_FOUND)
    pkg_check_modules(quickjs IMPORTED_TARGET GLOBAL ${PKG_SPEC})
  endif()
endfunction()

function(_recipe_quickjs_source)
  set(QUICKJS_VER "2026-06-04")
  if(CL_REQ_VERSION)
    set(QUICKJS_VER "${CL_REQ_VERSION}")
  endif()
  cl_set_version("${QUICKJS_VER}")

  cl_import_source(
    NAME quickjs
    DOWNLOAD_ONLY
    URL https://bellard.org/quickjs/quickjs-${QUICKJS_VER}.tar.xz
  )
  if(CL_INSTALL_PREFIX)
    return()
  endif()

  if(NOT EXISTS "${CL_SOURCE_DIR}/quickjs.c")
    _catalog_log(FATAL_ERROR "quickjs: expected sources not found under ${CL_SOURCE_DIR}")
  endif()

  file(READ "${CL_SOURCE_DIR}/VERSION" QUICKJS_VERSION_STRING)
  string(STRIP "${QUICKJS_VERSION_STRING}" QUICKJS_VERSION_STRING)

  set(QUICKJS_SOURCES
    "${CL_SOURCE_DIR}/quickjs.c"
    "${CL_SOURCE_DIR}/libregexp.c"
    "${CL_SOURCE_DIR}/libunicode.c"
    "${CL_SOURCE_DIR}/cutils.c"
    "${CL_SOURCE_DIR}/dtoa.c"
    "${CL_SOURCE_DIR}/quickjs-libc.c"
  )

  if(CL_REQ_TYPE STREQUAL "SHARED" OR CL_REQ_TYPE STREQUAL "PREFER_SHARED")
    add_library(quickjs SHARED ${QUICKJS_SOURCES})
  else()
    add_library(quickjs STATIC ${QUICKJS_SOURCES})
  endif()
  target_include_directories(quickjs PUBLIC $<BUILD_INTERFACE:${CL_SOURCE_DIR}>)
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
endfunction()

function(_recipe_quickjs_latest)
  set(QUICKJS_VER "2026-06-04")
  if(CL_REQ_VERSION)
    set(QUICKJS_VER "${CL_REQ_VERSION}")
  endif()
  cl_set_version("${QUICKJS_VER}")
endfunction()

function(_recipe_quickjs_install PREFIX)
  cl_repo_file(install/project.cmake PROJECT_HELPER)
  include("${PROJECT_HELPER}")
  repo_install_project(quickjs "${PREFIX}")
endfunction()
