#!/bin/bash
DIR="/var/lib/node_exporter/textfile_collector"
OUT="$DIR/deleted_open.prom"
BYTES=$(lsof +L1 -n -P 2>/dev/null | awk 'NR>1 {sum+=$7} END {print sum+0}')
printf "# HELP node_deleted_open_files_bytes Espace fichiers supprimes ouverts
# TYPE node_deleted_open_files_bytes gauge
node_deleted_open_files_bytes %s
" "$BYTES" > "$OUT.tmp" && mv "$OUT.tmp" "$OUT" && chown prometheus:prometheus "$OUT"
