# 04 — DevOps, Terraform, CI/CD and Cloud Fundamentals

These are **interview concepts to study**, not a statement that each is implemented in this repository. The Terraform and GitHub Actions directories currently contain placeholders.

## A. DevOps and pipelines

### 1. What is DevOps?
**Answer:** A culture and set of engineering practices that improve collaboration between development and operations through automation, fast feedback, observability, and reliable delivery.

### 2. CI versus CD?
**Answer:** CI validates frequent code changes with build/tests/checks. Continuous Delivery prepares verified releases for controlled deployment; Continuous Deployment automatically releases passing changes.

### 3. Typical infrastructure pipeline?
**Answer:** PR trigger → lint/format → static/security scans → `terraform validate` → `terraform plan` → approval → controlled apply → post-deployment checks and monitoring. Separate test and production permissions.

### 4. What is YAML in CI/CD?
**Answer:** A declarative text format used to describe workflow triggers, jobs, steps, dependencies and variables. The actual schema depends on GitHub Actions or Azure Pipelines.

### 5. GitHub Actions versus Azure Pipelines?
**Answer:** Both automate builds, tests and deployment workflows. GitHub Actions uses workflows, jobs and actions associated with GitHub; Azure Pipelines uses pipelines, stages, jobs and tasks and integrates with Azure DevOps. Choose according to organizational governance and toolchain.

### 6. What if a pipeline succeeds but an application fails?
**Answer:** Verify what was actually tested, compare deployment version and runtime configuration, inspect health checks/logs/dependencies, and apply approved rollback or corrective deployment. A green pipeline does not guarantee user-visible application health.

### 7. What is a pipeline artifact?
**Answer:** A stored output such as build packages, reports or compiled assets used for traceable deployment. Its lifecycle differs from a source-code commit.

## B. Terraform interview fundamentals

### 8. What is Infrastructure as Code (IaC)?
**Answer:** Managing infrastructure definitions as version-controlled code so changes can be reviewed, repeated and audited rather than made only through the portal.

### 9. Terraform workflow?
**Answer:** `terraform init` downloads providers/modules and configures backend; `terraform fmt` formats configuration; `terraform validate` checks syntax and schema; `terraform plan` previews changes; `terraform apply` executes approved changes.

### 10. What is Terraform state?
**Answer:** Terraform state maps managed configuration to real infrastructure objects and helps calculate changes. Protect it with approved remote backend controls, locking, access management and backups.

### 11. Terraform variables and tfvars?
**Answer:** Variables define configurable inputs; `.tfvars` files supply values. A `.tfvars` file alone does not describe the resources to create. Do not store credentials in committed tfvars.

### 12. What is drift?
**Answer:** Drift occurs when real infrastructure differs from the expected managed configuration/state, often after manual changes. Detect through plan and audit rather than immediately applying destructive fixes.

### 13. What is a module?
**Answer:** A reusable collection of Terraform configurations that packages infrastructure patterns behind inputs and outputs. Version modules, review dependencies and avoid overcomplicating simple resources.

### 14. `count` versus `for_each`?
**Answer:** `count` creates numbered instances, while `for_each` uses stable collection keys. Use `for_each` when keyed identity is clearer and changes to order should not renumber resources.

### 15. How would you secure Terraform deployment?
**Answer:** Use least-privilege identities, remote state protections, approvals, environment separation, secret-management controls, plan review and logging; avoid printing sensitive values.

## C. Containers and Kubernetes — awareness level

### 16. Docker image versus container?
**Answer:** An image is a packaged filesystem/configuration template. A container is a runtime instance of an image with its own process lifecycle.

### 17. Kubernetes Pod versus Deployment?
**Answer:** A Pod is a scheduling unit containing one or more containers. A Deployment manages desired replica state and controlled rollouts of Pods.

### 18. What is a readiness probe?
**Answer:** It indicates whether a container is ready to receive traffic. A liveness probe indicates whether the container should be restarted. Misconfigured probes can create outages.

### 19. Why does a container restart repeatedly?
**Answer:** Check exit codes, logs, configuration, startup command, resources, probes, secrets and dependencies before changing replica counts.

## D. Basic networking and operations integration

### 20. DNS resolution versus network connectivity?
**Answer:** Name resolution translates hostname to IP; connectivity depends on valid routing/firewall paths and an available listening service. Test each layer independently.

### 21. What is an HTTP 502?
**Answer:** A gateway/proxy received an invalid or unusable response from an upstream. Check backend health, TLS, DNS, routes, timeouts and gateway logs.

### 22. What should be monitored for an Azure VM service?
**Answer:** Availability, guest CPU/memory/disk, application response time, errors, backup status, security signals and dependency connectivity, with actionable alerts and runbooks.

## E. Positioning your current skills

**Appropriate phrasing:**
> “My focus is Azure infrastructure and Windows operations. I am building automation skills in PowerShell, Git and CI/CD. I can explain Terraform workflow and common pipeline controls; my current public lab has scaffolded Terraform and GitHub Actions areas, and I am expanding hands-on implementation.”

Avoid saying:
> “I implemented production-grade Terraform and CI/CD on Azure using this repository.”

That claim is **not supported by the current tracked files**.

## Reference material

- [Main infrastructure repository](https://github.com/SanguTarun/cloud-infrastructure-engineer-lab)
- [Git recovery training](https://github.com/SanguTarun/azure-repos-gap-closure-lab)
- [Broader DevOps interview reference collection](https://github.com/SanguTarun/devops-cloud-interview-guide)

For tool-specific details such as current supported provider versions, action syntax or service limitations, verify current official vendor documentation before production use.
