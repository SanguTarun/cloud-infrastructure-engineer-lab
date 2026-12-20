# LAB-00 — Migration Environment Preparation

**Date:** 20 December 2026

**Project:** Enterprise Azure Migration and Disaster Recovery

**Objective:** Prepare a simulated on-premises Windows Server workload for migration to Microsoft Azure.

## Host Infrastructure

- Model: Dell Precision 5510
- Processor: Intel Core i5-6440HQ
- Physical cores: 4
- RAM: 32 GB
- Operating system: Windows 11 Pro
- Hypervisor: Microsoft Hyper-V

## Source Virtual Machine

- VM name: ONPREM-SRV-01
- Operating system: Windows Server 2022 Standard Evaluation (Desktop Experience)
- Network: Local Hyper-V lab network
- Application: IIS sample financial services website
- Remote administration: RDP
- Baseline checkpoint: Created
- Environment: Simulated on-premises infrastructure

## Activities Completed

- Hardware and virtualization verification
- Hyper-V enablement
- Windows Server installation
- Server hostname configuration
- IIS installation and website deployment
- DNS resolution verification
- Remote Desktop connectivity verification
- Hyper-V baseline checkpoint creation

## Troubleshooting Experience

### Issue 1: Hyper-V feature verification failed

**Error:** The requested operation requires elevation.

**Cause:** PowerShell was not running with administrator privileges.

**Resolution:** Executed the command from Administrator PowerShell.

### Issue 2: Windows Server installation compatibility error

**Cause:** Selected Upgrade instead of Custom installation while booting from installation media.

**Resolution:** Selected Custom installation and completed a fresh installation.

### Issue 3: Checkpoint-VM command not recognized

**Cause:** Executed a Hyper-V management command inside the guest operating system instead of the physical host.

**Resolution:** Created the checkpoint through Hyper-V Manager on the physical host.

## Interview Questions

**1. What is the difference between a host and a guest?**

The host provides physical computing resources and virtualization services. The guest is a virtual machine running its own operating system and applications.

**2. Why create a baseline before migration?**

A baseline records the original workload configuration and application functionality, allowing engineers to compare the source and migrated environments.

**3. Is a Hyper-V checkpoint a backup?**

No. A checkpoint provides a point-in-time VM state but does not replace an independent backup.

**4. Why validate applications before migration?**

To establish a known working state and distinguish existing application issues from migration-related failures.

**5. Why is DNS important during migration?**

DNS enables name resolution between applications, servers and dependent services. Incorrect DNS configuration can cause connectivity failures after migration.

## Pending Validation

- Business data file count
- SHA256 file integrity report
- HTTPS connectivity
- VM resource configuration confirmation
- Azure subscription activation
- Azure Migrate prerequisites

## Next Activity

MIG-01 — Migration Fundamentals

**Status:** Local environment prepared; final validation pending.
