# Cloud Infrastructure → DevOps → Cloud & AI Architecture — Knowledge Library

**One central, searchable reference and practical portfolio.** This repository brings together Azure infrastructure, automation, cloud architecture, data engineering and future AI architecture study. **The library is broader than today's learning priorities:** not every listed technology has been practised.

> **Start here:** Bookmark this README. Use the shortcuts below to navigate directly to fundamentals, interview questions, scenarios, source documents and evidence. A written guide does **not** imply practical or production experience.

## ⚡ Quick navigation — what do you need?

| I need to... | Open this |
| --- | --- |
| **Find any topic quickly** | **[Knowledge Library: Topic & Use-Case Navigator](docs/knowledge-library-index.md)** |
| **Review all official vendor references** | **[Official Documentation Index](docs/official-documentation-index.md)** |
| **Check started / documented / planned / lab evidence** | **[Learning Progress Tracker](docs/learning-progress.md)** |
| **Prepare for an internal technical interview** | **[Interview Preparation Hub](docs/interview-preparation/README.md)** |
| **Review real-world troubleshooting** | [Migration, backup, DR and incidents](docs/interview-preparation/02-scenarios-migration-dr.md) · [Pressure scenarios](docs/interview-preparation/10-pressure-interview-scenarios.md) |
| **Practise a mock interview** | [Mock assessment and scorecard](docs/interview-preparation/11-mock-interview-assessment.md) |
| **Review hands-on work** | [PowerShell labs](04-powershell/fundamentals/) · [Windows reporting script](04-powershell/windows/server-information.ps1) · [Local migration lab](docs/migration/00-lab-environment.md) |

## 🧭 Topics — direct links, no searching through folders

### Phase 1 — Azure infrastructure, Windows, networking and resiliency

| Topic | Study / interview guide | Artifact / status |
| --- | --- | --- |
| Azure IaaS and VMs | [01 Azure IaaS & Windows](docs/interview-preparation/01-azure-iaas-windows.md) · [06 Advanced Azure](docs/interview-preparation/06-advanced-azure-interviews.md) | **Documented**; Azure IaaS practical folder is a scaffold |
| Networking: OSI, DNS, routing, CIDR, NSG, VPN, Private Endpoint | [07 Networking Master Guide](docs/interview-preparation/07-networking-master-guide.md) | **Documented**; dedicated network lab not verified |
| Windows Server operations | [01 Windows interview guide](docs/interview-preparation/01-azure-iaas-windows.md) | [Local Windows script](04-powershell/windows/server-information.ps1) **artifact present** |
| Migration, backup and disaster recovery | [02 Incident & Migration Guide](docs/interview-preparation/02-scenarios-migration-dr.md) | [LAB-00 Hyper-V source environment](docs/migration/00-lab-environment.md) **locally documented**; cloud migration pending |
| Advanced infrastructure interviews | [06 Difficult Azure questions](docs/interview-preparation/06-advanced-azure-interviews.md) | **Documented** |

### Phase 2 — Automation, IaC, Git, CI/CD and cloud-native

