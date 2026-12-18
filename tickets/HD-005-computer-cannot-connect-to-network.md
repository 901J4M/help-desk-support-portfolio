# HD-005: Computer Cannot Connect to Network

## Ticket Information

- **Ticket ID:** HD-005
- **Category:** Network Connectivity
- **Priority:** Medium
- **Status:** Escalated - Pending Network Team Investigation
- **Operating System:** Windows 10 Pro
- **Device Hostname:** DESKTOP-DLECCKD
- **Connection Type:** Ethernet

## Issue Description

The user reported that their Windows 10 desktop could not connect to the company network or access the internet.

Other employees were able to connect successfully. The issue appeared to affect only the user's workstation.

The user also reported that the computer had recently been moved to another office.

## Initial Troubleshooting

1. Confirmed that other employees could access the network.
2. Verified that the issue was isolated to one workstation.
3. Confirmed that the user was connecting through Ethernet.
4. Verified that the Ethernet cable was securely connected.
5. Confirmed that Windows detected the Ethernet adapter.
6. Checked Network & Internet settings and found that Ethernet displayed "No Internet."

## Diagnostic Commands and Findings

### 1. IP Configuration

Command:

```cmd
ipconfig
```

Result:

- IPv4 Address: 169.254.87.21
- Default Gateway: Blank

Finding:

The workstation received an APIPA address (169.254.x.x), indicating that it did not obtain a valid IPv4 address from the DHCP server.

### 2. DHCP Configuration

Command:

```cmd
ipconfig /all
```

Findings:

- DHCP Enabled: Yes
- DHCP Client Service: Running
- Default Gateway: Blank
- Physical Address: 00-1A-2B-3C-4D-5E

### 3. DHCP Renewal Attempt

Commands:

```cmd
ipconfig /release
ipconfig /renew
```

Result:

The release command completed successfully. The renew command returned:

"Unable to contact your DHCP server. Request has timed out."

Finding:

The workstation was unable to obtain an IP address from DHCP.

### 4. Network Adapter Inspection

- Opened Device Manager.
- Expanded Network adapters.
- Checked for warning symbols.
- No yellow warning triangles or error symbols were present.
- Driver Provider: Intel.
- Driver Date: 06/15/2021.

Windows reported that the best drivers were already installed.

### 5. IPv4 Configuration

Verified the following:

- Internet Protocol Version 4 (TCP/IPv4) was enabled.
- Obtain an IP address automatically was selected.
- Obtain DNS server address automatically was selected.

### 6. Network Adapter Reset

Disabled the Ethernet adapter, waited approximately 10 seconds, and enabled it again.

Result:

The workstation continued displaying "No Internet."

### 7. Physical Network Test

Connected another working computer to the same Ethernet cable and wall port.

Result:

The second computer received a valid IP address and successfully accessed the internet.

Finding:

The Ethernet cable and wall port appeared to be functioning correctly.

## Root Cause Investigation

The user confirmed that the workstation had recently been moved to another office and was previously connected to a different network port.

The workstation worked normally before the move.

Potential causes requiring further investigation:

- Switch port VLAN assignment.
- Network access control or port security restrictions.
- DHCP access or network configuration associated with the new port.
- Network-side restrictions affecting the workstation's MAC address.

The exact root cause has not yet been confirmed.

## Resolution / Escalation

The issue was not resolved during initial troubleshooting.

The ticket was escalated to the network administrator for further investigation.

Information provided for escalation:

- Hostname: DESKTOP-DLECCKD
- MAC Address: 00-1A-2B-3C-4D-5E
- IPv4 Address: 169.254.87.21
- Connection Type: Ethernet
- Previous working network location: Different office
- Current network location: Recently changed office
- DHCP renewal: Timed out
- Physical network test: Successful using another computer

Recommended next steps:

1. Verify switch port configuration.
2. Confirm correct VLAN assignment.
3. Check port security and network access control.
4. Verify DHCP connectivity for the affected workstation.
5. Retest network connectivity after network-side corrections.

## Skills Demonstrated

- Windows 10 troubleshooting
- Command Prompt
- IP configuration analysis
- DHCP troubleshooting
- APIPA identification
- Ethernet connectivity testing
- Device Manager
- Network adapter configuration
- IPv4 troubleshooting
- Technical documentation
- Ticket escalation
- Root cause investigation
