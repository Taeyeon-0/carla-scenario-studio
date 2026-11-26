cmake_minimum_required(VERSION 3.24)

project(CarlaScenarioStudio
    VERSION 0.1.0
    DESCRIPTION "CARLA Scenario Studio - Qt 6 QML / C++20"
    LANGUAGES CXX
)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)
qt_standard_project_setup(REQUIRES 6.5)

add_subdirectory(src)

# Automatically link active preset's compile_commands.json to build/compile_commands.json for clangd
if(UNIX AND CMAKE_EXPORT_COMPILE_COMMANDS AND NOT DEFINED ENV{CI})
    file(MAKE_DIRECTORY "${CMAKE_SOURCE_DIR}/build")
    file(CREATE_LINK
        "${CMAKE_BINARY_DIR}/compile_commands.json"
        "${CMAKE_SOURCE_DIR}/build/compile_commands.json"
        SYMBOLIC
    )
endif()