| Topic | Start here | Practical status |
| --- | --- | --- |
| PowerShell, reporting and automation | [03 PowerShell & Git explanations](docs/interview-preparation/03-powershell-git.md) | [Fundamentals](04-powershell/fundamentals/) and [server information](04-powershell/windows/server-information.ps1) **scripts present** |
| Git, GitHub and history recovery | [03 Git questions](docs/interview-preparation/03-powershell-git.md) | [Git Gap Closure training repo](https://github.com/SanguTarun/azure-repos-gap-closure-lab) |
| Terraform / Infrastructure as Code | [04 DevOps and Terraform](docs/interview-preparation/04-devops-terraform-cicd.md) · [Official Terraform docs](https://developer.hashicorp.com/terraform/docs) | **Fundamentals documented; Terraform practical folder scaffold** |
| Azure DevOps, GitHub Actions, CI/CD | [04 CI/CD guide](docs/interview-preparation/04-devops-terraform-cicd.md) · [Azure DevOps docs](https://learn.microsoft.com/en-us/azure/devops/) | **Fundamentals documented; workflows placeholder** |
| Linux administration | [Official Linux docs](docs/official-documentation-index.md#automation-iac-cicd-linux-containers) | **Deep topic guide planned** |
| Docker and containers | [Official Docker docs](https://docs.docker.com/) · [Official index](docs/official-documentation-index.md#automation-iac-cicd-linux-containers) | **Deep topic guide planned** |
| Kubernetes / Helm | [Official Kubernetes concepts](https://kubernetes.io/docs/concepts/) · [Official index](docs/official-documentation-index.md#automation-iac-cicd-linux-containers) | **Deep topic guide planned** |
| Observability and security | [Official sources](docs/official-documentation-index.md#automation-iac-cicd-linux-containers) | **Deep topic guide planned** |

### Phase 3 — Multi-cloud and cloud solution architecture

| Topic | Study guide / sources | Status |
| --- | --- | --- |
| **Complete AWS for Azure engineers** | [08 AWS Complete Guide](docs/interview-preparation/08-aws-complete-guide-for-azure-engineers.md) | **Documented**: whole AWS platform, not merely networking |
| Azure/AWS/GCP architecture | [Architecture source collection](docs/official-documentation-index.md#cloud-architecture-governance-and-reliability) | **References available; deep guide planned** |
| Reliability, IAM, governance, cost and security architecture | [Azure / AWS Well-Architected references](docs/official-documentation-index.md#cloud-architecture-governance-and-reliability) | **References available; architecture lab planned** |

### Phase 4 — Data engineering, programming and ML foundations

| Topic | Guide / sources | Status |
| --- | --- | --- |
| Azure Databricks | [09 Databricks Platform & Operations](docs/interview-preparation/09-databricks-platform-and-operations.md) | **Documented; implementation not verified** |
| Data engineering / SQL / Spark / Delta Lake / Fabric | [Official data documentation](docs/official-documentation-index.md#data-engineering-and-databases) | **References available; deep guides planned** |
| Python, statistics and ML | [Python and ML primary sources](docs/official-documentation-index.md#ai-ml-llms-rag-agents-and-evaluation) | **References available; deep guides planned** |

### Phase 5 — Cloud AI architecture and AI engineering

| Topic | Official reference hub | Status |
| --- | --- | --- |
| Deep learning / PyTorch / TensorFlow / transformers | [AI sources](docs/official-documentation-index.md#ai-ml-llms-rag-agents-and-evaluation) | **Deep guides planned** |
| LLMs, embeddings, vector databases, RAG | [AI/RAG and retrieval documentation](docs/official-documentation-index.md#ai-ml-llms-rag-agents-and-evaluation) | **Deep guides planned** |
| AI agents, MCP, LangGraph and orchestration | [Agent and MCP documentation](docs/official-documentation-index.md#ai-ml-llms-rag-agents-and-evaluation) | **Deep guides planned** |
| MLOps / LLMOps, evaluation, monitoring, safety and governance | [MLflow, NIST and OWASP primary sources](docs/official-documentation-index.md#ai-ml-llms-rag-agents-and-evaluation) | **Deep guides planned** |
| End-to-end cloud AI solution architecture | [Architecture and AI official sources](docs/official-documentation-index.md) | **Integrated architecture project planned** |

**Note:** “Planned” is intentional. We will add substantial authored guides when they become a learning or interview priority, not create hundreds of empty placeholders.

## 🎤 Interview questions, scenarios and assessments

All eleven current guides stay in **[docs/interview-preparation](docs/interview-preparation/README.md)**, with an index linking to their specific subjects.

| Need | Direct reference |
| --- | --- |
| Fundamental Azure, Windows, VM concepts | [01](docs/interview-preparation/01-azure-iaas-windows.md) |
| Backup, migration, DR and troubleshooting | [02](docs/interview-preparation/02-scenarios-migration-dr.md) |
| PowerShell and Git | [03](docs/interview-preparation/03-powershell-git.md) |
| DevOps, Terraform and CI/CD | [04](docs/interview-preparation/04-devops-terraform-cicd.md) |
| Explain actual repository work in interviews | [05](docs/interview-preparation/05-repository-evidence-and-interview-scripts.md) |
| Challenging Azure questions | [06](docs/interview-preparation/06-advanced-azure-interviews.md) |
| Deep networking, including private endpoints | [07](docs/interview-preparation/07-networking-master-guide.md) |
| Full AWS comparison and AWS-specific knowledge | [08](docs/interview-preparation/08-aws-complete-guide-for-azure-engineers.md) |
| Databricks and ADLS access | [09](docs/interview-preparation/09-databricks-platform-and-operations.md) |
| Stress-test incident reasoning | [10](docs/interview-preparation/10-pressure-interview-scenarios.md) |
| Self-graded mock interview | [11](docs/interview-preparation/11-mock-interview-assessment.md) |

**How future guides are written:** Fundamentals → architecture → practical example → diagnostics → interview questions (basic / advanced / pressure) → labs → verified evidence → official sources. Details and rules are in the [Navigator](docs/knowledge-library-index.md).

## 🧪 Repository practical artifacts — different from reference documents

\`\`\`text
cloud-infrastructure-engineer-lab/
├── README.MD                     ← THIS master navigation page
├── docs/
│   ├── knowledge-library-index.md
│   ├── official-documentation-index.md
│   ├── learning-progress.md
│   ├── interview-preparation/     ← Current 01–11 detailed study guides
│   ├── migration/                 ← Local lab notes
│   └── architecture.md
├── 01-azure-iaas/                 ← Scaffold
├── 02-azure-backup/               ← Scaffold
├── 03-disaster-recovery/          ← Scaffold
├── 04-powershell/                 ← Actual scripts + placeholders
├── 05-terraform/                  ← Scaffold
├── 06-github-actions/             ← Scaffold
├── 07-windows-server/             ← Scaffold
├── 08-enterprise-operations/      ← Scaffold
└── 09-integrated-project/         ← Scaffold
\`\`\`

**Existing work:** PowerShell scripts for variables, types, strings, arrays, hashtables, operators, conditionals, loops, simulated 1,000-record VM inventory (CSV) and Windows system information. [LAB-00](docs/migration/00-lab-environment.md) documents a local Hyper-V/Windows Server/IIS source environment with pending validations.

**Not claimed:** AWS production migration, real Azure 1,000-VM inventory, completed Terraform infrastructure, running GitHub Actions deployment, or deployed AI/RAG application.

## 📍 Phased learning (not simultaneous homework)

1. **Now — Job readiness:** Azure IaaS, Windows, networking, backup/DR, migration, internal interviews.
2. **Next — Automation and DevOps:** PowerShell, Terraform, Git, CI/CD, Linux, Docker, Kubernetes.
3. **Then — Cloud architecture:** Design reviews, reliability, cross-cloud service choices, governance and security.
4. **Then — Data/ML:** Python, data engineering, Databricks, SQL, ML fundamentals.
5. **Long-term — Cloud AI architecture:** RAG, LLMs, embeddings, agents, MCP, evaluation, deployment, security and cost.

Use the [status tracker](docs/learning-progress.md) for evidence-based started/not-started status. If you miss a learning day, continue the next useful topic; do not treat the reference-library backlog as a daily target.

## 🔎 Official sources and validation policy

Start at [**Official Documentation Index**](docs/official-documentation-index.md): Azure, AWS, GCP, Git, Terraform, Docker, Kubernetes, Linux, Python, Databricks, Spark, Foundry, Azure AI Search, OpenAI, Bedrock, PyTorch, Hugging Face, LangGraph, MCP, MLflow, OWASP and NIST.

- Prefer **original vendor and maintained open-source project docs**; retain the official link rather than mirroring large manuals.
- Review version-sensitive details, availability, prices, commands and API behavior when studying or deploying.
- Topic pages use original explanations and independently testable examples; verify important claims yourself.
- “Documented” does not mean “understood,” and “script exists” does not mean “executed in production.”
- Keep source references, evidence, mock-assessment scores and next actions traceable.

## 📁 Related training repositories

- [azure-repos-gap-closure-lab](https://github.com/SanguTarun/azure-repos-gap-closure-lab) — controlled Git recovery/reset/reflog/branch practice, separate from portfolio.
- [Cloudops-automation-toolkit](https://github.com/SanguTarun/Cloudops-automation-toolkit) — PowerShell disk monitoring exercise.
- [devops-cloud-interview-guide](https://github.com/SanguTarun/devops-cloud-interview-guide) — supplemental interview reference collection; not proof of personal implementation of every topic.

## Working and security rules

Use VS Code for editing/testing; GitHub Desktop for reviewing, commits and feature branches; Git Bash for detailed Git troubleshooting. Make normal reviewed changes and PRs; avoid destructive history rewrites in this repository. Never commit secrets, sensitive project/client data, internal incident details, or personal credentials. Test deployments in approved environments, watch cloud costs, and document outcomes.

## Maintainer

Tarun Kumar Sangu  
Azure Infrastructure Engineer · Cloud Automation → DevOps → Cloud & AI Architecture

*This README is the master navigation hub. Keep topic depth in linked documents, not duplicated here.*
