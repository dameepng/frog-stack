## Mobile verification

- App and target — [app module, build flavor, and supported device or simulator]
- Install and launch — [repo command and any setup it depends on]
- Fast checks — [repo commands for static checks and relevant tests]
- Test fixture — [setup and reset commands, test account source, or documented steps]
- Device smoke — [command and feature-map entry]
- Evidence — [local or CI artifact location]

For mobile behavior changes, use the affected feature-map entry to run the relevant scenario. Record what passed, the target, and the artifact path when available. If a device check could not run, record the missing prerequisite.

## Code rules

- Put repeated sequencing, validation, and transition rules in the owning API. Test that API with inputs that exercise the invariant.
- Add no comments to source or test code. Review the diff and run the repo's new-comment check when available. Remove legacy comments selectively when they are stale or redundant and relevant to the change. Retain required directives and license headers.
- Create Markdown files only when requested or required by the task or repository. Put routine summaries and test evidence in the handoff. Update maintained docs in place when needed and verify the claims against code, tests, or official sources.
