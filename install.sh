#!/bin/bash

# Drupal 10.5 Installation Script for Lando
# This script automates the installation process

echo "==============================================="
echo "Drupal 10.5 Installation with Lando"
echo "==============================================="
echo ""

# Check if Lando is installed
if ! command -v lando &> /dev/null
then
    echo "ERROR: Lando is not installed. Please install Lando first."
    echo "Visit: https://docs.lando.dev/getting-started/installation.html"
    exit 1
fi

echo "Step 1: Starting Lando..."
lando start

if [ $? -ne 0 ]; then
    echo "ERROR: Failed to start Lando"
    exit 1
fi

echo ""
echo "Step 2: Installing Composer dependencies..."
lando composer install

if [ $? -ne 0 ]; then
    echo "ERROR: Failed to install Composer dependencies"
    exit 1
fi

echo ""
echo "Step 3: Installing Drupal..."
lando drush site:install standard \
  --db-url=mysql://drupal10:drupal10@database/drupal10 \
  --site-name="Drupal 10 Site" \
  --account-name=admin \
  --account-pass=admin \
  -y

if [ $? -ne 0 ]; then
    echo "ERROR: Failed to install Drupal"
    exit 1
fi

echo ""
echo "Step 4: Setting up permissions..."
lando ssh -c "chmod 755 /app/web/sites/default"
lando ssh -c "chmod 644 /app/web/sites/default/settings.php"

echo ""
echo "==============================================="
echo "Installation Complete!"
echo "==============================================="
echo ""
echo "Your Drupal site is ready at:"
echo "URL: https://drupal10-site.lndo.site"
echo ""
echo "Login credentials:"
echo "Username: admin"
echo "Password: admin"
echo ""
echo "Useful commands:"
echo "  lando drush uli     - Generate one-time login link"
echo "  lando drush cr      - Clear cache"
echo "  lando xdebug-on     - Enable Xdebug"
echo "  lando info          - Show connection info"
echo ""
echo "MailHog (email testing) is available at:"
lando info -s mailhog | grep "http"
echo ""

