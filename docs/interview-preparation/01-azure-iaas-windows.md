# 01 — Azure IaaS, VMs and Windows Server: Interview Q&A

Use the **short answer** for a first response, then expand only if the interviewer asks how you would implement or troubleshoot it.

## VM foundations

### 1. What is Azure IaaS?
**Answer:** Infrastructure as a Service provides compute, networking and storage resources that we configure and manage. For an Azure VM, Microsoft operates the underlying datacenter, while we manage the guest operating system, patching, access, applications and configuration.

### 2. What components do you need to create a VM?
**Answer:** Subscription/resource group, region, VM name and size, image, OS and data disks, virtual network/subnet, NIC, authentication, security controls, and optional monitoring and backup. I verify quota, cost, network reachability and policy before deployment.

### 3. How do you choose VM size?
**Answer:** Start with CPU, memory, disk and network requirements; select a supported family and region; check quotas; then baseline CPU, memory, disk latency and application performance. Resize after observing sustained pressure, not from CPU alone.

### 4. What is the difference between stopping and deallocating a VM?
**Answer:** A stopped guest may remain allocated and continue compute billing. A deallocated VM releases compute allocation and generally stops VM compute charges, while disks and some networking resources still incur charges. Confirm state in Azure, not only inside Windows.

### 5. OS disk versus data disk?
**Answer:** The OS disk contains the guest operating system and boot configuration. Data disks hold application data and workloads. Keep data placement, encryption, backup and recovery needs separate where appropriate.

### 6. Availability Set versus Availability Zones?
**Answer:** An Availability Set distributes VMs across fault and update domains within a datacenter scope; Availability Zones are physically separate locations within a supported region. Choose based on service support, failure tolerance, networking and application design.

### 7. VM Scale Sets?
**Answer:** VMSS manages a group of similarly configured VMs and can scale capacity based on demand or schedules. Application state and load balancing need designing separately.

### 8. What is an Azure managed disk snapshot?
**Answer:** A point-in-time copy of a disk used for recovery or duplication. Snapshots and VM-level application-consistent backup are not automatically equivalent.

## Networking and security

### 9. VNet, subnet and NSG?
**Answer:** VNet is an isolated address space; subnets divide that space; NSGs filter allowed traffic using prioritized inbound/outbound rules. Check effective NSG rules at NIC and subnet levels.

### 10. NSG versus Azure Firewall?
**Answer:** NSGs provide distributed network-layer filtering. Azure Firewall is a centralized managed firewall with richer traffic-control and logging capabilities. They serve different design needs and may work together.

### 11. What is VNet peering?
**Answer:** Private connectivity between VNets over the Azure backbone. Check address overlap, effective routes, security rules, name resolution and whether gateway/transit settings are required.

### 12. What is a private endpoint?
**Answer:** A private endpoint gives a supported PaaS service a private IP in a VNet. Access still depends on correct DNS resolution, routes and service permissions; creating a private endpoint alone does not solve all connectivity issues.

### 13. Storage account versus ADLS Gen2?
**Answer:** A storage account is the Azure storage resource boundary and namespace for supported services. ADLS Gen2 refers to Blob Storage capabilities with hierarchical namespace enabled, supporting analytics-oriented folder semantics and ACLs.

### 14. What is a SAS?
**Answer:** A Shared Access Signature delegates scoped, time-limited access to storage resources. Use minimal permissions, short expiry and appropriate authorization methods. Avoid exposing SAS tokens in logs or repositories.

### 15. Azure RBAC versus NSG?
**Answer:** RBAC controls **who may perform management/data actions** where supported; NSGs govern **network traffic**. Granting RBAC does not mean the network path is open.

### 16. Managed identity versus service principal?
**Answer:** A managed identity provides an Azure-managed identity for supported resources without managing a client secret. A service principal represents an application identity and may require credential management or federated identity configuration.

## Windows Server operations

### 17. VM is running but RDP fails. What do you check?
**Answer:** Scope the failure, check guest and Azure VM health, source IP and VPN path, NSG rules, routes, public/private IP path, Windows Firewall, RDP service, credentials, NLA and event logs. Use Boot Diagnostics or Serial Console where applicable; avoid opening port 3389 publicly as a shortcut.

### 18. How do you troubleshoot high CPU?
**Answer:** Confirm sustained CPU pressure in Azure Monitor and guest metrics; identify consuming processes/services; check scheduled tasks, patching, antivirus and recent changes; correlate application performance. Apply safe mitigation and capture evidence for RCA.

### 19. High memory versus high disk utilization?
**Answer:** High memory can cause paging or process failures; high disk capacity consumption affects free space; high disk I/O latency impacts response time. Measure the right counter rather than treating all performance symptoms as CPU issues.

### 20. How do you patch Windows Server safely?
**Answer:** Verify maintenance approval, backup and restore readiness, OS/application compatibility, available disk space and dependencies; stage patches; monitor reboot and service health; validate applications; document rollback and RCA if needed.

### 21. What is NLA for RDP?
**Answer:** Network Level Authentication requires authentication before establishing a full remote desktop session. Disable it only under controlled troubleshooting with appropriate security approval.

### 22. How do you manage a P1 incident?
**Answer:** Declare impact, engage the correct owners and bridge, stabilize service through approved mitigation, collect timeline and evidence, communicate status, validate recovery, then contribute to RCA and preventive actions.

### 23. What is boot diagnostics?
**Answer:** Boot Diagnostics provides guest boot-state evidence such as screenshot and serial log where supported, helping identify startup issues when the VM cannot be reached normally.

### 24. Can you safely reduce an Azure managed OS disk after expanding it?
**Answer:** Do not promise an in-place shrink. Azure managed disks support expansion under applicable conditions; reducing disk size generally requires a planned migration/recreation approach with validated backups and downtime considerations.

## Fast scenario formula

**Question:** An Azure VM is unreachable after an NSG change.

**30-second answer:** “I first confirm the incident scope and exact source/destination path. Then I review the recent NSG change, effective security rules and routes, guest firewall and RDP service, using Azure health and boot diagnostics if required. I apply an approved rollback or safe rule correction, validate connectivity, and document the change and RCA.”

## What to practise next

- Explain an Azure VM diagram from subscription to NIC, subnet, NSG and managed disk.
- Compare VM size, backup, availability and pricing trade-offs.
- Practise answering one RDP failure and one high-CPU incident aloud.
