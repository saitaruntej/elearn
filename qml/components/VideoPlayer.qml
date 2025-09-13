import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import QtMultimedia 5.12
import org.kde.kirigami 2.15 as Kirigami
import "../js/api.js" as API

Item {
    id: videoPlayer
    
    property string courseId: ""
    property string blockId: ""
    property string title: ""
    property string videoUrl: ""
    
    // Video player
    Video {
        id: video
        anchors.fill: parent
        
        source: videoUrl
        
        onStatusChanged: {
            if (status === MediaPlayer.LoadedMedia) {
                loadingIndicator.visible = false
            } else if (status === MediaPlayer.InvalidMedia) {
                loadingIndicator.visible = false
                showPassiveNotification("Failed to load video", "short")
            }
        }
        
        onPositionChanged: {
            progressSlider.value = position / duration
        }
        
        onDurationChanged: {
            durationLabel.text = formatTime(duration)
        }
        
        onPlaybackStateChanged: {
            playPauseButton.icon.name = playbackState === MediaPlayer.PlayingState ? "media-playback-pause" : "media-playback-start"
        }
    }
    
    // Video controls overlay
    Rectangle {
        id: controlsOverlay
        anchors.fill: video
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
                    if (video.playbackState === MediaPlayer.PlayingState) {
                        video.pause()
                    } else {
                        video.play()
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
                        if (video.duration > 0) {
                            video.seek(value * video.duration)
                        }
                    }
                }
                
                // Time display
                RowLayout {
                    Layout.fillWidth: true
                    
                    Label {
                        id: currentTimeLabel
                        text: formatTime(video.position)
                        color: "white"
                        font.pixelSize: 12
                    }
                    
                    Item {
                        Layout.fillWidth: true
                    }
                    
                    Label {
                        id: durationLabel
                        text: formatTime(video.duration)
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
                        video.seek(Math.max(0, video.position - 10000))
                    }
                }
                
                Button {
                    text: "Forward 10s"
                    onClicked: {
                        video.seek(Math.min(video.duration, video.position + 10000))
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
        anchors.fill: video
        onClicked: {
            controlsOverlay.visible = !controlsOverlay.visible
        }
    }
    
    // Functions
    function loadVideo() {
        API.getVideoUrl(courseId, blockId, function(url) {
            if (url) {
                videoUrl = url
                video.source = url
            } else {
                showPassiveNotification("Failed to load video URL", "short")
            }
        })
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
