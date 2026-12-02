---
name: mobile-pr-delivery
description: Prepare mobile pull requests for human review. Use when asked to create or clean up a PR, fix and reverify an existing PR, monitor it through CI, or deliver several changes in parallel with separate branches and review handoffs.
---

# Mobile PR Delivery

Deliver a focused, verified change with enough evidence for a human to review and decide whether to merge it.

## Confirm the scope and revision

Read the task, repository instructions, PR template, and CI expectations. For an existing PR, establish the repository, PR number, base, head branch and SHA, open review feedback, and file diff. Check out the exact head in a dedicated worktree or isolated checkout and keep any existing working-tree edits out of its diff. When asked only to review, inspect and report findings. A request to fix or clean up a PR includes repairs within its agreed scope.

For several PRs, read [parallel-delivery.md](references/parallel-delivery.md) before assigning work.

## Repair and verify

1. Review the actual diff against the requested behavior and the base branch. Fix defects, incomplete behavior, flaky verification caused by the change, and avoidable diff noise. Reuse the repository's conventions and tests. Keep broader refactors and unrelated findings in the handoff.
2. Run the repo's relevant static checks and tests. Verify the changed journey on a running app when runtime behavior is involved. Use `$mobile-runtime-verification` if available. Retain the evidence that proves the actual claim. For a fix, rerun the failing scenario after correcting the cause, then rerun the relevant checks.
3. Review the final diff for stray artifacts and unrequested Markdown. Remove newly added comments from source and tests, and run the repo's comment check if available. Keep legacy comment cleanup focused on obsolete or redundant comments relevant to the change. Use the repo's PR template or the [PR body template](assets/pull-request-body.md). Explain what changed, why, which checks actually ran, and any remaining limitations or dependencies.
4. Open or update the requested PR using the repository's normal workflow when authorized. Preserve concurrent contributions. Check the remote head before updating an existing branch and reconcile changes before pushing. Follow repo conventions for draft and review state. Changes to the submitted head require fresh evidence.

## Wait through checks and hand off

Monitor applicable required checks in the active task until the final remote head is verified or a specific blocker requires handoff. Diagnose failures and fix ones caused by the PR within scope. For an infrastructure failure, inspect the result before retrying, and confirm the replacement run checks the correct revision. Re-read the PR's head, base, review state, and conflicts before declaring it ready. See [github-checks.md](references/github-checks.md) for GitHub CLI examples.

Report **ready for human review** when in-scope work and applicable verification have passed on the final head, with review or merge approval still owned by the user. Report required checks that are missing, pending, inaccessible, or failed as such. Preserve a requested draft state and identify it as a draft. Keep approvals, merge, and auto-merge under human control.

Notify the user in the requesting conversation when a PR becomes ready or when they need to resolve a blocker. Include the URL, final SHA, change summary, test or CI evidence, review dependencies, and remaining limitations. Continue monitoring other requested PRs that are still progressing. Use an external notification channel only with authorization.
