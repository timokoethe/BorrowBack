---
name: testflight-test-notes
description: Draft English TestFlight “What to Test” copy for a BorrowBack beta release in App Store Connect. Use for tester instructions based on a beta tag or for the latest tagged beta.
---

# BorrowBack TestFlight test notes

1. Resolve the requested beta to a Git tag such as `v1.2.0-beta1`. For “latest beta,” use the highest semantic version among available BorrowBack beta tags, comparing beta numbers numerically. If the requested tag is unavailable, check the configured remote for it before reporting the missing tag. Mention the scope if only local tags were available.
2. Honor an explicit comparison baseline. Otherwise use the previous beta of the same version if it precedes the target in Git history, or the most recent stable release preceding the target. Compare the tagged snapshots with `git diff <baseline> <target> -- app/apple/`. If there is no earlier release, use the target snapshot and disclose that there is no comparison baseline.
3. Inspect the changed app code and the relevant `docs/features/` files at the target tag. Prioritize observable native app changes and regression checks directly tied to them. Skip website changes, internal refactors, and build changes without a tester-visible effect. If the diff has no tester-visible changes, say so and focus any smoke checks on the affected flows.
4. Return paste-ready English copy for the TestFlight “What to Test” field. Briefly introduce the main change and give about three to five short bullets when the scope warrants it. For each bullet, give a tester action and the expected behavior. Include device, layout, or accessibility conditions where they affect the result. For bug reports, ask for device model, OS version, and steps to reproduce when useful.

Keep comparison details or uncertainties outside the paste-ready copy. The beta suffix identifies the Git release and does not identify the App Store Connect build number. Drafting the text does not authorize publishing or updating it in App Store Connect.
