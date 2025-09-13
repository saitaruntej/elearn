import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import org.kde.kirigami 2.15 as Kirigami
import "../components"
import "../js/api.js" as API

Kirigami.ScrollablePage {
    id: page
    
    title: "My Courses"
    
    actions.main: Kirigami.Action {
        icon.name: "view-refresh"
        text: "Refresh"
        onTriggered: {
            loadEnrolledCourses()
        }
    }
    
    actions.left: Kirigami.Action {
        text: "Browse Courses"
        icon.name: "view-list"
        onTriggered: {
            pageStack.push("qrc:/qml/pages/BrowseCoursesPage.qml")
        }
    }
    
    // Course status tabs
    TabBar {
        id: statusTabs
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        
        TabButton {
            text: "All"
            checked: true
        }
        
        TabButton {
            text: "In Progress"
        }
        
        TabButton {
            text: "Completed"
        }
        
        TabButton {
            text: "Not Started"
        }
    }
    
    // Loading indicator
    BusyIndicator {
        id: loadingIndicator
        Layout.alignment: Qt.AlignCenter
        visible: isLoading
        running: isLoading
    }
    
    // Courses list
    ListView {
        id: coursesList
        Layout.fillWidth: true
        Layout.fillHeight: true
        visible: !isLoading
        
        model: enrolledCoursesModel
        
        delegate: EnrolledCourseCard {
            width: parent.width
            courseData: model
            onClicked: {
                pageStack.push("qrc:/qml/pages/CourseDetailPage.qml", {
                    courseId: model.id
                })
            }
            onResumeClicked: {
                pageStack.push("qrc:/qml/pages/CoursePlayerPage.qml", {
                    courseId: model.id,
                    resumeFrom: model.lastAccessedBlock
                })
            }
        }
        
        ScrollBar.vertical: ScrollBar {}
    }
    
    // Empty state
    Rectangle {
        Layout.fillWidth: true
        Layout.fillHeight: true
        visible: !isLoading && enrolledCoursesModel.count === 0
        color: "transparent"
        
        Column {
            anchors.centerIn: parent
            spacing: 20
            
            Text {
                text: "📚"
                font.pixelSize: 48
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            Text {
                text: "No enrolled courses"
                font.bold: true
                font.pixelSize: 18
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            Text {
                text: "Browse courses to find something interesting to learn!"
                font.pixelSize: 14
                color: "gray"
                anchors.horizontalCenter: parent.horizontalCenter
                horizontalAlignment: Text.AlignHCenter
            }
        }
    }
    
    // Data models
    ListModel {
        id: enrolledCoursesModel
    }
    
    // Properties
    property bool isLoading: false
    
    // Functions
    function loadEnrolledCourses() {
        isLoading = true
        
        API.getEnrolledCourses(function(courses) {
            isLoading = false
            enrolledCoursesModel.clear()
            
            for (var i = 0; i < courses.length; i++) {
                var course = courses[i]
                
                // Get progress for each course
                API.getCourseProgress(course.course_id, function(progress) {
                    course.progress = progress ? progress.percentage : 0
                    course.status = getCourseStatus(course.progress, course.start_date, course.end_date)
                })
                
                enrolledCoursesModel.append(course)
            }
        })
    }
    
    function getCourseStatus(progress, startDate, endDate) {
        var now = new Date()
        var start = new Date(startDate)
        var end = new Date(endDate)
        
        if (progress === 0) {
            return "not_started"
        } else if (progress === 1) {
            return "completed"
        } else {
            return "in_progress"
        }
    }
    
    function filterCoursesByStatus(status) {
        // This would filter the courses based on the selected tab
        // For now, we'll show all courses
    }
    
    Component.onCompleted: {
        loadEnrolledCourses()
    }
    
    // Connect tab changes
    Connections {
        target: statusTabs
        onCurrentIndexChanged: {
            filterCoursesByStatus(statusTabs.currentIndex)
        }
    }
}
