#!/bin/bash
# Shell script to create a new GitHub repo and initialize the current directory
# Best practices: omit large files, add .gitignore, set README, and initial commit

# Set your repo name (edit as needed)
REPO_NAME="csc475Robotics-lunarlander-rl-project"

# Create a .gitignore file with common patterns
cat > .gitignore <<EOL
# Python
__pycache__/
*.pyc
*.pyo
*.pyd
.env/
.venv/
build/
dist/
*.egg-info/

# Jupyter Notebooks
*.ipynb_checkpoints

# LaTeX
*.aux
*.log
*.out
*.toc
*.pdf
*.synctex.gz
latex/figures/*.pdf
latex/figures/*.png

# OS files
.DS_Store
Thumbs.db

# Videos and large files
videos/
videos copy/
*.mp4
*.avi
*.mov

# CSV and experiment results
*.csv

# Other
*.zip
*.tar.gz
EOL

# Create a README file
cat > README.md <<EOL
# LunarLander RL Project

Formal report, code, and experiments for RL-based LunarLander-v3 assignment.

## Structure
- Notebooks, LaTeX report, experiment results, and figures
- See promptAIUsage.md for prompt log
EOL

# Initialize git
if [ ! -d ".git" ]; then
    git init
fi

git add .gitignore README.md promptAIUsage.md
# Add all files except large/ignored ones
find . -type f \! -path "*/.git/*" \! -name "*.mp4" \! -name "*.avi" \! -name "*.mov" \! -name "*.zip" \! -name "*.tar.gz" \! -name "*.csv" \! -name "*.pdf" \! -name "*.png" \! -name "*.aux" \! -name "*.log" \! -name "*.out" \! -name "*.toc" \! -name "*.synctex.gz" -exec git add {} +

git commit -m "Initial commit: project structure, report, and prompt log"

# Create repo on GitHub using gh CLI (requires authentication)
if command -v gh &> /dev/null; then
    gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
else
    echo "GitHub CLI (gh) not found. Please install it and authenticate."
fi

# End of script
