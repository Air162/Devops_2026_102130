#!/usr/bin/env bash
set -e

BACKUP_DIR="$(pwd)/backups_102130"
mkdir -p "$BACKUP_DIR"

VOLUME_NAME=$(docker volume ls -q | grep "news_data_102130" | head -n 1)
if [ -z "$VOLUME_NAME" ]; then
  echo "Loi: Khong tim thay Docker volume chua news_data_102130."
  exit 1
fi

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE_NAME="backup_news_102130_${TIMESTAMP}.tar.gz"

echo "Dang sao luu volume: $VOLUME_NAME -> backups_102130/$ARCHIVE_NAME"
docker run --rm \
  -v "${VOLUME_NAME}:/source:ro" \
  -v "${BACKUP_DIR}:/backup" \
  alpine:3.20 tar czf "/backup/${ARCHIVE_NAME}" -C /source .

echo "Sao luu thanh cong!"
ls -lh "${BACKUP_DIR}/${ARCHIVE_NAME}"
