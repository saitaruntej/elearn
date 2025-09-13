import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import org.kde.kirigami 2.15 as Kirigami
import "../js/api.js" as API

Kirigami.ScrollablePage {
    id: page
    
    property string courseId: ""
    property string blockId: ""
    property string title: ""
    property var quizData: ({})
    property var userAnswers: ({})
    
    title: title
    
    actions.main: Kirigami.Action {
        icon.name: "view-refresh"
        text: "Reset"
        onTriggered: {
            resetQuiz()
        }
    }
    
    // Quiz header
    Kirigami.Card {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            Kirigami.Heading {
                level: 2
                text: quizData.title || title
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
                color: Kirigami.Theme.textColor
            }
            
            if (quizData.description) {
                Label {
                    text: quizData.description
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                    color: Kirigami.Theme.textColor
                }
            }
            
            // Quiz metadata
            RowLayout {
                Layout.fillWidth: true
                spacing: Kirigami.Units.mediumSpacing
                
                Label {
                    text: "Questions: " + (quizData.questions ? quizData.questions.length : 0)
                    color: Kirigami.Theme.disabledTextColor
                    font.pixelSize: 12
                }
                
                Item {
                    Layout.fillWidth: true
                }
                
                Label {
                    text: "Time Limit: " + (quizData.time_limit || "No limit")
                    color: Kirigami.Theme.disabledTextColor
                    font.pixelSize: 12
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
    
    // Quiz questions
    ListView {
        id: questionsList
        Layout.fillWidth: true
        Layout.fillHeight: true
        visible: !isLoading
        
        model: quizData.questions || []
        
        delegate: QuestionItem {
            width: parent.width
            questionData: model
            questionIndex: index
            userAnswer: userAnswers[model.id] || ""
            
            onAnswerChanged: {
                userAnswers[model.id] = answer
            }
        }
        
        ScrollBar.vertical: ScrollBar {}
    }
    
    // Quiz actions
    Kirigami.Card {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        visible: !isLoading
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            // Progress indicator
            RowLayout {
                Layout.fillWidth: true
                
                Label {
                    text: "Progress:"
                    color: Kirigami.Theme.textColor
                }
                
                ProgressBar {
                    Layout.fillWidth: true
                    value: getAnsweredCount() / (quizData.questions ? quizData.questions.length : 1)
                    from: 0
                    to: 1
                }
                
                Label {
                    text: getAnsweredCount() + "/" + (quizData.questions ? quizData.questions.length : 0)
                    color: Kirigami.Theme.disabledTextColor
                    font.pixelSize: 12
                }
            }
            
            // Action buttons
            RowLayout {
                Layout.fillWidth: true
                spacing: Kirigami.Units.mediumSpacing
                
                Button {
                    text: "Save Progress"
                    Layout.fillWidth: true
                    onClicked: {
                        saveProgress()
                    }
                }
                
                Button {
                    text: "Submit Quiz"
                    Layout.fillWidth: true
                    highlighted: true
                    enabled: getAnsweredCount() > 0
                    onClicked: {
                        submitQuiz()
                    }
                }
            }
        }
    }
    
    // Properties
    property bool isLoading: false
    
    // Functions
    function loadQuiz() {
        isLoading = true
        
        API.getQuiz(courseId, blockId, function(quiz) {
            quizData = quiz
            isLoading = false
        })
    }
    
    function getAnsweredCount() {
        var count = 0
        for (var questionId in userAnswers) {
            if (userAnswers[questionId] !== "") {
                count++
            }
        }
        return count
    }
    
    function saveProgress() {
        // Save progress locally
        showPassiveNotification("Progress saved", "short")
    }
    
    function submitQuiz() {
        if (getAnsweredCount() === 0) {
            showPassiveNotification("Please answer at least one question", "short")
            return
        }
        
        API.submitQuiz(courseId, blockId, userAnswers, function(error, response) {
            if (error) {
                showPassiveNotification("Submission failed: " + error, "long")
            } else {
                showPassiveNotification("Quiz submitted successfully!", "short")
                // Show results or navigate back
                pageStack.pop()
            }
        })
    }
    
    function resetQuiz() {
        userAnswers = {}
        showPassiveNotification("Quiz reset", "short")
    }
    
    Component.onCompleted: {
        loadQuiz()
    }
}
