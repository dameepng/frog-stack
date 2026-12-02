# Frogstack

Give a coding agent a repeatable way to verify mobile changes on a running app. The workflow starts with the project's existing build and test tools and works with Android, iOS, Flutter, React Native, and other mobile stacks. The included templates cover one user journey, project verification commands, and the evidence to keep.

## Install in a project

Clone the repository with a GitHub account that has access.

```sh
git clone https://github.com/dameepng/frog-stack.git
```

From your mobile project's root, copy the skill folders from the checkout. Replace the example path with the absolute path to your clone.

```sh
mkdir -p .agents/skills
cp -R /path/to/frog-stack/skills/. .agents/skills/
```

Codex discovers project skills in `.agents/skills/` and personal skills in `~/.agents/skills/`. Open Codex in the project and select `$frogstack`. [Codex skills guide](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills)

Each skill uses the Agent Skills format. For Claude Code, copy the folders to `.claude/skills/` and invoke `/frogstack`. Grok Build can load the folders under `.agents/skills/`. The workflow has been exercised end to end in Codex. [Agent Skills specification](https://agentskills.io/specification) · [Claude Code skills](https://code.claude.com/docs/en/skills) · [Grok Build skills](https://docs.grok.com/build/agents-window/skills)

Try this prompt in a new or existing mobile project.

> Use $frogstack to set up one repeatable smoke test for the app's main user journey. Reuse the existing build and test tools. Run the check and show me what it verified.

For an implementation task, the skill runs a feedback loop. It implements the change, verifies the user journey, fixes issues within scope, and reruns the check from the same starting state. For a read-only assessment, ask it to review the current mobile verification workflow and identify the first gap to close.

To adopt Dune's architectural approach in a mobile repo, ask the skill to make one feature easy to locate and enforce one import boundary with the repo's existing tooling. The package includes an architecture boundary template and a procedure for proving that the check catches a forbidden import.

The skill puts repeated caller decisions in the owning API and directs agents to write source and test code without comments. The project instructions template carries both rules into the repo.

Routine summaries and verification results go in the handoff. The skill adds Markdown files when requested or required and bases durable documentation on verifiable sources.

## Distribute the package

Share a ZIP of the package for manual installation, or use the included `plugin.json` and `skills/` directory as a portable plugin package for teams that install through a plugin catalog. [OpenAI plugin packaging guide](https://developers.openai.com/plugins/build/plugins)

The optional Maestro example is a small navigation smoke test. Use it when the project needs a black-box device runner and exposes stable selectors. The skill can also use the project's native test runner or a documented manual device check.

## Verify a feature in the running app

Use `$mobile-runtime-verification` to run an existing journey, set up a repo-local verifier, or check whether a mapped journey has drifted. For a normal verification run, the skill uses the repo's available tools and reports evidence in the handoff.

For UI checks and primary screenshots, the verifier chooses a representative logical viewport based on the app's audience and records the device and dimensions in the evidence.

On Android and iOS, it follows targeted checks with short, seeded UI exploration when the test environment supports it. [Android Monkey procedure](skills/mobile-runtime-verification/references/android-monkey.md) · [iOS XCUITest procedure](skills/mobile-runtime-verification/references/ios-ui-exploration.md)

> Use $mobile-runtime-verification to verify that notification settings are still enabled after restarting the app. Use the existing test build and show the evidence.

> Use $mobile-runtime-verification to create a project-local verifier for this app. Map its primary user journey and run the generated instructions once.

The repo-local setup pattern is adapted from [pstack's create-verification-skill](https://github.com/cursor/plugins/blob/main/pstack/skills/create-verification-skill/SKILL.md).

## Check a critical property with formal verification

Use `$mobile-formal-verification` to model-check event ordering or prove a property of an algorithm. The package includes a TLA+ model of submitting a queued request after a lost reply and a Lean proof for a capped retry counter. [Example files and commands](skills/mobile-formal-verification/references/examples.md)

> Use $mobile-formal-verification to check whether a request can be recorded twice if the server commits it and the response is lost. Trace the implementation first and show any counterexample.

The project-local setup approach draws on [pstack's create-formal-verification-skill](https://github.com/cursor/plugins/blob/main/pstack/skills/create-formal-verification-skill/SKILL.md).

## Prepare pull requests for review

Use `$mobile-pr-delivery` to improve an existing pull request or deliver several independent changes in parallel. The skill repairs in-scope issues, verifies each final revision, and reports when human review can start. Approve and merge through your normal repository workflow.

> Use $mobile-pr-delivery to clean up PR #2, fix issues within its scope, run the relevant checks, and let me know when it is ready for my review.

> Use $mobile-pr-delivery to open separate PRs for these three tasks. Run independent tasks in parallel, verify each PR, and report any review or merge order.
