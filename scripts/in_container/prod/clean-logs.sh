#!/usr/bin/env bash

set -e

LOG_DIR="/opt/airflow/logs"
DAYS_TO_KEEP=7

echo "🧹 Limpando logs com mais de $DAYS_TO_KEEP dias em $LOG_DIR"
find "${LOG_DIR}" -type f -mtime +${DAYS_TO_KEEP} -delete
echo "✅ Limpeza completa!"
