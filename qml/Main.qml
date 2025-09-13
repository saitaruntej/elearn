import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import org.kde.kirigami 2.15 as Kirigami
import Qt.labs.settings 1.0
import "components"
import "pages"

Kirigami.ApplicationWindow {
    id: root
    
    title: "eLearn"
    width: 360
    height: 640
    
    // Global settings
    Settings {
        id: settings
        property bool darkMode: false
        property string serverUrl: "https://demo.edx.org"
        property string authToken: ""
        property string username: ""
    }
    
    // Global theme management
    property bool isDarkMode: settings.darkMode
    
    onIsDarkModeChanged: {
        Kirigami.Theme.colorSet = isDarkMode ? Kirigami.Theme.Complementary : Kirigami.Theme.Window
    }
    
    // Global page stack
    globalDrawer: Kirigami.GlobalDrawer {
        title: "eLearn"
        titleIcon: "qrc:/icons/eLearn.svg"
        
        actions: [
            Kirigami.Action {
                text: "Home"
                icon.name: "go-home"
                onTriggered: {
                    pageStack.clear()
                    pageStack.push(homePage)
                }
            },
            Kirigami.Action {
                text: "My Courses"
                icon.name: "bookmark"
                onTriggered: {
                    pageStack.clear()
                    pageStack.push(myCoursesPage)
                }
            },
            Kirigami.Action {
                text: "Browse Courses"
                icon.name: "view-list"
                onTriggered: {
                    pageStack.clear()
                    pageStack.push(browseCoursesPage)
                }
            },
            Kirigami.Action {
                text: "Settings"
                icon.name: "settings"
                onTriggered: {
                    pageStack.clear()
                    pageStack.push(settingsPage)
                }
            },
            Kirigami.Action {
                text: "About"
                icon.name: "help-about"
                onTriggered: {
                    pageStack.clear()
                    pageStack.push(aboutPage)
                }
            },
            Kirigami.Action {
                text: isDarkMode ? "Light Mode" : "Dark Mode"
                icon.name: isDarkMode ? "weather-clear" : "weather-clear-night"
                onTriggered: {
                    settings.darkMode = !settings.darkMode
                }
            }
        ]
    }
    
    // Page definitions
    Component {
        id: homePage
        HomePage {}
    }
    
    Component {
        id: myCoursesPage
        MyCoursesPage {}
    }
    
    Component {
        id: browseCoursesPage
        BrowseCoursesPage {}
    }
    
    Component {
        id: settingsPage
        SettingsPage {}
    }
    
    Component {
        id: aboutPage
        AboutPage {}
    }
    
    // Initialize with home page
    Component.onCompleted: {
        Kirigami.Theme.colorSet = isDarkMode ? Kirigami.Theme.Complementary : Kirigami.Theme.Window
        pageStack.push(homePage)
    }
}
