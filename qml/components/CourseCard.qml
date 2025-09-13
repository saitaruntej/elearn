import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import org.kde.kirigami 2.15 as Kirigami

Rectangle {
    id: card
    
    property var courseData: ({})
    signal clicked()
    
    // Modern card styling
    width: 300
    height: 280
    radius: 12
    color: "#FFFFFF"
    border.color: "#E0E0E0"
    border.width: 1
    
    // Hover and press effects
    property bool isPressed: false
    
    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        onEntered: card.state = "hovered"
        onExited: card.state = "normal"
        onPressed: card.state = "pressed"
        onReleased: card.state = "hovered"
        onClicked: card.clicked()
    }
    
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 16
        
        // Course thumbnail with gradient overlay
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 120
            radius: 8
            color: "#F5F5F5"
            
            // Course image or placeholder
            Image {
                id: courseImage
                anchors.fill: parent
                source: courseData.media ? courseData.media.image.raw : ""
                fillMode: Image.PreserveAspectCrop
                smooth: true
                visible: source !== ""
            }
            
            // Placeholder for courses without images
            Rectangle {
                anchors.fill: parent
                visible: courseImage.source === ""
                color: getCategoryColor(courseData.subjects ? courseData.subjects[0] : "General")
                
                Text {
                    anchors.centerIn: parent
                    text: "📚"
                    font.pixelSize: 32
                    color: "white"
                }
            }
            
            // Course category badge
            Rectangle {
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.margins: 8
                width: categoryLabel.implicitWidth + 16
                height: categoryLabel.implicitHeight + 8
                color: getCategoryColor(courseData.subjects ? courseData.subjects[0] : "General")
                radius: 50
                
                Text {
                    id: categoryLabel
                    anchors.centerIn: parent
                    text: courseData.subjects ? courseData.subjects[0] : "General"
                    color: "white"
                    font.pixelSize: 12
                    font.bold: true
                    font.family: "Ubuntu, sans-serif"
                }
            }
            
            // Difficulty indicator
            Rectangle {
                anchors.top: parent.top
                anchors.right: parent.right
                anchors.margins: 8
                width: difficultyLabel.implicitWidth + 8
                height: difficultyLabel.implicitHeight + 8
                color: "#000000"
                opacity: 0.7
                radius: 50
                
                Text {
                    id: difficultyLabel
                    anchors.centerIn: parent
                    text: getDifficultyIcon(courseData.difficulty)
                    color: "white"
                    font.pixelSize: 12
                }
            }
        }
        
        // Course title
        Text {
            Layout.fillWidth: true
            text: courseData.name || "Untitled Course"
            font.pixelSize: 18
            font.bold: true
            font.family: "Ubuntu, sans-serif"
            color: "#212121"
            wrapMode: Text.WordWrap
            maximumLineCount: 2
            elide: Text.ElideRight
            lineHeight: 1.2
        }
        
        // Course description
        Text {
            Layout.fillWidth: true
            text: courseData.short_description || "No description available"
            font.pixelSize: 14
            font.family: "Ubuntu, sans-serif"
            color: "#757575"
            wrapMode: Text.WordWrap
            maximumLineCount: 2
            elide: Text.ElideRight
            lineHeight: 1.3
        }
        
        // Course metadata and progress
        ColumnLayout {
            Layout.fillWidth: true
            spacing: 8
            
            // Course info row
            RowLayout {
                Layout.fillWidth: true
                spacing: 16
                
                // Duration/Start date
                RowLayout {
                    spacing: 4
                    
                    Text {
                        text: "📅"
                        font.pixelSize: 12
                    }
                    
                    Text {
                        text: courseData.start ? new Date(courseData.start).toLocaleDateString() : "Self-paced"
                        font.pixelSize: 12
                        font.family: "Ubuntu, sans-serif"
                        color: "#757575"
                    }
                }
                
                Item {
                    Layout.fillWidth: true
                }
                
                // Pacing type
                Text {
                    text: courseData.pacing_type === "instructor" ? "Instructor-led" : "Self-paced"
                    font.pixelSize: 12
                    font.family: "Ubuntu, sans-serif"
                    color: "#757575"
                }
            }
            
            // Progress bar (if enrolled)
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 6
                visible: courseData.progress !== undefined
                color: "#F5F5F5"
                radius: 50
                
                Rectangle {
                    width: parent.width * (courseData.progress || 0)
                    height: parent.height
                    color: "#4CAF50"
                    radius: 50
                    
                    Behavior on width {
                        NumberAnimation {
                            duration: 300
                            easing.type: Easing.OutCubic
                        }
                    }
                }
                
                Text {
                    anchors.right: parent.right
                    anchors.top: parent.bottom
                    anchors.topMargin: 4
                    text: Math.round((courseData.progress || 0) * 100) + "%"
                    font.pixelSize: 12
                    font.family: "Ubuntu, sans-serif"
                    color: "#4CAF50"
                    font.bold: true
                }
            }
        }
    }
    
    // Interactive states
    states: [
        State {
            name: "normal"
            PropertyChanges {
                target: card
                scale: 1.0
                border.color: "#E0E0E0"
            }
        },
        State {
            name: "hovered"
            PropertyChanges {
                target: card
                scale: 1.02
                border.color: "#2196F3"
            }
        },
        State {
            name: "pressed"
            PropertyChanges {
                target: card
                scale: 0.98
                border.color: "#1976D2"
            }
        }
    ]
    
    transitions: Transition {
        NumberAnimation {
            properties: "scale"
            duration: 150
            easing.type: Easing.OutCubic
        }
        ColorAnimation {
            properties: "border.color"
            duration: 150
        }
    }
    
    // Helper function for difficulty icons
    function getDifficultyIcon(difficulty) {
        switch(difficulty) {
            case "beginner": return "🟢"
            case "intermediate": return "🟡"
            case "advanced": return "🔴"
            default: return "⚪"
        }
    }
    
    // Helper function for category colors
    function getCategoryColor(category) {
        switch(category.toLowerCase()) {
            case "computer science":
            case "programming":
            case "technology":
                return "#009688"
            case "mathematics":
            case "science":
                return "#2196F3"
            case "business":
            case "professional":
                return "#FF9800"
            case "arts":
            case "design":
                return "#9C27B0"
            case "languages":
                return "#4CAF50"
            default:
                return "#2196F3"
        }
    }
}