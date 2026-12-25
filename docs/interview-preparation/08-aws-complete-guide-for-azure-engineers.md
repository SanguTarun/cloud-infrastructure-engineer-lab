# 08 — Complete AWS Guide for an Azure Infrastructure Engineer

**Dedicated AWS platform guide.** This is not a networking chapter. Networking principles and cross-cloud troubleshooting belong in [07 Networking Master Guide](07-networking-master-guide.md). Here you will learn AWS services, how they compare with Azure, where the mental model differs, and how to answer an AWS/cloud-migration interviewer without exaggerating experience.

> **Experience framing:** Azure is the primary practical background. AWS topics below are for structured learning and interview preparation; this document does not establish prior production AWS experience.

## How to learn AWS as an Azure engineer

1. Learn global infrastructure, account model, permissions and billing.
2. Learn compute, storage, databases and monitoring.
3. Add backup, migration, disaster recovery and security.
4. Practise an architecture and troubleshooting question.
5. Learn AWS-specific differences rather than memorizing 1:1 mappings.

## 1 — Global infrastructure, organizations, accounts and governance

**Region:** Geographic area containing multiple Availability Zones (AZs). **AZ:** Distinct infrastructure location within a region, with separation designed to support resiliency. Services may be Regional, AZ-scoped, or Global.

**AWS account:** Primary isolation/billing/security boundary. **AWS Organizations:** Governance and consolidated account management. **Organizational Unit (OU):** Grouping of accounts. **Service Control Policy (SCP):** Sets maximum available permission for affected principals in member accounts; SCP does not grant permissions. **Control Tower:** Helps set up and govern a multi-account landing zone.

**Azure parallel:** Azure tenant/management groups/subscriptions/RBAC/Policy are conceptual reference points, not exact mappings. AWS Account is not simply an Azure Resource Group.

**Interview:** “Why use multiple AWS accounts?”  
**Answer:** “To isolate workloads and environments, separate billing and permissions, apply guardrails and reduce blast radius. I would use Organizations, role-based access, SCPs and centralized logging.”

## 2 — Complete service mapping (not always 1:1)

| AWS | Closest Azure concept | Critical difference / study note |
|---|---|---|
| Amazon EC2 | Azure Virtual Machines | EC2 instances use AMIs, instance types and EBS; review family, tenancy and lifecycle semantics |
| Amazon Machine Image (AMI) | Azure VM images / Azure Compute Gallery | Image packaging, distribution and versioning differ |
| Auto Scaling Groups | VM Scale Sets | Autoscaling orchestration and health replacement differ |
| Elastic Load Balancing: ALB | Azure Application Gateway | Layer 7 routing and target groups differ |
| Elastic Load Balancing: NLB | Azure Load Balancer | Layer 4 performance and behavior differ |
| Amazon VPC | Azure VNet | Subnets, route tables, security groups and gateways have different models; see networking guide |
| Security Groups | NSGs | AWS SGs are stateful and attached to network interfaces; rule models differ |
| Network ACLs | Subnet-level filtering with no direct single Azure counterpart | AWS NACLs are stateless |
| Route 53 | Azure DNS / Traffic Manager / private DNS | Route 53 provides several DNS/routing patterns |
| EBS | Azure managed disks | AZ scope, snapshot/volume behavior and instance attachment differ |
| S3 | Azure Blob Storage | Object model, consistency, access policies and lifecycle differences |
| EFS | Azure Files (partial analogy) | Elastic shared file service, protocol and design differ |
| FSx | Azure Files / Azure NetApp Files (service-specific) | AWS FSx offers multiple managed filesystem families |
| RDS | Azure SQL managed offerings (engine-dependent) | RDS supports multiple engines; feature and failover differences |
| Aurora | Azure-managed relational database options (partial) | AWS-specific database engine/storage architecture |
| DynamoDB | Azure Cosmos DB (partial) | Different API, scaling and consistency models |
| ElastiCache | Azure Managed Redis-style services | Engine and management differences |
| IAM | Microsoft Entra ID + Azure RBAC (partial) | AWS IAM policies, roles, resource policies and STS are distinct |
| KMS | Azure Key Vault / Managed HSM | Keys, grants, policies and service integrations differ |
| Secrets Manager | Azure Key Vault secrets | Rotation and integrations differ |
| CloudWatch | Azure Monitor / Log Analytics | Metrics, logs, alarms and querying differ |
| CloudTrail | Azure Activity Log / audit logging | Records AWS API activities and events |
| AWS Config | Azure Policy / Resource Graph (partial) | Resource configuration tracking, rules and evaluation |
| Systems Manager | Azure Update Manager / Arc / Automation (partial) | SSM Run Command, Patch Manager, Session Manager, inventory |
| AWS Backup | Azure Backup | Plans, vaults, retention and supported sources differ |
| AWS Elastic Disaster Recovery (DRS) | Azure Site Recovery (conceptual) | Supported workloads, replication and failover workflows differ |
| AWS Application Migration Service (MGN) | Azure Migrate (conceptual) | Server replication and migration mechanics differ |
| CloudFormation | ARM / Bicep | Provider-native declarative templates |
| Terraform on AWS | Terraform on Azure | Same IaC tool, different providers/resources/state concerns |
| Lambda | Azure Functions | Serverless triggers, runtime limits and integrations differ |
| ECS | Azure Container Apps / orchestration offerings (partial) | ECS task/service control model differs |
| EKS | AKS | Managed Kubernetes implementation details differ |
| ECR | Azure Container Registry | Container-image registry |
| CodePipeline / CodeBuild / CodeDeploy | Azure Pipelines / GitHub Actions (partial) | Separate AWS services for pipeline/build/deployment |
| SNS / SQS / EventBridge | Service Bus / Event Grid (partial) | Distinct pub/sub, queues and event bus semantics |

