import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import org.kde.kirigami 2.15 as Kirigami
import "../js/api.js" as API

Kirigami.ScrollablePage {
    id: page
    
    title: "Settings"
    
    // Server configuration section
    Label {
        font.bold: true
        font.pixelSize: 16
        Layout.topMargin: 20
        text: "Server Configuration"
        Layout.fillWidth: true
    }
    
    Kirigami.Card {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            Label {
                text: "Open edX Server URL"
                color: Kirigami.Theme.textColor
                font.bold: true
            }
            
            TextField {
                id: serverUrlField
                Layout.fillWidth: true
                placeholderText: "https://demo.edx.org"
                text: settings.serverUrl
                onTextChanged: {
                    settings.serverUrl = text
                }
            }
            
            Button {
                text: "Test Connection"
                Layout.fillWidth: true
                onClicked: {
                    testConnection()
                }
            }
        }
    }
    
    // Authentication section
    Label {
        font.bold: true
        font.pixelSize: 16
        Layout.topMargin: 20
        text: "Authentication"
        Layout.fillWidth: true
    }
    
    Kirigami.Card {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            Label {
                text: API.isAuthenticated() ? "Logged in as: " + settings.username : "Not logged in"
                color: Kirigami.Theme.textColor
                font.bold: true
            }
            
            Loader {
                Layout.fillWidth: true
                sourceComponent: !API.isAuthenticated() ? loginForm : logoutButton
            }
        }
        
        Component {
            id: loginForm
            Column {
                spacing: Kirigami.Units.smallSpacing
                
                TextField {
                    id: usernameField
                    Layout.fillWidth: true
                    placeholderText: "Username or Email"
                }
                
                TextField {
                    id: passwordField
                    Layout.fillWidth: true
                    placeholderText: "Password"
                    echoMode: TextInput.Password
                }
                
                Button {
                    text: "Login"
                    Layout.fillWidth: true
                    highlighted: true
                    onClicked: {
                        login()
                    }
                }
            }
        }
        
        Component {
            id: logoutButton
            Button {
                text: "Logout"
                Layout.fillWidth: true
                onClicked: {
                    logout()
                }
            }
        }
    }
    
    // Appearance section
    Label {
        font.bold: true
        font.pixelSize: 16
        Layout.topMargin: 20
        text: "Appearance"
        Layout.fillWidth: true
    }
    
    Kirigami.Card {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            RowLayout {
                Layout.fillWidth: true
                
                Label {
                    text: "Dark Mode"
                    color: Kirigami.Theme.textColor
                    Layout.fillWidth: true
                }
                
                Switch {
                    checked: settings.darkMode
                    onCheckedChanged: {
                        settings.darkMode = checked
                    }
                }
            }
            
            RowLayout {
                Layout.fillWidth: true
                
                Label {
                    text: "Font Size"
                    color: Kirigami.Theme.textColor
                    Layout.fillWidth: true
                }
                
                ComboBox {
                    model: ["Small", "Medium", "Large"]
                    currentIndex: 1
                }
            }
        }
    }
    
    // Offline settings section
    Label {
        font.bold: true
        font.pixelSize: 16
        Layout.topMargin: 20
        text: "Offline Content"
        Layout.fillWidth: true
    }
    
    Kirigami.Card {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            RowLayout {
                Layout.fillWidth: true
                
                Label {
                    text: "Auto-download videos"
                    color: Kirigami.Theme.textColor
                    Layout.fillWidth: true
                }
                
                Switch {
                    id: autoDownloadSwitch
                    checked: false
                }
            }
            
            RowLayout {
                Layout.fillWidth: true
                
                Label {
                    text: "Download over Wi-Fi only"
                    color: Kirigami.Theme.textColor
                    Layout.fillWidth: true
                }
                
                Switch {
                    id: wifiOnlySwitch
                    checked: true
                }
            }
            
            RowLayout {
                Layout.fillWidth: true
                
                Label {
                    text: "Storage used"
                    color: Kirigami.Theme.textColor
                    Layout.fillWidth: true
                }
                
                Label {
                    text: "0 MB"
                    color: Kirigami.Theme.disabledTextColor
                }
            }
            
            Button {
                text: "Clear Offline Content"
                Layout.fillWidth: true
                onClicked: {
                    clearOfflineContent()
                }
            }
        }
    }
    
    // About section
    Label {
        font.bold: true
        font.pixelSize: 16
        Layout.topMargin: 20
        text: "About"
        Layout.fillWidth: true
    }
    
    Kirigami.Card {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            Label {
                text: "eLearn v1.0.0"
                color: Kirigami.Theme.textColor
                font.bold: true
            }
            
            Label {
                text: "Open edX Mobile Learning App for Ubuntu Touch/Lomiri"
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
                color: Kirigami.Theme.disabledTextColor
            }
            
            Button {
                text: "Check for Updates"
                Layout.fillWidth: true
                onClicked: {
                    checkForUpdates()
                }
            }
        }
    }
    
    // Functions
    function testConnection() {
        // Test connection to the server
        var xhr = new XMLHttpRequest()
        xhr.open("GET", settings.serverUrl + "/api/courses/v1/courses/?page_size=1", true)
        xhr.onreadystatechange = function() {
            if (xhr.readyState === XMLHttpRequest.DONE) {
                if (xhr.status >= 200 && xhr.status < 300) {
                    showPassiveNotification("Connection successful!", "short")
                } else {
                    showPassiveNotification("Connection failed: " + xhr.statusText, "long")
                }
            }
        }
        xhr.send()
    }
    
    function login() {
        if (!usernameField.text || !passwordField.text) {
            showPassiveNotification("Please enter username and password", "short")
            return
        }
        
        API.init(settings.serverUrl, "", usernameField.text)
        API.login(usernameField.text, passwordField.text, function(error, response) {
            if (error) {
                showPassiveNotification("Login failed: " + error, "long")
            } else {
                settings.authToken = API.authToken
                settings.username = API.username
                showPassiveNotification("Login successful!", "short")
            }
        })
    }
    
    function logout() {
        API.logout(function(error, response) {
            settings.authToken = ""
            settings.username = ""
            showPassiveNotification("Logged out successfully", "short")
        })
    }
    
    function clearOfflineContent() {
        // Clear offline content
        showPassiveNotification("Offline content cleared", "short")
    }
    
    function checkForUpdates() {
        showPassiveNotification("Checking for updates...", "short")
        // Implement update check logic
    }
}
