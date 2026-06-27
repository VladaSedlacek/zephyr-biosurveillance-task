#!/usr/bin/env bash
# Download a deliberately *spread* selection of Zephyr swab pools.
# Spread = a few "monster" pools (best shot at full-genome coverage),
# several mid-depth pools (multi-virus detection), and a few thin pools
# (to watch confidence degrade / surface false positives).
# Grabbing only the biggest files would bias results toward easy detections.
set -euo pipefail

BASE="https://data.securebio.org/zephyr/respiratory-reads"
mkdir -p pools && cd pools

# name|approx_reads|why  (sites + dates intentionally varied)
POOLS=(
  "260321-BC-NAS-P1"        # ~2.21M  monster   Park/Tremont, Mar
  "251219-MBTA_Ha-NAS-P2"   # ~1.13M  monster   Harvard,      Dec
  "260414-Copl-NAS-P1"      # ~870k   monster   Copley,       Apr
  "260305-NoS-NAS-P2"       # ~481k   high      North Stn,    Mar
  "260521-MBTA_Ha-NAS-P2"   # ~324k   high      Harvard,      May
  "260416-NoS-NAS-P1"       # ~273k   high      North Stn,    Apr
  "260608-Copl-NAS-P1"      # ~181k   mid       Copley,       Jun
  "260227-Copl-NAS-P1"      # ~155k   mid       Copley,       Feb
  "260115-Copl-NAS-P1"      # ~115k   mid       Copley,       Jan
  "260610-MBTA_Da-NAS-P2"   # ~327    thin      Davis Sq,     Jun
)

for p in "${POOLS[@]}"; do
  f="${p}.respiratory.fasta.gz"
  echo ">> $f"
  wget -q --show-progress -c "${BASE}/${f}"
done

echo
echo "Read-count sanity check (should roughly match the log):"
for g in *.fasta.gz; do
  printf "%-30s %s reads\n" "$g" "$(zcat "$g" | grep -c '^>')"
done
