cmake_minimum_required(VERSION 3.16)

project(eLearn VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Find required Qt5 components
find_package(Qt5 REQUIRED COMPONENTS
    Core
    Quick
    QuickControls2
    Multimedia
    Network
    Qml
    Widgets
)

# Find KDE Kirigami
find_package(KF5Kirigami2 REQUIRED)

# Set up the application
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

# Create the executable
add_executable(eLearn
    main.cpp
    qml.qrc
)

# Link libraries
target_link_libraries(eLearn
    Qt5::Core
    Qt5::Quick
    Qt5::QuickControls2
    Qt5::Multimedia
    Qt5::Network
    Qt5::Qml
    Qt5::Widgets
    KF5::Kirigami2
)

# Set target properties
set_target_properties(eLearn PROPERTIES
    WIN32_EXECUTABLE TRUE
    MACOSX_BUNDLE TRUE
)

# Install the application
install(TARGETS eLearn
    BUNDLE DESTINATION .
    RUNTIME DESTINATION bin
)

# Install QML files
install(DIRECTORY qml/
    DESTINATION share/eLearn/qml
    FILES_MATCHING PATTERN "*.qml"
)

# Install JavaScript files
install(DIRECTORY qml/js/
    DESTINATION share/eLearn/qml/js
    FILES_MATCHING PATTERN "*.js"
)

# Install icons
install(DIRECTORY icons/
    DESTINATION share/eLearn/icons
    FILES_MATCHING PATTERN "*.svg"
)

# Install desktop file
install(FILES eLearn.desktop
    DESTINATION share/applications
)

# Install apparmor file
install(FILES eLearn.apparmor
    DESTINATION share/apparmor/abstractions
)

# Install manifest file
install(FILES manifest.json
    DESTINATION share/eLearn
)
