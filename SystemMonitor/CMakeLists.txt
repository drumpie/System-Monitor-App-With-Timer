cmake_minimum_required(VERSION 3.27)
project(SystemMonitor LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

find_package(Qt6 REQUIRED COMPONENTS Core)
find_package(Qt6 REQUIRED COMPONENTS Core Gui Qml Quick)

qt_add_executable(${PROJECT_NAME}
    main.cpp
    networkmonitor.cpp
    systeminfo.cpp
    networkmonitor.h
    systeminfo.h
    qml.qrc
    logger.h logger.cpp
)

target_link_libraries(${PROJECT_NAME}
    PRIVATE Qt6::Quick
)

set_target_properties(${PROJECT_NAME} PROPERTIES
    WIN32_EXECUTABLE ON
)
