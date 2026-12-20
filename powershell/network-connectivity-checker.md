# Network Connectivity Checker

## Overview

A PowerShell diagnostic tool designed to identify common network connectivity problems on Windows computers.

## Features

- Detects active network adapters.
- Retrieves IPv4 configuration.
- Displays the default gateway.
- Displays configured DNS servers.
- Tests gateway connectivity.
- Tests external IP connectivity.
- Tests DNS resolution.

## Technologies Used

- PowerShell
- Windows Networking Cmdlets
- Get-NetAdapter
- Get-NetIPConfiguration
- Test-Connection
- Resolve-DnsName

## Testing Results

| Diagnostic            | Result |
| --------------------- | ------ |
| Adapter detection     | Passed |
| IP configuration      | Passed |
| Gateway connectivity  | Passed |
| Internet connectivity | Passed |
| DNS resolution        | Passed |

## Skills Demonstrated

- Windows network diagnostics
- TCP/IP fundamentals
- Gateway troubleshooting
- DNS troubleshooting
- PowerShell automation
- Technical documentation
