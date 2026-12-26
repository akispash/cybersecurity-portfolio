# Project 4: Incident Response & NIST CSF Playbook

## Scenario
When a phishing email bypasses perimeter filters and leads to suspected malware execution on an employee workstation, analysts need a standardized playbook to minimize downtime and prevent lateral movement. This project documents a structured Incident Response (IR) workflow aligned with the **NIST Cybersecurity Framework (CSF)**.

## Incident Response Lifecycle (NIST)

### 1. Preparation
- Maintain updated asset inventories, network baselines, EDR/SIEM telemetry, and verified offline backups.

### 2. Detection & Analysis
- Triage SIEM/EDR alerts (unusual PowerShell execution, outbound C2 connections, hash mismatches).
- Classify incident severity and determine affected hosts and user accounts.

### 3. Containment, Eradication & Recovery
- **Short-Term Containment:** Isolate the infected host from the corporate network via EDR/VLAN quarantine without powering it off (preserving volatile RAM evidence).
- **Eradication:** Revoke compromised credentials, block malicious domains/IPs at the firewall, and remove malicious persistence mechanisms.
- **Recovery:** Re-image the workstation from a clean golden image, restore verified backups, and monitor closely for 72 hours.

### 4. Post-Incident Activity
- Conduct a blameless lessons-learned review, update SIEM detection rules, and deliver targeted phishing awareness training.
