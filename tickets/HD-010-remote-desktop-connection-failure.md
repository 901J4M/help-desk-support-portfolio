# HD-010: Remote Desktop Connection Failure

**Status:** Resolved  
**Priority:** Medium  
**Category:** Remote Access / Windows Networking  
**Environment:** Windows 10 Pro

## Issue Summary

An employee reported being unable to connect to their office computer using Remote Desktop Connection (RDP).

The employee received an error indicating that the remote computer could not be reached.

## Troubleshooting Performed

### 1. Verified Network Connectivity
- Confirmed the employee had an active internet connection.
- Asked the employee to verify they could access other websites.
- Confirmed general internet connectivity was working.

### 2. Verified Remote Computer Availability
- Confirmed the destination computer was powered on.
- Verified the correct computer name was being used.
- Tested network connectivity to the destination computer.

### 3. Checked Remote Desktop Configuration
- Verified Remote Desktop was enabled on the destination computer.
- Confirmed the user was authorized to connect remotely.
- Reviewed the Windows Firewall configuration.

### 4. Identified Firewall Issue
- Determined that the Remote Desktop connection was being blocked by a firewall rule.
- Escalated the configuration change to an authorized IT administrator.

### 5. Verified Resolution
- IT administrator corrected the firewall configuration.
- Retested the Remote Desktop connection.
- Confirmed the employee could successfully access the remote computer.

## Root Cause

A Windows Firewall configuration prevented the incoming Remote Desktop connection.

## Resolution

An authorized IT administrator corrected the firewall rule and restored Remote Desktop connectivity.

**Final Status:** Resolved

## Skills Demonstrated
- Remote Desktop Protocol (RDP)
- Windows Firewall
- Network Connectivity Troubleshooting
- Remote Access Configuration
- User Permissions
- IT Escalation Procedures
- Technical Documentation

**Scenario Type:** Simulated Help Desk Practice
