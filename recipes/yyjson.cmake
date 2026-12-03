function(_recipe_yyjson_system)
  if(NOT CMAKE_CROSSCOMPILING)
    if(CL_REQ_VERSION)
      find_package(yyjson ${CL_REQ_VERSION} CONFIG QUIET)
    else()
      find_package(yyjson CONFIG QUIET)
    endif()
    if(TARGET yyjson::yyjson)
      return()
    endif()
  endif()

  cl_format_pkgconfig_req("yyjson" "${CL_VERSION_REQ}" PKG_SPEC)
  find_package(PkgConfig QUIET)
  if(PkgConfig_FOUND)
    pkg_check_modules(yyjson IMPORTED_TARGET GLOBAL ${PKG_SPEC})
  endif()
endfunction()

function(_recipe_yyjson_package)
  if(CL_REQUIRE_STATIC) # Most package managers don't provide static libs.
    return()
  endif()

  if(CL_PACKAGE_MANAGER STREQUAL "apt")
    set(CL_PACKAGE_NAME "libyyjson-dev" PARENT_SCOPE)
  elseif(CL_PACKAGE_MANAGER STREQUAL "pacman" AND CL_PACKAGE_REPO STREQUAL "arch")
    set(CL_PACKAGE_NAME "yyjson" PARENT_SCOPE)
  elseif(CL_PACKAGE_MANAGER STREQUAL "brew")
    set(CL_PACKAGE_NAME "yyjson" PARENT_SCOPE)
  elseif(CL_PACKAGE_MANAGER STREQUAL "yum")
    set(CL_PACKAGE_NAME "yyjson-devel" PARENT_SCOPE)
  elseif(CL_PACKAGE_MANAGER STREQUAL "zypper")
    set(CL_PACKAGE_NAME "yyjson-devel" PARENT_SCOPE)
  elseif(CL_PACKAGE_MANAGER STREQUAL "apk")
    set(CL_PACKAGE_NAME "yyjson-dev" PARENT_SCOPE)
  endif()
endfunction()

function(_recipe_yyjson_source)
  set(YYJSON_TAG "0.13.0")
  if(CL_REQ_VERSION)
    set(YYJSON_TAG "${CL_REQ_VERSION}")
  endif()
  cl_set_version("${YYJSON_TAG}")

  set(YYJSON_BUILD_SHARED OFF)
  if(CL_REQ_TYPE STREQUAL "SHARED" OR CL_REQ_TYPE STREQUAL "PREFER_SHARED")
    set(YYJSON_BUILD_SHARED ON)
  endif()

  cl_import_source(
    NAME yyjson
    URL https://github.com/ibireme/yyjson/archive/refs/tags/${YYJSON_TAG}.tar.gz
    OPTIONS
      "BUILD_SHARED_LIBS" "${YYJSON_BUILD_SHARED}"
      "YYJSON_BUILD_TESTS" "OFF"
      "YYJSON_BUILD_MISC" "OFF"
      "YYJSON_BUILD_DOC" "OFF"
      "YYJSON_INSTALL" "OFF"
    INSTALL_OPTIONS "YYJSON_INSTALL" "ON"
  )
endfunction()

function(_recipe_yyjson_latest)
  set(YYJSON_TAG "0.13.0")
  if(CL_REQ_VERSION)
    set(YYJSON_TAG "${CL_REQ_VERSION}")
  endif()
  cl_set_version("${YYJSON_TAG}")
endfunction()
