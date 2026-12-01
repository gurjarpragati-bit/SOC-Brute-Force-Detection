
# SOC Incident Investigation Report

## 1. Incident Title
Windows Repeated Failed Login Attempts Investigation

## 2. Objective
To identify and investigate repeated failed login attempts using Windows Security Event Logs and PowerShell.

## 3. Lab Environment
- Operating System: Windows 11 VM
- Account investigated: Agent1
- Log source: Windows Security
- Tools: Event Viewer and PowerShell

## 4. Investigation Details

The investigation focused on two Windows Security Event IDs:

- Event ID 4625: Failed logon
- Event ID 4624: Successful logon

Controlled incorrect password attempts were generated against the Agent1 test account.

## 5. Findings

| Parameter | Observation |
|---|---|
| Account | Agent1 |
| Failed login events | 11 |
| Failed event ID | 4625 |
| Successful event ID | 4624 |
| Logon Type | 2 - Interactive |
| Source IP observed | 127.0.0.1 |

A later successful login for Agent1 was also observed at approximately 17:02:20.

## 6. Analysis

Multiple failed login attempts against the same account are consistent with password-guessing behaviour.

The observed source address, 127.0.0.1, indicates local loopback activity. The activity was generated as part of a controlled lab simulation.

The evidence does not establish an external attack or prove that the successful login was directly related to the failed attempts.

## 7. Detection Method

A PowerShell script was used to:
- Retrieve Event ID 4625 events.
- Extract account names, source IP addresses and logon types.
- Group failed login events by account.
- Identify accounts with five or more failures among the latest 500 events.

## 8. Recommendations

- Monitor repeated authentication failures.
- Correlate failed and successful login events.
- Investigate unusual source addresses.
- Apply account lockout policies.
- Enable multi-factor authentication where possible.

## 9. Conclusion

This project demonstrated basic Windows authentication monitoring, event log analysis, PowerShell-based detection and SOC investigation documentation.

The controlled simulation provided practical experience identifying repeated failed login activity.