## 3 — EC2 architecture and lifecycle

**EC2 instance** = AMI + instance type + EBS/root storage + networking + IAM instance profile + security and monitoring settings.

- **On-Demand:** Pay for consumption without a long usage commitment.
- **Savings Plans / Reserved Instances:** Commitment-based discount constructs with different scope and flexibility.
- **Spot:** Spare capacity with interruption risk; design for interruption.
- **Dedicated Hosts/Instances:** Isolation/licensing-oriented choices; check constraints.
- **Auto Scaling:** Desired/min/max capacity and replacement of unhealthy instances.
- **User data:** Bootstrap initialization, often via cloud-init or EC2Launch on supported images.
- **Metadata service (IMDS):** Instance metadata and temporary credentials; favor IMDSv2.

**Q: EC2 stops but charges continue?** Compute cost for a stopped On-Demand instance generally stops, while EBS, allocated Elastic IP/public IPv4 and other related resources may continue to cost. Check resource and pricing conditions rather than assuming zero bill.

**Q: EC2 says running but SSH/RDP fails?** Check instance/system status checks, correct public/private path, security groups, network ACLs, route/Internet/VPN, OS firewall, service, credentials and serial/console diagnostics where supported. Networking diagnostic methods are in 07.

**Q: EC2 instance family?** Compare general purpose (M), compute optimized (C), memory optimized (R), burstable (T), storage optimized (I/D families), accelerated families as relevant. Actual generation availability varies.

## 4 — Storage: S3, EBS, EFS and FSx

**S3:** Object store built around buckets, keys/objects, policies, encryption, versioning, storage classes and lifecycle. Not a block disk.

**EBS:** Persistent block volumes, generally tied to an AZ; snapshots are region-level resources (with features for copying/sharing); check attach/multi-attach restrictions per volume type and instance.

**EFS:** Managed shared file system for compatible Linux/NFS workloads with regional/multi-AZ mount-target designs.  
**FSx:** Managed file systems, including Windows File Server, Lustre and others; choose workload-specific semantics.

