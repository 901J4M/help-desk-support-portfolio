# PowerShell Scripts

A collection of PowerShell scripts created to practice Windows system administration, information gathering, and IT support troubleshooting.

## Script 001: System Information Collector

**File:** `system-information.ps1`

### Purpose

Collects basic Windows computer information using built-in PowerShell commands and Windows management classes.

### Information Collected

- Computer name
- Windows operating system name, version, and architecture
- Processor model
- Number of physical CPU cores
- Number of logical processors
- Total installed physical memory
- Network adapter information
- IPv4 address
- Default gateway
- DNS server addresses

### Commands and Technologies

| Command / Class          | Purpose                                   |
| ------------------------ | ----------------------------------------- |
| `Get-CimInstance`        | Retrieves Windows system information      |
| `Win32_OperatingSystem`  | Retrieves operating system details        |
| `Win32_Processor`        | Retrieves processor details               |
| `Win32_ComputerSystem`   | Retrieves computer and memory information |
| `Get-NetIPConfiguration` | Retrieves network configuration           |
| `Write-Host`             | Displays formatted information            |
| PowerShell variables     | Store information for reuse               |

### How to Run

Open PowerShell in the project directory and execute:

```powershell
.\powershell\system-information.ps1
```

### Testing

- Executed successfully on a personal Windows 10 Pro computer.
- Verified operating system information.
- Verified processor information.
- Verified installed memory reporting.
- Verified network configuration output.
- Confirmed the script runs without errors.

### Skills Demonstrated

- PowerShell scripting fundamentals
- Windows system information gathering
- Basic hardware identification
- Network configuration awareness
- Working with variables and object properties
- Formatting command output

**Project Type:** Personal IT support portfolio project / simulated practice.
