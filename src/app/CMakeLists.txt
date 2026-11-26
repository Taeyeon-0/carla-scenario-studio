qt_add_executable(carla_scenario_studio
    main.cpp
)

qt_add_qml_module(carla_scenario_studio
    URI CarlaScenarioStudio
    VERSION 1.0
    QML_FILES
        Main.qml
)

target_link_libraries(carla_scenario_studio
    PRIVATE
        Qt6::Quick
)

target_compile_features(carla_scenario_studio PRIVATE cxx_std_20)

if(MSVC)
    target_compile_options(carla_scenario_studio PRIVATE /W4)
else()
    target_compile_options(carla_scenario_studio PRIVATE -Wall -Wextra -Wpedantic)
endif()