### S3 interview drills
1. **Object upload receives AccessDenied:** Inspect IAM identity policy, bucket policy, SCP, permissions boundary, KMS key permissions, object ownership and endpoint restrictions; do not make bucket public to “fix” the issue.
2. **How to prevent accidental deletion?** Evaluate S3 Versioning, Object Lock/retention where applicable, MFA Delete constraints, backup, bucket policies, and lifecycle.
3. **Storage classes?** Standard, Intelligent-Tiering and infrequent/archival classes trade access and retrieval cost/latency; choose using actual workload pattern.
4. **S3 vs Azure Blob?** Both object storage; permissions, consistency/metadata, endpoints, versioning and lifecycle mechanisms differ.
5. **EBS snapshot vs AWS Backup?** A snapshot protects volume data; AWS Backup centralizes policy and recovery management for supported resource types; application-consistent recovery still needs designing.

## 5 — Identity, security and secrets

**AWS IAM fundamentals:** Users, groups, roles, identity policies, resource-based policies, trust policies, STS temporary credentials, permissions boundaries, SCPs and explicit deny. Use federation and temporary roles rather than long-lived access keys for workforce/workloads when possible.

**Shared responsibility:** AWS secures underlying cloud infrastructure; customers configure identity, data, guest OS and workload security according to service model.

**Security services:**
- **CloudTrail:** AWS API audit and event history.
- **GuardDuty:** Threat detection signals from supported AWS telemetry.
- **Security Hub:** Centralized security finding aggregation and controls.
- **Inspector:** Vulnerability assessment for supported workloads/resources.
- **KMS:** Key management for integrated encryption.
- **Secrets Manager:** Secret storage and rotation patterns.
- **AWS WAF / Shield:** Web attack filtering and DDoS protections (different purposes).

**Q: Why does EC2 fail to access S3 even with a role?** Validate role attachment and STS credentials, IAM allowed actions, bucket policy, KMS, VPC endpoint restrictions, SCP and effective deny. Network path and data authorization are separate checks.

## 6 — RDS, Aurora and DynamoDB

**RDS:** Managed relational databases (engine dependent), automated backups, Multi-AZ options, read replicas.  
**Aurora:** AWS cloud-native relational database technology compatible with MySQL/PostgreSQL editions, with its own storage/replica designs.  
**DynamoDB:** Fully managed NoSQL key-value/document database with partition keys, capacity modes, global tables and conditional writes.

**Multi-AZ vs read replica:** Multi-AZ is primarily high availability/failover; read replicas can scale read traffic and may be asynchronous. Specific behavior varies by RDS engine and deployment type.

**Q: RDS connection failure?** Check DB instance status, endpoint/port, credentials, TLS, VPC path, security group, subnet/route, failover event, connection pool and database max connections.

## 7 — Observability and operations

- **CloudWatch:** Metrics, logs, alarms, dashboards, events/integrations.
- **CloudTrail:** API audit history.
- **AWS Config:** Configuration change/compliance tracking.
- **Systems Manager:** Run Command, Session Manager, Patch Manager, inventory and automation for supported instances.
- **Health Dashboard:** Account-relevant service events; pair with CloudWatch alarms.

**Q: EC2 CPU high?** Check CloudWatch CPU metrics, credit balance for burstable families, guest processes, EBS throughput/IOPS, memory via agent, traffic, alarms and recent changes. Mitigate using approved resizing/scale/out/rollback after evidence.

## 8 — Backup, DR and migration

### AWS Backup
Build backup plans with retention, supported resource selection, vault and cross-account/cross-region requirements, encryption/immutability controls where applicable. Periodically test restores.

### AWS Elastic Disaster Recovery (DRS)
Supports supported-source server replication into AWS and orchestrated recovery operations. Establish recovery plans, target launch settings, network/identity dependencies, drills and failback.

### AWS Application Migration Service (MGN)
Replicates supported source servers into AWS for migration; plan discovery, agent/prerequisites, test launches, cutover and post-migration validation.

