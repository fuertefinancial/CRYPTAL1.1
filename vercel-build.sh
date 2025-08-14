#!/bin/bash

# Vercel Build Script for Expo Web App

echo "Starting Vercel build process..."

# Install dependencies with legacy peer deps flag
echo "Installing dependencies..."
npm install --legacy-peer-deps

# Install Expo CLI if not present
echo "Ensuring Expo CLI is available..."
npx expo --version || npm install -g expo-cli

# Clear any previous builds
echo "Cleaning previous builds..."
rm -rf web-build dist .expo

# Build the web version
echo "Building web app..."
npx expo export:web || npx expo build:web

# Check if build was successful
if [ -d "web-build" ]; then
    echo "Build successful! Output in web-build directory"
else
    echo "Build failed. Trying alternative method..."
    # Try alternative build command
    npx expo export --platform web --output-dir web-build
fi

echo "Build process complete!"
