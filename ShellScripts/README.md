# ShellScripts — Q2 / CO2

## sysinfo.sh — System Information Report

```bash
chmod +x ShellScripts/sysinfo.sh
./ShellScripts/sysinfo.sh
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
```

Prints student name/roll/date, CPU model/core count, total and used memory, top three CPU processes, and the required success footer.

## backup.sh — Folder Backup

```bash
chmod +x ShellScripts/backup.sh
./ShellScripts/backup.sh "$HOME/DeveloperPortfolio"
```

The script validates the argument and source directory, creates a timestamped `.tar.gz` in `~/DeveloperPortfolio_Backups/`, reports its size, and appends a result to `backup.log`.

## Test cases

```bash
# Missing argument — should print the exact usage line and exit non-zero
./ShellScripts/backup.sh

# Invalid directory — should print an error and exit non-zero
./ShellScripts/backup.sh /path/that/does/not/exist

# Valid directory — should create archive and log entry
./ShellScripts/backup.sh "$HOME/DeveloperPortfolio"
```

Capture the successful run in `Screenshots/backup_demo.png`. Run the scripts in Linux/WSL; executable mode and actual output should be verified locally.
