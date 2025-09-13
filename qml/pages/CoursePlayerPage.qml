import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import org.kde.kirigami 2.15 as Kirigami
import "../components"
import "../js/api.js" as API

Kirigami.Page {
    id: page
    
    property string courseId: ""
    property string resumeFrom: ""
    property var courseOutline: ({})
    property var currentBlock: ({})
    property int currentBlockIndex: 0
    
    title: currentBlock.display_name || "Course Content"
    
    actions.main: Kirigami.Action {
        icon.name: "view-list"
        text: "Outline"
        onTriggered: {
            showOutline()
        }
    }
    
    // Course outline sidebar
    Kirigami.OverlayDrawer {
        id: outlineDrawer
        edge: Qt.RightEdge
        width: Math.min(400, parent.width * 0.8)
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            Kirigami.Heading {
                level: 3
                text: "Course Outline"
                Layout.fillWidth: true
                color: Kirigami.Theme.textColor
            }
            
            ListView {
                Layout.fillWidth: true
                Layout.fillHeight: true
                
                model: courseOutline.blocks ? Object.keys(courseOutline.blocks) : []
                
                delegate: CourseOutlineItem {
                    width: parent.width
                    outlineData: courseOutline.blocks[modelData]
                    highlighted: modelData === currentBlock.id
                    
                    onClicked: {
                        navigateToBlock(modelData)
                        outlineDrawer.close()
                    }
                }
                
                ScrollBar.vertical: ScrollBar {}
            }
        }
    }
    
    // Main content area
    ColumnLayout {
        anchors.fill: parent
        spacing: 0
        
        // Content header
        Kirigami.Card {
            Layout.fillWidth: true
            Layout.margins: Kirigami.Units.largeSpacing
            
            contentItem: ColumnLayout {
                spacing: Kirigami.Units.mediumSpacing
                
                RowLayout {
                    Layout.fillWidth: true
                    
                    Label {
                        text: currentBlock.display_name || "Loading..."
                        font.bold: true
                        wrapMode: Text.WordWrap
                        Layout.fillWidth: true
                        color: Kirigami.Theme.textColor
                    }
                    
                    Button {
                        text: "Next"
                        enabled: currentBlockIndex < getTotalBlocks() - 1
                        onClicked: {
                            navigateToNext()
                        }
                    }
                }
                
                // Progress indicator
                RowLayout {
                    Layout.fillWidth: true
                    
                    Label {
                        text: "Progress:"
                        color: Kirigami.Theme.disabledTextColor
                        font.pixelSize: 12
                    }
                    
                    ProgressBar {
                        Layout.fillWidth: true
                        value: (currentBlockIndex + 1) / getTotalBlocks()
                        from: 0
                        to: 1
                    }
                    
                    Label {
                        text: (currentBlockIndex + 1) + "/" + getTotalBlocks()
                        color: Kirigami.Theme.disabledTextColor
                        font.pixelSize: 12
                    }
                }
            }
        }
        
        // Content area
        StackLayout {
            id: contentStack
            Layout.fillWidth: true
            Layout.fillHeight: true
            
            // Loading state
            BusyIndicator {
                Layout.alignment: Qt.AlignCenter
                running: true
                visible: !currentBlock.id
            }
            
            // Video content
            VideoPlayer {
                id: videoPlayer
                visible: currentBlock.type === "video"
                courseId: page.courseId
                blockId: currentBlock.id
                title: currentBlock.display_name
            }
            
            // Quiz content
            QuizPage {
                id: quizPage
                visible: currentBlock.type === "problem"
                courseId: page.courseId
                blockId: currentBlock.id
                title: currentBlock.display_name
            }
            
            // HTML content
            ScrollView {
                id: htmlContent
                visible: currentBlock.type === "html"
                
                Text {
                    text: currentBlock.content || "No content available"
                    wrapMode: Text.WordWrap
                    width: htmlContent.width
                    color: Kirigami.Theme.textColor
                }
            }
            
            // Discussion content
            Kirigami.Card {
                id: discussionContent
                visible: currentBlock.type === "discussion"
                Layout.fillWidth: true
                Layout.fillHeight: true
                
                contentItem: ColumnLayout {
                    spacing: Kirigami.Units.mediumSpacing
                    
                    Kirigami.Heading {
                        level: 3
                        text: "Discussion Forum"
                        color: Kirigami.Theme.textColor
                    }
                    
                    Label {
                        text: "Discussion forums are not yet implemented in this version."
                        wrapMode: Text.WordWrap
                        Layout.fillWidth: true
                        color: Kirigami.Theme.disabledTextColor
                    }
                }
            }
        }
        
        // Navigation controls
        Kirigami.Card {
            Layout.fillWidth: true
            Layout.margins: Kirigami.Units.largeSpacing
            
            contentItem: RowLayout {
                spacing: Kirigami.Units.mediumSpacing
                
                Button {
                    text: "Previous"
                    enabled: currentBlockIndex > 0
                    onClicked: {
                        navigateToPrevious()
                    }
                }
                
                Item {
                    Layout.fillWidth: true
                }
                
                Button {
                    text: "Mark Complete"
                    highlighted: true
                    onClicked: {
                        markCurrentComplete()
                    }
                }
                
                Button {
                    text: "Next"
                    enabled: currentBlockIndex < getTotalBlocks() - 1
                    onClicked: {
                        navigateToNext()
                    }
                }
            }
        }
    }
    
    // Functions
    function loadCourseOutline() {
        API.getCourseOutline(courseId, function(outline) {
            courseOutline = outline
            
            // Navigate to resume point or first block
            if (resumeFrom) {
                navigateToBlock(resumeFrom)
            } else {
                navigateToFirstBlock()
            }
        })
    }
    
    function navigateToFirstBlock() {
        if (courseOutline.blocks) {
            var blockIds = Object.keys(courseOutline.blocks)
            if (blockIds.length > 0) {
                navigateToBlock(blockIds[0])
            }
        }
    }
    
    function navigateToBlock(blockId) {
        if (courseOutline.blocks && courseOutline.blocks[blockId]) {
            currentBlock = courseOutline.blocks[blockId]
            currentBlockIndex = getBlockIndex(blockId)
        }
    }
    
    function navigateToNext() {
        if (currentBlockIndex < getTotalBlocks() - 1) {
            var blockIds = Object.keys(courseOutline.blocks)
            navigateToBlock(blockIds[currentBlockIndex + 1])
        }
    }
    
    function navigateToPrevious() {
        if (currentBlockIndex > 0) {
            var blockIds = Object.keys(courseOutline.blocks)
            navigateToBlock(blockIds[currentBlockIndex - 1])
        }
    }
    
    function getBlockIndex(blockId) {
        if (!courseOutline.blocks) return 0
        
        var blockIds = Object.keys(courseOutline.blocks)
        return blockIds.indexOf(blockId)
    }
    
    function getTotalBlocks() {
        return courseOutline.blocks ? Object.keys(courseOutline.blocks).length : 0
    }
    
    function markCurrentComplete() {
        API.updateProgress(courseId, currentBlock.id, function(error, response) {
            if (error) {
                showPassiveNotification("Failed to update progress: " + error, "short")
            } else {
                showPassiveNotification("Marked as complete!", "short")
                // Auto-advance to next block
                navigateToNext()
            }
        })
    }
    
    function showOutline() {
        outlineDrawer.open()
    }
    
    Component.onCompleted: {
        loadCourseOutline()
    }
}
