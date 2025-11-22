# Scripts_Project

This repository contains example Bash and PowerShell scripts for common tasks.

Files added/updated:

- `bash/backup_home.sh` — Archives `/home` to a timestamped tar.gz and deletes backups older than 7 days.
- `bash/back_home.sh` — Small wrapper that calls `backup_home.sh` (keeps older name working).
- `bash/ping_computers.sh` — Reads `bash/computers.txt` and pings each host, logging results.
- `bash/computers.txt` — Sample list of hosts to ping.
- `powershell/cpu_monitor.ps1` — Logs CPU usage every 5 seconds to `C:\Logs\CPU_Usage.txt`.
- `powershell/ping_computers.ps1` — PowerShell version that reads the same list and logs results.

Quick run instructions

PowerShell (recommended on Windows):

Run the CPU monitor (press Ctrl+C to stop):

```powershell
pwsh -NoProfile -Command "& '.\powershell\cpu_monitor.ps1'"
```

Run the PowerShell ping script:

```powershell
powershell\ping_computers.ps1
```

Git Bash / WSL / Bash on Windows:

Run the backup script (may require elevated privileges to read /home):

```bash
bash bash/backup_home.sh /path/to/backup_dir
```

Run the bash ping script:

```bash
bash bash/ping_computers.sh
```

Logging and screenshots

- CPU logs are saved to `C:\Logs\CPU_Usage.txt`.
- Ping logs for Bash are saved under `bash/logs/` and for PowerShell under `C:\Logs`.
- To satisfy the submission requirement for a screenshot, run each script in its intended environment and take a screenshot showing the terminal output and the generated log file(s).

Push to GitHub

1. Initialize a repo (if not already):

```powershell
git init
git add .
git commit -m "Add backup, ping and cpu monitor scripts"
```

2. Create a repo on GitHub and push:

```powershell
git remote add origin https://github.com/<your-username>/<repo>.git
git branch -M main
git push -u origin main
```

If you want, I can create the wrapper PowerShell script to run both ping scripts and also help prepare a screenshot command sequence.

Automatic screenshot helper

I added a helper script to automate running the required pieces briefly and capturing screenshots for submission:

- `powershell\capture_for_submission.ps1` — runs `cpu_monitor.ps1` for a short duration, runs `ping_computers.ps1`, copies logs, and captures a full-screen PNG to `C:\Submission_Screenshots`.

Run it from an elevated PowerShell (so it can write `C:\Logs` and create screenshots):

```powershell
powershell\capture_for_submission.ps1 -DurationSeconds 12
```

After it finishes, open `C:\Submission_Screenshots` to find `CPU_Usage.txt`, ping logs, and the screenshot PNG to include in your submission.
Scripts_Project/
├── bash/
│   ├── backup_home.sh
│   └── ping_computers.sh
├── powershell/
│   ├── cpu_monitor.ps1
│   └── ping_computers.ps1
├── computers.txt
└── README.md