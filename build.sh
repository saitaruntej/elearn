#!/bin/bash

# eLearn Build Script
# Builds the Open edX mobile learning app for Ubuntu Touch/Lomiri

set -e

echo "🚀 Building eLearn - Open edX Mobile Learning App"
echo "=================================================="

# Check if we're in the right directory
if [ ! -f "CMakeLists.txt" ]; then
    echo "❌ Error: CMakeLists.txt not found. Please run this script from the project root."
    exit 1
fi

# Create build directory
echo "📁 Creating build directory..."
mkdir -p build
cd build

# Configure with CMake
echo "⚙️  Configuring with CMake..."
cmake .. -DCMAKE_BUILD_TYPE=Release

# Build the application
echo "🔨 Building application..."
make -j$(nproc)

echo "✅ Build completed successfully!"
echo ""
echo "📱 To run the application:"
echo "   ./build/eLearn"
echo ""
echo "📦 To package for Ubuntu Touch:"
echo "   clickable build"
echo ""
echo "📦 To package for Lomiri:"
echo "   snapcraft"
echo ""
echo "🎉 Happy learning with eLearn!"
