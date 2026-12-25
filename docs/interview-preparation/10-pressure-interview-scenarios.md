# 10 — High-Pressure Azure Infrastructure and DevOps Interview Scenarios

**Goal:** Practise being challenged on assumptions. These questions are demanding but realistic. They test diagnosis, safe decision-making and explanation—not memorizing commands.

## Interview response pattern

**60-second sequence:** Clarify impact → state the most likely failure domains → name the evidence you would collect → propose risk-aware mitigation → explain how you prove recovery. If uncertain, say what you would test.

## Round 1 — Azure VM incident

**Interviewer:** “My VM shows Running. RDP fails. Don't tell me to restart. What next?”  
**Model response:** “I confirm whether only RDP fails or all services are down, and whether the issue affects one source or many. I check network route, NSG/effective rules, guest firewall, RDP listener/service, NLA and credentials. I use VM diagnostics and OS logs and correlate the failure with recent changes. I avoid opening public 3389 and choose an approved recovery path.”

**Follow-up:** “But NSG has Allow 3389!”  
**Answer:** “I still check priority/effective rules, source/destination, subnet/NIC, return routing, firewall/NVA, guest firewall and listener.”

**Follow-up:** “Connection timed out versus actively refused?”  
**Answer:** “Timeout suggests transport may be dropped or unreachable; refused suggests an endpoint or device actively rejected the connection.”

## Round 2 — Private endpoint pressure

**Interviewer:** “Storage account has Private Endpoint, but VM still gets public IP from DNS. Explain.”  
**Answer:** “I investigate the private DNS zone, VNet links, client resolver and hybrid DNS forwarding. I check the expected service subresource and record chain, flush cache only in controlled tests, then validate from the VM.”  
**Interviewer:** “Now it resolves to 10.5.1.4, but returns 403.”  
**Answer:** “The service may have been reached, so I shift from pure DNS toward storage data-plane permissions, SAS expiry, RBAC/ACLs and network policy. I check request logs and identity.”

## Round 3 — Production backup failure

**Interviewer:** “The backup dashboard is green. Why are you still concerned?”  
**Answer:** “A successful job doesn't prove recoverability. I need restore-point integrity, application consistency, vault/access controls, recovery scope and restore drills measured against RPO/RTO.”  
**Follow-up:** “Business wants RTO 30 minutes, your restore test took two hours.”  
**Answer:** “The design does not meet the objective; I escalate the gap and propose a tested recovery architecture or a revised agreed objective rather than claiming compliance.”

## Round 4 — DevOps and Git

**Interviewer:** “You amended a pushed commit and the push was rejected. Just force push?”  
**Answer:** “Not blindly. I review remote changes and branch policy. On my isolated feature branch I may use verified force-with-lease; for shared branches I preserve history and use corrective commits or PRs.”  
**Follow-up:** “Does force-with-lease protect against everything?”  
**Answer:** “No. The default expectation can change after fetch. I review the new remote tip and can use an explicit expected SHA when a controlled rewrite is approved.”

## Round 5 — Terraform safety

**Interviewer:** “Terraform plan shows deletion of a production disk. The change ticket says only tags. What do you do?”  
**Answer:** “Stop the pipeline/apply. Compare state and configuration, provider behavior, drift, lifecycle settings and resource identifiers. Escalate the unexpected destructive plan and correct or redesign the change before approval.”  
**Follow-up:** “Can you just set prevent_destroy and deploy?”  
**Answer:** “A guard may help prevent a deletion but doesn't explain the planned replacement. I first resolve why Terraform wants that change.”

## Round 6 — AWS opportunity

**Interviewer:** “We need an AWS migration lead. You know Azure. How would you handle 100 servers?”  
**Answer:** “I would first clarify workloads, dependencies, licensing, account landing zone, downtime, RTO/RPO and customer migration governance. I'd assess AWS MGN for supported server migrations and DRS for resilience, run test waves and verify applications. I would disclose which AWS tasks are conceptual versus personally performed.”  
**Follow-up:** “Have you led AWS migrations in production?”  
**Answer if not:** “I have not led a production AWS migration; my stronger background is Azure infrastructure. I understand the assessment/cutover process and would need hands-on AWS service validation and experienced project oversight.”

## Round 7 — Databricks data access

**Interviewer:** “An Azure Databricks job cannot read ADLS. What will you check first?”  
**Answer:** “Identify compute type and error code. For timeout, inspect endpoint/DNS/path; for 403, identity, Unity Catalog and ADLS RBAC/ACLs. Verify the storage endpoint subresource and workspace network configuration before changing rules.”  
**Follow-up:** “Does a private endpoint grant read permission?” → “No.”

## Round 8 — Troubleshooting without portal access

**Interviewer:** “You have only Windows PowerShell access. Explain what you can verify.”  
**Answer:** “I can inspect OS, services, CPU/memory/disk, routes, DNS, active ports, Event Viewer and local firewall, subject to permissions. I distinguish guest evidence from cloud-platform evidence that requires Azure API/portal access.”

## Round 9 — Incident communication

**Interviewer:** “Twenty users are impacted, you have no RCA yet. What do you tell stakeholders?”  
**Answer:** “I communicate confirmed impact, current mitigation, next validation checkpoints and outstanding uncertainty, without presenting hypotheses as proven causes. I maintain an incident timeline and escalate blockers.”

## Round 10 — Explain your repository honestly

**Interviewer:** “Your GitHub has Terraform and GitHub Actions folders, but no pipelines. Did you implement them?”  
**Answer:** “Those folders are planned learning areas; I have not claimed completed pipelines. The current tracked evidence includes PowerShell reporting scripts and a documented local migration environment. I can explain what I built and the next implementation stages.”

## Round 11 — Deep follow-up ladder

Take any scenario above and answer each:
1. **How do you know that?** → Name metric/log/probe.
2. **What if you're wrong?** → Offer competing hypothesis.
3. **What are the risks of your action?** → Blast radius, security, downtime.
4. **How do you roll it back?** → Approved, tested recovery path.
5. **What would you document?** → Timeline, evidence, RCA, prevention.

## Self-assessment rubric (per scenario, 10 points)

| Dimension | Max |
| --- | ---: |
| Correct technical reasoning | 3 |
| Clear diagnostic sequence and evidence | 3 |
| Safety, security, customer impact | 2 |
| Communication and honest limits | 2 |

**8–10:** Strong, **6–7:** Needs refinement, **0–5:** Revisit fundamentals. Don't award points simply for listing service names.

## Practice instructions

- Read a question without the response.
- Answer aloud in 60–90 seconds.
- Read the model response and find what you missed.
- Repeat once with an aggressive follow-up.
- Choose one learning gap; do not start a new lab just because the answer was imperfect.
