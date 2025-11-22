#!/usr/bin/env bash
set -euo pipefail

# ping_computers.sh
# Reads a list of hosts from a file and logs reachability to a timestamped log file.
# Usage: ./ping_computers.sh [computers_list] [log_dir]

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIST="${1:-$SCRIPT_DIR/computers.txt}"
LOGDIR="${2:-$SCRIPT_DIR/logs}"
mkdir -p "$LOGDIR"
LOGFILE="$LOGDIR/ping_results_$(date +%Y%m%d_%H%M%S).log"

echo "Logging ping results to $LOGFILE"

while IFS= read -r host || [ -n "$host" ]; do
	# skip blank lines and comments
	[[ -z "$host" || "$host" =~ ^# ]] && continue
	if ping -c 4 -W 2 "$host" > /dev/null 2>&1; then
		echo "$(date +'%F %T') - $host - reachable" | tee -a "$LOGFILE"
	else
		echo "$(date +'%F %T') - $host - unreachable" | tee -a "$LOGFILE"
	fi
done < "$LIST"

echo "Done. Results saved to $LOGFILE"
