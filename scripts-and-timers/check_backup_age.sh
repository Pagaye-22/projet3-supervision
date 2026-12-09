#!/bin/bash
DIR="/var/lib/node_exporter/textfile_collector"
OUT="$DIR/backup_age.prom"
FILE="/srv/backups/last_backup.ok"
if [ -f "$FILE" ]; then AGE=$(( $(date +%s) - $(stat -c %Y "$FILE") )); else AGE=999999; fi
printf "# HELP node_backup_age_seconds Age derniere sauvegarde
# TYPE node_backup_age_seconds gauge
node_backup_age_seconds %s
" "$AGE" > "$OUT.tmp" && mv "$OUT.tmp" "$OUT" && chown prometheus:prometheus "$OUT"
