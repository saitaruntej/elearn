# eLearn - Open edX Mobile Learning App for Ubuntu Touch/Lomiri

A comprehensive mobile learning application designed specifically for Ubuntu Touch and Lomiri platforms, providing seamless access to Open edX courses with offline capabilities.

## Features

- **Course Browsing & Enrollment**: Browse courses by category, popularity, and search functionality
- **User Authentication**: Secure login with Open edX servers
- **Offline Learning**: Download videos and content for offline viewing
- **Progress Tracking**: Track learning progress and completion status
- **Video Lectures**: Native video player with controls and progress tracking
- **Quizzes & Assessments**: Interactive quiz system with multiple question types
- **Light/Dark Mode**: Seamless theme switching for better user experience
- **Native Integration**: Built specifically for Ubuntu Touch/Lomiri platform

## Technology Stack

- **Frontend**: QML/JavaScript
- **UI Framework**: KDE Kirigami 2
- **API Integration**: Open edX REST API
- **Video Playback**: Qt Multimedia
- **Offline Storage**: LocalStorage with compression
- **Packaging**: Clickable (Ubuntu Touch) / Snap (Lomiri)

## Prerequisites

### For Ubuntu Touch Development
- Ubuntu Touch SDK
- Clickable build tools
- Qt5 development libraries
- KDE Kirigami 2 development packages

### For Lomiri Development
- Ubuntu 20.04+ or compatible system
- Snapcraft
- Qt5 development libraries
- KDE Kirigami 2 development packages

## Building the Application

### Using Clickable (Ubuntu Touch)

1. Install Clickable:
```bash
sudo snap install clickable
```

2. Clone the repository:
```bash
git clone <repository-url>
cd eLearn
```

3. Build the application:
```bash
clickable build
```

4. Install on device:
```bash
clickable install
```

### Using Snapcraft (Lomiri)

1. Install Snapcraft:
```bash
sudo snap install snapcraft --classic
```

2. Build the snap:
```bash
snapcraft
```

3. Install the snap:
```bash
sudo snap install eLearn_1.0.0_amd64.snap --dangerous
```

### Using CMake (Development)

1. Install dependencies:
```bash
sudo apt install qt5-default qtmultimedia5-dev libkf5kirigami2-dev cmake build-essential
```

2. Create build directory:
```bash
mkdir build && cd build
```

3. Configure and build:
```bash
cmake ..
make -j$(nproc)
```

4. Run the application:
```bash
./eLearn
```

## Configuration

### Server Setup

1. Open the application
2. Go to Settings
3. Enter your Open edX server URL (e.g., `https://demo.edx.org`)
4. Test the connection

### Authentication

1. In Settings, enter your username and password
2. Click "Login" to authenticate with the Open edX server
3. The app will store your authentication token securely

### Offline Content

1. Enable "Auto-download videos" in Settings
2. Choose "Download over Wi-Fi only" to save data
3. Set storage limits as needed
4. Courses will be automatically cached when enrolled

## Usage

### Browsing Courses

1. Use the "Browse Courses" section to find new courses
2. Filter by category, search by keywords
3. Sort by popularity, date, or alphabetically
4. Tap on a course to view details

### Enrolling in Courses

1. View course details
2. Click "Enroll in Course"
3. Access enrolled courses from "My Courses"

### Learning Experience

1. Open a course from "My Courses"
2. Navigate through course content
3. Watch videos with built-in player
4. Complete quizzes and assessments
5. Track your progress

### Offline Learning

1. Ensure courses are cached (automatic if enabled)
2. Access cached content without internet
3. Videos and materials available offline
4. Progress syncs when back online

## API Integration

The application integrates with Open edX REST API endpoints:

- **Authentication**: `/api/user/v1/account/login_session/`
- **Courses**: `/api/courses/v1/courses/`
- **Enrollment**: `/api/enrollment/v1/enrollment`
- **Progress**: `/api/courses/v1/courses/{course_id}/progress/`
- **Content**: `/api/courses/v1/course_blocks/{course_id}/`

## Offline Architecture

### Content Caching
- Videos stored as base64-encoded data
- Course outlines and metadata cached
- Compressed storage for efficiency
- Automatic cleanup of old content

### Storage Management
- LocalStorage for course data
- IndexedDB for video content
- Configurable storage limits
- Background sync when online

## Performance Optimization

- Lazy loading of course content
- Efficient video streaming
- Minimal memory footprint
- Battery-optimized operations
- Responsive UI with smooth animations

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

- **Issues**: Report bugs and request features on GitHub
- **Documentation**: Check the wiki for detailed guides
- **Community**: Join the Ubuntu Touch community forums

## Acknowledgments

- Open edX community for the learning platform
- KDE team for the Kirigami framework
- Ubuntu Touch community for platform support
- Contributors and testers

## Version History

### v1.0.0
- Initial release
- Core learning functionality
- Offline content support
- Light/dark mode themes
- Native Ubuntu Touch/Lomiri integration

---

Built with ❤️ for the Ubuntu Touch/Lomiri community
saitarun-sai1504