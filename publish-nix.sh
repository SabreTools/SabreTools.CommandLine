#! /bin/bash

# This batch file assumes the following:
# - .NET 11.0 (or newer) SDK is installed and in PATH
#
# If any of these are not satisfied, the operation may fail
# in an unpredictable way and result in an incomplete output.

# Optional parameters
NO_BUILD=false
while getopts "b" OPTION; do
    case $OPTION in
    b)
        NO_BUILD=true
        ;;
    *)
        echo "Invalid option provided"
        exit 1
        ;;
    esac
done

# Ensure that the dotnet executable exists
if ! command -v dotnet >/dev/null 2>&1; then
    echo "The .NET 11 (or greater) SDK needs to be installed and in PATH"
    exit 127
fi

# Set the current directory as a variable
BUILD_FOLDER=$PWD

# Only build if requested
if [ $NO_BUILD = false ]; then
    # Restore Nuget packages for all builds
    echo "Restoring Nuget packages"
    dotnet restore

    # Create Nuget Package
    dotnet pack SabreTools.CommandLine/SabreTools.CommandLine.csproj --output $BUILD_FOLDER -c Debug
fi
