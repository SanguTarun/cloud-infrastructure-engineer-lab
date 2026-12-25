# Knowledge Library — Topic and Use-Case Navigator

**Home:** [Repository README](../README.MD) · [Learning status](learning-progress.md) · [Official source index](official-documentation-index.md)

This repository is **one central library**, not a requirement to study all technologies simultaneously. It separates **where to look up information** from **what to learn next**.

## I have a question — where should I go?

| Question type | Destination | What is there |
| --- | --- | --- |
| "Explain the fundamentals" | [Networking master](interview-preparation/07-networking-master-guide.md), [Azure foundations](interview-preparation/01-azure-iaas-windows.md), [AWS full guide](interview-preparation/08-aws-complete-guide-for-azure-engineers.md) | Definitions, components, principles and comparisons |
| "How does CI/CD or Terraform work?" | [DevOps/Terraform guide](interview-preparation/04-devops-terraform-cicd.md) and [official tools docs](official-documentation-index.md#automation-iac-cicd-linux-containers) | Workflows, core commands and secure process |
| "Ask me an interview question" | [Interview hub](interview-preparation/README.md), [Advanced Azure](interview-preparation/06-advanced-azure-interviews.md), [Mock interview](interview-preparation/11-mock-interview-assessment.md) | Q&A, difficult follow-ups, questions-first assessment |
| "I need a realistic incident" | [Troubleshooting/migration scenarios](interview-preparation/02-scenarios-migration-dr.md), [Pressure drills](interview-preparation/10-pressure-interview-scenarios.md) | Fault isolation, recovery and RCA |
| "I want a reproducible lab" | [PowerShell scripts](../04-powershell/), [Migration LAB-00](migration/00-lab-environment.md), [Architecture notes](architecture.md) | Existing artifacts; verify execution separately |
| "Show evidence of what I did" | [Project evidence guide](interview-preparation/05-repository-evidence-and-interview-scripts.md) | Honest project walkthroughs and evidence limits |
| "What is AWS-specific?" | [Complete AWS guide](interview-preparation/08-aws-complete-guide-for-azure-engineers.md) | Compute, storage, IAM, databases, monitoring, resilience, migration, serverless |
| "What about Databricks and data engineering?" | [Databricks](interview-preparation/09-databricks-platform-and-operations.md) + [official references](official-documentation-index.md#data-engineering-and-databases) | Workspace, compute, ADLS, security; deeper data notes planned |
| "How do I learn AI/RAG/agents?" | [Official AI sources](official-documentation-index.md#ai-ml-llms-rag-agents-and-evaluation) + [learning phases](learning-progress.md) | Authoritative entry points; topic guides still planned |

## Topic ownership — prevent duplicate documents

| Domain | Canonical topic guide | Supporting material |
| --- | --- | --- |
| Azure VM / Windows | 01 and 06 | Scenarios 02, labs |
| Networking / DNS / Private Endpoint | 07 only for cross-platform networking fundamentals | Azure/AWS/Databricks guides link to 07 |
| AWS complete platform | 08 | 07 for packet-level networking |
| Databricks | 09 | 07 for networking concepts |
| PowerShell and Git | 03 | Existing scripts and separate Git training repo |
| Terraform / CI/CD | 04 currently | Dedicated deep guides planned |
| Interview pressure/mock | 10 and 11 | Each domain guide retains its own interview questions |
| Architecture, AI/ML, RAG, agents and LLMOps | **Planned** | Official links available now |

## Document layers we will use for future topics

Each substantial subject should provide these sections, with links rather than duplicating whole explanations:

1. **Fundamentals:** Terms, prerequisites and mental models.
2. **Architecture:** Diagrams, design decisions and trade-offs.
3. **How it works:** Configurations, code and service behavior.
4. **Troubleshooting and scenarios:** Symptoms, evidence, mitigation, validation.
5. **Interview pack:** Beginner, intermediate, advanced, pressure follow-ups.
6. **Hands-on labs:** Objective, prerequisites, cost/security, exact steps, expected result.
7. **Evidence:** Actual run output, screenshots/log excerpts without sensitive data, status.
8. **Sources:** Official links, checked date, version assumptions and unresolved uncertainties.

## How to maintain this library

- **One canonical topic page**; related pages link to it instead of copying entire explanations.
- **No premature completion:** a written guide is **Documented**, not **Practised**.
- **No invented real-time experience:** simulated reports, local Hyper-V labs and production operations are labelled separately.
- **Review before trusting:** validate critical information against official sources; label version-sensitive facts.
- **Avoid copying copyrighted vendor documentation:** link to original, write your own concise notes and examples.
- **Link checking:** validate paths and vendor URLs when revising a section.
- **Keep historical labs:** avoid force-push/reset in the portfolio repository; run dangerous Git experiments in the separate gap-closure lab.
- **Future topic request:** decide its canonical home, add source links, then draft the guide and finally update the tracker/README.

## Existing practical artifacts

- [PowerShell fundamentals and simulated VM inventory](../04-powershell/fundamentals/)
- [Windows server information script](../04-powershell/windows/server-information.ps1)
- [Local Hyper-V migration LAB-00](migration/00-lab-environment.md)
- [Azure Repos Gap Closure — separate practice repository](https://github.com/SanguTarun/azure-repos-gap-closure-lab)
- [CloudOps Automation Toolkit — separate practice repository](https://github.com/SanguTarun/Cloudops-automation-toolkit)

**Note:** Files or notes present in GitHub do not, by themselves, prove that a particular script executed or a cloud deployment completed.
