# HD-003: Printer Not Printing

## Ticket Information

- **Ticket ID:** HD-003
- **Category:** Hardware / Printers
- **Priority:** Medium
- **Environment:** Windows 11 (Simulated Office Environment)
- **Status:** Resolved
- **Type:** Simulated Support Scenario

## Issue Description

An employee reported that documents sent to the office HP OfficeJet Pro printer were not printing. The printer appeared to be powered on, but no documents came out.

## Troubleshooting Steps

| Step | Action                                                                              | Result                                                                                              |
| ---- | ----------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------- |
| 1    | Confirmed the printer was powered on and checked paper and ink levels.              | Printer had sufficient paper and ink with no visible errors or jams.                                |
| 2    | Confirmed the printer was connected to the office Wi-Fi network.                    | Printer reported a successful network connection.                                                   |
| 3    | Checked Windows printer settings.                                                   | HP OfficeJet Pro appeared in the printer list.                                                      |
| 4    | Checked the print queue.                                                            | Document remained stuck in the queue.                                                               |
| 5    | Ran the Windows printer troubleshooter.                                             | Troubleshooter identified a print queue issue but could not automatically resolve it.               |
| 6    | Checked the Print Spooler service and restarted it.                                 | Service was running after restart, and the stuck document cleared from the queue.                   |
| 7    | Refreshed the printer list and checked printer status.                              | Printer appeared online.                                                                            |
| 8    | Printed a Windows test page.                                                        | Test page failed to print.                                                                          |
| 9    | Checked the printer driver.                                                         | Windows reported that the best driver was already installed.                                        |
| 10   | Removed and reinstalled the printer in Windows Settings.                            | Printer reappeared, but printing still failed.                                                      |
| 11   | Tested network connectivity using the printer's IP address and ping.                | Printer responded successfully to ping requests.                                                    |
| 12   | Checked printer status and configuration.                                           | Printer was not paused, offline mode was disabled, and the correct printer was selected as default. |
| 13   | Verified printer sharing.                                                           | IT administrator confirmed printer sharing was enabled.                                             |
| 14   | Checked the Standard TCP/IP printer port configuration.                             | Windows was configured with an outdated printer IP address.                                         |
| 15   | Updated the printer port with the correct IP address and printed another test page. | Test page printed successfully.                                                                     |

## Findings

- Printer was powered on and had sufficient paper and ink.
- Printer was connected to the office network.
- Print Spooler service was running.
- Printer appeared online in Windows.
- Printer responded successfully to network ping requests.
- Printer driver was reported as up to date.
- Printer sharing was enabled.
- Windows was configured with an outdated printer IP address.

## Root Cause

The printer's Standard TCP/IP Port was configured with an outdated IP address. Windows was attempting to send print jobs to the wrong network destination.

## Resolution

Updated the Standard TCP/IP Port configuration with the printer's correct IP address. A new Windows test page printed successfully after the correction.

## Final Outcome

**Resolved.** The employee was able to print successfully after the printer port configuration was corrected.
