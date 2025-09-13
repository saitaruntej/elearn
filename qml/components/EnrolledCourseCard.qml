import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import org.kde.kirigami 2.15 as Kirigami

Kirigami.Card {
    id: card
    
    property var courseData: ({})
    signal clicked()
    signal resumeClicked()
    
    Layout.fillWidth: true
    Layout.margins: Kirigami.Units.smallSpacing
    
    contentItem: ColumnLayout {
        spacing: Kirigami.Units.mediumSpacing
        
        // Course header
        RowLayout {
            Layout.fillWidth: true
            spacing: Kirigami.Units.mediumSpacing
            
            // Course thumbnail
            Rectangle {
                width: 80
                height: 60
                color: Kirigami.Theme.backgroundColor
                radius: 4
                
                Image {
                    anchors.fill: parent
                    anchors.margins: 2
                    source: courseData.media ? courseData.media.image.raw : ""
                    fillMode: Image.PreserveAspectCrop
                    smooth: true
                }
            }
            
            // Course info
            ColumnLayout {
                Layout.fillWidth: true
                spacing: Kirigami.Units.smallSpacing
                
                Label {
                    text: courseData.course_name || "Untitled Course"
                    font.bold: true
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                    color: Kirigami.Theme.textColor
                }
                
                Label {
                    text: courseData.course_short_description || "No description available"
                    wrapMode: Text.WordWrap
                    maximumLineCount: 2
                    elide: Text.ElideRight
                    Layout.fillWidth: true
                    color: Kirigami.Theme.disabledTextColor
                    font.pixelSize: 12
                }
                
                // Course status badge
                Rectangle {
                    width: statusLabel.implicitWidth + 8
                    height: statusLabel.implicitHeight + 4
                    color: getStatusColor(courseData.status)
                    radius: 2
                    
                    Label {
                        id: statusLabel
                        anchors.centerIn: parent
                        text: getStatusText(courseData.status)
                        color: "white"
                        font.pixelSize: 10
                        font.bold: true
                    }
                }
            }
        }
        
        // Progress section
        ColumnLayout {
            Layout.fillWidth: true
            spacing: Kirigami.Units.smallSpacing
            
            RowLayout {
                Layout.fillWidth: true
                
                Label {
                    text: "Progress"
                    color: Kirigami.Theme.textColor
                    font.pixelSize: 12
                }
                
                Item {
                    Layout.fillWidth: true
                }
                
                Label {
                    text: Math.round((courseData.progress || 0) * 100) + "%"
                    color: Kirigami.Theme.highlightColor
                    font.pixelSize: 12
                    font.bold: true
                }
            }
            
            ProgressBar {
                Layout.fillWidth: true
                value: courseData.progress || 0
                from: 0
                to: 1
                
                background: Rectangle {
                    color: Kirigami.Theme.disabledTextColor
                    radius: 2
                }
                
                contentItem: Item {
                    Rectangle {
                        width: parent.width * (courseData.progress || 0)
                        height: parent.height
                        color: Kirigami.Theme.highlightColor
                        radius: 2
                    }
                }
            }
        }
        
        // Action buttons
        RowLayout {
            Layout.fillWidth: true
            spacing: Kirigami.Units.mediumSpacing
            
            Button {
                text: "View Details"
                Layout.fillWidth: true
                onClicked: {
                    card.clicked()
                }
            }
            
            Button {
                text: courseData.status === "not_started" ? "Start Course" : "Resume"
                Layout.fillWidth: true
                highlighted: true
                onClicked: {
                    card.resumeClicked()
                }
            }
        }
        
        // Last accessed info
        Label {
            text: "Last accessed: " + formatLastAccessed(courseData.last_accessed)
            color: Kirigami.Theme.disabledTextColor
            font.pixelSize: 10
            Layout.fillWidth: true
        }
    }
    
    function getStatusText(status) {
        switch(status) {
            case "in_progress": return "In Progress"
            case "completed": return "Completed"
            case "not_started": return "Not Started"
            default: return "Unknown"
        }
    }
    
    function getStatusColor(status) {
        switch(status) {
            case "in_progress": return "#FF9800"
            case "completed": return "#4CAF50"
            case "not_started": return "#2196F3"
            default: return Kirigami.Theme.disabledTextColor
        }
    }
    
    function formatLastAccessed(timestamp) {
        if (!timestamp) return "Never"
        
        var date = new Date(timestamp)
        var now = new Date()
        var diff = now - date
        
        if (diff < 86400000) { // Less than 1 day
            return "Today"
        } else if (diff < 604800000) { // Less than 1 week
            return Math.floor(diff / 86400000) + " days ago"
        } else {
            return date.toLocaleDateString()
        }
    }
}
