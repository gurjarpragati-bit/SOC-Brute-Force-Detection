# Windows Brute Force Attack Detection & Investigation

## Project Overview

This project demonstrates a controlled simulation and investigation of repeated failed Windows login attempts using Windows Security Event Logs and PowerShell.

The objective was to identify suspicious authentication activity, examine relevant security events, and practise basic SOC investigation techniques.

## Lab Environment

- Operating System: Windows 11 Virtual Machine
- Tool: Windows Event Viewer
- Scripting: PowerShell
- Log Source: Windows Security Logs

## Event IDs Investigated

| Event ID | Description |
|---|---|
| 4625 | Failed login attempt |
| 4624 | Successful login |

## Practical Investigation

1. Enabled Windows logon auditing.
2. Generated controlled failed login attempts against a test account named Agent1.
3. Examined Event ID 4625 in Windows Event Viewer.
4. Investigated a successful login using Event ID 4624.
5. Used PowerShell to extract account names, timestamps, source IP addresses, and logon types.
6. Created a detection script to identify accounts with at least five failed login events among the latest 500 events.

## Investigation Findings

- Test account: Agent1
- Failed login events detected by the script: 11
- Event ID: 4625
- Logon Type: 2 (Interactive)
- Source IP observed: 127.0.0.1 (local machine)
- A later successful Agent1 login was also observed.

The repeated failures are consistent with password-guessing behaviour in this controlled local simulation. They do not establish an external attack.

## Detection Script

`Scripts/detect-failed-logins.ps1`

The script extracts failed authentication event details and groups events by account. It flags accounts with five or more failures.

**Limitation:** This basic script does not yet correlate events by source IP or a defined time window.

## Skills Demonstrated

- Windows Security Event Log Analysis
- Event IDs 4624 and 4625
- PowerShell scripting
- Authentication monitoring
- Basic suspicious activity detection
- SOC investigation and documentation

## Project Outcome

Completed as a hands-on project during my SOC Analyst learning journey to develop foundational skills in Windows security monitoring and incident investigation.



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

│   ├── 04-agent1-login-details.png
│   └── 05-powershell-analysis-and-detection.png
└── Investigation/
    └── Incident-Report.md
''''

