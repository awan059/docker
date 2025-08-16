# Script to clean docker system

param(
    [Parameter(Mandatory=$false)]
    [ValidateSet("all", "containers", "images", "volumes", "networks", "build-cache")]
    [string]$CleanType = "all",
    
    [Parameter(Mandatory=$false)]
    [switch]$Force,
    
    [Parameter(Mandatory=$false)]
    [switch]$Help
)

# Show help if requested
if ($Help) {
    Write-Host @"
Docker Clean Script

Usage: .\docker_clean.ps1 [-CleanType <type>] [-Force] [-Help]

Parameters:
    -CleanType    Type of cleanup to perform (default: all)
                  Options: all, containers, images, volumes, networks, build-cache
    -Force        Skip confirmation prompts
    -Help         Show this help message

Examples:
    .\docker_clean.ps1                    # Clean everything (with confirmation)
    .\docker_clean.ps1 -CleanType images  # Clean only images
    .\docker_clean.ps1 -Force             # Clean everything without confirmation
    .\docker_clean.ps1 -CleanType containers -Force  # Clean containers without confirmation
"@
    exit 0
}

# Function to confirm action
function Confirm-Action {
    param([string]$Message)
    
    if ($Force) {
        return $true
    }
    
    $response = Read-Host "$Message (y/N)"
    return $response -eq "y" -or $response -eq "Y"
}

# Main cleanup logic
Write-Host "Docker Clean Script - Cleaning: $CleanType" -ForegroundColor Green

switch ($CleanType) {
    "all" {
        if (Confirm-Action "Remove all stopped containers, unused images, volumes, and networks?") {
            Write-Host "Cleaning all Docker resources..." -ForegroundColor Yellow
            docker system prune -a -f
        }
    }
    "containers" {
        if (Confirm-Action "Remove all stopped containers?") {
            Write-Host "Cleaning stopped containers..." -ForegroundColor Yellow
            docker container prune -f
        }
    }
    "images" {
        if (Confirm-Action "Remove all unused images?") {
            Write-Host "Cleaning unused images..." -ForegroundColor Yellow
            docker image prune -a -f
        }
    }
    "volumes" {
        if (Confirm-Action "Remove all unused volumes?") {
            Write-Host "Cleaning unused volumes..." -ForegroundColor Yellow
            docker volume prune -f
        }
    }
    "networks" {
        if (Confirm-Action "Remove all unused networks?") {
            Write-Host "Cleaning unused networks..." -ForegroundColor Yellow
            docker network prune -f
        }
    }
    "build-cache" {
        if (Confirm-Action "Remove build cache?") {
            Write-Host "Cleaning build cache..." -ForegroundColor Yellow
            docker builder prune -a -f
        }
    }
}

Write-Host "Docker cleanup completed!" -ForegroundColor Green
