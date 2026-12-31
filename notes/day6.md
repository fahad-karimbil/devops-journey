# Day 6 - system health logs environment crons
uptime free -h df -h check load ram disk
systemctl status cron --no-pager checks cron service
 HOME USER PATH are environment variables, export creates one
journalctl shows system logs, /var/log stores log files
crontab -l lists scheduled jobs
