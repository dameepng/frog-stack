# Check a PR on GitHub

Use the connector or CLI available for the repository. The examples use GitHub CLI and assume the local working directory resolves to the correct remote. Use `--repo` with the verified owner and repository if the directory is ambiguous.

```sh
gh pr view "$PR_NUMBER" --json url,baseRefName,headRefName,headRefOid,isDraft,mergeable,mergeStateStatus,reviewDecision,statusCheckRollup
gh pr checks "$PR_NUMBER" --required --watch
```

Read the PR fields before and after waiting, and check the latest `headRefOid` against the revision you tested. Match the applicable checks to the repository's rules. For jobs that run on a PR merge revision, confirm they include that same head and the intended base. If the head or relevant base changes, verify the new revision before reporting readiness. Inspect any skipped or neutral result in context. Report an empty required-check list accurately and include the local verification you actually performed. [GitHub CLI PR status](https://cli.github.com/manual/gh_pr_view) · [GitHub CLI checks](https://cli.github.com/manual/gh_pr_checks)

Some repositories run review CI only when a draft is marked ready. Follow that repository's draft convention when the user authorized the change. Confirm that checks triggered by the transition pass before sending the ready handoff. [GitHub CLI review-ready transition](https://cli.github.com/manual/gh_pr_ready)
