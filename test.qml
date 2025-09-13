import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12

ApplicationWindow {
    id: root
    
    title: "eLearn Test"
    width: 400
    height: 300
    visible: true
    
    Rectangle {
        anchors.fill: parent
        color: "lightblue"
        
        Text {
            anchors.centerIn: parent
            text: "eLearn Test Application\nIf you can see this, the basic setup works!"
            font.pixelSize: 18
            horizontalAlignment: Text.AlignHCenter
        }
    }
}
