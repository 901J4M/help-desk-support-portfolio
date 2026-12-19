# Windows Network Connectivity Troubleshooting Guide

**Category:** Networking  
**Operating System:** Windows 10 / Windows 11  
**Difficulty:** Beginner–Intermediate  
**Purpose:** Diagnose and troubleshoot common network connectivity problems.

---

## 1. Overview

This guide provides a systematic approach to diagnosing Windows computers that cannot connect to a network or access the internet.

Common symptoms include:

- No internet connection.
- Connected to Wi-Fi but unable to browse websites.
- Limited connectivity.
- Unable to reach network resources.
- DNS resolution failures.

## 2. Initial Assessment

Before making changes, identify the problem.

Ask the user:

1. Are you connected through Wi-Fi or Ethernet?
2. Are other devices experiencing the same problem?
3. When did the issue begin?
4. Are you receiving a specific error message?
5. Can you access internal company resources?

Determine whether the problem affects one computer or multiple devices.

## 3. Troubleshooting Steps

### Step 1: Check Network Connectivity

Open Command Prompt and run:

```powershell
ipconfig
```

Review the network adapter information.

Look for:

- IPv4 Address
- Subnet Mask
- Default Gateway

An address beginning with `169.254` may indicate that the computer did not receive an IPv4 address from DHCP.

### Step 2: Test Network Communication

Test the local network gateway:

```powershell
ping 192.168.1.1
```

Replace the example address with the actual default gateway.

If successful, the computer can communicate with the gateway.

### Step 3: Test Internet Connectivity

Run:

```powershell
ping 8.8.8.8
```

If this succeeds but websites do not load, investigate DNS resolution.

### Step 4: Test DNS Resolution

Run:

```powershell
nslookup google.com
```

A successful response should return DNS information and IP addresses.

If the request times out or fails, investigate the configured DNS server.

### Step 5: Review Network Configuration

Run:

```powershell
ipconfig /all
```

Review:

- DHCP Enabled
- DNS Servers
- Default Gateway
- IPv4 configuration

Compare the results with a working computer on the same network when possible.

### Step 6: Renew the IP Address

If DHCP configuration appears incorrect, run:

```powershell
ipconfig /release
ipconfig /renew
```

These commands release and request an IP address.

### Step 7: Clear the DNS Cache

Run:

```powershell
ipconfig /flushdns
```

This clears locally cached DNS records.

Retest website access afterward.

## 4. Resolution Verification

After troubleshooting:

1. Confirm the computer has a valid IP address.
2. Verify communication with the default gateway.
3. Test internet connectivity.
4. Confirm DNS resolution.
5. Ask the user to verify that the original problem is resolved.

## 5. When to Escalate

Escalate to a network administrator when:

- Multiple users experience the same issue.
- The default gateway is unreachable across multiple devices.
- DHCP services appear unavailable.
- DNS servers are unresponsive.
- Network equipment or firewall configuration may be involved.

Do not change company network configurations without authorization.

## 6. Documentation

Record the following in the support ticket:

- User-reported symptoms.
- Affected device and network connection.
- Diagnostic commands executed.
- Important command results.
- Troubleshooting actions performed.
- Final resolution or escalation details.

## Practical Diagnostic Example

**Environment:** Windows 10 desktop connected through Ethernet.

**Scenario:** Perform a basic network connectivity assessment.

### Diagnostic Results

| Test                     | Result                   |
| ------------------------ | ------------------------ |
| IP configuration         | Valid IPv4 configuration |
| DHCP                     | Enabled                  |
| Default gateway          | Reachable                |
| Gateway packet loss      | 0%                       |
| External IP connectivity | Successful               |
| DNS resolution           | Successful               |
| DNS server configuration | Present                  |

### Commands Executed

- `ipconfig`
- `ping 192.168.1.254`
- `ping 8.8.8.8`
- `nslookup google.com`
- `ipconfig /all`

### Assessment

The computer successfully communicated with its default gateway, reached an external IP address, and resolved a public domain name.

The DHCP configuration and DNS server entries were present.

**Conclusion:** No network connectivity or DNS failure was identified during this assessment. No configuration changes were necessary.

**Documentation Note:** This was a controlled diagnostic exercise on a personal computer. Identifying a healthy configuration is an important part of troubleshooting because it helps narrow down where a problem may exist.

## 7. Skills Demonstrated

- Windows command-line troubleshooting.
- TCP/IP fundamentals.
- DHCP troubleshooting.
- DNS troubleshooting.
- Network connectivity testing.
- Technical documentation.
- Incident escalation procedures.

---

**Portfolio Note:** This guide is an educational troubleshooting reference created as part of a simulated IT support portfolio.
