import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import QtGraphicalEffects 1.0
import org.kde.kirigami 2.15 as Kirigami
import "../" as Theme

Rectangle {
    id: card
    
    property var activityData: ({})
    
    Layout.fillWidth: true
    Layout.margins: Theme.spacingSm
    height: 80
    radius: Theme.radiusMd
    color: Theme.surfaceLight
    border.color: Theme.mediumGray
    border.width: 1
    
    // Subtle shadow
    layer.enabled: true
    layer.effect: DropShadow {
        horizontalOffset: 0
        verticalOffset: 2
        radius: 6
        samples: 17
        color: "#0A000000"
        transparentBorder: true
    }
    
    RowLayout {
        anchors.fill: parent
        anchors.margins: Theme.spacingMd
        spacing: Theme.spacingMd
        
        // Activity icon with modern styling
        Rectangle {
            width: 50
            height: 50
            radius: Theme.radiusRound
            color: getActivityColor(activityData.type)
            
            Text {
                anchors.centerIn: parent
                text: activityData.icon || getActivityEmoji(activityData.type)
                font.pixelSize: 20
                color: Theme.white
            }
        }
        
        // Activity content
        ColumnLayout {
            Layout.fillWidth: true
            spacing: Theme.spacingXs
            
            Text {
                text: activityData.title || "Activity"
                font.pixelSize: Theme.fontSizeBody
                font.family: Theme.fontFamily
                font.bold: true
                color: Theme.textPrimary
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
                maximumLineCount: 1
                elide: Text.ElideRight
            }
            
            Text {
                text: activityData.description || ""
                font.pixelSize: Theme.fontSizeCaption
                font.family: Theme.fontFamily
                color: Theme.textSecondary
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
                maximumLineCount: 2
                elide: Text.ElideRight
            }
            
            Text {
                text: formatTimestamp(activityData.timestamp)
                font.pixelSize: Theme.fontSizeSmall
                font.family: Theme.fontFamily
                color: Theme.textDisabled
            }
        }
        
        // Progress indicator (if applicable)
        Rectangle {
            visible: activityData.progress !== undefined
            width: 60
            height: 6
            radius: Theme.radiusRound
            color: Theme.lightGray
            
            Rectangle {
                width: parent.width * (activityData.progress || 0)
                height: parent.height
                radius: Theme.radiusRound
                color: getActivityColor(activityData.type)
                
                Behavior on width {
                    NumberAnimation {
                        duration: Theme.animationNormal
                        easing.type: Theme.easeOut
                    }
                }
            }
        }
    }
    
    function getActivityEmoji(type) {
        switch(type) {
            case "video": return "🎥"
            case "quiz": return "📝"
            case "assignment": return "📋"
            case "discussion": return "💬"
            case "enrollment": return "📚"
            case "course_completed": return "✅"
            case "course_started": return "🚀"
            case "achievement": return "🏆"
            default: return "📄"
        }
    }
    
    function getActivityColor(type) {
        switch(type) {
            case "video": return Theme.primaryBlue
            case "quiz": return Theme.accentGreen
            case "assignment": return Theme.accentOrange
            case "discussion": return Theme.accentPurple
            case "enrollment": return Theme.error
            case "course_completed": return Theme.accentGreen
            case "course_started": return Theme.primaryBlue
            case "achievement": return Theme.accentOrange
            default: return Theme.primaryBlue
        }
    }
    
    function formatTimestamp(timestamp) {
        if (!timestamp) return ""
        
        var date = new Date(timestamp)
        var now = new Date()
        var diff = now - date
        
        if (diff < 60000) { // Less than 1 minute
            return "Just now"
        } else if (diff < 3600000) { // Less than 1 hour
            return Math.floor(diff / 60000) + " minutes ago"
        } else if (diff < 86400000) { // Less than 1 day
            return Math.floor(diff / 3600000) + " hours ago"
        } else {
            return date.toLocaleDateString()
        }
    }
}
