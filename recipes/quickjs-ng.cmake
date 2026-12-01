function(_recipe_quickjs-ng_system)
  cl_format_pkgconfig_req("quickjs-ng" "${CL_VERSION_REQ}" PKG_SPEC)
  find_package(PkgConfig QUIET)
  if(PkgConfig_FOUND)
    pkg_check_modules(quickjs-ng IMPORTED_TARGET GLOBAL ${PKG_SPEC})
  endif()
endfunction()

function(_recipe_quickjs-ng_source)
  set(QUICKJS_NG_BUILD_SHARED "OFF")
  if(CL_REQ_TYPE STREQUAL "SHARED" OR CL_REQ_TYPE STREQUAL "PREFER_SHARED")
    set(QUICKJS_NG_BUILD_SHARED "ON")
  endif()

  set(QUICKJS_NG_TAG "v0.18.0")
  if(CL_REQ_VERSION)
    set(QUICKJS_NG_TAG "v${CL_REQ_VERSION}")
  endif()
  string(REGEX REPLACE "^v" "" RECIPE_VERSION "${QUICKJS_NG_TAG}")
  cl_set_version("${RECIPE_VERSION}")

  cl_import_source(
    NAME quickjs-ng
    URL https://github.com/quickjs-ng/quickjs/archive/refs/tags/${QUICKJS_NG_TAG}.tar.gz
    OPTIONS
      "BUILD_SHARED_LIBS" "${QUICKJS_NG_BUILD_SHARED}"
      "QJS_BUILD_LIBC" "ON"
      "QJS_BUILD_EXAMPLES" "OFF"
      "QJS_BUILD_WERROR" "OFF"
      "QJS_ENABLE_INSTALL" "OFF"
    INSTALL_OPTIONS
      "QJS_ENABLE_INSTALL" "ON"
      "CMAKE_POLICY_VERSION_MINIMUM" "3.5"
  )
  if(CL_INSTALL_PREFIX)
    return()
  endif()

  if(TARGET qjs AND NOT TARGET deps::quickjs-ng)
    add_library(deps::quickjs-ng ALIAS qjs)
  endif()
endfunction()

function(_recipe_quickjs-ng_latest)
  set(QUICKJS_NG_TAG "v0.18.0")
  if(CL_REQ_VERSION)
    set(QUICKJS_NG_TAG "v${CL_REQ_VERSION}")
  endif()
  string(REGEX REPLACE "^v" "" RECIPE_VERSION "${QUICKJS_NG_TAG}")
  cl_set_version("${RECIPE_VERSION}")
endfunction()
