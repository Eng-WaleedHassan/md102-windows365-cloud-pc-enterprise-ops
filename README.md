# Windows 365 Enterprise Cloud PCs, ANC & Automated Governance (MD-102)

End-to-end Windows 365 Enterprise Cloud PC provisioning with Azure Network Connection (ANC), Conditional Access device filters, automated idle Cloud PC reclamation, and point-in-time restore.

## Architecture Blueprint

![Windows 365 Enterprise Cloud PCs, ANC & Automated Governance (MD-102) Architecture](docs/images/architecture.png)

## Production Deployment Workflow

![Windows 365 Enterprise Cloud PCs, ANC & Automated Governance (MD-102) Deployment Flow](docs/images/deployment-flow.png)

## KSA & Egypt Multi-Site Topology & Governance Matrix

![Windows 365 Enterprise Cloud PCs, ANC & Automated Governance (MD-102) Topology Matrix](docs/images/topology-and-matrix.png)

## Real-World Enterprise Scenario (Saudi Arabia & Egypt)

Delivering dedicated, compliant Windows 11 Enterprise Cloud PCs to remote consultants and branch finance teams in Cairo and Riyadh with Private Azure VNet connectivity (ANC) to on-premises ERP via FortiGate VPN.


## Enterprise IP Addressing & VLAN Allocation Plan (KSA & Egypt)

| Site / Segment | Subnet / CIDR | VLAN | Purpose & Security Zone |
|---|---|---|---|
| **Riyadh HQ — Core Servers & AD** | `10.10.10.0/24` | VLAN 10 | Domain Controllers, AD CS PKI, DNS/DHCP, Management |
| **Riyadh HQ — ERP & App Tier** | `10.10.20.0/24` | VLAN 20 | SQL Always On, VMware vCenter, ERP/SharePoint/RDS |
| **Riyadh HQ — Backup & Storage** | `10.10.30.0/24` | VLAN 30 | Veeam v12 Hardened Linux Immutable Repo, iSCSI/vSAN |
| **Cairo Operations / DR Site** | `10.20.10.0/24` | VLAN 10 | Cairo Local DC, Branch File Sync, Secondary Firewall |
| **Regional Branches (Jeddah/Dammam/Alex)** | `10.30.0.0/16` | VLAN 40 | Branch Users, POS/Kiosk, FortiSwitch/FortiAP SD-Branch |
| **Azure UAE North Hub & Spokes** | `10.100.0.0/16` | Cloud VNet | GatewaySubnet, Azure Firewall, Private Endpoints, AVD |
| **Isolated OT / Medical IoT / Quarantine** | `10.90.0.0/24` | VLAN 90/999 | Zero-Trust Isolated Zone (No Direct Internet Egress) |

## Repository Structure & Notion Workspace Integration

| File Path | Purpose |
|---|---|
| `runbooks/windows365-anc-and-restore-sop.md` | Production script / configuration / runbook for `md102-windows365-cloud-pc-enterprise-ops` |
| `scripts/Audit-Windows365UtilizationAndReclaim.ps1` | Production script / configuration / runbook for `md102-windows365-cloud-pc-enterprise-ops` |
| `notion/Notion-Project-Hub.md` | Ready-to-import Notion Project Hub page (Markdown) |
| `notion/implementation-tasks.csv` | Ready-to-import Notion Task Database (Kanban/Table CSV) |

## Quick-Start Deployment

```bash
git clone https://github.com/Eng-WaleedHassan/md102-windows365-cloud-pc-enterprise-ops.git
cd md102-windows365-cloud-pc-enterprise-ops
```

1. Review and take a complete pre-change backup before applying configurations.
2. Customize site parameters (Riyadh `10.10.0.0/16`, Cairo `10.20.0.0/16`, Azure `uaenorth`) in the scripts/configs above.
3. Run audit/what-if checks first, execute during the Friday `02:00–05:00` maintenance window, and import `notion/` into Notion to track cutover sign-off.

## Author, Services & Direct Contact

**Waleed Abdel Wanis Hassan Hassanin** — *Senior IT Infrastructure & Systems Engineer | Founder of ServaSpace*  
12+ years of hands-on enterprise experience across **Saudi Arabia (Riyadh — Council of Cooperative Societies, 2015–2024; Al Sabiqat Technical Consultant, 2024–Present)** and **Egypt (Cairo — Independent Senior Consultant & Founder of ServaSpace)**.

- **Personal CV & Portfolio Website:** [https://waleedhassan.servaspace.com](https://waleedhassan.servaspace.com) *(Official ATS Executive CV & PDF)*
- **Enterprise IT & Cloud Services:** [https://servaspace.com](https://servaspace.com)
- **WhatsApp (Primary):** [+20 103 7777 823](https://wa.me/201037777823)
- **WhatsApp (Secondary):** [+20 155 44 82 882](https://wa.me/201554482882)
- **LinkedIn:** [https://www.linkedin.com/in/Eng-WaleedHassan](https://www.linkedin.com/in/Eng-WaleedHassan)
- **GitHub:** [https://github.com/Eng-WaleedHassan](https://github.com/Eng-WaleedHassan)
- **Email:** [eng.waleedhassan12@gmail.com](mailto:eng.waleedhassan12@gmail.com)
- **Certifications:** Fortinet NSE 4 FortiOS (2026) | Microsoft SC-300, AZ-104, MD-102 (2026) | Cisco CCNP Enterprise | MCSE (Cloud, Productivity, SharePoint, Server) | MCSA | Veeam & VMware Enterprise Specialist

