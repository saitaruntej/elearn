import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import org.kde.kirigami 2.15 as Kirigami

Kirigami.ScrollablePage {
    id: page
    
    title: "About eLearn"
    
    // App icon and title
    ColumnLayout {
        Layout.alignment: Qt.AlignHCenter
        Layout.fillWidth: true
        spacing: Kirigami.Units.largeSpacing
        
        Rectangle {
            width: 120
            height: 120
            radius: 20
            color: Kirigami.Theme.highlightColor
            Layout.alignment: Qt.AlignHCenter
            
            Kirigami.Icon {
                anchors.centerIn: parent
                source: "qrc:/icons/eLearn.svg"
                width: 80
                height: 80
                color: "white"
            }
        }
        
        Kirigami.Heading {
            level: 1
            text: "eLearn"
            Layout.alignment: Qt.AlignHCenter
            color: Kirigami.Theme.textColor
        }
        
        Label {
            text: "Open edX Mobile Learning App"
            Layout.alignment: Qt.AlignHCenter
            color: Kirigami.Theme.disabledTextColor
            font.pixelSize: 16
        }
        
        Label {
            text: "Version 1.0.0"
            Layout.alignment: Qt.AlignHCenter
            color: Kirigami.Theme.disabledTextColor
            font.pixelSize: 14
        }
    }
    
    // Description
    Kirigami.Card {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            Kirigami.Heading {
                level: 3
                text: "About"
                color: Kirigami.Theme.textColor
            }
            
            Label {
                text: "eLearn is a comprehensive mobile learning application designed specifically for Ubuntu Touch and Lomiri platforms. It provides seamless access to Open edX courses with offline capabilities, making quality education accessible anywhere, anytime."
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
                color: Kirigami.Theme.textColor
            }
        }
    }
    
    // Features
    Kirigami.Card {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            Kirigami.Heading {
                level: 3
                text: "Features"
                color: Kirigami.Theme.textColor
            }
            
            Repeater {
                model: [
                    "Course browsing and enrollment",
                    "Offline video and content support",
                    "Progress tracking and analytics",
                    "Quiz and assessment capabilities",
                    "Light and dark mode themes",
                    "Native Ubuntu Touch/Lomiri integration"
                ]
                
                delegate: RowLayout {
                    Layout.fillWidth: true
                    spacing: Kirigami.Units.mediumSpacing
                    
                    Kirigami.Icon {
                        source: "task-complete"
                        width: 16
                        height: 16
                        color: Kirigami.Theme.highlightColor
                    }
                    
                    Label {
                        text: modelData
                        Layout.fillWidth: true
                        color: Kirigami.Theme.textColor
                    }
                }
            }
        }
    }
    
    // Technology
    Kirigami.Card {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            Kirigami.Heading {
                level: 3
                text: "Technology"
                color: Kirigami.Theme.textColor
            }
            
            Repeater {
                model: [
                    "QML/JavaScript frontend",
                    "Kirigami UI framework",
                    "Open edX REST API integration",
                    "Ubuntu Touch/Lomiri native packaging"
                ]
                
                delegate: RowLayout {
                    Layout.fillWidth: true
                    spacing: Kirigami.Units.mediumSpacing
                    
                    Kirigami.Icon {
                        source: "applications-development"
                        width: 16
                        height: 16
                        color: Kirigami.Theme.highlightColor
                    }
                    
                    Label {
                        text: modelData
                        Layout.fillWidth: true
                        color: Kirigami.Theme.textColor
                    }
                }
            }
        }
    }
    
    // Credits
    Kirigami.Card {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            Kirigami.Heading {
                level: 3
                text: "Credits"
                color: Kirigami.Theme.textColor
            }
            
            Label {
                text: "Built with ❤️ for the Ubuntu Touch/Lomiri community"
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
                color: Kirigami.Theme.textColor
            }
            
            Label {
                text: "Powered by Open edX and the KDE Kirigami framework"
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
                color: Kirigami.Theme.disabledTextColor
                font.pixelSize: 12
            }
        }
    }
    
    // Contact
    Kirigami.Card {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            Kirigami.Heading {
                level: 3
                text: "Contact & Support"
                color: Kirigami.Theme.textColor
            }
            
            Button {
                text: "Report Issue"
                Layout.fillWidth: true
                onClicked: {
                    // Open issue reporting
                }
            }
            
            Button {
                text: "Feature Request"
                Layout.fillWidth: true
                onClicked: {
                    // Open feature request
                }
            }
            
            Button {
                text: "Source Code"
                Layout.fillWidth: true
                onClicked: {
                    // Open source code repository
                }
            }
        }
    }
}
