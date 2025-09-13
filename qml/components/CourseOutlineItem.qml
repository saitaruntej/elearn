import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import org.kde.kirigami 2.15 as Kirigami

Kirigami.Card {
    id: card
    
    property var outlineData: ({})
    signal clicked()
    
    Layout.fillWidth: true
    Layout.margins: Kirigami.Units.smallSpacing
    
    contentItem: RowLayout {
        spacing: Kirigami.Units.mediumSpacing
        
        // Content type icon
        Rectangle {
            width: 40
            height: 40
            radius: 20
            color: getContentTypeColor(outlineData.type)
            
            Kirigami.Icon {
                anchors.centerIn: parent
                source: getContentTypeIcon(outlineData.type)
                width: 20
                height: 20
                color: "white"
            }
        }
        
        // Content info
        ColumnLayout {
            Layout.fillWidth: true
            spacing: Kirigami.Units.smallSpacing
            
            Label {
                text: outlineData.display_name || "Untitled"
                font.bold: true
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
                color: Kirigami.Theme.textColor
            }
            
            Label {
                text: getContentTypeDescription(outlineData.type)
                color: Kirigami.Theme.disabledTextColor
                font.pixelSize: 12
                Layout.fillWidth: true
            }
            
            // Progress indicator (if applicable)
            ProgressBar {
                Layout.fillWidth: true
                visible: outlineData.completion !== undefined
                value: outlineData.completion || 0
                from: 0
                to: 1
                height: 4
                
                background: Rectangle {
                    color: Kirigami.Theme.disabledTextColor
                    radius: 2
                }
                
                contentItem: Item {
                    Rectangle {
                        width: parent.width * (outlineData.completion || 0)
                        height: parent.height
                        color: Kirigami.Theme.highlightColor
                        radius: 2
                    }
                }
            }
        }
        
        // Status indicator
        Rectangle {
            width: 12
            height: 12
            radius: 6
            color: getStatusColor(outlineData.completion)
            visible: outlineData.completion !== undefined
        }
        
        // Play/access button
        Button {
            text: getActionText(outlineData.type, outlineData.completion)
            onClicked: {
                card.clicked()
            }
        }
    }
    
    function getContentTypeIcon(type) {
        switch(type) {
            case "video": return "media-playback-start"
            case "problem": return "task-complete"
            case "html": return "document"
            case "discussion": return "comments"
            case "chapter": return "folder"
            case "sequential": return "view-list"
            default: return "document"
        }
    }
    
    function getContentTypeColor(type) {
        switch(type) {
            case "video": return "#2196F3"
            case "problem": return "#4CAF50"
            case "html": return "#FF9800"
            case "discussion": return "#9C27B0"
            case "chapter": return "#607D8B"
            case "sequential": return "#795548"
            default: return Kirigami.Theme.highlightColor
        }
    }
    
    function getContentTypeDescription(type) {
        switch(type) {
            case "video": return "Video Lecture"
            case "problem": return "Quiz/Assignment"
            case "html": return "Reading Material"
            case "discussion": return "Discussion Forum"
            case "chapter": return "Chapter"
            case "sequential": return "Section"
            default: return "Content"
        }
    }
    
    function getStatusColor(completion) {
        if (completion === undefined) return Kirigami.Theme.disabledTextColor
        if (completion === 1) return "#4CAF50" // Completed
        if (completion > 0) return "#FF9800" // In Progress
        return "#F44336" // Not Started
    }
    
    function getActionText(type, completion) {
        if (completion === 1) return "Review"
        if (completion > 0) return "Continue"
        
        switch(type) {
            case "video": return "Watch"
            case "problem": return "Start"
            case "html": return "Read"
            case "discussion": return "Join"
            default: return "Open"
        }
    }
}
