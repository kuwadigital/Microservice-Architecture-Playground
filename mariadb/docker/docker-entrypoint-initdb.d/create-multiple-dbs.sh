#!/bin/bash
set -e

# Check if the MARIADB_DATABASE variable is set
if [ -n "$MARIADB_DATABASE" ]; then
  echo "Granting access to multiple databases: $MARIADB_DATABASE"

  # Split the databases by comma
  IFS=',' read -ra DBS <<< "$MARIADB_DATABASE"
  
  # Loop through each database entry
  for DB in "${DBS[@]}"; do
    echo "Ensuring user '${MARIADB_USER}' has access to database: $DB"

    # Execute SQL to create the database (if missing) and grant privileges
    echo "CREATE DATABASE IF NOT EXISTS \`${DB}\`;
          GRANT ALL PRIVILEGES ON \`${DB}\`.* TO '${MARIADB_USER}'@'%';
          FLUSH PRIVILEGES;" | mariadb -u"${MARIADB_ROOT_USER}" -p"${MARIADB_ROOT_PASSWORD}"
  done

  # Drop the unwanted database automatically created by the container
  echo "Dropping automatically created database '${MARIADB_DATABASE}'"
  echo "DROP DATABASE IF EXISTS \`${MARIADB_DATABASE}\`;" | mariadb -u"${MARIADB_ROOT_USER}" -p"${MARIADB_ROOT_PASSWORD}"
fi
