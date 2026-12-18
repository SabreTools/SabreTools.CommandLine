# This batch file assumes the following:
# - .NET 11.0 (or newer) SDK is installed and in PATH
#
# If any of these are not satisfied, the operation may fail
# in an unpredictable way and result in an incomplete output.

# Optional parameters
param(
    [Parameter(Mandatory = $false)]
    [Alias("NoBuild")]
    [switch]$NO_BUILD
)

# Ensure that the dotnet executable exists
if (!(Get-Command -Name dotnet -ErrorAction SilentlyContinue))
{
    Write-Host "The .NET 11 (or greater) SDK needs to be installed and in PATH"
    exit 127
}

# Set the current directory as a variable
$BUILD_FOLDER = $PSScriptRoot

# Only build if requested
if (!$NO_BUILD.IsPresent)
{
    # Restore Nuget packages for all builds
    Write-Host "Restoring Nuget packages"
    dotnet restore

    # Create Nuget Package
    dotnet pack SabreTools.CommandLine\SabreTools.CommandLine.csproj --output $BUILD_FOLDER -c Debug
}
