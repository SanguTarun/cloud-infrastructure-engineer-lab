# Cloud Infrastructure Engineer Lab

Hands-on learning and portfolio repository for **Azure infrastructure administration, Windows Server, PowerShell automation, infrastructure as code, and DevOps workflows**.

> **Status:** Active learning project. Some directories are scaffolds for planned labs; their presence does not mean the corresponding exercise is implemented or deployed.

## Goals

- Strengthen day-to-day Azure IaaS administration, troubleshooting, backup, migration, and disaster recovery skills.
- Build reusable PowerShell scripts for Windows and cloud infrastructure operations.
- Progress from manual administration to Terraform, GitHub Actions, and automated validation.
- Maintain practical notes, change records, troubleshooting steps, and interview-ready explanations.
- Practise locally when an Azure subscription is unavailable.

## Repository map

| Path | Purpose | Current state |
| --- | --- | --- |
| `01-azure-iaas/` | Azure VM administration and troubleshooting labs | Scaffold |
| `02-azure-backup/` | Backup, restore, and recovery exercises | Scaffold |
| `03-disaster-recovery/` | Migration and disaster recovery scenarios | Scaffold |
| `04-powershell/fundamentals/` | PowerShell language exercises and simulated inventory | Scripts present |
| `04-powershell/windows/` | Windows Server administration scripts | Script present |
| `04-powershell/azure/` | Azure PowerShell automation | Scaffold |
| `04-powershell/advanced/` | Advanced scripting | Scaffold / work in progress |
| `05-terraform/` | Infrastructure as Code | Scaffold |
| `06-github-actions/` | CI/CD workflow exercises | Scaffold |
| `07-windows-server/` | Windows Server practical labs | Scaffold |
| `08-enterprise-operations/` | Operational scenarios, monitoring, and incident response | Scaffold |
| `09-integrated-project/` | End-to-end infrastructure automation project | Scaffold |
| `docs/` | Architecture, learning notes, and migration lab documentation | Notes present |
| `.github/workflows/` | Future automated checks and pipelines | Placeholder |

*“Scaffold” means a folder or placeholder exists; it is not a claim that a working solution has been completed.*

## PowerShell practice

The following files are currently tracked under `04-powershell/`:

**Fundamentals**
- `fundamentals/01-variables.ps1`
- `fundamentals/02-data-types.ps1`
- `fundamentals/03-strings.ps1`
- `fundamentals/04-arrays.ps1`
- `fundamentals/05-hashtables.ps1`
- `fundamentals/06-operators.ps1`
- `fundamentals/07-logical-operators.ps1`
- `fundamentals/08-conditional-statements.ps1`
- `fundamentals/09-loops.ps1`
- `fundamentals/simulated-vm-inventory.ps1`

**Windows**
- `windows/server-information.ps1`

These are practice scripts; verify their behavior in your environment rather than assuming they are production-ready.

### Getting started locally

1. Clone the repository and open the folder in **VS Code**.
2. Open a **PowerShell** terminal (Windows PowerShell or PowerShell 7, as compatible with the script).
3. Inspect a script before running it. For example:

```powershell
Get-Content .\04-powershell\fundamentals\01-variables.ps1
.\04-powershell\fundamentals\01-variables.ps1
```

4. Review the output, note any errors, and document fixes in `docs/learning-notes.md`.
5. Use **GitHub Desktop** to inspect changes, commit related work, and push a feature branch.

Run administrative scripts only in a lab or an approved environment. PowerShell modules, permissions, and Azure authentication requirements vary by exercise.

## Interview preparation — central notes

For quick revision before Azure infrastructure and DevOps interviews, start with the **[interview preparation hub](docs/interview-preparation/README.md)**. It links to concise questions, troubleshooting scenarios, scripting/Git explanations, CI/CD/Terraform fundamentals, and project answers grounded in the actual repository files.

- [Azure VMs and Windows Server](docs/interview-preparation/01-azure-iaas-windows.md)
- [Troubleshooting, migration, backup and DR](docs/interview-preparation/02-scenarios-migration-dr.md)
- [PowerShell scripts and Git](docs/interview-preparation/03-powershell-git.md)
- [DevOps, Terraform and CI/CD](docs/interview-preparation/04-devops-terraform-cicd.md)
- [Repository evidence and interview answers](docs/interview-preparation/05-repository-evidence-and-interview-scripts.md)

**Low-pressure revision:** On busy days, answer three questions aloud; no new lab or commit is required. These are learning notes, not evidence of production deployments.

### Advanced interview guides (06–11)

- [Advanced Azure infrastructure interviews](docs/interview-preparation/06-advanced-azure-interviews.md)
- [Networking Master Guide — includes private endpoints](docs/interview-preparation/07-networking-master-guide.md)
- [Complete AWS Guide for Azure Engineers](docs/interview-preparation/08-aws-complete-guide-for-azure-engineers.md)
- [Azure Databricks platform and operations](docs/interview-preparation/09-databricks-platform-and-operations.md)
- [High-pressure interview scenarios](docs/interview-preparation/10-pressure-interview-scenarios.md)
- [Mock interview assessment](docs/interview-preparation/11-mock-interview-assessment.md)

## Documentation and learning evidence

- [Architecture notes](docs/architecture.md)
- [Learning notes](docs/learning-notes.md)
- [Migration lab environment](docs/migration/00-lab-environment.md)

For each substantial lab, record its **objective, prerequisites, commands or GUI steps, expected results, actual results, troubleshooting, and interview takeaways**. Do not publish secrets, tenant details, IP addresses that expose private systems, or internal company information.

## Practical workflow

```text
Choose lab / issue
      ↓
Create a feature branch (GitHub Desktop)
      ↓
Edit and test (VS Code + PowerShell)
      ↓
Review changes and commit
      ↓
Push branch → Pull request → Review
      ↓
Merge approved changes to main
      ↓
Document lessons learned
```

**Save ≠ Stage ≠ Commit ≠ Push.** Save files as often as needed before making a meaningful commit. Use Git Bash or the terminal for precise troubleshooting and recovery commands when the graphical tools are insufficient.

## Roadmap

| Stage | Focus | Evidence to build |
| --- | --- | --- |
| 1 — Foundations | PowerShell, Windows Server, Azure IaaS concepts | Tested scripts and troubleshooting notes |
| 2 — Operations | VM inventory, patching, backup, migration, monitoring | Repeatable operational runbooks |
| 3 — Infrastructure as Code | Terraform fundamentals, plans, variables, state | Reviewed sample configurations and lab results |
| 4 — DevOps | GitHub Actions, validation, CI/CD, secure workflows | Automated checks and pipeline history |
| 5 — Integration | Azure infrastructure + automation + governance | Documented end-to-end portfolio project |

Progress is **evidence-based**: the existence of a folder alone does not mark a stage complete.

## Related Git training repository

Advanced Git recovery, reset, reflog, force-push, and branch administration exercises are maintained separately in [azure-repos-gap-closure-lab](https://github.com/SanguTarun/azure-repos-gap-closure-lab). This repository is for **infrastructure and automation portfolio work**, not disposable Git history-rewriting experiments.

## Security and limitations

- Use sample or simulated values where possible.
- Never commit passwords, tokens, SSH private keys, Azure credentials, or real customer data.
- Review resource costs and permissions before running any Azure deployment.
- A PowerShell script, Terraform variable file, or workflow definition is **not** proof that infrastructure was deployed successfully.
- Examples are intended for learning and require validation, approvals, and hardening before enterprise use.

## Maintainer

Tarun Kumar Sangu  
Azure Infrastructure Engineer | Cloud Automation & DevOps Learning Journey
