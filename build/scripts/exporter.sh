#!/bin/bash
set -e

echo "Waiting for MariaDB to be ready..."

until mariadb-admin ping \
  -h 127.0.0.1 \
  -u "root" \
  -p"$MARIADB_ROOT_PASSWORD" \
  --silent; do
  sleep 2
done

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="/backup/${MARIADB_DATABASE}_${TIMESTAMP}.sql"

echo "Exporting database: $MARIADB_DATABASE"

mariadb-dump \
  -u "root" \
  -p"$MARIADB_ROOT_PASSWORD" \
  "$MARIADB_DATABASE" > "$BACKUP_FILE"

echo "✅ Database export completed"
echo "📁 Backup location: $BACKUP_FILE"
