#!/usr/bin/env bash
# wrapper for backup_home.sh for compatibility with older name
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -x "$SCRIPT_DIR/backup_home.sh" ]; then
	exec "$SCRIPT_DIR/backup_home.sh" "$@"
else
	echo "backup_home.sh not found in $SCRIPT_DIR. Run backup_home.sh instead." >&2
	exit 2
fi
