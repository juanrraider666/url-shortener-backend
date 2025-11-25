# Drupal 10.5 Development Environment with Lando

This project is a Drupal 10.5 installation configured with Lando for local development.

## Prerequisites

- [Lando](https://docs.lando.dev/getting-started/installation.html) installed on your machine
- [Docker](https://www.docker.com/products/docker-desktop) installed and running

## Installation Steps

### 1. Install Dependencies

First, start Lando and install all Composer dependencies:

```bash
lando start
lando composer install
```

### 2. Install Drupal

You can install Drupal using Drush in one of two ways:

#### Option A: Standard Installation (Recommended for Development)
```bash
lando drush site:install standard --db-url=mysql://drupal10:drupal10@database/drupal10 --site-name="Drupal 10 Site" --account-name=admin --account-pass=admin -y
```

#### Option B: Minimal Installation
```bash
lando drush site:install minimal --db-url=mysql://drupal10:drupal10@database/drupal10 --site-name="Drupal 10 Site" --account-name=admin --account-pass=admin -y
```

### 3. Access Your Site

After installation, you can access your site at:
- **Web URL**: https://drupal10-site.lndo.site
- **Admin Username**: admin
- **Admin Password**: admin

## Lando Commands

### Basic Commands

```bash
# Start Lando
lando start

# Stop Lando
lando stop

# Restart Lando
lando restart

# Destroy Lando (removes containers)
lando destroy
```

### Drupal Development Commands

```bash
# Run Drush commands
lando drush [command]

# Clear cache
lando drush cache:rebuild

# Export configuration
lando drush config:export

# Import configuration
lando drush config:import

# Run Drupal Console commands
lando drupal [command]

# Run Composer commands
lando composer [command]

# Run PHPUnit tests
lando phpunit
```

### Database Management

```bash
# Export database
lando db-export dump.sql.gz

# Import database
lando db-import dump.sql.gz

# Access MySQL CLI
lando mysql
```

### Debugging

```bash
# Enable Xdebug
lando xdebug-on

# Disable Xdebug (improves performance)
lando xdebug-off

# SSH into the container
lando ssh
```

## Development Tools Included

- **PHP 8.3**: Latest stable PHP version for Drupal 10.5
- **MySQL 8.0**: Database server
- **Apache 2.4**: Web server
- **Drush 12**: Drupal command-line tool
- **Drupal Console**: Additional Drupal CLI tool
- **Xdebug 3**: PHP debugger (disabled by default for performance)
- **MailHog**: Email testing tool (catch all emails)

## MailHog

MailHog is included to catch all emails sent from your Drupal site. Access it at:
- https://drupal10-site.lndo.site:8025

Or find the URL with:
```bash
lando info
```

## File Structure

```
.
├── config/                 # Configuration files
│   └── php/
│       └── php.ini        # PHP configuration
├── drush/                 # Drush commands (auto-generated)
├── vendor/                # Composer dependencies (auto-generated)
├── web/                   # Document root (auto-generated)
│   ├── core/             # Drupal core
│   ├── modules/          # Contributed and custom modules
│   ├── themes/           # Contributed and custom themes
│   ├── sites/            # Site-specific files and settings
│   └── ...
├── .gitignore
├── .lando.yml            # Lando configuration
├── composer.json         # Composer dependencies
└── README.md             # This file
```

## Drupal Core Development

This setup is configured for Drupal core development. You can:

1. Create custom modules in `web/modules/custom/`
2. Create custom themes in `web/themes/custom/`
3. Run PHPUnit tests with `lando phpunit`
4. Use Xdebug for debugging (enable with `lando xdebug-on`)

### Creating a Custom Module

```bash
# Generate a module using Drupal Console
lando drupal generate:module

# Or manually create in web/modules/custom/
mkdir -p web/modules/custom/my_module
```

### Installing Contributed Modules

```bash
# Example: Install Admin Toolbar
lando composer require drupal/admin_toolbar

# Enable the module
lando drush en admin_toolbar -y
```

## Configuration Management

Export your site configuration to track in version control:

```bash
# Export configuration
lando drush config:export

# Configuration will be exported to web/sites/default/files/config_[hash]/sync
```

To use a custom config directory, add this to `web/sites/default/settings.php`:

```php
$settings['config_sync_directory'] = '../config/sync';
```

Then create the directory:
```bash
mkdir -p config/sync
```

## Troubleshooting

### Clear All Caches
```bash
lando drush cache:rebuild
```

### Rebuild Lando
```bash
lando rebuild -y
```

### Check Lando Info
```bash
lando info
```

### Access Logs
```bash
# Apache error logs
lando logs -s appserver

# Follow logs in real-time
lando logs -f
```

## Performance Tips

1. **Disable Xdebug** when not debugging: `lando xdebug-off`
2. **Use cached Composer packages**: Lando caches Composer by default
3. **Allocate more resources to Docker** if experiencing slowness

## Security Note

The default admin password is set to `admin` for development purposes. Always use strong passwords in production environments.

## Additional Resources

- [Drupal 10 Documentation](https://www.drupal.org/docs/10)
- [Lando Documentation](https://docs.lando.dev/)
- [Drush Documentation](https://www.drush.org/)
- [Drupal API Reference](https://api.drupal.org/api/drupal/10)

## License

This project is licensed under GPL-2.0-or-later.

