#!/bin/bash

# Script to push the project to GitHub CAE repository and overwrite everything
# Run this after accepting the Xcode license agreement

cd "/Users/apple/ml project"

# Initialize git repository if not already initialized
if [ ! -d .git ]; then
    git init
fi

# Remove existing remote if it exists and add the CAE repository
git remote remove origin 2>/dev/null
git remote add origin https://github.com/chris7683/CAE.git

# Add all files
git add .

# Commit changes
git commit -m "Initial commit: Car price prediction project - overwriting repository"

# Force push to overwrite everything in the repository
git branch -M main
git push -f -u origin main

echo "Project pushed to GitHub CAE repository successfully (overwritten)!"


