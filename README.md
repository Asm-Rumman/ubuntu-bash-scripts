# Ubuntu Bash Scripts

Three small, safe shell scripts for everyday Linux administration, written and practised on Ubuntu.

## Features
- backup.sh: timestamped .tar.gz backup of a folder, keeps only the newest N backups
- cleanup.sh: lists files older than N days; deletes only when you pass --delete
- sysinfo.sh: OS, kernel, uptime, load, memory, disk usage and top processes
- All scripts use strict mode (set -euo pipefail where it fits), quote their variables and print usage help

## How to run
~~~
chmod +x backup.sh cleanup.sh sysinfo.sh

./backup.sh ~/projects ~/backups 5
./cleanup.sh ~/Downloads 30          # dry run, only lists files
./cleanup.sh ~/Downloads 30 --delete # actually removes them
./sysinfo.sh
~~~

## Notes
Tested with Bash 5 on Ubuntu. Run cleanup.sh without --delete first and check the list before deleting anything.
