# Security Incident Report Template

## 1. Incident Summary
- **Incident ID:** INC-2026-001
- **Date & Time Detected:** YYYY-MM-DD HH:MM UTC
- **Severity Level:** High / Critical
- **Incident Type:** Phishing / Malware Execution
- **Lead Analyst:** Chrysovalantis Paschalidis

## 2. Affected Assets & Accounts
- **Host(s):** WORKSTATION-042 (`10.10.25.18`)
- **User Account(s):** `j.doe@organization.com`
- **Data Classification:** Internal / Confidential

## 3. Timeline of Events
- **08:14 UTC:** Malicious email with macro-enabled attachment bypassed email gateway.
- **08:19 UTC:** User opened attachment; PowerShell spawned an outbound connection to suspicious IP `203.0.113.45`.
- **08:22 UTC:** SIEM triggered high-severity alert (`Suspicious PowerShell Execution`).
- **08:25 UTC:** Host isolated from corporate VLAN via EDR containment.

## 4. Containment, Eradication & Recovery Actions
- Isolated endpoint `WORKSTATION-042` from the network.
- Reset user credentials and revoked active session tokens.
- Blocked destination IP `203.0.113.45` and file hash at perimeter firewall/EDR.
- Re-imaged workstation from clean baseline and verified normal operation.

## 5. Lessons Learned & Recommendations
- Tighten email attachment filtering rules for macro-enabled Office documents.
- Enforce PowerShell Constrained Language Mode across standard user endpoints.
- Conduct targeted phishing simulation and awareness training.
