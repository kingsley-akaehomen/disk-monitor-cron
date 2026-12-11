# Disk Monitor

A lightweight Bash utility that checks disk usage for the root filesystem and records whether usage is within a configured threshold.

## Overview

The project runs `df` against `/`, compares usage with a configurable threshold (default: `80%`), and appends a timestamped result to `logs/disk-monitor.log`:

- `OK` — usage is below the threshold.
- `WARNING` — usage is equal to or above the threshold.
- `ERROR` — disk usage could not be retrieved or parsed.

## Project Structure

```text
disk-monitor/
├── scripts/
│   └── disk-monitor.sh       # Disk usage check and logging script
├── cron/
│   └── disk-monitor-cron     # Example cron entry
├── logs/
│   └── disk-monitor.log      # Script output log
└── README.md
```

## Requirements

- macOS or Linux
- Bash
- Standard Unix tools: `df`, `awk`, `date`, and `crontab`

## Installation and Setup

From the project directory, make the script executable:

```bash
chmod +x scripts/disk-monitor.sh
```

Ensure the project is located at `$HOME/disk-monitor`, because `scripts/disk-monitor.sh` writes to `$HOME/disk-monitor/logs/disk-monitor.log`.

## Running the Monitor

Run the script manually:

```bash
./scripts/disk-monitor.sh
```

Set a custom threshold for one run:

```bash
THRESHOLD=90 ./scripts/disk-monitor.sh
```

View the latest log entries:

```bash
tail -n 20 logs/disk-monitor.log
```

## Automating with Cron

The sample cron entry in `cron/disk-monitor-cron` runs the monitor every five minutes:

```text
*/5 * * * * /bin/bash /Users/mac/disk-monitor/scripts/disk-monitor.sh
```

Before installing it, replace `/Users/mac/disk-monitor` with the absolute path to this project, then add the entry with:

```bash
crontab cron/disk-monitor-cron
```

Verify the installed schedule:

```bash
crontab -l
```

For cron output and execution errors, the system mail or cron log may contain additional diagnostics.

## Log Format

Each entry includes a timestamp, status, disk usage, and threshold when applicable:

```text
[2026-12-11 17:07:27] OK: Disk usage is 25%. Server health is normal.
[2026-12-11 17:07:27] WARNING: Disk usage is 85%. Threshold is 80%.
```

## Troubleshooting

- **Log file is missing:** Verify that `logs/` exists and is writable.
- **Disk usage is not recorded:** Confirm that Bash can execute `df -P /` and inspect the terminal error output.
- **Cron does not run:** Use absolute paths, verify the crontab entry, and confirm the script remains executable.
- **Wrong project location:** Update `LOG_FILE` in `scripts/disk-monitor.sh` or move the project to `$HOME/disk-monitor`.
