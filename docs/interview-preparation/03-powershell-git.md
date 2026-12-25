# 03 — PowerShell, Git and Repository Operations: Interview Q&A

## A. PowerShell fundamentals

### 1. Why PowerShell in infrastructure operations?
**Answer:** PowerShell combines commands, objects, scripts and automation. It helps inventory servers, inspect health, configure Windows and supported Azure resources, and produce repeatable reports.

### 2. What is the PowerShell pipeline?
**Answer:** The pipeline passes objects between commands, not only text. For example, `Get-Service | Where-Object Status -eq 'Running'` filters service objects.

### 3. Difference between Get-Member and Get-Command?
**Answer:** `Get-Member` shows properties and methods of incoming objects. `Get-Command` discovers available commands.

### 4. How do you check PowerShell version?
```powershell
$PSVersionTable.PSVersion
```

### 5. Why use PSCustomObject?
**Answer:** It builds structured records with named properties, which are easy to inspect, filter, export or pass to other commands.

### 6. What does Export-Csv do?
**Answer:** It writes object properties to a CSV file. For example, `$rows | Export-Csv -Path ./inventory.csv -NoTypeInformation`. CSV is not a native Excel workbook, but Excel can open it.

### 7. Difference between Write-Host and Write-Output?
**Answer:** `Write-Host` writes host-oriented information; `Write-Output` emits pipeline objects or values so later commands can consume them.

### 8. How do you handle errors?
**Answer:** Set appropriate `-ErrorAction Stop` on operations that must fail, use `try/catch/finally`, log context without secrets, and define safe retries or exit behavior.

### 9. What is idempotency?
**Answer:** Running a configuration script repeatedly should converge to the desired state without duplicating unintended changes. Check current state before modifying it.

### 10. How do you securely authenticate Azure PowerShell?
**Answer:** Prefer approved interactive or managed-identity/workload-federated methods as applicable, least-privilege RBAC and audited access. Never hardcode client secrets in scripts.

## B. Questions grounded in actual files

### 11. Explain simulated-vm-inventory.ps1
[Source file](../../04-powershell/fundamentals/simulated-vm-inventory.ps1)

**Answer:** “The script generates **1,000 simulated VM records** using a `foreach` loop and `[PSCustomObject]`. It randomizes region, OS, VM size and power state, includes resource group and disk size fields, and exports the list to CSV. This demonstrates report automation and object handling, not live Azure inventory.”

**Main logic:** `1..1000` → object generation → `Export-Csv`.

**Important:** This script does not connect to Azure, call `Get-AzVM`, or export XLSX. Do not describe the output as a live subscription export.

### 12. Explain server-information.ps1
[Source file](../../04-powershell/windows/server-information.ps1)

**Answer:** “The script reads the local computer name and queries Windows CIM classes for OS version, last boot time, physical memory, CPU properties and logical disk capacity. It formats the result for console inspection.”

**Key commands:** `Get-CimInstance Win32_OperatingSystem`, `Win32_ComputerSystem`, `Win32_Processor`, `Win32_LogicalDisk`.

**Scope:** Local Windows server information; no verified remote fleet scan.

### 13. Explain disk-monitoring.ps1 from CloudOps Automation Toolkit
[Related repository script](https://github.com/SanguTarun/Cloudops-automation-toolkit/blob/feature/disk-monitoring/disk-monitoring.ps1)

**Answer:** “The script queries fixed logical disks, calculates total/free GB and free space percentage, then prints the output. A useful next enhancement is threshold-based alerting and scheduled reporting.”

**Scope:** The inspected script calculates metrics; it does **not** itself create Azure Monitor alerts or send notifications.

### 14. How would you extend an inventory script to Azure?
**Answer:** “After authenticating to an approved subscription, I would collect VM metadata, OS, size, resource group, location and power state using supported Az commands, handle paging/subscriptions and errors, then export a structured report. I would validate least privilege and test on a small scope first.”

This is an **implementation plan**, not a claim that the simulated inventory script already performs it.

## C. Git and GitHub

### 15. Save versus stage versus commit versus push?
**Answer:** Save updates the working file. Stage selects content for a commit. Commit records a local snapshot. Push sends local commits to the remote.

### 16. Git versus GitHub / Azure Repos?
**Answer:** Git is the version-control system. GitHub and Azure Repos host Git repositories and provide collaboration, PRs, policies and integrations.

### 17. Fetch versus pull?
**Answer:** Fetch updates remote-tracking information without integrating it into the current branch. Pull fetches and then integrates, by merge or rebase depending on configuration.

### 18. Merge versus rebase?
**Answer:** Merge combines histories, commonly with a merge commit. Rebase replays commits onto a new base, rewriting the replayed commit IDs. Avoid casually rebasing shared published branches.

### 19. Reset versus revert versus restore?
**Answer:** Reset moves a reference and optionally changes index/working files; revert creates a new commit that reverses a prior change; restore updates working and/or staged file content. Revert is usually preferred for shared published history.

### 20. What does reflog recover?
**Answer:** Local reference movement history can reveal previously referenced commit IDs after reset, amend, branch deletion or detached HEAD work. It does not reliably recover uncommitted edits.

### 21. Force push versus force-with-lease?
**Answer:** Force push overrides fast-forward history protection. Force-with-lease requires a matching expected remote ref, protecting against unexpected remote changes; it remains risky and cannot bypass server policies.

### 22. What is cherry-pick?
**Answer:** It applies changes introduced by selected commits onto the current branch, creating new commits when appropriate. Useful for selected hotfixes, with conflict review.

### 23. Why use a pull request?
**Answer:** To review intent, diffs, testing, security and approvals before integrating changes under branch policies.

## D. Git recovery quick reference

```bash
git status
git log --all --graph --oneline --decorate
git diff
git restore --source=HEAD -- path/to/file
git commit --amend
git reflog
git branch recovery/lost-work <commit-sha>
git push --force-with-lease origin feature/my-branch
```

**Caution:** `git commit --amend`, reset and force push can rewrite history. Check branch and working-tree state before using them; never force-push shared branches casually.

## E. Repository evidence

Advanced Git practice is organized in [azure-repos-gap-closure-lab](https://github.com/SanguTarun/azure-repos-gap-closure-lab), which uses VM configuration history to teach HEAD, restore, amend, reset, reflog and branching. The Git repository is not an Azure deployment.

**Interview summary:** “I use VS Code to edit/test, GitHub Desktop to review/commit/push, and Git Bash for precise recovery and history operations. I know when to use a corrective commit instead of rewriting shared history.”
