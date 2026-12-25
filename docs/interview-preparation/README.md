# Interview Preparation — Azure Infrastructure to DevOps

**Purpose:** One central, low-pressure revision library for Azure IaaS, Windows Server, migration, DR, PowerShell, Git, and DevOps internal interviews. These notes intentionally distinguish **verified repository artifacts**, **local lab work documented in this repository**, and **concepts still being learned**.

## Start here

| Time available | What to do |
| --- | --- |
| 5 minutes | Read five questions from [Azure VM and operations](01-azure-iaas-windows.md) |
| 10 minutes | Answer one scenario using the [troubleshooting playbook](02-scenarios-migration-dr.md) |
| 15 minutes | Revise [PowerShell and Git](03-powershell-git.md), including one practical command |
| 20 minutes | Read [Terraform, CI/CD and DevOps](04-devops-terraform-cicd.md) |
| Before an interview | Read [repository evidence and honest interview framing](05-repository-evidence-and-interview-scripts.md) |

**Daily minimum:** Three questions aloud. No requirement to create a commit or complete a lab every day. On busy allocation/interview days, prioritise the role's JD first.

## How to answer technical interview questions

Use **D-A-V-T**:
1. **Define** the service/concept in one sentence.
2. **Apply** it to a common production or lab situation.
3. **Validate** using logs, health signals, commands, or portal checks.
4. **Troubleshoot** or describe a safe rollback / recovery path.

For a production incident, answer in this order: **impact → scope → recent changes → evidence → mitigation → validation → RCA / prevention**.

## Practice map

1. [Azure IaaS and Windows administration — core interview Q&A](01-azure-iaas-windows.md)
2. [Scenario playbook — connectivity, migration, backup and DR](02-scenarios-migration-dr.md)
3. [PowerShell and Git — commands, scripts and recovery](03-powershell-git.md)
4. [DevOps, Terraform and CI/CD — fundamentals and interviews](04-devops-terraform-cicd.md)
5. [Evidence-based portfolio talking points and honest interview scripts](05-repository-evidence-and-interview-scripts.md)

## Advanced guides — deeper preparation

These extend the five foundational guides; study the ones relevant to your next role rather than treating them as daily homework.

| No. | Guide | Scope |
| --- | --- | --- |
| 06 | [Advanced Azure Interviews](06-advanced-azure-interviews.md) | Azure IaaS design, production incidents, difficult follow-ups |
| 07 | [Networking Master Guide](07-networking-master-guide.md) | OSI/TCP/IP, IP and CIDR, DNS, routes, security, VPN, load balancing, private endpoints, troubleshooting across cloud platforms |
| 08 | [Complete AWS Guide for Azure Engineers](08-aws-complete-guide-for-azure-engineers.md) | **Dedicated full AWS platform guide**: accounts, EC2, S3/EBS, IAM, databases, monitoring, backup/DR, migration, serverless, IaC, security and AWS-versus-Azure differences; general networking theory remains in 07 |
| 09 | [Azure Databricks — Platform and Operations](09-databricks-platform-and-operations.md) | Workspace/compute/ADLS/Unity Catalog, connectivity dependencies, failures |
| 10 | [High-Pressure Interview Scenarios](10-pressure-interview-scenarios.md) | Challenging real-time incidents and interviewer follow-ups |
| 11 | [Mock Interview Assessment](11-mock-interview-assessment.md) | Questions-first mock, scoring and weakness tracking |

**Start with private endpoints:** [07 Networking Master Guide → Private Endpoint Deep Dive](07-networking-master-guide.md#private-endpoint-deep-dive).  
**AWS is not just networking:** [08 Complete AWS Guide](08-aws-complete-guide-for-azure-engineers.md).

## Associated repositories

| Repository | What it provides | What it does **not** establish |
| --- | --- | --- |
| [cloud-infrastructure-engineer-lab](https://github.com/SanguTarun/cloud-infrastructure-engineer-lab) | PowerShell examples; migration lab environment notes; scaffolds for Azure, Terraform, Actions | Production deployments or completed Terraform/Actions pipelines |
| [azure-repos-gap-closure-lab](https://github.com/SanguTarun/azure-repos-gap-closure-lab) | Git branch, commit recovery and infrastructure-configuration practice | Deployed Azure resources |
| [Cloudops-automation-toolkit](https://github.com/SanguTarun/Cloudops-automation-toolkit) | Disk monitoring PowerShell example | Alert integration or production monitoring deployment |
| [Devops-Workspace](https://github.com/SanguTarun/Devops-Workspace) | Earlier Git exercise workspace | Independent production cloud project |
| [devops-cloud-interview-guide](https://github.com/SanguTarun/devops-cloud-interview-guide) | Broader reference material, particularly Git, Linux, networking, CI/CD, containers and Kubernetes | Personally performed experience with every topic in that repository |

The repository links support learning context. **Do not present a reference collection or a folder name as evidence of personally completed project work.**

## Quick weekly revision

| Day | Short topic |
| --- | --- |
| Monday | VM architecture and provisioning |
| Tuesday | Networking, NSG, DNS, private endpoints |
| Wednesday | Windows Server, patching, RDP, performance |
| Thursday | Backup, Azure Migrate, Site Recovery |
| Friday | PowerShell scripts and inventory |
| Saturday | Git, Terraform, CI/CD basics |
| Sunday | Five-question self-test + revisit weak answers |

This plan is flexible; missed days are not a backlog. Continue with the next useful topic.

## Important distinctions

- A **script existing in the repository** is not proof of successful execution in an enterprise environment.
- A **Hyper-V checkpoint** is not a substitute for an independent backup.
- A **Git rollback** does not automatically roll back already-deployed infrastructure.
- A **Terraform .tfvars file** is not sufficient by itself to deploy resources.
- Interview answers should match actual hands-on experience, not merely a study guide.

_Last reviewed from GitHub repository content: December 2026._
