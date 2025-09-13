// Offline Content Management
// Handles caching of course content for offline viewing

var OfflineManager = {
    // Storage keys
    STORAGE_KEYS: {
        COURSES: "offline_courses",
        VIDEOS: "offline_videos",
        CONTENT: "offline_content",
        SETTINGS: "offline_settings"
    },
    
    // Initialize offline manager
    init: function() {
        this.loadSettings()
    },
    
    // Settings management
    loadSettings: function() {
        var settings = this.getFromStorage(this.STORAGE_KEYS.SETTINGS)
        if (!settings) {
            settings = {
                autoDownload: false,
                wifiOnly: true,
                maxStorage: 1024 * 1024 * 1024, // 1GB
                compressionQuality: 0.8
            }
            this.saveToStorage(this.STORAGE_KEYS.SETTINGS, settings)
        }
        return settings
    },
    
    saveSettings: function(settings) {
        this.saveToStorage(this.STORAGE_KEYS.SETTINGS, settings)
    },
    
    // Course caching
    cacheCourse: function(courseId, callback) {
        var self = this
        
        // Get course details
        API.getCourseDetail(courseId, function(course) {
            if (!course) {
                if (callback) callback("Failed to get course details", null)
                return
            }
            
            // Get course outline
            API.getCourseOutline(courseId, function(outline) {
                if (!outline) {
                    if (callback) callback("Failed to get course outline", null)
                    return
                }
                
                // Cache course data
                var courseData = {
                    course: course,
                    outline: outline,
                    cachedAt: new Date().toISOString(),
                    version: "1.0"
                }
                
                self.saveCourseToStorage(courseId, courseData)
                
                // Cache videos if enabled
                if (self.loadSettings().autoDownload) {
                    self.cacheCourseVideos(courseId, outline, function(error, result) {
                        if (callback) callback(error, result)
                    })
                } else {
                    if (callback) callback(null, { success: true })
                }
            })
        })
    },
    
    cacheCourseVideos: function(courseId, outline, callback) {
        var self = this
        var videoBlocks = []
        
        // Find all video blocks
        if (outline.blocks) {
            for (var blockId in outline.blocks) {
                var block = outline.blocks[blockId]
                if (block.type === "video") {
                    videoBlocks.push(block)
                }
            }
        }
        
        if (videoBlocks.length === 0) {
            if (callback) callback(null, { success: true, videosCached: 0 })
            return
        }
        
        // Cache videos one by one
        var cachedCount = 0
        var totalVideos = videoBlocks.length
        
        function cacheNextVideo(index) {
            if (index >= videoBlocks.length) {
                if (callback) callback(null, { success: true, videosCached: cachedCount })
                return
            }
            
            var block = videoBlocks[index]
            self.cacheVideo(courseId, block.id, function(error, result) {
                if (!error) {
                    cachedCount++
                }
                cacheNextVideo(index + 1)
            })
        }
        
        cacheNextVideo(0)
    },
    
    cacheVideo: function(courseId, blockId, callback) {
        var self = this
        
        // Get video URL
        API.getVideoUrl(courseId, blockId, function(url) {
            if (!url) {
                if (callback) callback("Failed to get video URL", null)
                return
            }
            
            // Download video
            self.downloadVideo(url, function(error, videoData) {
                if (error) {
                    if (callback) callback(error, null)
                    return
                }
                
                // Save video to storage
                var videoInfo = {
                    courseId: courseId,
                    blockId: blockId,
                    url: url,
                    data: videoData,
                    cachedAt: new Date().toISOString(),
                    size: videoData.length
                }
                
                self.saveVideoToStorage(courseId, blockId, videoInfo)
                
                if (callback) callback(null, { success: true })
            })
        })
    },
    
    downloadVideo: function(url, callback) {
        var xhr = new XMLHttpRequest()
        xhr.open("GET", url, true)
        xhr.responseType = "arraybuffer"
        
        xhr.onreadystatechange = function() {
            if (xhr.readyState === XMLHttpRequest.DONE) {
                if (xhr.status >= 200 && xhr.status < 300) {
                    // Convert to base64 for storage
                    var bytes = new Uint8Array(xhr.response)
                    var binary = ""
                    for (var i = 0; i < bytes.byteLength; i++) {
                        binary += String.fromCharCode(bytes[i])
                    }
                    var base64 = btoa(binary)
                    
                    if (callback) callback(null, base64)
                } else {
                    if (callback) callback("Download failed: " + xhr.statusText, null)
                }
            }
        }
        
        xhr.send()
    },
    
    // Content retrieval
    getCachedCourse: function(courseId, callback) {
        var courseData = this.getCourseFromStorage(courseId)
        if (courseData) {
            if (callback) callback(null, courseData)
        } else {
            if (callback) callback("Course not cached", null)
        }
    },
    
    getCachedVideo: function(courseId, blockId, callback) {
        var videoData = this.getVideoFromStorage(courseId, blockId)
        if (videoData) {
            if (callback) callback(null, videoData)
        } else {
            if (callback) callback("Video not cached", null)
        }
    },
    
    // Storage management
    saveToStorage: function(key, data) {
        try {
            localStorage.setItem(key, JSON.stringify(data))
            return true
        } catch (e) {
            console.error("Failed to save to storage:", e)
            return false
        }
    },
    
    getFromStorage: function(key) {
        try {
            var data = localStorage.getItem(key)
            return data ? JSON.parse(data) : null
        } catch (e) {
            console.error("Failed to get from storage:", e)
            return null
        }
    },
    
    saveCourseToStorage: function(courseId, courseData) {
        var courses = this.getFromStorage(this.STORAGE_KEYS.COURSES) || {}
        courses[courseId] = courseData
        this.saveToStorage(this.STORAGE_KEYS.COURSES, courses)
    },
    
    getCourseFromStorage: function(courseId) {
        var courses = this.getFromStorage(this.STORAGE_KEYS.COURSES) || {}
        return courses[courseId] || null
    },
    
    saveVideoToStorage: function(courseId, blockId, videoData) {
        var videos = this.getFromStorage(this.STORAGE_KEYS.VIDEOS) || {}
        var key = courseId + "_" + blockId
        videos[key] = videoData
        this.saveToStorage(this.STORAGE_KEYS.VIDEOS, videos)
    },
    
    getVideoFromStorage: function(courseId, blockId) {
        var videos = this.getFromStorage(this.STORAGE_KEYS.VIDEOS) || {}
        var key = courseId + "_" + blockId
        return videos[key] || null
    },
    
    // Storage cleanup
    clearOfflineContent: function(callback) {
        try {
            localStorage.removeItem(this.STORAGE_KEYS.COURSES)
            localStorage.removeItem(this.STORAGE_KEYS.VIDEOS)
            localStorage.removeItem(this.STORAGE_KEYS.CONTENT)
            
            if (callback) callback(null, { success: true })
        } catch (e) {
            if (callback) callback("Failed to clear offline content: " + e.message, null)
        }
    },
    
    getStorageUsage: function() {
        var totalSize = 0
        
        try {
            for (var key in localStorage) {
                if (localStorage.hasOwnProperty(key)) {
                    totalSize += localStorage[key].length
                }
            }
        } catch (e) {
            console.error("Failed to calculate storage usage:", e)
        }
        
        return {
            bytes: totalSize,
            megabytes: Math.round(totalSize / (1024 * 1024) * 100) / 100,
            gigabytes: Math.round(totalSize / (1024 * 1024 * 1024) * 100) / 100
        }
    },
    
    // Network status
    isOnline: function() {
        // This would check network connectivity
        // For now, assume online
        return true
    },
    
    isWifiConnected: function() {
        // This would check if connected to WiFi
        // For now, assume WiFi
        return true
    },
    
    // Utility functions
    formatFileSize: function(bytes) {
        if (bytes === 0) return "0 Bytes"
        
        var k = 1024
        var sizes = ["Bytes", "KB", "MB", "GB"]
        var i = Math.floor(Math.log(bytes) / Math.log(k))
        
        return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + " " + sizes[i]
    }
};

// Export for use in QML
Qt.include("offline.js");
