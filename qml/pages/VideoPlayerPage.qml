import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import QtMultimedia 5.12
import org.kde.kirigami 2.15 as Kirigami
import "../js/api.js" as API

Kirigami.Page {
    id: page
    
    property string courseId: ""
    property string blockId: ""
    property string title: ""
    property string videoUrl: ""
    
    title: title
    
    actions.main: Kirigami.Action {
        icon.name: "download"
        text: "Download"
        onTriggered: {
            downloadVideo()
        }
    }
    
    // Video player
    Video {
        id: videoPlayer
        Layout.fillWidth: true
        Layout.fillHeight: true
        
        source: videoUrl
        
        onStatusChanged: {
            if (status === MediaPlayer.LoadedMedia) {
                // Video loaded successfully
                loadingIndicator.visible = false
            } else if (status === MediaPlayer.InvalidMedia) {
                // Video failed to load
                loadingIndicator.visible = false
                showPassiveNotification("Failed to load video", "short")
            }
        }
        
        onPositionChanged: {
            // Update progress
            progressSlider.value = position / duration
        }
        
        onDurationChanged: {
            // Update duration display
            durationLabel.text = formatTime(duration)
        }
        
        onPlaybackStateChanged: {
            // Update play/pause button
            playPauseButton.icon.name = playbackState === MediaPlayer.PlayingState ? "media-playback-pause" : "media-playback-start"
        }
    }
    
    // Video controls overlay
    Rectangle {
        id: controlsOverlay
        anchors.fill: videoPlayer
        color: "black"
        opacity: 0.7
        visible: false
        
        MouseArea {
            anchors.fill: parent
            onClicked: {
                controlsOverlay.visible = false
            }
        }
        
        ColumnLayout {
            anchors.centerIn: parent
            spacing: Kirigami.Units.largeSpacing
            
            // Play/Pause button
            Button {
                id: playPauseButton
                Layout.alignment: Qt.AlignHCenter
                icon.name: "media-playback-start"
                width: 80
                height: 80
                onClicked: {
                    if (videoPlayer.playbackState === MediaPlayer.PlayingState) {
                        videoPlayer.pause()
                    } else {
                        videoPlayer.play()
                    }
                }
            }
            
            // Progress controls
            ColumnLayout {
                Layout.fillWidth: true
                spacing: Kirigami.Units.smallSpacing
                
                // Progress slider
                Slider {
                    id: progressSlider
                    Layout.fillWidth: true
                    from: 0
                    to: 1
                    
                    onValueChanged: {
                        if (videoPlayer.duration > 0) {
                            videoPlayer.seek(value * videoPlayer.duration)
                        }
                    }
                }
                
                // Time display
                RowLayout {
                    Layout.fillWidth: true
                    
                    Label {
                        id: currentTimeLabel
                        text: formatTime(videoPlayer.position)
                        color: "white"
                        font.pixelSize: 12
                    }
                    
                    Item {
                        Layout.fillWidth: true
                    }
                    
                    Label {
                        id: durationLabel
                        text: formatTime(videoPlayer.duration)
                        color: "white"
                        font.pixelSize: 12
                    }
                }
            }
            
            // Control buttons
            RowLayout {
                Layout.fillWidth: true
                spacing: Kirigami.Units.mediumSpacing
                
                Button {
                    text: "Rewind 10s"
                    onClicked: {
                        videoPlayer.seek(Math.max(0, videoPlayer.position - 10000))
                    }
                }
                
                Button {
                    text: "Forward 10s"
                    onClicked: {
                        videoPlayer.seek(Math.min(videoPlayer.duration, videoPlayer.position + 10000))
                    }
                }
                
                Button {
                    text: "Fullscreen"
                    onClicked: {
                        // Toggle fullscreen
                    }
                }
            }
        }
    }
    
    // Loading indicator
    BusyIndicator {
        id: loadingIndicator
        anchors.centerIn: parent
        running: true
        visible: true
    }
    
    // Video tap to show controls
    MouseArea {
        anchors.fill: videoPlayer
        onClicked: {
            controlsOverlay.visible = !controlsOverlay.visible
        }
    }
    
    // Video information
    Kirigami.Card {
        Layout.fillWidth: true
        Layout.margins: Kirigami.Units.largeSpacing
        
        contentItem: ColumnLayout {
            spacing: Kirigami.Units.mediumSpacing
            
            Kirigami.Heading {
                level: 3
                text: title
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
                color: Kirigami.Theme.textColor
            }
            
            // Video metadata
            RowLayout {
                Layout.fillWidth: true
                spacing: Kirigami.Units.mediumSpacing
                
                Label {
                    text: "Duration: " + formatTime(videoPlayer.duration)
                    color: Kirigami.Theme.disabledTextColor
                    font.pixelSize: 12
                }
                
                Item {
                    Layout.fillWidth: true
                }
                
                Label {
                    text: "Quality: Auto"
                    color: Kirigami.Theme.disabledTextColor
                    font.pixelSize: 12
                }
            }
            
            // Action buttons
            RowLayout {
                Layout.fillWidth: true
                spacing: Kirigami.Units.mediumSpacing
                
                Button {
                    text: "Mark as Complete"
                    Layout.fillWidth: true
                    highlighted: true
                    onClicked: {
                        markAsComplete()
                    }
                }
                
                Button {
                    text: "Download"
                    Layout.fillWidth: true
                    onClicked: {
                        downloadVideo()
                    }
                }
            }
        }
    }
    
    // Functions
    function loadVideo() {
        API.getVideoUrl(courseId, blockId, function(url) {
            if (url) {
                videoUrl = url
                videoPlayer.source = url
            } else {
                showPassiveNotification("Failed to load video URL", "short")
            }
        })
    }
    
    function markAsComplete() {
        API.updateProgress(courseId, blockId, function(error, response) {
            if (error) {
                showPassiveNotification("Failed to update progress: " + error, "short")
            } else {
                showPassiveNotification("Marked as complete!", "short")
            }
        })
    }
    
    function downloadVideo() {
        // Implement video download for offline viewing
        showPassiveNotification("Download started", "short")
    }
    
    function formatTime(milliseconds) {
        if (!milliseconds || milliseconds === 0) return "00:00"
        
        var seconds = Math.floor(milliseconds / 1000)
        var minutes = Math.floor(seconds / 60)
        var hours = Math.floor(minutes / 60)
        
        seconds = seconds % 60
        minutes = minutes % 60
        
        if (hours > 0) {
            return hours.toString().padStart(2, '0') + ":" + 
                   minutes.toString().padStart(2, '0') + ":" + 
                   seconds.toString().padStart(2, '0')
        } else {
            return minutes.toString().padStart(2, '0') + ":" + 
                   seconds.toString().padStart(2, '0')
        }
    }
    
    Component.onCompleted: {
        loadVideo()
    }
}
