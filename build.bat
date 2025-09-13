@echo off
REM Clean stale cache if paths changed (OneDrive/WSL path mismatch)
if exist build\CMakeCache.txt (
	findstr /I "/mnt/" build\CMakeCache.txt >nul 2>&1
	if %errorlevel%==0 (
		echo ♻️  Detected stale CMake cache from WSL path. Cleaning...
		rmdir /S /Q build 2>nul
	)
)
echo 🚀 Building eLearn - Open edX Mobile Learning App
echo ==================================================

REM Check if we're in the right directory
if not exist "CMakeLists.txt" (
	echo ❌ Error: CMakeLists.txt not found. Please run this script from the project root.
	pause
	exit /b 1
)

REM Create build directory
echo 📁 Creating build directory...
if not exist "build" mkdir build
cd build

REM Configure with CMake
echo ⚙️  Configuring with CMake...
cmake .. -DCMAKE_BUILD_TYPE=Release
if %errorlevel% neq 0 (
	echo ❌ CMake configuration failed.
	exit /b %errorlevel%
)

REM Build the application
echo 🔨 Building application...
cmake --build . --config Release
if %errorlevel% neq 0 (
	echo ❌ Build failed.
	exit /b %errorlevel%
)

echo ✅ Build completed successfully!
echo.
echo 📱 To run the application:
echo    .\build\Release\eLearn.exe
echo.
echo 📦 To package for Ubuntu Touch:
echo    clickable build
echo.
echo 📦 To package for Lomiri:
echo    snapcraft
echo.
echo 🎉 Happy learning with eLearn!
pause