### AWS Migration Hub / AWS Transform and related tooling
Migration portfolio tracking/discovery and assessment capabilities depend on current service offerings. Distinguish migration planning from actual replication and failover; verify current tooling before committing to a project.

**AWS vs Azure migration answer:** “On Azure I would assess Azure Migrate and service-specific migration tooling; on AWS I would evaluate MGN for supported server migrations and DRS for DR. In both cases I need inventory, dependency mapping, network/identity readiness, replication, test, cutover, validation and rollback plans. I would first confirm the source workloads and supported services.”

### RPO and RTO
RPO = maximum tolerated data loss; RTO = tolerated restoration time. Design/measure, do not infer both from mere replication success.

## 9 — Serverless, containers and events

**Lambda:** Event-driven function compute. Understand event triggers, permissions, concurrency, timeout, retry/idempotency, observability, cold starts and VPC setup where required.

**ECS:** AWS container orchestration; **Fargate:** serverless compute option for ECS/EKS supported workflows; **EKS:** AWS-managed Kubernetes control-plane offering.

**SQS:** Message queue; **SNS:** pub/sub notifications; **EventBridge:** event routing/bus. Delivery semantics, ordering and retries differ.

**Q: Lambda times out connecting to RDS?** Examine DB capacity/connections, security, correct VPC/subnets/routing and DNS, connection pooling, runtime timeout and cold starts.

## 10 — Infrastructure as code and delivery

**CloudFormation:** Native templates/stacks, change sets, drift detection and stack rollback.  
**CDK:** Express AWS infrastructure with programming languages and synthesize CloudFormation.  
**Terraform:** Provider-independent IaC framework, but AWS resource schema/state still require AWS expertise.  
**CodePipeline + CodeBuild:** Managed pipeline/build services; integrate tests, approvals, identity and artifacts.  
**GitHub Actions:** Another orchestration option to deploy to AWS using appropriate federated credentials rather than long-lived keys.

**Q: How to secure production deployments?** Separate accounts/environments, least-privilege OIDC/role trust, code review, tested change sets or plans, approvals, logging, rollback and post-deployment checks.

## 11 — Cost, reliability and architecture

**AWS Well-Architected pillars:** Operational Excellence, Security, Reliability, Performance Efficiency, Cost Optimization and Sustainability.

**Cost questions:** Review right-sizing, idle resources, storage lifecycle, transfer charges, reserved/commitment mechanisms, Spot where interruption tolerance exists and AWS Budgets/Cost Explorer.

**Reliability patterns:** Multi-AZ, autoscaling, load balancing, backups, testing, stateless tier separation, database failover and dependency redundancy. Multi-region introduces complexity and cost; justify with RTO/RPO/business needs.

## 12 — AWS-specific differences an Azure engineer should not overlook

1. **An AWS account is a strong governance and billing boundary.** Azure subscription, tenant and resource group mapping is not 1:1.
2. **AWS IAM roles and policies are central.** Don't assume Azure RBAC model directly transfers.
3. **AZ placement and regional resources differ by service.** Example: EBS volume placement is generally AZ-scoped.
4. **AWS Security Groups and NACLs are not NSGs with different names.**
5. **EC2 AMIs, launch templates, Auto Scaling Groups and user data are an AWS-specific operational workflow.**
6. **S3 is an object namespace, not a VM disk; EBS is the block-storage analogue.**
7. **RDS Multi-AZ and read replicas address different goals.**
8. **CloudWatch, CloudTrail and Config each answer a different operational question.**
9. **AWS Backup, MGN and DRS are different workflows.**
10. **SCPs limit maximum permissions but do not grant access.**

## 13 — AWS interview mini-scenarios with follow-ups

### Scenario A: Move 80 Windows servers from on-prem to AWS
**Answer:** “I inventory workloads and dependencies, check OS/app support, RTO/RPO and migration waves; design landing zone/accounts, connectivity, IAM, monitoring and backups; evaluate AWS MGN for server migration; perform test launches, validate IIS/AD/DB dependencies, schedule cutover and rollback. I would not claim this is identical to an Azure Migrate project.”

