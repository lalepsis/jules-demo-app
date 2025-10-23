cmake_minimum_required(VERSION 3.10)

project(jules_demo_app LANGUAGES CXX)

set(FLUTTER_PROJECT_NAME "jules_demo_app")
set(FLUTTER_PROJECT_VERSION "1.0.0")

set(FLUTTER_ROOT "../flutter")

include(${FLUTTER_ROOT}/ephemeral/.plugin_symlinks/windows/generated_plugins.cmake)

add_executable(${FLUTTER_PROJECT_NAME}
  "main.cpp"
  "flutter_window.cpp"
  "utils.cpp"
  "${FLUTTER_ROOT}/ephemeral/cpp_client_wrapper/core_implementations.cc"
  "${FLUTTER_ROOT}/ephemeral/cpp_client_wrapper/standard_codec.cc"
  "${FLUTTER_ROOT}/ephemeral/cpp_client_wrapper/plugin_registrar.cc"
)

target_link_libraries(${FLUTTER_PROJECT_NAME} PRIVATE flutter_wrapper_app)

add_custom_command(
  OUTPUT ${CMAKE_CURRENT_BINARY_DIR}/flutter_assets
  COMMAND ${CMAKE_COMMAND} -E copy_directory
    "${CMAKE_SOURCE_DIR}/flutter_assets"
    ${CMAKE_CURRENT_BINARY_DIR}/flutter_assets
  DEPENDS ${FLUTTER_ROOT}
)

add_dependencies(${FLUTTER_PROJECT_NAME} flutter_assemble)

target_include_directories(${FLUTTER_PROJECT_NAME} PRIVATE
  "${FLUTTER_ROOT}/ephemeral"
  "${FLUTTER_ROOT}/ephemeral/cpp_client_wrapper/include"
  "${CMAKE_SOURCE_DIR}"
)
