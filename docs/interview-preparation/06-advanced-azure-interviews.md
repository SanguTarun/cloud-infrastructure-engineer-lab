# 06 — Advanced Azure Infrastructure Interviews

**Scope:** Advanced Azure IaaS, architecture decisions, performance, governance, security, and production troubleshooting. For cross-cloud packet-level fundamentals see [07 Networking Master Guide](07-networking-master-guide.md). This is interview study content, not a record of performed production work.

## Answer framework

**D-V-E-R:** Diagnose the symptom → Verify evidence → Execute approved mitigation → Revalidate and record RCA. State impact, blast radius, dependencies and permissions before changing production.

## Advanced VM and architecture questions

### Q1 — A VM reports “Running” but the application is down. Why?
**Short:** VM power state is not application availability. **Deep:** Verify health probes, process/service status, listening port, application logs, dependency connectivity, DNS, disk/memory pressure, recent deployments and guest OS events. **Follow-up:** Explain how you would prove the issue is the application rather than Azure fabric.

### Q2 — VM provisioning failed with AllocationFailed. What now?
**Short:** Capacity may be unavailable for that SKU/zone at that moment. **Deep:** Inspect deployment error, quotas, restrictions, zone/SKU availability, availability configuration, policy and resource dependencies; evaluate permitted alternate size/zone or retry strategy. **Avoid:** Repeating deployment without reading the exact failure.

### Q3 — Availability Zones versus Availability Sets versus VMSS?
**Short:** Zones protect across physically separated sites within a region; Availability Sets distribute VMs over fault/update domains; VMSS manages fleet scaling and orchestration. **Decision:** Design around workload state, SLA requirements, region support, load balancing and cross-zone data dependencies.

### Q4 — VM is slow even when CPU is below 50%. Explain.
**Short:** CPU is only one resource. **Deep:** Review memory paging, disk IOPS and latency limits, network throughput, throttling, guest process contention, DNS, dependency response and application locks. Baseline metrics and correlate timestamps.

### Q5 — OS disk expanded from 128 GB to 256 GB but Windows still reports 128 GB.
**Short:** Cloud disk enlargement and guest partition expansion are separate operations. **Deep:** Confirm Azure managed disk size and supported enlargement conditions; rescan disk, inspect Windows partitions and extend the correct volume with backup/change approval. **Risk:** Don't casually promise disk shrinking later.

### Q6 — Why might a VM be unreachable after NSG correction?
**Short:** NSG is only one layer. **Deep:** Check effective NSG (NIC and subnet), UDR, Azure Firewall/NVA, peering/VPN, source route, guest firewall, application listener, guest health, NLA and identity. **Validation:** Network Watcher connection troubleshoot/effective routes plus guest checks.

### Q7 — Explain Azure control plane versus data plane.
**Short:** Control plane manages resources via Azure Resource Manager; data plane uses the service's actual data or endpoints. **Example:** RBAC permitting storage account configuration is different from Blob data-plane access; network controls may block data plane despite management access.

### Q8 — Managed identity versus service principal?
**Short:** Managed identity minimizes credential management for supported Azure-hosted workloads. Service principals identify applications and can use certificates or federation. **Follow-up:** Discuss scopes, least privilege, token issuance, auditing and propagation.

### Q9 — Azure Policy versus RBAC?
**Short:** RBAC controls authorized actions; Policy evaluates and enforces resource configuration rules. **Example:** A contributor role does not guarantee a deployment passes a policy requiring specific regions or tags.

### Q10 — Backup succeeded, so is the workload recoverable?
**Short:** Not proven. **Deep:** Verify recovery-point scope, application consistency, retention, credentials, vault security, encryption and periodic **restore tests** against documented RPO/RTO.

### Q11 — How do you plan an Azure region-level DR design?
**Short:** Begin with business RTO/RPO and supported service replication modes. **Deep:** Map dependencies, identify failover region, design networking/DNS/identity, backup and ASR or workload-native replication as suitable, perform non-disruptive tests and document failback. **Risk:** Replication alone does not guarantee application recovery.

### Q12 — Azure Migrate versus Azure Site Recovery?
**Short:** Azure Migrate provides discovery, assessment and migration tooling. ASR provides replication/failover for supported disaster recovery scenarios. Check supported source/target, replication limitations and migration workflow.

### Q13 — How would you investigate a VM scale-set instance that repeatedly fails health probes?
**Short:** Compare unhealthy to healthy instances. **Deep:** Check health-probe endpoint, app boot delay, extension execution, image version, upgrade policy, NSG, load balancer rules and instance logs. **Mitigation:** Stop rollout or revert through approved deployment controls.

### Q14 — Why is an application still inaccessible after you created a private endpoint?
**Short:** Private endpoint ≠ complete connectivity. **Deep:** Verify A-record/CNAME resolution from the actual client, private DNS zone link, address/route, endpoint approval, data-plane identity, storage firewall and service-specific requirements. Review [Private Endpoint Deep Dive](07-networking-master-guide.md#private-endpoint-deep-dive).

### Q15 — How do you prevent configuration drift?
**Short:** Govern changes through version-controlled IaC and controlled change processes. **Deep:** Review Activity Logs, Terraform plan, policy compliance, resource tags and exceptions. Don't blindly apply a plan that would delete critical resources.

## Difficult incident drill

**Incident:** A production VM was resized; afterward intermittent API failures and timeouts occur.

**Answer:** “First I determine business impact and whether the resize coincides with the failures. I review the change record, boot/restart history and health checks; compare VM size capabilities and disk/network performance limits; inspect guest and application logs; and validate dependencies. I agree a mitigation with the incident owner, test the result and document a timeline and corrective prevention.”

**Interviewer presses:** “Why not resize back immediately?”  
**Strong response:** “Because I need to confirm the cause, compatibility, downtime and rollback impact. I would use an approved rollback quickly if evidence supports it and business impact warrants it.”

## Knowledge-gaps checklist

- [ ] Can explain CPU versus storage throttling
- [ ] Can differentiate NSG, Azure Firewall, RBAC and Policy
- [ ] Can explain boot diagnostics and serial console conditions
- [ ] Can distinguish backup, snapshot, replication and failover
- [ ] Can explain Private Link DNS flow without memorized slogans
- [ ] Can give one measured, evidence-led RCA example

**Interview integrity:** Present documented local PowerShell/Hyper-V work as lab experience, not as a customer production deployment. See [project evidence](05-repository-evidence-and-interview-scripts.md).
