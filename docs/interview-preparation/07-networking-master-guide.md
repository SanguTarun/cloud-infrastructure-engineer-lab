# 07 — Networking Master Guide: Fundamentals to Advanced Troubleshooting

**Single home for networking concepts across on-premises, Azure, AWS and data platforms.** Provider-specific service architecture is in [08 AWS Guide](08-aws-complete-guide-for-azure-engineers.md) and [09 Databricks](09-databricks-platform-and-operations.md).

## How to use
For every concept memorize **definition → purpose → traffic path → one diagnostic command → one failure**. Study one section at a time rather than revising all sections daily.

## 1 — OSI and TCP/IP

| OSI layer | Responsibility | Example | Typical check |
|---|---|---|---|
| 7 Application | Application protocol | HTTP, DNS query | HTTP status, app logs |
| 6 Presentation | Formatting/encryption | TLS data representation | TLS negotiation |
| 5 Session | Session coordination | Session state | Timeouts, state |
| 4 Transport | Ports and transport | TCP/UDP 443 | TCP handshake, firewall |
| 3 Network | IP addressing and routing | IPv4/IPv6, ICMP | Route table, traceroute |
| 2 Data link | Local frame delivery | MAC, Ethernet | Neighbor/ARP |
| 1 Physical | Transmission media | Cable, radio | Link state |

**TCP/IP practical model:** Application → Transport → Internet → Link. The OSI model is a learning framework; real protocols do not always map neatly one-to-one.

### Q — TCP versus UDP?
TCP provides ordered reliable byte-stream delivery with connection state; UDP sends independent datagrams without built-in delivery guarantees. HTTP/3 uses QUIC over UDP to supply additional reliability/security at a higher layer.

### TCP handshake
SYN → SYN-ACK → ACK. A SYN timeout can indicate routing/firewall/host issues; a connection refused usually means the endpoint actively rejected a connection, often because no listener exists or a firewall rejected it. Don't equate the two.

### Important ports to recognize
22 SSH; 53 DNS (TCP/UDP); 80 HTTP; 123 NTP (UDP); 443 HTTPS; 445 SMB; 3389 RDP; 1433 default SQL Server (actual ports may differ). Restrict access and check real application configuration.

## 2 — IPv4, subnetting and CIDR

**IPv4:** 32-bit address; CIDR /24 means 24 network bits and 8 host bits. For common IPv4 subnets, a /24 has 256 total addresses; traditional hosts use 254 after network and broadcast (cloud-provider reservations can differ).

| Prefix | Addresses in block | Common subnet mask |
|---|---:|---|
| /16 | 65,536 | 255.255.0.0 |
| /24 | 256 | 255.255.255.0 |
| /26 | 64 | 255.255.255.192 |
| /27 | 32 | 255.255.255.224 |
| /28 | 16 | 255.255.255.240 |

**Example:** 10.20.4.0/26 ranges from 10.20.4.0 through 10.20.4.63. Traditional usable endpoints 10.20.4.1–10.20.4.62.

**Private IPv4:** 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16. Private IP does not itself guarantee security.

**Interview:** “Can VNet A 10.1.0.0/16 and VNet B 10.1.5.0/24 be directly peered?” Overlap generally prevents straightforward VNet peering; redesign addresses or use supported translation architectures.

## 3 — Address resolution and routing

### DNS flow
Client resolver → recursive resolver → authoritative answer (possibly via cache). Record types: A/AAAA, CNAME, MX, TXT, NS, PTR, SRV. TTL controls caching behavior; not immediate forced refresh.

**Symptoms:**
- Works by IP, fails by name → DNS likely.
- Resolves name, TCP times out → connectivity or service likely.
- Resolves private service to public IP → check private DNS integration, resolver path and split-horizon settings.

