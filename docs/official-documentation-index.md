# Official Documentation and Primary-Source Index

[Main README](../README.MD) · [Topic Navigator](knowledge-library-index.md) · [Progress Tracker](learning-progress.md)

**Purpose:** Curated starting links to primary documentation, specifications and project-maintained docs. We **link to** authoritative materials instead of copying entire vendor documentation or hosting stale PDFs.

**Curation date:** 25 December 2026. A curated URL is a source recommendation, **not** a claim that every linked page has been exhaustively audited or that a particular feature/version is current. Review change logs, supported versions and costs before practical deployments.

## Cloud architecture, governance and reliability

| Area | Official documentation | Why use it |
| --- | --- | --- |
| Microsoft Azure | [Azure documentation](https://learn.microsoft.com/en-us/azure/) | Service docs and operations |
| Azure architecture | [Azure Architecture Center](https://learn.microsoft.com/en-us/azure/architecture/) | Reference architectures and patterns |
| Azure architecture review | [Azure Well-Architected Framework](https://learn.microsoft.com/en-us/azure/well-architected/) | Reliability, security, cost, operations |
| Azure adoption | [Cloud Adoption Framework](https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/) | Landing zones, governance, organizational planning |
| AWS | [AWS documentation](https://docs.aws.amazon.com/) | AWS services and operations |
| AWS architecture | [AWS Architecture Center](https://aws.amazon.com/architecture/) | AWS design patterns |
| AWS architecture review | [AWS Well-Architected](https://docs.aws.amazon.com/wellarchitected/) | Architectural trade-offs and reviews |
| Google Cloud | [Google Cloud documentation](https://cloud.google.com/docs) | GCP services and platform fundamentals |
| Google Cloud architecture | [Google Cloud Architecture Framework](https://cloud.google.com/architecture/framework) | Security, operations and reliability patterns |
| Cloud-native landscape | [CNCF projects](https://www.cncf.io/projects/) | Discover cloud-native technologies and maturity |

## Azure infrastructure, Windows, migration and networking

| Area | Official documentation | Why use it |
| --- | --- | --- |
| Azure Virtual Machines | [Azure VMs](https://learn.microsoft.com/en-us/azure/virtual-machines/) | Compute, images, disks, troubleshooting |
| Virtual networks | [Azure Virtual Network](https://learn.microsoft.com/en-us/azure/virtual-network/) | VNets, subnets, peering, NSGs and routes |
| Private networking | [Azure Private Link](https://learn.microsoft.com/en-us/azure/private-link/) | Private endpoints, DNS architecture |
| Storage | [Azure Storage](https://learn.microsoft.com/en-us/azure/storage/) | Blobs, Files, disks and authorization |
| Monitoring | [Azure Monitor](https://learn.microsoft.com/en-us/azure/azure-monitor/) | Logs, metrics, alerting, troubleshooting |
| Identity | [Microsoft Entra](https://learn.microsoft.com/en-us/entra/) | Authentication and identity |
| Governance | [Azure Policy](https://learn.microsoft.com/en-us/azure/governance/policy/) | Configuration compliance |
| Backup | [Azure Backup](https://learn.microsoft.com/en-us/azure/backup/) | Vaults, protection and restore |
| Migration | [Azure Migrate](https://learn.microsoft.com/en-us/azure/migrate/) | Discovery, assessment and server migration |
| DR | [Azure Site Recovery](https://learn.microsoft.com/en-us/azure/site-recovery/) | Replication, recovery plans and failover |
| Windows Server | [Windows Server](https://learn.microsoft.com/en-us/windows-server/) | OS, AD, security and management |
| PowerShell | [PowerShell](https://learn.microsoft.com/en-us/powershell/) | Language, modules, troubleshooting |
| Azure PowerShell | [Az PowerShell modules](https://learn.microsoft.com/en-us/powershell/azure/) | Azure automation |

## Automation, IaC, CI/CD, Linux, containers

| Area | Official documentation | Why use it |
| --- | --- | --- |
| Git | [Git reference and book](https://git-scm.com/doc) | Branching, commits and recovery |
| GitHub | [GitHub Docs](https://docs.github.com/) | PR, branch policies and automation |
| GitHub Actions | [GitHub Actions](https://docs.github.com/en/actions) | Workflow jobs, runners and security |
| Azure DevOps | [Azure DevOps](https://learn.microsoft.com/en-us/azure/devops/) | Repos, boards, pipelines |
| Terraform | [HashiCorp Terraform](https://developer.hashicorp.com/terraform/docs) | Providers, modules, plan, state |
| Bicep | [Azure Bicep](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/) | Native Azure IaC |
| Docker | [Docker Docs](https://docs.docker.com/) | Images, containers, builds, Compose |
| Kubernetes | [Kubernetes Concepts](https://kubernetes.io/docs/concepts/) | Pods, deployments, services, networking |
| Helm | [Helm Docs](https://helm.sh/docs/) | Package and release management |
| Linux | [Linux kernel docs](https://docs.kernel.org/) | Kernel reference; also consult your distribution docs |
| Ubuntu Server | [Ubuntu Server documentation](https://documentation.ubuntu.com/server/) | Linux server administration |
| Ansible | [Ansible documentation](https://docs.ansible.com/) | Configuration automation |
| Jenkins | [Jenkins documentation](https://www.jenkins.io/doc/) | CI/CD administration |
| Prometheus | [Prometheus docs](https://prometheus.io/docs/) | Metrics monitoring |
| Grafana | [Grafana docs](https://grafana.com/docs/) | Observability dashboards |
| OpenTelemetry | [OpenTelemetry docs](https://opentelemetry.io/docs/) | Traces, metrics and logs |
| OWASP | [OWASP projects](https://owasp.org/projects/) | Secure application and API practices |

## Data engineering and databases

| Area | Official documentation | Why use it |
| --- | --- | --- |
| Azure Databricks | [Azure Databricks](https://learn.microsoft.com/en-us/azure/databricks/) | Workspace, compute, SQL, Unity Catalog |
| Apache Spark | [Apache Spark Docs](https://spark.apache.org/docs/latest/) | Distributed data processing |
| Delta Lake | [Delta Lake Docs](https://docs.delta.io/) | Transactional tables and lakehouse |
| Azure Data Factory | [Azure Data Factory Docs](https://learn.microsoft.com/en-us/azure/data-factory/) | Data integration and orchestration |
| Azure Synapse | [Azure Synapse Analytics](https://learn.microsoft.com/en-us/azure/synapse-analytics/) | Existing Synapse workloads and analytics |
| Microsoft Fabric | [Microsoft Fabric docs](https://learn.microsoft.com/en-us/fabric/) | Analytics and integrated data workflows |
| PostgreSQL | [PostgreSQL documentation](https://www.postgresql.org/docs/) | Relational data fundamentals |
| Python | [Python documentation](https://docs.python.org/3/) | Programming foundations |
| pandas | [pandas documentation](https://pandas.pydata.org/docs/) | Data manipulation |
| SQL concepts | [Microsoft SQL documentation](https://learn.microsoft.com/en-us/sql/) | Relational queries and database operations |

## AI, ML, LLMs, RAG, agents and evaluation

| Area | Primary documentation | Why use it |
| --- | --- | --- |
| ML foundations | [scikit-learn](https://scikit-learn.org/stable/user_guide.html) | Model training/evaluation fundamentals |
| Deep learning | [PyTorch](https://pytorch.org/docs/stable/index.html) | Tensors, autograd, neural models |
| Deep learning | [TensorFlow](https://www.tensorflow.org/guide) | Model building and serving ecosystem |
| Transformer models | [Hugging Face Transformers](https://huggingface.co/docs/transformers/index) | Model architectures and inference |
| Datasets | [Hugging Face Datasets](https://huggingface.co/docs/datasets/) | Data processing for ML |
| Azure AI | [Microsoft Foundry documentation](https://learn.microsoft.com/en-us/azure/ai-foundry/) | AI apps, model/catalog and platform features; product naming evolves |
| Retrieval / RAG | [Azure AI Search](https://learn.microsoft.com/en-us/azure/search/) | Indexing, vector/hybrid search, retrieval |
| AWS AI | [Amazon Bedrock](https://docs.aws.amazon.com/bedrock/) | Foundation models and generative AI |
| AWS ML | [Amazon SageMaker AI](https://docs.aws.amazon.com/sagemaker/) | Managed ML workflows |
| GCP AI | [Vertex AI](https://cloud.google.com/vertex-ai/docs) | Google Cloud AI and ML services |
| Model APIs | [OpenAI API](https://platform.openai.com/docs/) | Model usage, tools and eval guidance |
| RAG frameworks | [LangChain](https://docs.langchain.com/) | LLM application composition |
| Agent orchestration | [LangGraph](https://docs.langchain.com/oss/python/langgraph/overview) | Stateful agent workflows |
| Agent tooling | [Model Context Protocol](https://modelcontextprotocol.io/docs/) | Tool/resource integration specification |
| Vector search | [FAISS](https://github.com/facebookresearch/faiss) | Similarity-search library |
| Vector database | [Chroma](https://docs.trychroma.com/) | Vector storage/retrieval |
| ML lifecycle | [MLflow](https://mlflow.org/docs/latest/) | Experiments, tracking, model lifecycle |
| AI application security | [OWASP GenAI Security](https://genai.owasp.org/) | LLM and agent security risks |
| AI risk management | [NIST AI RMF](https://www.nist.gov/itl/ai-risk-management-framework) | AI governance and risk controls |
| Model documentation | [Hugging Face Hub Docs](https://huggingface.co/docs/hub/) | Models, cards, datasets and provenance |

## Source-quality policy

1. **Primary:** Official vendor documentation, maintained OSS project docs, standards bodies and primary specs.
2. **Secondary:** Trusted architecture articles and labs, clearly labelled non-official.
3. **Community:** Good for practical insights; validate examples and version requirements before incorporating.
4. Record **checked date, supported versions, and known limitations** in topic guides whenever the information may change.
5. Do not mirror copyrighted books, proprietary training courses, or entire vendor manuals into this repository.
6. Prefer links and your own summarized explanations, diagrams, lab results and interview questions.

## Document selection priorities

- **Core now:** Azure Architecture Center, Azure VMs, Virtual Network/Private Link, Windows Server, Azure Backup, Azure Migrate, PowerShell, Git.
- **Next stage:** Terraform, Azure DevOps, GitHub Actions, Docker, Kubernetes, observability and security.
- **Architecture/AI later:** Azure Well-Architected, AWS Well-Architected, Python, Databricks, Foundry, AI Search, OpenAI, Bedrock, PyTorch, Hugging Face, LangGraph, MCP and AI risk management.

Do not study every linked document in parallel. The index exists for **lookup and verification**, not a mandatory reading backlog.
