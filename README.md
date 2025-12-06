# bedrock-docker

bedrock-docker provides a quick way to set up a [Bedrock](https://github.com/roots/bedrock/) based WordPress installation for local development.

## Quickstart

Copy `.env.dist` to `.env` and adjust the variables as needed.

:round_pushpin: If you change the default `SERVER_NAME`, update your system's hosts file for proper domain resolution.

```bash
# Custom hostnames for local development environments
127.0.0.1 app.local
```

Build and run the containers:

```bash
docker compose up -d
```

Access the `php` container:

```bash
docker compose exec php bash
```

:bulb: This bash session has `composer` available.

Create a new Bedrock project:

```bash
composer create-project roots/bedrock .
```

Set up the environment file with proper www-data ownership:

```bash
gosu www-data cp .env.example .env
```

Then edit `.env` to match your initial configuration.

:round_pushpin: Make sure to update the following variables:

```bash
DB_HOST='mysql'
WP_HOME='http://app.local' # SERVER_NAME
```