**Commands (Windows PowerShell):**
\`\`\`powershell
Resolve-DnsName storageaccount.blob.core.windows.net
Test-NetConnection example.com -Port 443
ipconfig /all
route print
tracert example.com
Get-NetTCPConnection
\`\`\`

**Commands (Linux):**
\`\`\`bash
ip addr
ip route
dig example.com
nslookup example.com
curl -v https://example.com
ss -tulpn
traceroute example.com
\`\`\`
Use commands only in permitted networks. Traceroute/ICMP may be blocked even when the service is healthy.

### Routing
A route table selects the next hop, usually by **longest-prefix match**. Understand local routes, default route 0.0.0.0/0, effective routes, UDRs, BGP learned routes, transit hubs, asymmetric routing, NAT and firewalls.

**Packet path to verify:** Client → DNS → local route → VPN/Internet/peering → cloud subnet → NSG/security group → host firewall → listener → application dependencies → response path.

## 4 — Firewalls, segmentation and access control

**Stateful firewall:** Tracks established flows, allowing return traffic according to state. **Stateless rule filtering:** Independently evaluates directions; egress/return ports may need separate allowance.

**NSG / security group:** Cloud traffic filters; semantics differ by provider.  
**NVA / managed firewall:** Central inspection/policy enforcement.  
**RBAC / IAM:** Authorization to resources or operations—not packet filtering.  
**WAF:** Inspects web HTTP(S) requests for application-layer attacks.  
**TLS:** Protects data in transit; validate certificate trust, hostname, protocols and cipher policy.

**Zero-trust principle:** Do not equate being “inside the VNet” with being authorized. Verify identity, device/workload posture and least privilege.

## 5 — Network address translation and Internet access

- **SNAT:** Changes source address, often for outbound access.
- **DNAT:** Changes destination address, often for inbound publishing.
- **NAT gateway:** Usually managed outbound translation; details vary by platform.
- **Public IP:** Enables global routing but still needs valid routes, listener and firewall rules.
- **Proxy:** Application-aware intermediary; forward proxy is client-side egress, reverse proxy fronts a server.
- **Load balancer:** Distributes traffic across healthy backends. Layer 4 versus Layer 7 selection depends on protocol, TLS, routing and affinity needs.

## 6 — Cloud networking common model

1. Define non-overlapping address spaces.
2. Choose network and subnet layout.
3. Apply route tables and segmentation.
4. Design ingress and egress.
5. Design private service connectivity and DNS.
6. Connect on-premises with VPN or dedicated private circuit as needed.
7. Enable monitoring, flow logs and health checks.
8. Validate from the **actual source workload**.

For Azure: VNet, subnet, NSG, UDR, NAT Gateway, Azure Firewall, peering, VPN Gateway, ExpressRoute, Application Gateway, Load Balancer, Private Link and private DNS. For AWS: service equivalents are introduced in [08](08-aws-complete-guide-for-azure-engineers.md).

## Private Endpoint Deep Dive

### Define it in 20 seconds
A **private endpoint** is a network interface with a private IP address in your VNet connecting to a supported service through Azure Private Link. It allows clients to reach that service privately **when DNS, routing and authorization are correctly configured**.

### Simplified architecture
\`\`\`text
VM / client
   │ 1. DNS lookup for storageaccount.blob.core.windows.net
   ▼
DNS resolver / private zone (privatelink.blob.core.windows.net)
   │ 2. Resolve to private-endpoint IP, e.g. 10.20.1.7
   ▼
VNet route and security controls
   │ 3. TCP 443 connection
   ▼
Private Endpoint (10.20.1.7)
   │ 4. Private Link to supported service
   ▼
Storage service (data access still needs identity/SAS/RBAC)
\`\`\`
The private endpoint does **not** automatically grant Blob data-plane permission.

### End-to-end configuration checklist
1. Confirm the exact service and supported subresource (for Storage, blob versus file versus dfs matters).
2. Create/approve private endpoint in an appropriate subnet and VNet.
3. Integrate the correct private DNS zone and VNet links; for hybrid access configure the appropriate conditional forwarding/resolver solution.
4. Test name resolution from the actual client: hostname should resolve to the intended private IP along that path.
5. Check UDRs/effective routes and network/firewall rules.
6. Verify connectivity to expected protocol/port.
7. Check service authentication, authorization and service-level settings.
8. Close or restrict public access according to policy **after** testing required private access.

### Interview drill — private endpoint created; access denied
**Question:** “VM resolves the hostname to 10.20.1.7 but receives HTTP 403. What next?”  
**Answer:** “403 means the service was reached but access was denied. I inspect identity/SAS permissions, storage account policy/firewall settings, request endpoint and client logs. I do not assume it's just NSG because DNS and TCP appear to work.”  
**Follow-up:** “DNS resolves to public IP instead?” → Investigate private zone, client resolver, VNet links, on-prem conditional forwarding and caches.  
**Follow-up:** “TCP connection times out?” → Check routes, NSG, firewall/NVA, endpoint IP/subnet and service path.

### Private Endpoint versus Service Endpoint
Private Endpoint provides a private IP entrypoint in the VNet through Private Link; a service endpoint extends VNet identity to supported Azure services while the service continues to use its public endpoint. Feature availability and service behavior differ.

## 7 — Hybrid networks, DNS and resiliency

**VPN:** Encrypted tunnel over public infrastructure; validate IKE/IPsec parameters, routes, address overlaps, tunnel health and BGP where used.  
**ExpressRoute / Direct Connect:** Private connectivity services (not necessarily encryption by default); design redundancy and failover.  
**BGP:** Dynamic route advertisement between network domains.  
**DNS cutover:** Use planned TTL, resolver path, propagation testing and rollback.  
**High availability:** Multiple links/zones/instances do not help if one shared DNS or identity dependency fails.

## 8 — Troubleshooting decision tree

\`\`\`text
What fails?
 ├─ Name lookup → DNS records, resolver, private zone link, cache
 ├─ Ping only → ICMP may be blocked; test real application port
 ├─ TCP timeout → route, security, firewall, endpoint/listener
 ├─ Connection refused → process/port or explicit reject
 ├─ TLS handshake → certificates, SNI, TLS versions and proxy
 ├─ HTTP 401/403 → authentication/authorization or policy
 ├─ HTTP 502/504 → proxy/gateway/upstream health/timeouts
 └─ Intermittent → load, SNAT ports, DNS caching, asymmetric paths, failover
\`\`\`

## 9 — Master interview Q&A

**Q1:** Explain OSI with an RDP failure.  
**A:** DNS/name resolution (L7), TCP 3389 handshake (L4), IP route (L3), local link (L2), then RDP/NLA/guest policy/application.

**Q2:** What is a route table?  
**A:** A set of prefixes and next hops determining where a packet goes; use longest-prefix matching and verify the **return** path.

**Q3:** NSG versus IAM?  
**A:** Network packet policy versus operation/data authorization.

**Q4:** What is CIDR?  
**A:** Prefix-length address notation representing a network block; e.g. /24 includes 256 IPv4 addresses before provider reservations.

**Q5:** Why do you test port 443 instead of only ping?  
**A:** ICMP is distinct from HTTPS; ping success is not proof of a healthy TLS/application connection.

**Q6:** What's the risk of overlapping on-prem and cloud address space?  
**A:** Ambiguous routing and constraints on peering/hybrid connectivity; address planning must precede migration.

**Q7:** Explain public versus private endpoints.  
**A:** Publicly routable endpoint versus a private-IP path; authorization and security must still be configured in either case.

**Q8:** What is split-horizon DNS?  
**A:** Different DNS answers for the same name depending on query path/view—common in private endpoint and hybrid setups.

**Q9:** How would you isolate 502?  
**A:** Gateway route, upstream DNS/connectivity, healthy targets, certificates, backend port, timeouts and application logs.

**Q10:** What is an ephemeral port?  
**A:** A temporary client-side source port used for connections; many simultaneous outbound connections can exhaust SNAT capacity.

**Q11:** VNet peering versus VPN?  
**A:** Peering connects supported VNets over provider backbone; VPN encrypts traffic over a tunnel, commonly hybrid or cross-network.

**Q12:** What if a load balancer shows unhealthy targets?  
**A:** Inspect probe endpoint, protocol/port, route, firewall, backend service availability, instance health and response semantics.

## Revision exercise — 5 minutes
Say aloud: “A VM can ping 10.20.1.7 but HTTPS to storage fails.” List **DNS resolution → port test → route → security → service identity/permissions** without skipping the distinction between transport and authorization.

## Reference URLs (official documentation)
- [Azure Virtual Networks](https://learn.microsoft.com/azure/virtual-network/virtual-networks-overview)
- [Azure Private Endpoint](https://learn.microsoft.com/azure/private-link/private-endpoint-overview)
- [Azure Private Endpoint DNS](https://learn.microsoft.com/azure/private-link/private-endpoint-dns)
- [AWS VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html)

Check current product-specific networking behavior and supported subresources before implementing production changes.
