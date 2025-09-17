FROM mariadb:11.4.3 AS base

# Add the mysql client to the dev image
RUN apt-get update && apt-get install -y mariadb-client

# Copy the custom entrypoint script
COPY docker-entrypoint-initdb.d/create-multiple-dbs.sh /docker-entrypoint-initdb.d/create-multiple-dbs.sh

# Ensure the script has execution permissions
RUN chmod -R 777 /docker-entrypoint-initdb.d/create-multiple-dbs.sh

FROM base AS dev