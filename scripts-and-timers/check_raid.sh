#!/bin/bash
DIR="/var/lib/node_exporter/textfile_collector"
OUT="$DIR/raid_status.prom"
DEGRADED=0
if grep -q "_" /proc/mdstat; then DEGRADED=1; fi
printf "# HELP node_md_raid_degraded Etat du RAID
# TYPE node_md_raid_degraded gauge
node_md_raid_degraded %s
" "$DEGRADED" > "$OUT.tmp" && mv "$OUT.tmp" "$OUT" && chown prometheus:prometheus "$OUT"