**Follow-up:** “What about license costs?” → Assess Windows/SQL licensing eligibility, instance selections and commercial controls with licensing specialists.

### Scenario B: EC2 healthy but database intermittently fails
Examine DB availability/endpoint, security path, pool saturation, DNS/failover, connection exhaustion, instance/network limits, application logs and timing. Avoid changing security groups at random.

### Scenario C: Team accidentally deletes S3 objects
Check versioning/object lock/backups and audit trail. Recover from available versions/backup under permissions; document retention and future prevention.

### Scenario D: EC2 bootstrap fails only in one AZ
Review AMI/launch template/user data, role access, service quotas, subnet reachability to dependencies, package repositories, endpoint setup, EC2 instance logs, health and AZ-specific capacity. Preserve logs.

### Scenario E: Production account suddenly incurs high costs
Use Cost Explorer/Budgets and tagged allocation to identify spikes; review instances, public IPv4, EBS snapshots, NAT/data transfer, logs and managed services, then propose approved optimization rather than deleting resources ad hoc.

## 14 — 30-question AWS self-test

1. Region versus AZ versus edge location?
2. Why separate workloads into AWS accounts?
3. What does an SCP do?
4. Role versus user versus resource policy?
5. EC2 AMI versus instance versus launch template?
6. What happens to EBS on stopping EC2?
7. On-Demand versus Spot?
8. Auto Scaling Group versus load balancer?
9. Instance status check versus system status check?
10. EBS versus S3 versus EFS?
11. S3 versioning and Object Lock?
12. AccessDenied from S3 with IAM role?
13. KMS key policy versus IAM permission?
14. RDS Multi-AZ versus read replica?
15. Aurora versus RDS database engine?
16. DynamoDB partition key?
17. CloudWatch versus CloudTrail versus Config?
18. Systems Manager Session Manager versus SSH/RDP?
19. GuardDuty versus Security Hub?
20. AWS Backup vault and plan?
21. MGN versus DRS?
22. Define RPO and RTO.
23. Lambda timeout versus cold start?
24. ECS versus EKS versus Fargate?
25. SQS versus SNS versus EventBridge?
26. CloudFormation change set?
27. AWS IAM role federation for CI?
28. What would you monitor for a Windows EC2 server?
29. What are the Well-Architected pillars?
30. Which AWS services would you use to migrate a simple IIS workload and why?

## Suggested four-week learning pathway

| Week | Focus | Demonstration |
|---|---|---|
| 1 | Accounts, IAM, EC2, images | Explain a secure Windows EC2 deployment |
| 2 | EBS/S3/EFS, RDS, backups | Propose storage/backup policies |
| 3 | CloudWatch/CloudTrail/SSM, MGN/DRS | Outline migration and recovery runbook |
| 4 | Terraform/CloudFormation, CI/CD, cost | Architecture walkthrough and mock interview |

No AWS charges or account creation required for conceptual revision. If you practise in a real account, use budgets and delete resources appropriately.

## Official documentation

- [AWS Documentation](https://docs.aws.amazon.com/)
- [EC2 User Guide](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/concepts.html)
- [AWS IAM User Guide](https://docs.aws.amazon.com/IAM/latest/UserGuide/introduction.html)
- [Amazon S3 User Guide](https://docs.aws.amazon.com/AmazonS3/latest/userguide/Welcome.html)
- [AWS Backup](https://docs.aws.amazon.com/aws-backup/latest/devguide/whatisbackup.html)
- [AWS MGN](https://docs.aws.amazon.com/mgn/latest/ug/what-is-application-migration-service.html)
- [AWS DRS](https://docs.aws.amazon.com/drs/latest/userguide/what-is-drs.html)
- [AWS Well-Architected Framework](https://docs.aws.amazon.com/wellarchitected/latest/framework/welcome.html)

**Keep service mappings conceptual; verify current support, pricing, service availability and migration tools using official AWS documentation before decisions.**
