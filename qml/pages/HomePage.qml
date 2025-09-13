import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import org.kde.kirigami 2.15 as Kirigami
import "../components"
import "../js/api.js" as API

Page {
    id: page
    
    title: "eLearn"
    
    ScrollView {
        anchors.fill: parent
        contentWidth: parent.width
        contentHeight: mainColumn.height
        
        ColumnLayout {
            id: mainColumn
            width: parent.width
            spacing: 0
    
            // Modern header with gradient background
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 140
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#2196F3" }
                    GradientStop { position: 1.0; color: "#1976D2" }
                }
                
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 12
                    
                    RowLayout {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 40
                        
                        ColumnLayout {
                Layout.fillWidth: true
                            spacing: 2
                            
                            Text {
                                text: "Welcome back! 👋"
                                font.pixelSize: 18
                                font.family: "Ubuntu, sans-serif"
                                font.bold: true
                                color: "white"
                            }
                            
                            Text {
                                text: "Ready to continue your learning journey?"
                                font.pixelSize: 12
                                font.family: "Ubuntu, sans-serif"
                                color: "white"
                                opacity: 0.9
                            }
                        }
                        
                        // Profile avatar placeholder
                        Rectangle {
                            width: 40
                            height: 40
                            radius: 50
                            color: "white"
                            opacity: 0.2
                            
                            Text {
                                anchors.centerIn: parent
                                text: "👤"
                                font.pixelSize: 20
                                color: "white"
                            }
                        }
                    }
                    
                    // Quick stats in header
            RowLayout {
                Layout.fillWidth: true
                        Layout.preferredHeight: 50
                        spacing: 8
                
                StatCard {
                    title: "Enrolled"
                    value: enrolledCount
                    icon: "bookmark"
                            accentColor: "white"
                            Layout.fillWidth: true
                            Layout.preferredHeight: 50
                }
                
                StatCard {
                    title: "Completed"
                    value: completedCount
                    icon: "task-complete"
                            accentColor: "white"
                            Layout.fillWidth: true
                            Layout.preferredHeight: 50
                }
                
                StatCard {
                    title: "In Progress"
                    value: inProgressCount
                    icon: "media-playback-start"
                            accentColor: "white"
                            Layout.fillWidth: true
                            Layout.preferredHeight: 50
                        }
                    }
                }
            }
    
            // Refresh button
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 50
                color: "#F5F5F5"
                
                Button {
                    anchors.centerIn: parent
                    text: "🔄 Refresh"
                    onClicked: {
                        loadHomeContent()
                    }
                }
            }
    
            // Featured courses section with modern styling
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 350
                color: "transparent"
                
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 12
                    
                    RowLayout {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 30
                        
                        Text {
                            text: "🔥 Featured Courses"
                            font.pixelSize: 18
                            font.family: "Ubuntu, sans-serif"
                            font.bold: true
                            color: "#212121"
                        }
                        
                        Item {
        Layout.fillWidth: true
                        }
                        
                        Text {
                            text: "See All"
                            font.pixelSize: 14
                            font.family: "Ubuntu, sans-serif"
                            color: "#2196F3"
                            font.weight: Font.Medium
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    pageStack.push("qrc:/qml/pages/BrowseCoursesPage.qml")
                                }
                            }
                        }
    }
    
    ListView {
        id: featuredCoursesList
        Layout.fillWidth: true
                        Layout.fillHeight: true
        orientation: ListView.Horizontal
                        spacing: 12
        
        model: featuredCoursesModel
        
        delegate: CourseCard {
                            width: 260
                            height: 280
            courseData: model
            onClicked: {
                pageStack.push("qrc:/qml/pages/CourseDetailPage.qml", {
                    courseId: model.id
                })
            }
        }
        
                        ScrollBar.horizontal: ScrollBar {
                            policy: ScrollBar.AsNeeded
                        }
                    }
                }
            }
    
            // Category quick access
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 250
                color: "transparent"
                
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 12
                    
                    Text {
                        text: "📚 Browse by Category"
                        font.pixelSize: 18
                        font.family: "Ubuntu, sans-serif"
                        font.bold: true
                        color: "#212121"
                        Layout.preferredHeight: 25
                    }
                    
                    GridLayout {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        columns: 2
                        rowSpacing: 12
                        columnSpacing: 12
                
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 100
                            radius: 12
                            color: "#009688"
                            
                            ColumnLayout {
                                anchors.centerIn: parent
                                spacing: 8
                                
                                Text {
                                    text: "💻 Technology"
                                    font.pixelSize: 18
                                    font.family: "Ubuntu, sans-serif"
                                    font.bold: true
                                    color: "white"
                                    Layout.alignment: Qt.AlignHCenter
                                }
                                
                                Text {
                                    text: "Programming & CS"
                                    font.pixelSize: 14
                                    font.family: "Ubuntu, sans-serif"
                                    color: "white"
                                    opacity: 0.9
                                    Layout.alignment: Qt.AlignHCenter
                                }
                                
                                Text {
                                    text: "45 courses"
                                    font.pixelSize: 12
                                    font.family: "Ubuntu, sans-serif"
                                    color: "white"
                                    opacity: 0.8
                                    Layout.alignment: Qt.AlignHCenter
                                }
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    pageStack.push("qrc:/qml/pages/BrowseCoursesPage.qml", {
                                        category: "Computer Science"
                                    })
                                }
                            }
                        }
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 100
                            radius: 12
                            color: "#FF9800"
                            
                            ColumnLayout {
                                anchors.centerIn: parent
                                spacing: 8
                                
                                Text {
                                    text: "📊 Business"
                                    font.pixelSize: 18
                                    font.family: "Ubuntu, sans-serif"
                                    font.bold: true
                                    color: "white"
                                    Layout.alignment: Qt.AlignHCenter
                                }
                                
                                Text {
                                    text: "Professional Skills"
                                    font.pixelSize: 14
                                    font.family: "Ubuntu, sans-serif"
                                    color: "white"
                                    opacity: 0.9
                                    Layout.alignment: Qt.AlignHCenter
                                }
                                
                                Text {
                                    text: "32 courses"
                                    font.pixelSize: 12
                                    font.family: "Ubuntu, sans-serif"
                                    color: "white"
                                    opacity: 0.8
                                    Layout.alignment: Qt.AlignHCenter
                                }
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    pageStack.push("qrc:/qml/pages/BrowseCoursesPage.qml", {
                                        category: "Business"
                                    })
                                }
                            }
                        }
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 100
                            radius: 12
                            color: "#2196F3"
                            
                            ColumnLayout {
                                anchors.centerIn: parent
                                spacing: 8
                                
                                Text {
                                    text: "🔬 Science"
                                    font.pixelSize: 18
                                    font.family: "Ubuntu, sans-serif"
                                    font.bold: true
                                    color: "white"
                                    Layout.alignment: Qt.AlignHCenter
                                }
                                
                                Text {
                                    text: "Math & Sciences"
                                    font.pixelSize: 14
                                    font.family: "Ubuntu, sans-serif"
                                    color: "white"
                                    opacity: 0.9
                                    Layout.alignment: Qt.AlignHCenter
                                }
                                
                                Text {
                                    text: "28 courses"
                                    font.pixelSize: 12
                                    font.family: "Ubuntu, sans-serif"
                                    color: "white"
                                    opacity: 0.8
                                    Layout.alignment: Qt.AlignHCenter
                                }
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    pageStack.push("qrc:/qml/pages/BrowseCoursesPage.qml", {
                                        category: "Science"
                                    })
                                }
                            }
                        }
                        
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 100
                            radius: 12
                            color: "#9C27B0"
                            
                            ColumnLayout {
                                anchors.centerIn: parent
                                spacing: 8
                                
                                Text {
                                    text: "🎨 Arts"
                                    font.pixelSize: 18
                                    font.family: "Ubuntu, sans-serif"
                                    font.bold: true
                                    color: "white"
                                    Layout.alignment: Qt.AlignHCenter
                                }
                                
                                Text {
                                    text: "Creative & Design"
                                    font.pixelSize: 14
                                    font.family: "Ubuntu, sans-serif"
                                    color: "white"
                                    opacity: 0.9
                                    Layout.alignment: Qt.AlignHCenter
                                }
                                
                                Text {
                                    text: "19 courses"
                                    font.pixelSize: 12
                                    font.family: "Ubuntu, sans-serif"
                                    color: "white"
                                    opacity: 0.8
                                    Layout.alignment: Qt.AlignHCenter
                                }
                            }
                            
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    pageStack.push("qrc:/qml/pages/BrowseCoursesPage.qml", {
                                        category: "Arts"
                                    })
                                }
                            }
                        }
                    }
                }
    }
    
    // Recent activity section
            Rectangle {
        Layout.fillWidth: true
                Layout.preferredHeight: 250
                color: "transparent"
                
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 12
                    
                    Text {
                        text: "📈 Recent Activity"
                        font.pixelSize: 18
                        font.family: "Ubuntu, sans-serif"
                        font.bold: true
                        color: "#212121"
                        Layout.preferredHeight: 25
    }
    
    ListView {
        id: recentActivityList
        Layout.fillWidth: true
                        Layout.fillHeight: true
        
        model: recentActivityModel
        
                        delegate: Rectangle {
            width: parent.width
                            height: 80
                            radius: 8
                            color: "#FFFFFF"
                            border.color: "#E0E0E0"
                            border.width: 1
                            
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 16
                                spacing: 16
                                
                                Rectangle {
                                    width: 50
                                    height: 50
                                    radius: 50
                                    color: getActivityColor(model.type)
                                    
                                    Text {
                                        anchors.centerIn: parent
                                        text: model.icon || getActivityEmoji(model.type)
                                        font.pixelSize: 20
                                        color: "white"
                                    }
                                }
                                
                                ColumnLayout {
                                    Layout.fillWidth: true
                                    spacing: 4
                                    
                                    Text {
                                        text: model.title || "Activity"
                                        font.pixelSize: 16
                                        font.family: "Ubuntu, sans-serif"
                                        font.bold: true
                                        color: "#212121"
                                        wrapMode: Text.WordWrap
                                        Layout.fillWidth: true
                                        maximumLineCount: 1
                                        elide: Text.ElideRight
                                    }
                                    
                                    Text {
                                        text: model.description || ""
                                        font.pixelSize: 14
                                        font.family: "Ubuntu, sans-serif"
                                        color: "#757575"
                                        wrapMode: Text.WordWrap
                                        Layout.fillWidth: true
                                        maximumLineCount: 2
                                        elide: Text.ElideRight
                                    }
                                    
                                    Text {
                                        text: formatTimestamp(model.timestamp)
                                        font.pixelSize: 12
                                        font.family: "Ubuntu, sans-serif"
                                        color: "#BDBDBD"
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
                                    case "video": return "#2196F3"
                                    case "quiz": return "#4CAF50"
                                    case "assignment": return "#FF9800"
                                    case "discussion": return "#9C27B0"
                                    case "enrollment": return "#F44336"
                                    case "course_completed": return "#4CAF50"
                                    case "course_started": return "#2196F3"
                                    case "achievement": return "#FF9800"
                                    default: return "#2196F3"
                                }
                            }
                            
                            function formatTimestamp(timestamp) {
                                if (!timestamp) return ""
                                
                                var date = new Date(timestamp)
                                var now = new Date()
                                var diff = now - date
                                
                                if (diff < 60000) {
                                    return "Just now"
                                } else if (diff < 3600000) {
                                    return Math.floor(diff / 60000) + " minutes ago"
                                } else if (diff < 86400000) {
                                    return Math.floor(diff / 3600000) + " hours ago"
                                } else {
                                    return date.toLocaleDateString()
                                }
                            }
                        }
                        
                        ScrollBar.vertical: ScrollBar {
                            policy: ScrollBar.AsNeeded
                        }
                    }
                }
            }
        }
    }
    
    // Data models
    ListModel {
        id: featuredCoursesModel
    }
    
    ListModel {
        id: recentActivityModel
    }
    
    // Properties
    property int enrolledCount: 0
    property int completedCount: 0
    property int inProgressCount: 0
    
    // Functions
    function loadHomeContent() {
        // Load sample featured courses for demo
        loadSampleFeaturedCourses()
        
        // Load user stats
        API.getUserStats(function(stats) {
            enrolledCount = stats.enrolled || 0
            completedCount = stats.completed || 0
            inProgressCount = stats.inProgress || 0
        })
        
        // Load recent activity
        API.getRecentActivity(function(activities) {
            recentActivityModel.clear()
            for (var i = 0; i < activities.length; i++) {
                recentActivityModel.append(activities[i])
            }
        })
        
        // Load sample recent activity if no real data
        if (recentActivityModel.count === 0) {
            loadSampleRecentActivity()
        }
    }
    
    function loadSampleFeaturedCourses() {
        featuredCoursesModel.clear()
        
        var sampleCourses = [
            {
                id: "cs101",
                name: "Introduction to Computer Science",
                short_description: "Learn the fundamentals of programming and computer science concepts.",
                subjects: ["Computer Science"],
                difficulty: "beginner",
                pacing_type: "self",
                start: new Date().toISOString(),
                media: { image: { raw: "" } }
            },
            {
                id: "python101",
                name: "Python Programming for Beginners",
                short_description: "Master Python programming from basics to advanced concepts.",
                subjects: ["Programming"],
                difficulty: "beginner",
                pacing_type: "instructor",
                start: new Date().toISOString(),
                media: { image: { raw: "" } }
            },
            {
                id: "data-science",
                name: "Data Science Fundamentals",
                short_description: "Explore data analysis, visualization, and machine learning.",
                subjects: ["Data Science"],
                difficulty: "intermediate",
                pacing_type: "self",
                start: new Date().toISOString(),
                media: { image: { raw: "" } }
            },
            {
                id: "web-dev",
                name: "Modern Web Development",
                short_description: "Build responsive websites with HTML, CSS, and JavaScript.",
                subjects: ["Web Development"],
                difficulty: "intermediate",
                pacing_type: "instructor",
                start: new Date().toISOString(),
                media: { image: { raw: "" } }
            },
            {
                id: "mobile-dev",
                name: "Mobile App Development",
                short_description: "Create cross-platform mobile applications.",
                subjects: ["Mobile Development"],
                difficulty: "advanced",
                pacing_type: "self",
                start: new Date().toISOString(),
                media: { image: { raw: "" } }
            }
        ]
        
        for (var i = 0; i < sampleCourses.length; i++) {
            featuredCoursesModel.append(sampleCourses[i])
        }
    }
    
    function loadSampleRecentActivity() {
        recentActivityModel.clear()
        
        var sampleActivities = [
            {
                type: "course_completed",
                title: "Completed: Introduction to Python",
                description: "You've successfully completed all modules!",
                timestamp: new Date(Date.now() - 86400000).toISOString(),
                icon: "✅"
            },
            {
                type: "course_started",
                title: "Started: Data Science Fundamentals",
                description: "You're making great progress!",
                timestamp: new Date(Date.now() - 172800000).toISOString(),
                icon: "📊"
            },
            {
                type: "achievement",
                title: "Achievement Unlocked: First Course",
                description: "Congratulations on completing your first course!",
                timestamp: new Date(Date.now() - 259200000).toISOString(),
                icon: "🏆"
            }
        ]
        
        for (var i = 0; i < sampleActivities.length; i++) {
            recentActivityModel.append(sampleActivities[i])
        }
    }
    
    Component.onCompleted: {
        loadHomeContent()
    }
}
