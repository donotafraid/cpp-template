cmake_minimum_required(VERSION 3.20)
project(__PROJECT__ VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

include(GNUInstallDirs)
include(CTest)
include(CMakePackageConfigHelpers)

option(ENABLE_SANITIZERS "Build with ASan and UBSan" OFF)
if(ENABLE_SANITIZERS)
  add_compile_options(-fsanitize=address,undefined -fno-omit-frame-pointer -g)
  add_link_options(-fsanitize=address,undefined)
endif()

add_library(__PROJECT__ src/core.cpp)
add_library(__PROJECT__::__PROJECT__ ALIAS __PROJECT__)
target_include_directories(__PROJECT__ PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)
target_compile_features(__PROJECT__ PUBLIC cxx_std_17)
if(MSVC)
  target_compile_options(__PROJECT__ PRIVATE /W4 /permissive-)
else()
  target_compile_options(__PROJECT__ PRIVATE -Wall -Wextra -Wpedantic)
endif()

add_executable(__PROJECT___app src/main.cpp)
target_link_libraries(__PROJECT___app PRIVATE __PROJECT__::__PROJECT__)
if(BUILD_TESTING)
  add_subdirectory(tests)
endif()

install(TARGETS __PROJECT__ EXPORT __PROJECT__Targets
  ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
  INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
)
install(DIRECTORY include/ DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})
install(EXPORT __PROJECT__Targets FILE __PROJECT__Targets.cmake
  NAMESPACE __PROJECT__:: DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/__PROJECT__)
configure_package_config_file(cmake/__PROJECT__Config.cmake.in
  ${CMAKE_CURRENT_BINARY_DIR}/__PROJECT__Config.cmake
  INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/__PROJECT__)
write_basic_package_version_file(
  ${CMAKE_CURRENT_BINARY_DIR}/__PROJECT__ConfigVersion.cmake
  VERSION ${PROJECT_VERSION} COMPATIBILITY SameMajorVersion)
install(FILES
  ${CMAKE_CURRENT_BINARY_DIR}/__PROJECT__Config.cmake
  ${CMAKE_CURRENT_BINARY_DIR}/__PROJECT__ConfigVersion.cmake
  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/__PROJECT__)
