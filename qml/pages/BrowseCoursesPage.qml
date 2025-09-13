import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import org.kde.kirigami 2.15 as Kirigami
import "../components"
import "../js/api.js" as API

Kirigami.ScrollablePage {
    id: page
    
    title: "Browse Courses"
    
    actions.main: Kirigami.Action {
        icon.name: "view-refresh"
        text: "Refresh"
        onTriggered: {
            loadCourses()
        }
    }
    
    // Search and filter section
    Kirigami.Card {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            // Search bar
            TextField {
                id: searchField
                Layout.fillWidth: true
                placeholderText: "Search courses..."
                onTextChanged: {
                    searchTimer.restart()
                }
                
                Timer {
                    id: searchTimer
                    interval: 500
                    onTriggered: {
                        loadCourses()
                    }
                }
            }
            
            // Category filter
            RowLayout {
                Layout.fillWidth: true
                spacing: Kirigami.Units.mediumSpacing
                
                Label {
                    text: "Category:"
                    color: Kirigami.Theme.textColor
                }
                
                ComboBox {
                    id: categoryCombo
                    Layout.fillWidth: true
                    model: ["All", "Computer Science", "Mathematics", "Science", "Business", "Arts", "Languages"]
                    onCurrentTextChanged: {
                        loadCourses()
                    }
                }
            }
            
            // Sort options
            RowLayout {
                Layout.fillWidth: true
                spacing: Kirigami.Units.mediumSpacing
                
                Label {
                    text: "Sort by:"
                    color: Kirigami.Theme.textColor
                }
                
                ComboBox {
                    id: sortCombo
                    Layout.fillWidth: true
                    model: ["Most Popular", "Newest", "Alphabetical", "Rating"]
                    onCurrentTextChanged: {
                        loadCourses()
                    }
                }
            }
        }
    }
    
    // Loading indicator
    BusyIndicator {
        id: loadingIndicator
        Layout.alignment: Qt.AlignCenter
        visible: isLoading
        running: isLoading
    }
    
    // Courses grid
    GridView {
        id: coursesGrid
        Layout.fillWidth: true
        Layout.fillHeight: true
        visible: !isLoading
        
        cellWidth: 300
        cellHeight: 250
        
        model: coursesModel
        
        delegate: CourseCard {
            width: coursesGrid.cellWidth - Kirigami.Units.mediumSpacing
            height: coursesGrid.cellHeight - Kirigami.Units.mediumSpacing
            courseData: model
            onClicked: {
                pageStack.push("qrc:/qml/pages/CourseDetailPage.qml", {
                    courseId: model.id
                })
            }
        }
        
        ScrollBar.vertical: ScrollBar {}
    }
    
    // Empty state
    Rectangle {
        Layout.fillWidth: true
        Layout.fillHeight: true
        visible: !isLoading && coursesModel.count === 0
        color: "transparent"
        
        Column {
            anchors.centerIn: parent
            spacing: 20
            
            Text {
                text: "🔍"
                font.pixelSize: 48
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            Text {
                text: "No courses found"
                font.bold: true
                font.pixelSize: 18
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            Text {
                text: "Try adjusting your search criteria or check back later for new courses."
                font.pixelSize: 14
                color: "gray"
                anchors.horizontalCenter: parent.horizontalCenter
                horizontalAlignment: Text.AlignHCenter
            }
        }
    }
    
    // Load more button
    Button {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        visible: hasMorePages && !isLoading
        text: "Load More Courses"
        onClicked: {
            loadMoreCourses()
        }
    }
    
    // Data models
    ListModel {
        id: coursesModel
    }
    
    // Properties
    property bool isLoading: false
    property bool hasMorePages: false
    property int currentPage: 1
    
    // Functions
    function loadCourses() {
        isLoading = true
        currentPage = 1
        coursesModel.clear()
        
        var filters = {
            search: searchField.text,
            category: categoryCombo.currentText !== "All" ? categoryCombo.currentText : null,
            page: currentPage,
            pageSize: 20
        }
        
        API.getCourses(filters, function(courses) {
            isLoading = false
            
            for (var i = 0; i < courses.length; i++) {
                coursesModel.append(courses[i])
            }
            
            hasMorePages = courses.length === 20 // Assuming 20 is page size
        })
    }
    
    function loadMoreCourses() {
        if (isLoading) return
        
        isLoading = true
        currentPage++
        
        var filters = {
            search: searchField.text,
            category: categoryCombo.currentText !== "All" ? categoryCombo.currentText : null,
            page: currentPage,
            pageSize: 20
        }
        
        API.getCourses(filters, function(courses) {
            isLoading = false
            
            for (var i = 0; i < courses.length; i++) {
                coursesModel.append(courses[i])
            }
            
            hasMorePages = courses.length === 20
        })
    }
    
    Component.onCompleted: {
        loadCourses()
    }
}
