#!/bin/bash

# Default workspace directory
WORKSPACE_DIR="${1:-/workspace}"
# MODIFIED: Pointing to personal repo for dev/testing
REPO_URL="https://github.com/jalvarez36808/Isaac-ROS2-Dev.git"
REPO_NAME="Isaac-ROS2-Dev"

echo "Setting up development environment in: $WORKSPACE_DIR"

# Ensure workspace directory exists
if [ ! -d "$WORKSPACE_DIR" ]; then
    echo "Creating workspace directory..."
    mkdir -p "$WORKSPACE_DIR"
fi

# Navigate to workspace
cd "$WORKSPACE_DIR" || exit

# Check if repo already exists
if [ -d "$REPO_NAME" ]; then
    echo "Repository $REPO_NAME already exists. Pulling latest changes..."
    cd "$REPO_NAME"
    git pull
else
    echo "Cloning $REPO_NAME..."
    git clone "$REPO_URL"
fi

echo "Setup complete!"
