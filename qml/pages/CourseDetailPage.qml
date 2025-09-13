import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import org.kde.kirigami 2.15 as Kirigami
import "../components"
import "../js/api.js" as API

Kirigami.ScrollablePage {
    id: page
    
    property string courseId: ""
    property var courseData: ({})
    
    title: courseData.name || "Course Details"
    
    actions.main: Kirigami.Action {
        icon.name: "view-refresh"
        text: "Refresh"
        onTriggered: {
            loadCourseDetails()
        }
    }
    
    // Course header
    Kirigami.Card {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            // Course thumbnail
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 200
                color: Kirigami.Theme.backgroundColor
                radius: 8
                
                Image {
                    anchors.fill: parent
                    anchors.margins: 4
                    source: courseData.media ? courseData.media.image.raw : ""
                    fillMode: Image.PreserveAspectCrop
                    smooth: true
                }
                
                // Course category badge
                Rectangle {
                    anchors.top: parent.top
                    anchors.left: parent.left
                    anchors.margins: 8
                    width: categoryLabel.implicitWidth + 12
                    height: categoryLabel.implicitHeight + 8
                    color: Kirigami.Theme.highlightColor
                    radius: 4
                    
                    Label {
                        id: categoryLabel
                        anchors.centerIn: parent
                        text: courseData.subjects ? courseData.subjects[0] : "General"
                        color: "white"
                        font.pixelSize: 12
                        font.bold: true
                    }
                }
            }
            
            // Course title
            Kirigami.Heading {
                level: 2
                text: courseData.name || "Untitled Course"
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
                color: Kirigami.Theme.textColor
            }
            
            // Course description
            Label {
                text: courseData.short_description || "No description available"
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
                color: Kirigami.Theme.textColor
            }
            
            // Course metadata
            ColumnLayout {
                Layout.fillWidth: true
                spacing: Kirigami.Units.smallSpacing
                
                RowLayout {
                    Layout.fillWidth: true
                    
                    Kirigami.Icon {
                        source: "calendar"
                        width: 16
                        height: 16
                        color: Kirigami.Theme.disabledTextColor
                    }
                    
                    Label {
                        text: "Start Date: " + (courseData.start ? new Date(courseData.start).toLocaleDateString() : "Self-paced")
                        color: Kirigami.Theme.disabledTextColor
                        font.pixelSize: 12
                    }
                }
                
                RowLayout {
                    Layout.fillWidth: true
                    
                    Kirigami.Icon {
                        source: "clock"
                        width: 16
                        height: 16
                        color: Kirigami.Theme.disabledTextColor
                    }
                    
                    Label {
                        text: "Duration: " + (courseData.estimated_hours || "Self-paced")
                        color: Kirigami.Theme.disabledTextColor
                        font.pixelSize: 12
                    }
                }
                
                RowLayout {
                    Layout.fillWidth: true
                    
                    Kirigami.Icon {
                        source: "user"
                        width: 16
                        height: 16
                        color: Kirigami.Theme.disabledTextColor
                    }
                    
                    Label {
                        text: "Instructor: " + (courseData.instructors ? courseData.instructors[0].name : "TBA")
                        color: Kirigami.Theme.disabledTextColor
                        font.pixelSize: 12
                    }
                }
            }
        }
    }
    
    // Enrollment section
    Kirigami.Card {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            RowLayout {
                Layout.fillWidth: true
                
                Label {
                    text: "Enrollment Status"
                    font.bold: true
                    color: Kirigami.Theme.textColor
                    Layout.fillWidth: true
                }
                
                Rectangle {
                    width: statusLabel.implicitWidth + 8
                    height: statusLabel.implicitHeight + 4
                    color: getEnrollmentStatusColor(courseData.enrollment_status)
                    radius: 2
                    
                    Label {
                        id: statusLabel
                        anchors.centerIn: parent
                        text: getEnrollmentStatusText(courseData.enrollment_status)
                        color: "white"
                        font.pixelSize: 10
                        font.bold: true
                    }
                }
            }
            
            Button {
                text: courseData.enrollment_status === "enrolled" ? "Continue Learning" : "Enroll in Course"
                Layout.fillWidth: true
                highlighted: true
                onClicked: {
                    if (courseData.enrollment_status === "enrolled") {
                        pageStack.push("qrc:/qml/pages/CoursePlayerPage.qml", {
                            courseId: courseId
                        })
                    } else {
                        enrollInCourse()
                    }
                }
            }
        }
    }
    
    // Course outline
    Label {
        font.bold: true
        font.pixelSize: 16
        Layout.topMargin: 20
        text: "Course Outline"
        Layout.fillWidth: true
    }
    
    ListView {
        id: outlineList
        Layout.fillWidth: true
        Layout.preferredHeight: 300
        
        model: courseOutlineModel
        
        delegate: CourseOutlineItem {
            width: parent.width
            outlineData: model
            onClicked: {
                if (model.type === "video") {
                    pageStack.push("qrc:/qml/pages/VideoPlayerPage.qml", {
                        courseId: courseId,
                        blockId: model.id,
                        title: model.display_name
                    })
                } else if (model.type === "problem") {
                    pageStack.push("qrc:/qml/pages/QuizPage.qml", {
                        courseId: courseId,
                        blockId: model.id,
                        title: model.display_name
                    })
                }
            }
        }
        
        ScrollBar.vertical: ScrollBar {}
    }
    
    // Loading indicator
    BusyIndicator {
        id: loadingIndicator
        Layout.alignment: Qt.AlignCenter
        visible: isLoading
        running: isLoading
    }
    
    // Data models
    ListModel {
        id: courseOutlineModel
    }
    
    // Properties
    property bool isLoading: false
    
    // Functions
    function loadCourseDetails() {
        isLoading = true
        
        API.getCourseDetail(courseId, function(course) {
            courseData = course
            isLoading = false
            
            // Load course outline
            API.getCourseOutline(courseId, function(outline) {
                courseOutlineModel.clear()
                if (outline && outline.blocks) {
                    for (var blockId in outline.blocks) {
                        var block = outline.blocks[blockId]
                        courseOutlineModel.append(block)
                    }
                }
            })
        })
    }
    
    function enrollInCourse() {
        API.enrollInCourse(courseId, function(error, response) {
            if (error) {
                showPassiveNotification("Enrollment failed: " + error, "long")
            } else {
                courseData.enrollment_status = "enrolled"
                showPassiveNotification("Successfully enrolled in course!", "short")
            }
        })
    }
    
    function getEnrollmentStatusText(status) {
        switch(status) {
            case "enrolled": return "Enrolled"
            case "not_enrolled": return "Not Enrolled"
            default: return "Unknown"
        }
    }
    
    function getEnrollmentStatusColor(status) {
        switch(status) {
            case "enrolled": return "#4CAF50"
            case "not_enrolled": return "#FF9800"
            default: return Kirigami.Theme.disabledTextColor
        }
    }
    
    Component.onCompleted: {
        loadCourseDetails()
    }
}
