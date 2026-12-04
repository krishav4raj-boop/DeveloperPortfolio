# DeveloperPortfolio

A first-year developer ecosystem portfolio for the Zosima capstone (Q1–Q4 / CO1–CO4), combining Linux system documentation, Bash automation, REST API interaction, GitHub workflows, and career planning.

**Student:** Krishav Raj · **Programme:** B.Tech CSE · **University:** KR Mangalam University · **Section:** F · **Roll No.:** 2601730210

- GitHub: https://github.com/krishav4raj-boop
- LinkedIn: https://www.linkedin.com/in/krishav-raj-3a75b3431/

## Repository structure

```text
DeveloperPortfolio/
├── Linux/          # Q1 / CO1 — system profile, binary conversion, command output
├── ShellScripts/   # Q2 / CO2 — sysinfo and folder backup automation
├── API/            # Q3 / CO3 — GitHub and JSONPlaceholder REST API
├── Portfolio/      # Q4 / CO4 — resume and learning roadmap
├── Screenshots/    # Genuine evidence captured from the student's environment
├── index.html      # GitHub Pages portfolio
├── .gitignore
└── README.md
```

## Q1 — Linux Commands & System Documentation

See [Linux/system_profile.md](Linux/system_profile.md) for the hardware profile table and manual binary conversions. Run [Linux/capture_commands.sh](Linux/capture_commands.sh) to create the requested real terminal output file. Hardware values and command outputs must be captured on the student's own Linux/WSL machine.

## Q2 — Shell Scripting & Automation

- [ShellScripts/sysinfo.sh](ShellScripts/sysinfo.sh) — CPU, memory and top CPU processes.
- [ShellScripts/backup.sh](ShellScripts/backup.sh) — validated timestamped compressed folder backup.
- [ShellScripts/README.md](ShellScripts/README.md) — execution, testing and output capture.

## Q3 — GitHub Repository & API Interaction

- [API/fetch_api.sh](API/fetch_api.sh) fetches the student's live GitHub profile and JSONPlaceholder posts.
- [API/api_summary.md](API/api_summary.md) explains REST, HTTP status codes and jq extraction.
- Run the script to generate `github_profile.json` and `sample_posts.json` from live endpoints.

## Q4 — Developer Portfolio & Career Roadmap

- [Portfolio/learning_roadmap.md](Portfolio/learning_roadmap.md)
- [Portfolio/resume.md](Portfolio/resume.md)
- [One-page resume PDF](Portfolio/resume.pdf)
- [Combined capstone submission PDF](Portfolio/Capstone_Submission.pdf)
- GitHub Pages site: [index.html](index.html)

## Screenshots

Place genuine screenshots in [Screenshots/](Screenshots/README.md) and update the checklist there. Do not submit sample or fabricated screenshots.

## Run locally

Use Ubuntu/WSL or another Linux environment with Bash, curl, jq, tar and Python 3:

```bash
chmod +x Linux/capture_commands.sh ShellScripts/sysinfo.sh ShellScripts/backup.sh API/fetch_api.sh
./Linux/capture_commands.sh
./ShellScripts/sysinfo.sh | tee ShellScripts/sysinfo_output.txt
./ShellScripts/backup.sh "$HOME/DeveloperPortfolio"
./API/fetch_api.sh
```

## Evaluation notes

The faculty brief requires eight or more meaningful Conventional Commits, real command/API output, executable scripts, screenshots, and a live GitHub Pages deployment. The repository history contains incremental commits; run `git log --oneline` to review it. GitHub Pages must be enabled in repository Settings → Pages → Deploy from a branch → main → /(root).

Some tasks require actions on the student's own computer or social accounts (terminal capture, screenshots, enabling Pages, and pinning the repository). These are documented rather than falsely represented as completed.
