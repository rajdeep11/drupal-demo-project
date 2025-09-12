# Drupal Demo Project

This is a Drupal demo project set up for local development using Docker and Docker Compose. It includes a Drupal 10 installation with MySQL database, configured for easy setup and development.

## Prerequisites

Before you begin, ensure you have the following installed on your system:

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/install/)

## Local Setup

Follow these steps to set up the project locally:

### 1. Clone the Repository

```bash
git clone <repository-url>
cd drupal-demo
```

Replace `<repository-url>` with the actual URL of this repository.

### 2. Configure Environment Variables

Copy the example environment file and update it with your desired values:

```bash
cp .env.example .env
```

Edit the `.env` file to set the following variables:

- `MYSQL_DATABASE`: Name of the MySQL database (e.g., `drupal_demo`)
- `MYSQL_USER`: MySQL username (e.g., `drupal_user`)
- `MYSQL_PASSWORD`: MySQL password
- `MYSQL_DB_HOST`: MySQL host (usually `mysql-service` for Docker Compose)
- `MYSQL_DB_PORT`: MySQL port (usually `3306`)

### 3. Build and Start the Containers

Build the Docker images and start the containers:

```bash
docker compose up -d --build
```

This command will:
- Build the Drupal container using the provided Dockerfile
- Start the MySQL 8.0 database service
- Mount the necessary volumes for the web files and configuration
- Initialize the database with the dump file located in `sync/db_dump`

The first run may take some time as it builds the images and installs dependencies.

### 4. Access the Drupal Site

Once the containers are running, you can access the Drupal site at:

http://localhost:8080

The Drupal installation should be ready with the configuration imported from `sync/config`.

### 5. Stop the Containers

To stop the running containers:

```bash
docker compose down
```

To stop and remove volumes (including database data):

```bash
docker compose down -v
```

## Additional Information

### Database

- The MySQL database is automatically initialized with data from `sync/db_dump` on first startup.
- Database credentials are configured via environment variables in the `.env` file.

### Configuration

- Drupal configuration is synced from the `sync/config` directory.
- The config sync directory is set to `../sync/config/` relative to the Drupal web root.

### Running Drush Commands

To run Drush commands inside the Drupal container:

```bash
docker exec <CONTAINER_NAME> vendor/bin/drush <command>
```

For example, to clear the cache:

```bash
docker exec drupal vendor/bin/drush cr
```

### Development Notes

- The project uses PHP 8.2 with Apache.
- Composer dependencies are installed during the Docker build process.
- Drush is available globally in the container.
- The web root is located in the `web` directory.

### Troubleshooting

- If you encounter permission issues, ensure the containers have proper access to the mounted volumes.
- Check the Docker logs if the site doesn't load: `docker compose logs <CONTAINER_NAME>`
- For Drupal-specific issues, refer to the [Drupal documentation](https://www.drupal.org/docs).

### Contributing

When making changes:
- Avoid committing sensitive files like `.env` or `web/sites/default/settings.php` (they are gitignored).
- Update the `sync/config` directory with any configuration changes using Drush.

For more information about Drupal development, visit the [official Drupal website](https://www.drupal.org).
