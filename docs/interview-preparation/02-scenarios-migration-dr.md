# 02 — Infrastructure Scenarios, Migration, Backup and Disaster Recovery

Use the structure: **impact → diagnose → evidence → mitigate → validate → prevent**.

## A. Azure VM troubleshooting

### Scenario 1 — VM is running but inaccessible over RDP
1. Confirm which users and networks are affected and whether the VM responds to application probes.
2. Check VM power/provisioning state, recent deployments, Azure Service Health if relevant, NIC/IP and connectivity path.
3. Review NSG/effective rules, UDRs, VPN/Bastion path, and Windows Firewall.
4. Check RDP service, NLA, credentials, local policy, Event Viewer and boot diagnostics.
5. Apply approved changes, retest and record root cause; do not expose RDP to the public internet as a default workaround.

**Interview line:** “I isolate network, identity and guest OS layers rather than rebooting the VM immediately.”

### Scenario 2 — VM has high CPU after patching
Correlate Azure Monitor CPU with Windows process counters, event logs, service restarts and patch timeline. Check disk pressure and application response. If a patch is implicated, follow approved rollback/known-issue procedures; validate service before closing the incident.

### Scenario 3 — Azure private endpoint exists but storage is not reachable
Validate private DNS zone and VNet link, test DNS resolution from the workload, verify endpoint approval and destination private IP, examine routing/NSGs/Firewall, then verify storage RBAC or SAS and account network settings. DNS and authorization are distinct checks.

### Scenario 4 — Managed disk is full
Confirm actual guest partition capacity and filesystem usage, Azure disk size, growth rate and largest paths. Clean only approved temporary files, expand disk where supported, extend the guest partition if needed and verify backup and application health. An increase in disk size is not an automatic reduction option later.

## B. Migration design and execution

### 5. What are the phases of a server-to-Azure migration?
**Answer:** Discover → Assess → Plan → Prepare landing zone/network/identity → Replicate or transfer → Test migration → Cutover → Validate → Optimize/decommission. Include business dependencies, data consistency, downtime and rollback criteria.

### 6. Azure Migrate versus Azure Site Recovery?
**Answer:** Azure Migrate helps discover, assess and coordinate migrations. Azure Site Recovery (ASR) is primarily a disaster recovery replication/failover service and may support certain migration workflows. Service choice depends on source, destination and current supported scenarios.

### 7. How do you minimize migration downtime?
**Answer:** Assess data-change rate and application dependencies; establish replication/sync; rehearse test migration; plan cutover, DNS updates and application quiescence; define recovery checkpoints, acceptance tests and rollback criteria.

### 8. What is RPO versus RTO?
**Answer:** Recovery Point Objective is acceptable data loss measured in time; Recovery Time Objective is acceptable service restoration time. Both are business requirements that influence backup and DR design.

### 9. Test failover versus planned failover?
**Answer:** Test failover validates recovery without intentionally replacing production service. Planned failover is a coordinated transition when a source environment is available, following workload-specific replication and validation steps.

### 10. What is the difference between backup and disaster recovery?
**Answer:** Backup preserves recoverable data and restore points; DR restores service availability through a tested recovery architecture and runbook. Both are needed for some workloads.

### 11. Azure Backup — key checks
Assess workload support, recovery vault/policy, backup frequency, retention, restore-point health, permissions, encryption, restore testing, cost, and immutability/security controls as appropriate. A job reported “successful” is not enough without periodic restore validation.

### 12. What do you do if a backup job fails?
Check job error details, extension/agent health, policy, vault access/network, snapshots, disk state, permissions, capacity and service health; remediate cause, rerun where supported and validate recoverability.

## C. Actual documented local lab

Source: [LAB-00 — Migration Environment Preparation](../migration/00-lab-environment.md)

The repository documents a local **Hyper-V + Windows Server 2022 Evaluation + IIS sample website** environment with:
- Hyper-V host and guest setup.
- RDP and DNS validation.
- IIS website deployment.
- Baseline Hyper-V checkpoint.
- Troubleshooting of elevation, installation mode, and host-versus-guest command execution.

**This is a local simulation, not evidence of an Azure migration, Azure Migrate assessment or ASR failover.** The lab notes explicitly list Azure subscription activation, migration prerequisites and further validation as pending.

### Lab-based interview answer

> “I prepared a simulated on-premises workload using Hyper-V and Windows Server Evaluation. I installed IIS, validated RDP and DNS, and created a baseline checkpoint. It helped me understand source discovery, connectivity and pre-migration validation. The Azure migration and DR execution are subsequent lab stages; I would not claim they were completed.”

### Three genuine troubleshooting lessons documented in LAB-00

1. **Requires elevation:** Run host administrative commands with the correct privileges.
2. **Windows setup compatibility error:** Use the correct custom-install workflow for a fresh guest OS installation.
3. **Checkpoint-VM not recognized in guest:** Hyper-V host management commands need the host management environment, not merely the Windows guest.

## D. Interview mini-case

**Question:** A server is migrated to Azure, but its application cannot reach a SQL backend.

**Answer:** “I compare source and target application dependencies, DNS resolution, routing/VPN/peering, NSG/firewall paths, SQL port/connectivity and authentication, then review logs. I test from the VM to the actual endpoint and confirm connection-string changes. Once fixed, I validate end-to-end transactions and update the migration runbook.”

## Never confuse these

- Hyper-V checkpoint ≠ production backup.
- Git revert ≠ Azure resource restore.
- Successful VM boot ≠ successful application migration.
- Private endpoint created ≠ DNS configured and authorization granted.
- Replication healthy ≠ recovery tested.
