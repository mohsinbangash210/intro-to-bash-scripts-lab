#!/bin/bash

# Exit immediately if a command fails
set -e

# Check for project name argument
if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <project-name>"
  exit 1
fi

PROJECT_NAME="$1"

# Create project directory
mkdir "$PROJECT_NAME"

# Move into the directory
cd "$PROJECT_NAME"

# Create README.md and add title
echo "# $PROJECT_NAME" > README.md

# Create main script file
SCRIPT_FILE="$PROJECT_NAME.sh"
touch "$SCRIPT_FILE"

# Add shebang to script file
echo "#!/bin/bash" > "$SCRIPT_FILE"

# Make script executable (for everyone)
chmod +x "$SCRIPT_FILE"

# Initialize git repo
git init

echo "Project '$PROJECT_NAME' created successfully!"

git add .
git commit -m "add build-project.sh script"
git push origin main
