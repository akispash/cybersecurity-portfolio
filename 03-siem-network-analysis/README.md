# Project 3: SIEM Threat Detection & Network Packet Analysis

## Scenario
To detect network intrusions and brute-force attacks in real time, I analyzed raw packet captures (`tcpdump` / Wireshark) and configured custom Intrusion Detection System (IDS) rules alongside SIEM log searches to correlate malicious traffic.

## Tools & Concepts Used
- **Tools:** Splunk, Google SecOps (Chronicle), Suricata (IDS), Wireshark, tcpdump
- **Core Concepts:** Packet Inspection (TCP/IP, DNS, HTTP), IDS Rule Syntax, SIEM Querying, Alert Triage.

## Key Tasks Performed
1. **Packet Capture Analysis:** Inspected anomalous SYN flood and port-scanning traffic using `tcpdump` filters and Wireshark protocol hierarchies.
2. **Suricata IDS Rule Creation:** Authored signature rules to alert on unauthorized outbound DNS requests and suspicious HTTP user-agents.
3. **SIEM Log Correlation:** Queried firewall and authentication logs in Splunk to trace the source IP of brute-force SSH attempts and verify containment.
