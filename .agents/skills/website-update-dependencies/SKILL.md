---
name: website-update-dependencies
description: Update the npm dependencies of the BorrowBack Next.js website on a local branch and report the version changes. Use when asked to update BorrowBack's website dependencies.
---

# Update BorrowBack website dependencies

Leave the dependency updates uncommitted on the local branch `website/update-dependencies`. Do not stage files, commit, push, or create a pull request.

1. From the BorrowBack repository, read the root and website `AGENTS.md` files and inspect the current branch, worktree and index. Reuse the local update branch if it exists, or create it from the current branch unless the user specified a different base. If switching would carry unrelated changes across branches, or if the update branch is checked out in another worktree, use an isolated worktree when practical. Preserve existing changes. If either dependency file already has local edits, establish which changes belong to this run before modifying it. Save a baseline of both files for comparison.
2. Work in `website/`. Check current stable releases against the npm registry. Inspect `package.json` as well as `npm outdated` so exact pins and npm aliases get evaluated. For aliases, look up versions of the underlying package and keep the alias target and the existing version-specifier style. Keep Next.js and `eslint-config-next` aligned, and update React and React DOM together. Check peer and Node compatibility before applying major updates. If a release requires a source migration or cannot pass the checks, keep or use the newest compatible version and report the reason. Do not bypass peer dependency checks.
3. Use npm to update `website/package.json` and regenerate `website/package-lock.json` where required. Limit edits to those two files. Run `npm ci`, `npm run lint`, `npm run typecheck`, and `npm run build` from `website/`. Use the baseline to roll back only changes from this run if needed, and verify the resulting diff and branch before finishing.
4. Report the branch and list each direct dependency that changed with its previous and new version, including resolved changes when the manifest range stayed the same. Summarize any lockfile-only transitive updates and list skipped updates with reasons. Report the checks and any failures, or say that the dependencies were already up to date. Include the worktree path if you used a separate worktree.
