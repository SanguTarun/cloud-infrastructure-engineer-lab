# 11 — Mock Interview: Azure Infrastructure → Automation → DevOps

**Format:** Interviewer-led mock, **questions first** so you can practise without seeing answers. Use [10 Pressure Interview Scenarios](10-pressure-interview-scenarios.md) and guides 01–09 for feedback afterwards.

## Setup

- 30–45 minutes if uninterrupted; or three 10-minute mini-rounds.
- Answer orally. Explain one real production example **only if actually performed**; otherwise state it is a lab or conceptual solution.
- Don't read model answers while speaking.
- Choose the role track: **Azure IaaS / Windows**, **Migration / Backup / DR**, or **Azure Infrastructure + DevOps**.

## Round A — Self introduction (5 minutes)

1. Introduce yourself with your main infrastructure strengths and current skill expansion.
2. Explain one VM troubleshooting situation using impact, evidence, mitigation and result.
3. Walk through your most credible documented GitHub lab and your personal contribution.

## Round B — Azure / Windows essentials (10 minutes)

4. A VM says Running but RDP and application endpoints fail. Walk through the layers.
5. A private endpoint exists but ADLS access fails; how do you separate DNS, network and RBAC issues?
6. Explain the difference between a disk snapshot, VM backup, ASR replication and a tested restore.
7. A VM has high disk latency while CPU looks normal. What metrics will you inspect?
8. How would you safely deploy an urgent Windows patch to servers with strict uptime requirements?

## Round C — Migration and cross-cloud (10 minutes)

9. Explain server-migration phases and which prerequisites decide migration waves.
10. You have a two-hour RTO but four-hour restore time. What do you recommend?
11. Compare Azure Migrate, Azure Site Recovery, AWS MGN and AWS DRS without claiming they're identical.
12. Map EC2, EBS, S3, IAM, CloudWatch and AWS Backup to Azure concepts. Which do not map cleanly?
13. An Azure Databricks notebook fails with 403 accessing ADLS; what should be tested before changing NSGs?

## Round D — Git, PowerShell and DevOps (10 minutes)

14. Walk through your simulated VM inventory script. Does it query live Azure?
15. Explain Git restore, reset, revert and reflog with a published-branch scenario.
16. A coworker pushes a change while you rebase your feature branch. How do you avoid losing their work?
17. Terraform plan wants to delete a production VM disk. The request was only to change tags. Your next action?
18. Describe stages of a safe infrastructure CI/CD pipeline and explain when approvals occur.

## Round E — Pressure follow-ups (5 minutes)

19. “That sounds theoretical. What exactly did **you** personally execute?”
20. “Which command or log would prove your diagnosis?”
21. “What is the blast radius if your proposed fix fails?”
22. “What would you do if you have no cloud portal access?”
23. “Which of these technologies have you not used in production?”

## Scorecard (100 points)

| Category | Weight | What strong answers show |
| --- | ---: | --- |
| Azure infrastructure and Windows | 30 | Correct architecture and troubleshooting |
| Networking and private connectivity | 20 | DNS, route, firewall, identity separated |
| Migration / Backup / DR | 15 | RTO/RPO, validation, recovery safety |
| PowerShell / Git / DevOps | 15 | Explains real files and safe workflows |
| AWS / Databricks awareness | 10 | Correct scope and differences |
| Communication and honesty | 10 | Structured, concise and evidence-based |

**Interpretation:** 85–100 strong, 70–84 promising, 55–69 significant gaps, under 55 foundations priority. This is a **study rubric**, not a hiring predictor.

## Answer-key framework

For each question rate:
1. **Definition:** Did I identify the correct service/concept?
2. **Sequence:** Did I explain what I would check first, second, third?
3. **Evidence:** Did I name a command, log, metric or validation?
4. **Safety:** Did I state change approval, security and recovery risks?
5. **Honesty:** Did I correctly distinguish my hands-on work from theory?

Example Q5 strong answer:
> “I check the exact error and compute/client location. DNS should resolve the storage hostname to the intended private address. If it doesn't, I inspect private DNS zone links and resolver path. If TCP cannot connect, I review routes and security. If the request reaches storage but returns 403, I inspect data-plane authorization, Unity Catalog or RBAC/ACLs depending on the access method. Then I validate the corrected path with a minimal test.”

Example Q14 strong answer:
> “My repository's \`simulated-vm-inventory.ps1\` generates 1,000 sample records using PSCustomObject and exports CSV. It does **not** query Azure. To make it live, I would authenticate using approved Az permissions, retrieve inventory with proper subscription scoping, handle failures and test.”

## Personal revision log template

| Date | Role | Question | Score /10 | Main gap | Next revision |
| --- | --- | --- | --- | --- | --- |
| YYYY-MM-DD | Azure IaaS | Q5 Private Endpoint | — | — | — |

## When to start a conversational mock interview

Start with: **“Conduct a 30-minute Azure Infrastructure internal interview. Ask me one question at a time, challenge weak answers and grade me against the scorecard in my GitHub guide. Do not give model answers until I respond.”**

The interviewer can then move to AWS/Databricks follow-ups after you complete Azure fundamentals.
