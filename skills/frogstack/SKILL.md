---
name: frogstack
description: Set up or review an agent-assisted mobile development workflow, enforce feature and import boundaries, build a repeatable device smoke test, or verify a changed mobile user journey. Use for mobile runtime evidence, feature maps, and checks for recurring regressions.
---

# Frogstack

Use the project's existing stack to make one user journey easy to run, verify, and repeat.

## Find the path users actually take

Inspect repo instructions, build definitions, test targets, and CI. Identify the installed test build, the platform and device type, any fixture the journey needs, and the observable condition that proves the requested behavior. In multi-app repos, confirm which app owns the journey before using its commands. Prefer the project's documented verification commands and test runner.

For a setup, rollout, or audit request, read [adoption.md](references/adoption.md). If the existing tools cannot drive the required behavior, read [tool-options.md](references/tool-options.md) before choosing another tool.

For Dune-style architecture, feature organization, or enforced import boundaries, read [architecture-guardrails.md](references/architecture-guardrails.md). Start from the app framework and module boundaries the repo already uses.

## Make the correct API use the default

When multiple callers must remember the same ordering, validation, or state-transition rules, put those decisions in the owning API. Reuse an existing entry point or simplify it if it leaves repeatable decisions to callers. Express valid inputs and transitions through types or runtime validation and test the invariant at its owner.

## Write code without comments

Add no comments to source or test code. Use names, types, small functions, tests, and diagnostics to communicate behavior. Review the diff before handoff and run the repo's new-comment check when available.

Treat existing comments as the baseline. Remove obsolete or redundant legacy comments when they relate to the code being changed. Retain required tooling directives, license headers, and still-relevant rationale. When adding CI enforcement, use the [diff-based approach](references/architecture-guardrails.md#enforce-the-comment-policy-on-the-pr-diff).

## Keep unsolicited Markdown out of the repo

Create a Markdown file only when the user requests it or when the task or repository requires it. Put interim plans, change summaries, verification results, and optional rationale in the conversation or handoff. Update existing docs in place when the change makes them inaccurate or the task calls for an update. Ground durable claims in verified code, test results, or official sources. Keep unverified assumptions in the handoff and label them as such.

## Implement, verify, and repeat

For an implementation task, make the smallest change that delivers the expected behavior, then run the relevant check on that change. Rebuild or reinstall the app when needed so the test exercises the current code.

When a check fails, inspect the assertion and runtime evidence. Distinguish a product defect from a stale build, fixture problem, or runner failure. Fix issues within the task scope, restore the documented starting state, and rerun the same check. Repeat until the expected behavior passes or a concrete blocker prevents further progress. Keep the assertion tied to the user outcome when repairing a test. For a read-only request, report findings and evidence.

## Verify at the right layer

- Put deterministic logic and invariants in unit or integration tests. If repeated review feedback concerns a module boundary or invalid API use, scope a lint, compiler, or architecture check to the failure and make its diagnostic explain the supported path.
- Use a built app to check navigation, rendering, lifecycle, persistence, native integration, and other behavior the user experiences. For UI checks and primary screenshots, use a representative logical viewport for the app's users. Start from a known test fixture, use stable semantic selectors, and wait for an observable state. Use a physical device when the platform or hardware behavior cannot be reproduced on the virtual target.
- Match the evidence to the assertion. A screenshot can show layout or visibility. An integration assertion, controlled service response, or state comparison can prove persistence, retry behavior, or duplicate prevention. If runtime is unavailable, run the feasible checks and record the missing target or prerequisite.

When a task needs a live device run, repo-local verifier setup, or an audit of existing verification instructions, use `$mobile-runtime-verification` if available.

For a requested proof or model check of a critical invariant involving concurrency, retries, state transitions, or an algorithm, use `$mobile-formal-verification` if available.

For a request to create, clean up, or verify pull requests through the review handoff, use `$mobile-pr-delivery` if available.

## Leave a repeatable check

Run the relevant repo checks and the device scenario when available. For a fix, show that the smallest reliable regression check catches the original failure and passes with the correction when feasible. Report the build or target, starting state, action, final result, and paths to useful artifacts. Use synthetic or approved test fixtures for evidence that may be shared.

When adopting the workflow in a repo, leave one repeatable invocation. If the setup calls for a feature-map entry, add it where the repo already documents user journeys. Use the included templates for requested or required documentation. Promote repeatable checks to CI after the fixture, target, and assertions are stable. Follow the repo's review and release rules.
