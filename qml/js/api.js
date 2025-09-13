// Open edX API Integration
// Handles all communication with Open edX REST API

var API = {
    baseUrl: "",
    authToken: "",
    username: "",
    
    // Initialize API with server URL and authentication
    init: function(serverUrl, token, user) {
        this.baseUrl = serverUrl.replace(/\/$/, ""); // Remove trailing slash
        this.authToken = token;
        this.username = user;
    },
    
    // Make HTTP request with proper headers
    makeRequest: function(endpoint, method, data, callback) {
        var xhr = new XMLHttpRequest();
        var url = this.baseUrl + endpoint;
        
        xhr.open(method || "GET", url, true);
        xhr.setRequestHeader("Content-Type", "application/json");
        
        if (this.authToken) {
            xhr.setRequestHeader("Authorization", "Bearer " + this.authToken);
        }
        
        xhr.onreadystatechange = function() {
            if (xhr.readyState === XMLHttpRequest.DONE) {
                if (xhr.status >= 200 && xhr.status < 300) {
                    try {
                        var response = JSON.parse(xhr.responseText);
                        if (callback) callback(null, response);
                    } catch (e) {
                        if (callback) callback("JSON parse error: " + e.message, null);
                    }
                } else {
                    if (callback) callback("HTTP " + xhr.status + ": " + xhr.statusText, null);
                }
            }
        };
        
        if (data) {
            xhr.send(JSON.stringify(data));
        } else {
            xhr.send();
        }
    },
    
    // Authentication methods
    login: function(username, password, callback) {
        var loginData = {
            username: username,
            password: password
        };
        
        this.makeRequest("/api/user/v1/account/login_session/", "POST", loginData, function(error, response) {
            if (error) {
                callback(error, null);
                return;
            }
            
            // Store authentication token
            API.authToken = response.access_token || response.token;
            API.username = username;
            
            callback(null, response);
        });
    },
    
    logout: function(callback) {
        this.makeRequest("/api/user/v1/account/logout/", "POST", null, function(error, response) {
            API.authToken = "";
            API.username = "";
            if (callback) callback(error, response);
        });
    },
    
    // Course methods
    getFeaturedCourses: function(callback) {
        this.makeRequest("/api/courses/v1/courses/?featured=true&page_size=10", "GET", null, function(error, response) {
            if (error) {
                callback([]);
                return;
            }
            callback(response.results || []);
        });
    },
    
    getCourses: function(filters, callback) {
        var queryParams = [];
        
        if (filters.category) {
            queryParams.push("subject=" + encodeURIComponent(filters.category));
        }
        if (filters.search) {
            queryParams.push("search=" + encodeURIComponent(filters.search));
        }
        if (filters.page) {
            queryParams.push("page=" + filters.page);
        }
        if (filters.pageSize) {
            queryParams.push("page_size=" + filters.pageSize);
        }
        
        var endpoint = "/api/courses/v1/courses/";
        if (queryParams.length > 0) {
            endpoint += "?" + queryParams.join("&");
        }
        
        this.makeRequest(endpoint, "GET", null, function(error, response) {
            if (error) {
                callback([]);
                return;
            }
            callback(response.results || []);
        });
    },
    
    getCourseDetail: function(courseId, callback) {
        this.makeRequest("/api/courses/v1/courses/" + courseId + "/", "GET", null, function(error, response) {
            if (error) {
                callback(null);
                return;
            }
            callback(response);
        });
    },
    
    enrollInCourse: function(courseId, callback) {
        var enrollmentData = {
            course_details: {
                course_id: courseId
            }
        };
        
        this.makeRequest("/api/enrollment/v1/enrollment", "POST", enrollmentData, function(error, response) {
            if (error) {
                callback(error, null);
                return;
            }
            callback(null, response);
        });
    },
    
    getEnrolledCourses: function(callback) {
        this.makeRequest("/api/enrollment/v1/enrollment", "GET", null, function(error, response) {
            if (error) {
                callback([]);
                return;
            }
            callback(response.results || []);
        });
    },
    
    // Course content methods
    getCourseOutline: function(courseId, callback) {
        this.makeRequest("/api/courses/v1/course_blocks/" + courseId + "/", "GET", null, function(error, response) {
            if (error) {
                callback(null);
                return;
            }
            callback(response);
        });
    },
    
    getCourseContent: function(courseId, blockId, callback) {
        this.makeRequest("/api/courses/v1/course_blocks/" + courseId + "/" + blockId + "/", "GET", null, function(error, response) {
            if (error) {
                callback(null);
                return;
            }
            callback(response);
        });
    },
    
    // Progress tracking
    getCourseProgress: function(courseId, callback) {
        this.makeRequest("/api/courses/v1/courses/" + courseId + "/progress/", "GET", null, function(error, response) {
            if (error) {
                callback(null);
                return;
            }
            callback(response);
        });
    },
    
    updateProgress: function(courseId, blockId, callback) {
        var progressData = {
            course_id: courseId,
            block_id: blockId,
            completion: 1.0
        };
        
        this.makeRequest("/api/courses/v1/courses/" + courseId + "/progress/", "POST", progressData, function(error, response) {
            if (error) {
                callback(error, null);
                return;
            }
            callback(null, response);
        });
    },
    
    // User statistics
    getUserStats: function(callback) {
        this.makeRequest("/api/user/v1/accounts/" + this.username + "/stats/", "GET", null, function(error, response) {
            if (error) {
                callback({
                    enrolled: 0,
                    completed: 0,
                    inProgress: 0
                });
                return;
            }
            callback(response);
        });
    },
    
    // Recent activity
    getRecentActivity: function(callback) {
        this.makeRequest("/api/user/v1/accounts/" + this.username + "/activity/", "GET", null, function(error, response) {
            if (error) {
                callback([]);
                return;
            }
            callback(response.results || []);
        });
    },
    
    // Video content methods
    getVideoUrl: function(courseId, blockId, callback) {
        this.makeRequest("/api/courses/v1/course_blocks/" + courseId + "/" + blockId + "/video/", "GET", null, function(error, response) {
            if (error) {
                callback(null);
                return;
            }
            callback(response.video_url || response.url);
        });
    },
    
    // Quiz/Assessment methods
    getQuiz: function(courseId, blockId, callback) {
        this.makeRequest("/api/courses/v1/course_blocks/" + courseId + "/" + blockId + "/quiz/", "GET", null, function(error, response) {
            if (error) {
                callback(null);
                return;
            }
            callback(response);
        });
    },
    
    submitQuiz: function(courseId, blockId, answers, callback) {
        var submissionData = {
            course_id: courseId,
            block_id: blockId,
            answers: answers
        };
        
        this.makeRequest("/api/courses/v1/course_blocks/" + courseId + "/" + blockId + "/quiz/submit/", "POST", submissionData, function(error, response) {
            if (error) {
                callback(error, null);
                return;
            }
            callback(null, response);
        });
    },
    
    // Offline content management
    cacheCourseContent: function(courseId, callback) {
        // This would implement offline caching logic
        // For now, we'll just return success
        if (callback) callback(null, { success: true });
    },
    
    getCachedContent: function(courseId, callback) {
        // This would retrieve cached content
        // For now, we'll return empty
        if (callback) callback(null, []);
    },
    
    // Utility methods
    isAuthenticated: function() {
        return this.authToken !== "";
    },
    
    getAuthHeaders: function() {
        return {
            "Authorization": "Bearer " + this.authToken,
            "Content-Type": "application/json"
        };
    }
};

// Export for use in QML
Qt.include("api.js");
