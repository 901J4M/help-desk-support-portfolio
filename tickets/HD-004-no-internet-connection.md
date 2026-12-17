# HD-004: No Internet Connection

## Ticket Information

- **Ticket ID:** HD-004
- **Category:** Networking
- **Priority:** High
- **Environment:** Windows 10 Pro (Simulated Office Environment)
- **Status:** Resolved
- **Type:** Simulated Support Scenario

## Issue Description

An employee reported that their computer could connect to the company Wi-Fi network but could not access the internet. Websites and online applications would not load.

Other employees were able to access the internet normally.

## Troubleshooting Steps

| Step | Action                                                                     | Result                                                                         |
| ---- | -------------------------------------------------------------------------- | ------------------------------------------------------------------------------ |
| 1    | Checked router indicator lights.                                           | Router displayed a solid green light with no visible warning indicators.       |
| 2    | Asked whether other employees could access the internet.                   | Other employees' computers were working normally.                              |
| 3    | Checked available wireless networks.                                       | Only the company's approved Wi-Fi network was available.                       |
| 4    | Checked Windows Wi-Fi connection status.                                   | Computer was connected but displayed "No Internet, secured."                   |
| 5    | Ran `ipconfig` in Command Prompt.                                          | IPv4 address began with 169.254, and Default Gateway was blank.                |
| 6    | Ran `ipconfig /release` and `ipconfig /renew`.                             | Windows could not contact the DHCP server.                                     |
| 7    | Ran `ipconfig /flushdns`, `netsh winsock reset`, and `netsh int ip reset`. | Commands completed, but connectivity was not restored after restarting.        |
| 8    | Inspected the wireless adapter in Device Manager.                          | Adapter appeared normally with no warning symbol.                              |
| 9    | Disabled and re-enabled the wireless adapter.                              | Computer reconnected to Wi-Fi, but internet access remained unavailable.       |
| 10   | Checked the DHCP Client service in Windows Services.                       | Service was running with Startup type set to Automatic.                        |
| 11   | Compared the computer's IP configuration with a coworker's computer.       | Coworker's computer had a valid IP address and default gateway.                |
| 12   | Escalated the DHCP issue to the IT administrator.                          | Administrator identified and corrected a DHCP reservation/configuration issue. |
| 13   | Renewed the employee's IP configuration.                                   | Computer received a valid IP address and restored internet access.             |

## Findings

- Other computers on the company network had internet access.
- The affected computer was connected to Wi-Fi but could not access the internet.
- The computer received an APIPA address beginning with 169.254.
- The Default Gateway field was blank.
- The DHCP Client service was running and configured to start automatically.
- The computer could not contact the DHCP server to obtain a valid IP configuration.
- The IT administrator identified a DHCP reservation/configuration issue.

## Root Cause

A DHCP reservation/configuration issue prevented the affected computer from obtaining a valid IP address and network configuration.

Windows assigned an Automatic Private IP Addressing (APIPA) address instead.

## Resolution

The IT administrator corrected the DHCP reservation/configuration issue. The employee then ran `ipconfig /release` and `ipconfig /renew` to obtain updated network settings.

The computer received a valid IPv4 address, subnet mask, and default gateway.

## Final Outcome

**Resolved.** The employee successfully reconnected to the internet and was able to access websites and online applications.
