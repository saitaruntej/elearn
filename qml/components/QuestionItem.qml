import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import org.kde.kirigami 2.15 as Kirigami

Kirigami.Card {
    id: card
    
    property var questionData: ({})
    property int questionIndex: 0
    property string userAnswer: ""
    signal answerChanged(string answer)
    
    Layout.fillWidth: true
    Layout.margins: Kirigami.Units.smallSpacing
    
    contentItem: ColumnLayout {
        spacing: Kirigami.Units.mediumSpacing
        
        // Question header
        RowLayout {
            Layout.fillWidth: true
            
            Label {
                text: "Question " + (questionIndex + 1)
                font.bold: true
                color: Kirigami.Theme.highlightColor
            }
            
            Item {
                Layout.fillWidth: true
            }
            
            Label {
                text: questionData.points ? questionData.points + " points" : ""
                color: Kirigami.Theme.disabledTextColor
                font.pixelSize: 12
            }
        }
        
        // Question text
        Label {
            text: questionData.question || "No question text"
            wrapMode: Text.WordWrap
            Layout.fillWidth: true
            color: Kirigami.Theme.textColor
        }
        
        // Question type specific content
        Loader {
            Layout.fillWidth: true
            sourceComponent: getQuestionComponent(questionData.type)
        }
        
        // Question feedback (if available)
        Rectangle {
            Layout.fillWidth: true
            height: feedbackLabel.implicitHeight + 8
            color: getFeedbackColor(questionData.feedback_type)
            radius: 4
            visible: questionData.feedback !== undefined
            
            Label {
                id: feedbackLabel
                anchors.centerIn: parent
                text: questionData.feedback || ""
                color: "white"
                font.pixelSize: 12
                wrapMode: Text.WordWrap
                width: parent.width - 8
            }
        }
    }
    
    function getQuestionComponent(type) {
        switch(type) {
            case "multiple_choice":
                return multipleChoiceComponent
            case "text_input":
                return textInputComponent
            case "true_false":
                return trueFalseComponent
            case "essay":
                return essayComponent
            default:
                return multipleChoiceComponent
        }
    }
    
    function getFeedbackColor(type) {
        switch(type) {
            case "correct": return "#4CAF50"
            case "incorrect": return "#F44336"
            case "partial": return "#FF9800"
            default: return Kirigami.Theme.highlightColor
        }
    }
    
    // Multiple choice component
    Component {
        id: multipleChoiceComponent
        
        ColumnLayout {
            spacing: Kirigami.Units.smallSpacing
            
            Repeater {
                model: questionData.options || []
                
                delegate: RadioButton {
                    text: modelData.text || modelData
                    checked: userAnswer === (modelData.value || modelData)
                    
                    onCheckedChanged: {
                        if (checked) {
                            card.answerChanged(modelData.value || modelData)
                        }
                    }
                }
            }
        }
    }
    
    // Text input component
    Component {
        id: textInputComponent
        
        TextField {
            placeholderText: "Enter your answer..."
            text: userAnswer
            onTextChanged: {
                card.answerChanged(text)
            }
        }
    }
    
    // True/False component
    Component {
        id: trueFalseComponent
        
        ColumnLayout {
            spacing: Kirigami.Units.smallSpacing
            
            RadioButton {
                text: "True"
                checked: userAnswer === "true"
                onCheckedChanged: {
                    if (checked) {
                        card.answerChanged("true")
                    }
                }
            }
            
            RadioButton {
                text: "False"
                checked: userAnswer === "false"
                onCheckedChanged: {
                    if (checked) {
                        card.answerChanged("false")
                    }
                }
            }
        }
    }
    
    // Essay component
    Component {
        id: essayComponent
        
        ScrollView {
            Layout.fillWidth: true
            Layout.preferredHeight: 150
            
            TextArea {
                placeholderText: "Enter your essay response..."
                text: userAnswer
                wrapMode: TextArea.Wrap
                onTextChanged: {
                    card.answerChanged(text)
                }
            }
        }
    }
}
