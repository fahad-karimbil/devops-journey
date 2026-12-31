#!/bin/bash
LOG_FILE="${1:-../labs/text-lab/app.log}"

if [[ ! -f "$LOG_FILE" ]]; then
echo "Error: log file not found: $LOG_FILE"
exit 1
fi
echo "Log file: $LOG_FILE"
echo "Total lines: $(wc -l < "$LOG_FILE")"
echo "ERROR count: $(grep -c ERROR "$LOG_FILE" || true)"
echo "WARNING count: $(grep -c 'WARNING' "$LOG_FILE" || true)"
echo "Info count : $(grep -c 'INFO' "$LOG_FILE" || true)"
