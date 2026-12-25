# 09 — Azure Databricks: Platform, Storage, Security and Operations

**Purpose:** Understand Azure Databricks from an Azure infrastructure engineer's perspective. General subnetting, DNS, NSG, private endpoints and network troubleshooting are consolidated in [07 Networking Master Guide](07-networking-master-guide.md).

This is a **conceptual interview guide**, not a claim of operational Databricks project experience.

## 1 — What is Azure Databricks?
A managed data analytics platform built around Apache Spark, SQL and lakehouse patterns. It supports data engineering, analytical queries, ML/AI workloads and governance. Infrastructure engineers focus on workspace/network/security, access, logs, clusters/compute policy and integration with storage/identity.

## 2 — What is a workspace?
The organizational boundary for working with notebooks, jobs, compute and permissions. Azure workspace resources and Databricks control plane/data plane considerations are different from a single VM resource.

## 3 — Control plane versus compute plane?
The control plane handles workspace management and service coordination. The compute plane runs data processing on supported compute configurations. Connectivity and where compute operates vary by deployment model; never assume all compute resides in a customer VNet.

## 4 — What is a cluster / compute?
Compute resources execute Spark or SQL workloads. Understand driver/workers, autoscaling, policies, runtime versions, start/termination and workload cost. Serverless features use different service-managed constructs.

## 5 — ADLS Gen2 versus Blob Storage?
ADLS Gen2 adds hierarchical namespace capabilities to Blob Storage in a storage account. Storage accounts, containers, paths, RBAC, ACLs, SAS and identities serve different purposes. A Databricks notebook's lack of data access may be permissions rather than connectivity.

## 6 — Unity Catalog?
A governance layer managing access to data assets through metastore, catalogs, schemas and related securable objects. Do not confuse data governance with network firewall rules.

## 7 — Databricks and Azure identity?
Workspaces integrate with Microsoft Entra ID and identities/service principals for supported authentication and automation. Storage access may use managed identities/access connectors or service principals depending on design. Avoid hardcoded storage keys.

## 8 — What is VNet injection?
A deployment option that places classic compute resources into customer-managed Azure networking according to supported workspace configurations. It is not universal across every Databricks compute/deployment mode. Plan subnets, routing, NSG rules and service endpoint/private access requirements according to current docs.

## 9 — Private connectivity in Databricks?
Azure Private Link options can protect supported workspace and service connectivity paths. There are separate concerns for inbound user/client-to-workspace, back-end/connectivity, and storage/PaaS dependencies. Which subresources and DNS zones are needed depends on current supported architecture.

**Troubleshooting sequence:** Client/workload → DNS answer → route/firewall → workspace/compute connectivity → service permissions → data permissions. Use [07](07-networking-master-guide.md#private-endpoint-deep-dive) for DNS/packet-level mechanics.

## 10 — Secure cluster connectivity?
Supported networking architecture can avoid exposing public IPs on classic cluster nodes, with required outbound control-plane/service paths still needing connectivity. Don't claim “no public IP” means “no required egress.”

## 11 — Why can a notebook read data from one storage account but not another?
Compare storage account firewall/public/private access, endpoint DNS, identity and RBAC, ADLS ACLs, credential scope, Unity Catalog external locations/storage credentials and audit/logs. Distinguish a 403 authorization response from a timeout.

## 12 — What is a Delta table?
Delta Lake adds transaction log/ACID features and data-management semantics over files in supported storage. Related concepts: schema enforcement/evolution, time travel and optimization; not identical to storage account backup.

## 13 — What is a medallion architecture?
Bronze (raw) → Silver (cleansed/validated) → Gold (business-curated) is a common data-quality progression, not a mandatory service feature.

## 14 — What is ETL versus ELT?
ETL transforms before loading into target; ELT loads first and transforms in target. Understand what executes on Spark/SQL versus external services.

## 15 — Job fails after cluster startup. What do you check?
Check job task logs, compute event logs, runtime compatibility, library dependencies, secrets/identity, capacity/quotas, cloud storage access and data exceptions. A running cluster does not mean a job's SQL/Python code is correct.

## 16 — Cluster takes too long to start?
Examine pool/capacity, supported instance type availability, policy constraints, startup scripts, network/service access, libraries, and quotas; compare prior healthy runs.

## 17 — Cost management?
Right-size job compute, use autoscaling/termination/policies, consider appropriate job/serverless compute, tags and workload scheduling, and review actual cloud + platform charges.

## 18 — What is the difference between a Databricks workspace and Azure Synapse?
They are different analytics service portfolios with overlapping possible data engineering/SQL use cases; choose by workload, ecosystem, governance and operational constraints. Avoid saying one is universally better.

## Scenario — Databricks cannot access ADLS behind a private endpoint
**Strong answer:** “I identify the compute type and actual source network first. Then I verify name resolution for the ADLS endpoints from that compute path, private endpoint approval and correct storage subresources (for example, blob and dfs as needed), routes/firewall and storage account network configuration. If transport succeeds but access is denied, I inspect Unity Catalog, access connector/identity, RBAC and ADLS ACLs. Finally I validate a minimal read and review workspace/compute logs.”

**Follow-up 1:** “nslookup returns public IP.” → Private DNS path is likely wrong for this client; check zone links, resolver rules and compute deployment mode.  
**Follow-up 2:** “HTTPS returns 403.” → Check identity, resource data permissions and firewall rather than reflexively changing routes.  
**Follow-up 3:** “The UI works but jobs fail.” → User-to-workspace connectivity and compute-to-data connectivity are separate paths.

## Senior interview pressure questions
1. How do you distinguish workspace ingress connectivity from compute-to-storage egress?
2. Does a private endpoint replace data permissions? Why not?
3. How do you investigate cluster startup delays without overprovisioning?
4. What is a Unity Catalog external location?
5. Who owns a storage account firewall versus a Databricks compute policy?
6. How would you minimize accidental data exfiltration?
7. Which logs would you collect before changing NSG/UDR rules?
8. How would you explain ETL, Delta Lake and ADLS to an infrastructure interviewer?
9. How do you test Private Link connectivity in a serverless workload?
10. Which claims are you comfortable making from your own labs?

## Interview framing
> “My primary hands-on expertise is Azure infrastructure. I understand that Databricks uses Azure storage, identity, compute and networking dependencies. I can troubleshoot the infrastructure path systematically, and I am building deeper experience in Databricks-specific compute, Unity Catalog and pipeline operations. I would validate any service-specific networking design against the current deployment model.”

## Official docs
- [Azure Databricks documentation](https://learn.microsoft.com/azure/databricks/)
- [Azure Databricks networking](https://learn.microsoft.com/azure/databricks/security/network/)
- [Azure Databricks Unity Catalog](https://learn.microsoft.com/azure/databricks/data-governance/unity-catalog/)
- [Azure Private Endpoint DNS](https://learn.microsoft.com/azure/private-link/private-endpoint-dns)

Feature availability and service-managed networking modes can change; verify current vendor guidance before a real deployment.
