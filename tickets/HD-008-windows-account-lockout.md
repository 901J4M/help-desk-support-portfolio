# HD-008: Windows User Account Lockout

**Status:** Resolved  
**Priority:** Medium  
**Category:** Account Administration / Active Directory  
**Environment:** Windows 10 / Active Directory

## Issue Summary
The user was unable to sign in to their work computer because Windows reported that their account was locked.

The user confirmed they were entering the correct password and had recently changed it.

## Troubleshooting Performed

### 1. Verified Password Entry
- Checked whether Caps Lock was enabled.
- Confirmed the user was entering the correct password.
- Used the password visibility icon to verify password entry.

### 2. Investigated Recent Password Changes
- Confirmed the user had changed their password the previous day.
- Asked whether the account was signed in on other devices.

### 3. Identified Stale Credentials
- User confirmed their work email was still signed in on their phone.
- Discovered the phone was using the previous password.
- Instructed the user to sign out and sign back in using the new password.

### 4. Checked Active Directory
- Opened Active Directory Users and Computers (ADUC).
- Located the affected user account.
- Verified that the account was locked.

### 5. Unlocked the Account
- Used the account properties in ADUC.
- Unlocked the user's account.
- Confirmed the change was applied.

### 6. Verified Resolution
- Instructed the user to sign in using their new password.
- Reminded the user to check Caps Lock and verify password entry.
- User successfully signed in.

## Root Cause
The account was locked following repeated unsuccessful authentication attempts.

An outdated password saved on the user's phone was identified as a possible source of repeated authentication failures.

## Resolution
- Updated the saved credentials on the user's phone.
- Unlocked the account in Active Directory.
- Confirmed successful Windows sign-in.

**Final Status:** Resolved

## Skills Demonstrated
- Active Directory Users and Computers
- Account Lockout Troubleshooting
- Password Troubleshooting
- User Account Administration
- Credential Management
- Windows Authentication
- User Communication
- Technical Documentation
