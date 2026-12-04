# ShellScripts — Q2 / CO2

## sysinfo.sh — System Information Report

```bash
chmod +x ShellScripts/sysinfo.sh
./ShellScripts/sysinfo.sh
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
```

Prints student name/roll/date, CPU model/core count, total and used memory, top three CPU-consuming processes, and the required success footer.

## backup.sh — Folder Backup

```bash
chmod +x ShellScripts/backup.sh
./ShellScripts/backup.sh "$HOME/DeveloperPortfolio"
```

Validates the argument and source directory, creates a timestamped `.tar.gz` in `~/DeveloperPortfolio_Backups/`, reports its size, and appends a result to `backup.log`.

## Test cases

```bash
./ShellScripts/backup.sh
./ShellScripts/backup.sh /path/that/does/not/exist
./ShellScripts/backup.sh "$HOME/DeveloperPortfolio"
```

Capture the successful run in `Screenshots/backup_demo.png`. Run scripts in Linux/WSL; executable mode and actual output should be verified locally.
