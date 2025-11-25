# Drupal 10.5 Installation Script for Lando (PowerShell)
# This script automates the installation process on Windows

Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "Drupal 10.5 Installation with Lando" -ForegroundColor Cyan
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host ""

# Check if Lando is installed
$landoCommand = Get-Command lando -ErrorAction SilentlyContinue
if (-not $landoCommand) {
    Write-Host "ERROR: Lando is not installed. Please install Lando first." -ForegroundColor Red
    Write-Host "Visit: https://docs.lando.dev/getting-started/installation.html" -ForegroundColor Yellow
    exit 1
}

Write-Host "Step 1: Starting Lando..." -ForegroundColor Green
lando start

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to start Lando" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Step 2: Installing Composer dependencies..." -ForegroundColor Green
lando composer install

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to install Composer dependencies" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Step 3: Installing Drupal..." -ForegroundColor Green
lando drush site:install standard `
  --db-url=mysql://drupal10:drupal10@database/drupal10 `
  --site-name="Drupal 10 Site" `
  --account-name=admin `
  --account-pass=admin `
  -y

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to install Drupal" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Step 4: Setting up permissions..." -ForegroundColor Green
lando ssh -c "chmod 755 /app/web/sites/default"
lando ssh -c "chmod 644 /app/web/sites/default/settings.php"

Write-Host ""
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "Installation Complete!" -ForegroundColor Green
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Your Drupal site is ready at:" -ForegroundColor Yellow
Write-Host "URL: https://drupal10-site.lndo.site" -ForegroundColor White
Write-Host ""
Write-Host "Login credentials:" -ForegroundColor Yellow
Write-Host "Username: admin" -ForegroundColor White
Write-Host "Password: admin" -ForegroundColor White
Write-Host ""
Write-Host "Useful commands:" -ForegroundColor Yellow
Write-Host "  lando drush uli     - Generate one-time login link" -ForegroundColor White
Write-Host "  lando drush cr      - Clear cache" -ForegroundColor White
Write-Host "  lando xdebug-on     - Enable Xdebug" -ForegroundColor White
Write-Host "  lando info          - Show connection info" -ForegroundColor White
Write-Host ""
Write-Host "MailHog (email testing):" -ForegroundColor Yellow
lando info -s mailhog | Select-String "http"
Write-Host ""

