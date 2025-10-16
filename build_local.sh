#!/bin/bash

# --- User Configuration ---
# Please edit this path to your Android SDK location.
# Example for Windows: "/c/Users/YourUser/AppData/Local/Android/Sdk"
# Example for macOS: "/Users/YourUser/Library/Android/sdk"
# Example for Linux: "/home/YourUser/Android/Sdk"
ANDROID_SDK_PATH="/path/to/your/android-sdk"

# --- Script ---
# Do not edit below this line unless you know what you are doing.

# Function to check if a command exists
command_exists () {
    type "$1" &> /dev/null ;
}

# Check for dotnet
if ! command_exists dotnet; then
    echo ".NET SDK is not installed or not in your PATH. Please install .NET 8 SDK and try again."
    exit 1
fi

# Check if the Android SDK path has been changed
if [ "$ANDROID_SDK_PATH" == "/path/to/your/android-sdk" ]; then
  echo "ERROR: Please edit the ANDROID_SDK_PATH variable in this script to point to your Android SDK location."
  exit 1
fi

# Check if the Android SDK path exists
if [ ! -d "$ANDROID_SDK_PATH" ]; then
    echo "ERROR: The Android SDK path you provided does not exist: $ANDROID_SDK_PATH"
    exit 1
fi


echo "--- SMAPI Loader APK Builder ---"
echo ""

echo "Step 1: Installing .NET for Android workload..."
dotnet workload install android
if [ $? -ne 0 ]; then
    echo "Failed to install Android workload. Please check your .NET installation."
    exit 1
fi
echo "Workload installed successfully."
echo ""

echo "Step 2: Restoring NuGet packages for SMAPIGameLoader..."
dotnet restore SMAPIGameLoader/SMAPIGameLoader.csproj
if [ $? -ne 0 ]; then
    echo "Failed to restore NuGet packages. Please check the error messages."
    exit 1
fi
echo "NuGet packages restored successfully."
echo ""

echo "Step 3: Building the APK..."
dotnet build SMAPIGameLoader/SMAPIGameLoader.csproj -c Release -f net8.0-android -p:AndroidSdkDirectory="$ANDROID_SDK_PATH"
if [ $? -ne 0 ]; then
    echo "Build failed. Please check the error messages above."
    exit 1
fi

echo ""
echo "--- Build Successful! ---"
echo "You can find the APK file in the following directory:"
echo "SMAPIGameLoader/bin/Release/net8.0-android/"
