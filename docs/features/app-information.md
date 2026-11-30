---
status: implemented
area: app-shell
platforms:
  - ios
  - ipados
---

# App Information

## Purpose

Make the website, privacy policy, and installed app version easy to find.

## User Story

As a user, I want to open app information from the archive so that I can read
the privacy policy and check which version is installed.

## Acceptance Criteria

- The archive's information button appears beside the BorrowBack wordmark when
  the system bars are horizontal. It appears in the system toolbar when iPhone
  Duo uses a vertical bar.
- Tapping the button opens an information sheet.
- The sheet links to the BorrowBack website and privacy policy.
- The sheet shows the installed app version.
- The sheet has an X button on the leading side to dismiss it without changing loan data.
- The sheet uses a compact preferred height in wide layouts; compact layouts retain medium and large sheet sizes.
