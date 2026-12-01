# Windows Brute Force Detection & Investigation

## Project Overview
This project demonstrates a basic Security Operations Center (SOC) investigation of repeated failed login attempts on a Windows 11 virtual machine.

The objective was to identify suspicious authentication activity using Windows Security Event Logs and PowerShell.

## Lab Environment
- Operating System: Windows 11 VM
- Virtualization: VMware Workstation
- Tools: Windows Event Viewer and PowerShell
- Test Account: Agent1

## Security Event IDs Investigated
- **4625:** Failed logon
- **4624:** Successful logon

## Investigation Findings

| Parameter | Observation |
|---|---|
| Account | Agent1 |
| Failed login events detected | 11 |
| Failed event ID | 4625 |
| Successful event ID | 4624 |
| Logon Type | 2 - Interactive |
| Source IP observed | 127.0.0.1 |

A successful login for Agent1 was also observed at approximately 17:02:20.

## Detection Method
A PowerShell script was created to:
- Retrieve Windows Security Event ID 4625.
- Extract account names, source IP addresses and logon types.
- Group failed login events by account.
- Flag accounts with five or more failures among the latest 500 events.

## Analysis
Multiple failed login attempts against the same account are consistent with password-guessing behaviour.

The activity was generated through a controlled local lab simulation. The observed address 127.0.0.1 is a loopback address. This investigation does not establish an external attack.

## Recommendations
- Monitor repeated failed authentication attempts.
- Correlate failed and successful login events.
- Investigate unusual source addresses.
- Apply account lockout policies.
- Enable multi-factor authentication where possible.

## Project Files

- [PowerShell Detection Script](Scripts/detect-failed-logins.ps1)
- [Incident Investigation Report](Investigation/Incident-Report.md)
- [Screenshots and Evidence](Screenshots/)

## Project Structure

```text
SOC-Brute-Force-Detection/
├── README.md
├── Scripts/
│   └── detect-failed-logins.ps1
├── Screenshots/
│   ├── 01-failed-login-events.png
│   ├── 02-successful-login-event.png
│   ├── 03-failed-login-details.png
│   ├── 04-agent1-login-details.png
│   └── 05-powershell-analysis-and-detection.png
└── Investigation/
    └── Incident-Report.md
```

## Learning Outcomes
- Windows Security Event Log analysis
- Authentication monitoring
- PowerShell scripting
- Basic brute-force detection concepts
- SOC investigation documentation

**Note:** This is a beginner-level controlled lab project for educational purposes, not a production detection system.
