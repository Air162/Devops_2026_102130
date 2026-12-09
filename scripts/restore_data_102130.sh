#!/usr/bin/env bash
set -e

if [ -z "$1" ]; then
  echo "Cach dung: ./scripts/restore_data_102130.sh backups_102130/<ten-file>.tar.gz"
  exit 1
fi

BACKUP_FILE="$(realpath "$1")"
if [ ! -f "$BACKUP_FILE" ]; then
  echo "Loi: Khong tim thay file $BACKUP_FILE"
  exit 1
fi

VOLUME_NAME=$(docker volume ls -q | grep "news_data_102130" | head -n 1)
if [ -z "$VOLUME_NAME" ]; then
  echo "Loi: Khong tim thay Docker volume chua news_data_102130."
  exit 1
fi

BACKUP_DIR="$(dirname "$BACKUP_FILE")"
ARCHIVE_NAME="$(basename "$BACKUP_FILE")"

echo "Dang khoi phuc $ARCHIVE_NAME vao volume $VOLUME_NAME ..."
docker run --rm \
  -v "${VOLUME_NAME}:/target" \
  -v "${BACKUP_DIR}:/backup:ro" \
  alpine:3.20 sh -c "rm -rf /target/* && tar xzf /backup/${ARCHIVE_NAME} -C /target"

docker restart vimaru_backend_102130
echo "Khoi phuc va khoi dong lai backend thanh cong!"
