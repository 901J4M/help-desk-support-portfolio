# HD-006: Windows DNS Resolution Failure

**Status:** Escalated to IT  
**Priority:** Medium  
**Category:** Network / DNS  
**Environment:** Windows 10

## Issue Summary

The user reported that their computer showed an active internet connection but could not access websites such as Google and Microsoft.

Other employees were able to access websites normally.

## Troubleshooting Performed

### 1. Verified Network Connectivity

- Confirmed Windows displayed a connected network status.
- Ran `ipconfig`.
- Identified IPv4 address: `192.168.1.105`.
- Identified default gateway: `192.168.1.1`.

### 2. Tested Internet Connectivity

- Ran `ping 8.8.8.8`.
- Received 4 replies with 0% packet loss.
- Confirmed the computer could reach an external IP address.

### 3. Tested DNS Resolution

- Ran `nslookup google.com`.
- DNS request timed out.
- Configured DNS server: `192.168.1.1`.
- Ran `nslookup microsoft.com`.
- DNS request also timed out.

### 4. Tested an External DNS Server

- Ran `nslookup google.com 8.8.8.8`.
- Successfully received DNS results.
- This indicated that DNS queries could succeed using an alternate resolver.

### 5. Cleared DNS Cache

- Ran `ipconfig /flushdns`.
- DNS cache cleared successfully.
- Retested DNS resolution.
- Requests to `192.168.1.1` continued to time out.

### 6. Compared DNS Configuration

- Confirmed other employees could access websites.
- Compared DNS settings with a working employee's computer.
- Working computer used DNS server `192.168.1.10`.
- Affected computer used DNS server `192.168.1.1`.
- IT administrator confirmed `192.168.1.10` is the correct DNS server.

## Findings

The computer had working IP connectivity but could not resolve domain names using its configured DNS server.

The configured DNS address differed from the confirmed network DNS server.

## Resolution / Escalation

- User was not authorized to modify network DNS settings.
- Issue escalated to the IT team.
- Requested review of the computer's DNS configuration and DHCP/network settings.
- No configuration changes were made by the support technician.

**Final Status:** Escalated — awaiting IT action.

## Skills Demonstrated

- Windows Command Line
- IP Configuration
- DNS Troubleshooting
- `ipconfig`
- `ping`
- `nslookup`
- DNS Cache Management
- Network Connectivity Testing
- Technical Documentation
- IT Escalation
