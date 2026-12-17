# HD-002: Slow Computer Performance

## Ticket Information

- **Ticket ID:** HD-002
- **Category:** Hardware / Performance
- **Priority:** Medium
- **Environment:** Windows 11
- **Status:** Open
- **Type:** Simulated Support Scenario

## Issue Description

Employee reports that their computer has been running extremely slowly. Applications take a long time to open, and the computer occasionally freezes for a few seconds. The computer was working normally yesterday.

## Troubleshooting Steps

| Step | Action                                           | Result                                             |
| ---- | ------------------------------------------------ | -------------------------------------------------- |
| 1    | Restart computer                                 | Issue persisted                                    |
| 2    | Determine whether issue affects all applications | System-wide slowdown confirmed                     |
| 3    | Open Task Manager and review resource usage      | CPU: 31%, Memory: 82%, Disk: 1%                    |
| 4    | Identify resource-intensive applications         | Visual Studio Code, Chrome, and Discord identified |
| 5    | Close unused Discord application                 | Memory usage decreased slightly                    |
| 6    | Review installed RAM                             | 8 GB DDR3, 1333 MHz                                |
| 7    | Review startup applications                      | Grammarly had high startup impact                  |
| 8    | Disable Grammarly startup                        | Memory usage later measured at 73%                 |

## Findings

- The computer has 8 GB of DDR3 RAM running at 1333 MHz.
- Initial memory utilization was approximately 82%.
- Visual Studio Code, Google Chrome, and Discord were among the highest memory-consuming applications.
- Closing Discord resulted in a slight decrease in memory utilization.
- Grammarly was identified as having a high startup impact.
- Grammarly was disabled from launching automatically.
- Memory utilization subsequently decreased to 73%.
- Additional RAM may improve multitasking performance.

## Root Cause

High memory utilization was a contributing factor to the computer's slow performance. The system has 8 GB of DDR3 RAM, which may be insufficient for the employee's multitasking workload. Multiple applications were consuming system memory, and Grammarly was configured to launch automatically.

## Resolution

- Closed the unused Discord application.
- Disabled Grammarly from launching automatically at startup.
- Verified that memory utilization decreased from approximately 82% to 73%.
- Recommended evaluating a compatible RAM upgrade to improve multitasking performance.

## Final Outcome

Memory utilization decreased from approximately 82% to 73% after the troubleshooting steps. The computer's performance should be monitored to determine whether additional improvements are needed. A compatible RAM upgrade is recommended for improved multitasking. Ticket remains open pending confirmation that performance has returned to normal.
