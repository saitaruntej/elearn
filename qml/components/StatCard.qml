import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import org.kde.kirigami 2.15 as Kirigami

Rectangle {
    id: card
    
    property string title: ""
    property int value: 0
    property string icon: ""
    property color accentColor: "#2196F3"
    
    Layout.fillWidth: true
    Layout.preferredHeight: 50
    radius: 8
    color: "#FFFFFF"
    border.color: "#E0E0E0"
    border.width: 1
    
    RowLayout {
        anchors.centerIn: parent
        spacing: 8
        
        // Icon with background circle
        Rectangle {
            width: 30
            height: 30
            radius: 50
            color: accentColor
            opacity: 0.1
            
            Text {
                anchors.centerIn: parent
                text: getIconEmoji(icon)
                font.pixelSize: 16
            }
        }
        
        ColumnLayout {
            spacing: 2
            
            // Value with animation
            Text {
                id: valueText
                text: value.toString()
                font.pixelSize: 18
                font.bold: true
                font.family: "Ubuntu, sans-serif"
                color: accentColor
            }
            
            // Title
            Text {
                text: title
                font.pixelSize: 10
                font.family: "Ubuntu, sans-serif"
                color: "#757575"
                font.weight: Font.Medium
            }
        }
    }
    
    // Value change animation
    Behavior on value {
        NumberAnimation {
            duration: 300
            easing.type: Easing.OutCubic
        }
    }
    
    // Helper function to convert icon names to emojis
    function getIconEmoji(iconName) {
        switch(iconName) {
            case "bookmark": return "📚"
            case "task-complete": return "✅"
            case "media-playback-start": return "▶️"
            case "clock": return "⏰"
            case "trophy": return "🏆"
            case "star": return "⭐"
            case "users": return "👥"
            case "chart": return "📊"
            default: return "📈"
        }
    }
}