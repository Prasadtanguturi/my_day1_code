Day -2

#!/bin/bash

APP_NAME="myapp"
APP_DIR="/var/www/$APP_NAME"
REPO_URL="https://github.com/username/myapp.git"

echo "Starting deployment..."

# If app directory does not exist, clone it
if [ ! -d "$APP_DIR" ]; then
    echo "Cloning repository..."
    git clone $REPO_URL $APP_DIR
else
    echo "Pulling latest changes..."
    cd $APP_DIR || exit
    git pull origin main
fi

echo "Restarting service..."
sudo systemctl restart nginx

#!/bin/bash

APP_NAME="myapp"
APP_DIR="/var/www/$APP_NAME"
REPO_URL="https://github.com/username/myapp.git"

echo "Starting deployment..."

# If app directory does not exist, clone it
if [ ! -d "$APP_DIR" ]; then
    echo "Cloning repository..."
    git clone $REPO_URL $APP_DIR
else
    echo "Pulling latest changes..."
    cd $APP_DIR || exit
    git pull origin main
fi

echo "Restarting service..."
sudo systemctl restart nginx

cho "Deployment completed."
~

