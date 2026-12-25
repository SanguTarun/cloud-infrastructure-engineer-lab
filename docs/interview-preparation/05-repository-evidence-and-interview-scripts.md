# 05 — Portfolio Evidence, Self-Introduction and Interview Practice

The objective is to connect **what the code actually shows** to credible, concise interview answers.

## A. Evidence table — reviewed repository files

| Repository / source | Observed evidence | Credible explanation | Don't claim |
| --- | --- | --- | --- |
| [Cloud Infrastructure Engineer Lab — simulated inventory](../../04-powershell/fundamentals/simulated-vm-inventory.ps1) | PowerShell builds 1,000 sample VM records and exports CSV | Structured PowerShell reporting with PSCustomObject, loops and Export-Csv | Queried 1,000 real Azure VMs or generated a native .xlsx workbook |
| [Cloud Infrastructure Engineer Lab — server information](../../04-powershell/windows/server-information.ps1) | CIM queries for OS, CPU, memory, local disks | Windows server inventory concepts and guest health checks | Executed remote collection across an enterprise fleet |
| [Cloud Infrastructure Engineer Lab — migration notes](../migration/00-lab-environment.md) | Documented Hyper-V/Windows Server Evaluation/IIS lab, baseline checkpoint, RDP/DNS validation | Local pre-migration workload preparation and troubleshooting | Completed Azure Migrate or ASR failover |
| [CloudOps Automation Toolkit](https://github.com/SanguTarun/Cloudops-automation-toolkit) | `disk-monitoring.ps1` retrieves fixed disk information and free space percentage | Local disk monitoring and calculation | Integrated alert emails, scheduler, or Azure Monitor |
| [Azure Repos Gap Closure Lab](https://github.com/SanguTarun/azure-repos-gap-closure-lab) | VM configuration practice; recovery/feature branch history | Git investigation, recovery, amendment, reset and branch management | Azure VM actually built by the tfvars |
| [Devops-Workspace](https://github.com/SanguTarun/Devops-Workspace) | Earlier workspace with lab files | Version-control practice workspace | Separate production deployment |
| [DevOps Cloud Interview Guide](https://github.com/SanguTarun/devops-cloud-interview-guide) | Broad Git, Linux, networking, CI/CD, Docker, Kubernetes and Terraform reference docs | Supplemental study material | Personal hands-on mastery of every referenced technology |

Other accessible repositories may be forks, references, or unrelated exercises. Do not automatically represent their contents as personally implemented work.

## B. 45-second professional introduction — customize before speaking

> “My core focus is Azure infrastructure operations and Windows Server administration, including VM lifecycle, connectivity, patching, backup and troubleshooting. I approach incidents by isolating platform, network and guest OS causes and validating the application after remediation. I am also strengthening PowerShell, Git and infrastructure automation through structured labs. My recent practice includes server information reporting, simulated VM inventory, a Hyper-V source environment for migration preparation and Git recovery workflows. I am looking for an infrastructure role where I can contribute operational knowledge while continuing to deepen Terraform and CI/CD skills.”

Do not add employment durations, project names, certification claims or quantified achievements unless they match your current CV and records.

## C. When asked about a project

Use **S-T-A-R-E**:
- **Situation:** What operational problem or learning objective?
- **Task:** What did you need to deliver?
- **Action:** Which exact steps/tools were used?
- **Result:** What was verified? Do not invent quantitative improvements.
- **Extension:** What would production hardening require?

### Project answer 1 — VM inventory

**Situation:** Needed a consistent inventory-reporting practice scenario.

**Task:** Produce structured VM records suitable for analysis.

**Action:** Used PowerShell loops, PSCustomObject and Export-Csv to create 1,000 **simulated** entries with OS, region, size and state.

**Result:** The tracked script contains the logic to generate a CSV report; actual execution evidence should be supplied separately if requested.

**Extension:** Add authenticated Az collection, error handling, subscription scoping, scheduling and permissions.

### Project answer 2 — Local migration preparation

**Situation:** Needed to understand what must be checked before a Windows workload is moved.

**Task:** Prepare and baseline a sample source server.

**Action:** Documented Hyper-V guest installation, IIS website, RDP/DNS tests, checkpoint and corrections to host/guest command context.

**Result:** The repository's LAB-00 notes record local environment preparation; final validation and Azure cutover remain pending.

**Extension:** Add dependency discovery, Azure Migrate assessment, replicated test, recovery plan and application acceptance tests.

### Project answer 3 — Git recovery

**Situation:** Commit history can be rewritten accidentally during infrastructure configuration work.

**Task:** Understand how to protect and recover branch history.

**Action:** Practised isolated branches, reset/reflog, amend, restore and recovery concepts in a dedicated Git lab.

**Result:** Feature/recovery branches show exercise artifacts. These are Git exercises, not production Azure changes.

**Extension:** Add PR review, protected branches, CI checks and team-safe force-with-lease procedures.

## D. Handling a question you cannot answer

> “I haven't implemented that particular configuration end to end yet. My current understanding is [definition]. I would verify [prerequisites], implement it in a test environment, inspect [logs/metrics], and validate [acceptance test].”

This is stronger than guessing or pretending to have production exposure.

## E. Practice questions by likely interview emphasis

**Azure administration**
1. Explain VM provisioning and component dependencies.
2. VM is running but RDP fails — troubleshoot.
3. NSG versus firewall versus RBAC.
4. Private endpoint and private DNS troubleshooting.
5. Windows patching and rollback process.
6. High CPU, high disk latency and memory pressure.

**Migration and resiliency**
7. Azure Migrate versus ASR.
8. RPO/RTO and backup policy choices.
9. Planning a test migration and application validation.
10. Recovery strategy if source and target fail health checks.

**Automation / DevOps**
11. Explain your PowerShell inventory script.
12. Why use PSCustomObject and CSV?
13. Git restore versus revert versus reset.
14. Difference between fetch/pull/push and PR.
15. Terraform plan and state.
16. CI/CD stages for infrastructure changes.

## F. Three-tier answer confidence

- **Tier 1 — Personally verified:** You executed and documented the activity. Lead with this.
- **Tier 2 — Repository shows code/notes:** Explain the code and qualify execution status.
- **Tier 3 — Theory / planned lab:** Explain the concept and the validation plan; do not claim deployment.

## G. Minimal interview-day checklist

- [ ] Pick the role's top three required skills.
- [ ] Revise 5 VM/network/Windows questions.
- [ ] Practise 2 incidents aloud.
- [ ] Practise 1 honest project walkthrough.
- [ ] Review 1 skill gap without trying to learn everything overnight.

**Rule:** Interview preparation is not a failed lab day. Different days can have different priorities.
