# Template for a project-local verifier

When the user requests a project-local Codex skill, use `.agents/skills/verify-<app>/SKILL.md` under the repo root or update the repo's existing equivalent. Fill in project values from the repository and an observed run. Use existing scripts and add a helper only when it makes the run materially easier to repeat.

```markdown
---
name: verify-app-name
description: Verify the named mobile app and its supported user journeys on the repo's test build.
---

# Verify the app

## Build and launch

[App ID, test build, device requirements, exact install and launch commands, and fixture setup. For UI runs, record the primary logical viewport, target audience, source, and date.]

## Readiness

[A read-only command or observation that checks the target identity, expected app state, and prerequisites.]

## Feature map

[Link to the existing feature map if available. For a small scope, keep a journey entry in this section.]

## Exploratory UI check

[Record the resettable fixture and seeded exploration command. For Android, include the package and Monkey command. For iOS, include the Xcode scheme and UI test target. Record the seed, event count, and evidence paths for either platform.]

## Evidence

[Per-run artifact location and expected proof. Include the build, device, journey, and entry path. For screenshots, include logical dimensions, orientation, and image dimensions in pixels.]

## Cleanup

[How to reset test fixtures and release resources owned by this run. Include how to check that the evidence survives.]
```
