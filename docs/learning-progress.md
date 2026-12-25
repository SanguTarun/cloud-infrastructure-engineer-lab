# Learning and Library Status Tracker

[Main README](../README.MD) · [Topic Navigator](knowledge-library-index.md) · [Official Docs](official-documentation-index.md)

**Last repository inspection:** 25 December 2026.

### Status vocabulary

| Status | Meaning |
| --- | --- |
| **Documented** | An original study guide exists. Does not imply you have read it or passed an assessment. |
| **Artifact present** | Scripts or lab notes exist in repository. Execution/result needs separate verification unless specifically recorded. |
| **Local lab documented** | Local environment steps/results are described in the lab note; may still have pending checks. |
| **Scaffold** | Folder or placeholder only; no substantive project implementation verified. |
| **Planned** | Future topic in roadmap; no topic guide claimed. |
| **Interview-ready (user-confirmed)** | Only after you demonstrate understanding in a mock and approve the status. |

## Current source-based snapshot

| Phase | Topic | Documentation | Practical evidence / next validation |
| --- | --- | --- | --- |
| 1 — Infrastructure | Azure VM and Windows | [01](interview-preparation/01-azure-iaas-windows.md), [06](interview-preparation/06-advanced-azure-interviews.md) — Documented | [Windows server information script](../04-powershell/windows/server-information.ps1) present; cloud IaaS folder scaffold |
| 1 — Infrastructure | Networking and private endpoints | [07](interview-preparation/07-networking-master-guide.md) — Documented | Dedicated network lab not yet verified |
| 1 — Infrastructure | Backup and DR | [02](interview-preparation/02-scenarios-migration-dr.md) — Documented | Backup/DR folders scaffold |
| 1 — Infrastructure | Migration | [Local LAB-00](migration/00-lab-environment.md) — Local lab documented | Hyper-V/Windows Server/IIS/RDP/DNS; pending Azure validation documented in lab |
| 2 — Automation | PowerShell | [03](interview-preparation/03-powershell-git.md) — Documented | Fundamentals, simulated inventory and Windows scripts present; code execution not reverified here |
| 2 — Automation | Git and GitHub | [03](interview-preparation/03-powershell-git.md) — Documented | [Separate Git recovery repo](https://github.com/SanguTarun/azure-repos-gap-closure-lab) with exercise history |
| 2 — Automation | Terraform | [04](interview-preparation/04-devops-terraform-cicd.md) — Documented fundamentals | Terraform folder scaffold |
| 2 — Automation | GitHub Actions / Azure DevOps / CI/CD | [04](interview-preparation/04-devops-terraform-cicd.md) — Documented fundamentals | Workflow folder only placeholder |
| 2 — Automation | Docker, Kubernetes, Linux | [Official index](official-documentation-index.md#automation-iac-cicd-linux-containers) | Deep personal guides planned |
| 3 — Cloud architect | Azure/AWS architecture, security, governance, reliability, cost | [06](interview-preparation/06-advanced-azure-interviews.md), [08](interview-preparation/08-aws-complete-guide-for-azure-engineers.md) — Documented | Design review and architecture portfolio planned |
| 3 — Cross-cloud | Complete AWS | [08](interview-preparation/08-aws-complete-guide-for-azure-engineers.md) — Documented | No AWS practical deployment verified |
| 3 — Data | Azure Databricks | [09](interview-preparation/09-databricks-platform-and-operations.md) — Documented | No Databricks deployment verified |
| 4 — Data/AI | Python, SQL, statistics, data engineering, ML | [Official index](official-documentation-index.md#data-engineering-and-databases) | Personal deep guides planned |
| 5 — AI architect | Deep learning, LLM, embeddings, vector DB, RAG, agents/MCP, security, MLOps/LLMOps | [Official index](official-documentation-index.md#ai-ml-llms-rag-agents-and-evaluation) | Personal deep guides and architecture labs planned |
| All phases | Interview practice | [10 Pressure](interview-preparation/10-pressure-interview-scenarios.md), [11 Mock](interview-preparation/11-mock-interview-assessment.md) — Documented | Assessment score to be recorded by user after interview |

## Priority — **not** a simultaneous learning schedule

1. **Now:** Secure Azure infrastructure role, internal technical interviews, networking, Windows, VM troubleshooting, migration/DR fundamentals.
2. **Next:** PowerShell automation + Git hygiene, Terraform and CI/CD, one reproducible portfolio lab.
3. **Then:** Linux, containers, Kubernetes, enterprise cloud solution design.
4. **Later:** Python/data/ML → LLMs/RAG/agents → secure, evaluated and observable cloud AI architectures.

**Review rule:** Update this status from actual user-confirmed evidence, not because new pages were created. Specific dates and priorities can change as the market or role changes.

## Template for a future status update

\`\`\`text
Topic:
Guide:
Status (Documented / Practised / Interview-ready):
My proof: [commit, test output, lab note, mock score]
Remaining blocker:
One next step:
Last verified date:
\`\`\`
