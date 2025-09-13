import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import QtGraphicalEffects 1.0
import org.kde.kirigami 2.15 as Kirigami
import "../" as Theme

Rectangle {
    id: card
    
    property string title: ""
    property string subtitle: ""
    property int courseCount: 0
    property color color: Theme.primaryBlue
    signal clicked()
    
    Layout.fillWidth: true
    Layout.preferredHeight: 100
    radius: Theme.radiusLg
    border.color: Theme.mediumGray
    border.width: 1
    
    // Solid color background (simplified for compatibility)
    color: color
    
    // Shadow effect
    layer.enabled: true
    layer.effect: DropShadow {
        horizontalOffset: 0
        verticalOffset: 4
        radius: 12
        samples: 17
        color: "#1A000000"
        transparentBorder: true
    }
    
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
        anchors.margins: Theme.spacingMd
        spacing: Theme.spacingSm
        
        Text {
            text: title
            font.pixelSize: Theme.fontSizeH4
            font.family: Theme.fontFamily
            font.bold: true
            color: Theme.white
            Layout.fillWidth: true
        }
        
        Text {
            text: subtitle
            font.pixelSize: Theme.fontSizeCaption
            font.family: Theme.fontFamily
            color: Theme.white
            opacity: 0.9
            Layout.fillWidth: true
        }
        
        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true
        }
        
        RowLayout {
            Layout.fillWidth: true
            
            Text {
                text: courseCount + " courses"
                font.pixelSize: Theme.fontSizeSmall
                font.family: Theme.fontFamily
                color: Theme.white
                opacity: 0.8
            }
            
            Item {
                Layout.fillWidth: true
            }
            
            Text {
                text: "→"
                font.pixelSize: Theme.fontSizeCaption
                font.family: Theme.fontFamily
                color: Theme.white
                font.bold: true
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
            }
        },
        State {
            name: "hovered"
            PropertyChanges {
                target: card
                scale: 1.02
            }
        },
        State {
            name: "pressed"
            PropertyChanges {
                target: card
                scale: 0.98
            }
        }
    ]
    
    transitions: Transition {
        NumberAnimation {
            properties: "scale"
            duration: Theme.animationFast
            easing.type: Theme.easeOut
        }
    }
}
