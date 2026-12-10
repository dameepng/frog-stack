# Frogstack

**Give reviewers evidence that a mobile change works in the running app.**

Frogstack is a set of four skills for coding agents. Your agent follows the user journey affected by a change, fixes issues within scope, and repeats the check from the same starting state. The reviewer gets the tested revision, steps to reproduce the result, and any remaining gaps.

Frogstack uses your project's build and test tools. You can use it with native Android and iOS apps, Flutter, React Native, or another mobile stack.

[Quick start](#quick-start) · [Install in Codex with symlinks](#install-in-codex-with-symlinks) · [Choose a skill](#choose-a-skill) · [Maintain Frogstack](#maintain-frogstack) · [Example verification](#example-verification) · [PR workflow](#pr-workflow)

## Quick start

For a device check, have a test build, an emulator, simulator, or physical device, and test data you can reset.

### 1. Install the skills

To use the same Frogstack checkout across your Codex projects, [install the skills with symlinks](#install-in-codex-with-symlinks).

For a project-local copy, run these commands **from the root of your mobile project**. They clone Frogstack into a sibling directory and copy the skills into your project.

```sh
git clone https://github.com/dameepng/frog-stack.git ../frog-stack
mkdir -p .agents/skills
cp -R ../frog-stack/skills/. .agents/skills/
```

If you already have a checkout, skip the clone and use its path in the copy command. Copying again replaces matching files, so keep project-specific changes in a separate skill.

| Agent | Project directory | How to start |
| --- | --- | --- |
| [Codex](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills) | `.agents/skills/` | Invoke `$frogstack` |
| [Claude Code](https://code.claude.com/docs/en/skills) | `.claude/skills/` | Replace `.agents` with `.claude` in the last two commands, then invoke `/frogstack` |
| [Grok Build](https://docs.grok.com/build/agents-window/skills) | `.agents/skills/` | Ask the agent to use Frogstack |

The workflow has been tested end to end in Codex. Claude Code and Grok Build support the skill format and still need end-to-end testing with Frogstack.

### 2. Run one user journey

Open your mobile project in the agent and try this prompt in Codex.

> Use $frogstack to set up a repeatable smoke test for the main user journey. Reuse the project's existing tools. Run the check twice from the same starting state and show me the steps, results, and evidence.

Pick a concrete outcome you can check again. For example, change a notification preference, restart the app, and read back the saved value. If the agent can't run the check, it should identify the missing prerequisite and mark the journey **blocked**.

## Install in Codex with symlinks

Installing the skills in Codex requires no Swift setup. Swift is used only in the optional [iOS UI test template](skills/mobile-runtime-verification/assets/ios/SeededUIExplorationTests.swift).

Keep the checkout in a folder you plan to use for updates. If you already have a checkout, skip the clone and open a terminal in that folder.

```sh
mkdir -p "$HOME/Documents/Codex"
git clone https://github.com/dameepng/frog-stack.git "$HOME/Documents/Codex/frog-stack"
cd "$HOME/Documents/Codex/frog-stack"
```

From the Frogstack checkout, link all four skills into your personal Codex skills directory. If you already have copies of these skills in `~/.agents/skills/`, move those copies aside before running the commands.

```sh
frogstack_dir="$(pwd -P)"
mkdir -p "$HOME/.agents/skills"

for skill in frogstack mobile-formal-verification mobile-pr-delivery mobile-runtime-verification; do
  ln -s "$frogstack_dir/skills/$skill" "$HOME/.agents/skills/"
done
```

### Update the linked skills

Run this from the same Frogstack checkout.

```sh
git pull --ff-only
```

The symlinks point to the files in your checkout, so both a pull and a local edit update what Codex reads. Recreate the symlinks if you move the checkout. If the skills or an update don't appear, restart Codex. [Codex skill discovery](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills)

## Choose a skill

| Task | Skill | What you get |
| --- | --- | --- |
| Set up verification in a project | [`$frogstack`](skills/frogstack/SKILL.md) | A repeatable check for one user journey and a starting point for a feature map |
| Verify a change on a device | [`$mobile-runtime-verification`](skills/mobile-runtime-verification/SKILL.md) | Steps, device details, observed results, and evidence for each tested path |
| Check a critical rule | [`$mobile-formal-verification`](skills/mobile-formal-verification/SKILL.md) | A model check or proof with explicit assumptions and limits |
| Prepare a PR for human review | [`$mobile-pr-delivery`](skills/mobile-pr-delivery/SKILL.md) | A focused diff, checks for the final revision, and remaining review items |

## Maintain Frogstack

Edit the skills in [`skills/`](skills/). Each skill starts at `SKILL.md` and keeps its supporting guides in `references/` and reusable templates or examples in `assets/`. The root [`plugin.json`](plugin.json) holds the package version and metadata.

From the Frogstack checkout, run `git pull --ff-only` before editing. After reviewing and committing your changes, run `git push` to publish them. If you installed by copying into a mobile project, repeat the [copy step](#quick-start) to refresh that project.

If you keep old package ZIPs or validation snapshots in this checkout, put them in `archive/`. Git ignores that folder.

## Example verification

**Can retrying a payment after an app restart record it twice?**

In a point-of-sale app, the test server saved a cash payment and returned `201`. A test proxy replaced that response with a `502` before it reached the app. The agent restarted the app and retried the payment on an Android 16 emulator.

| Check | Observed result |
| --- | --- |
| Restart the app | The payment was still awaiting confirmation. |
| Retry the payment | The server returned `200` with the same payment ID. |
| Inspect the test database | One payment and one cash movement of Rp5,000 were recorded. |

The screen showed what the cashier could do next. The database check established how many times the payment was recorded.

## PR workflow

> Use $mobile-pr-delivery to prepare PR #42 for review. Fix issues within scope, verify the changed journey on the running app, and report the final commit, CI results, and anything I still need to check.

1. **Review the diff.** Identify the expected behavior and the paths affected by the change.
2. **Run the checks.** Use the project's lint, type checks, and relevant tests. Exercise the affected journey on the current build.
3. **Fix and repeat.** For an in-scope defect, restore the starting state and rerun the original check after the fix.
4. **Hand off the final revision.** Report each path as **passed**, **failed**, or **blocked**. Include the commit, evidence, and steps to repeat the check. A new commit requires fresh verification.

The agent monitors CI during the active task. You review, approve, and merge. For independent changes, ask for separate PRs and a suggested review order. [PR template](skills/mobile-pr-delivery/assets/pull-request-body.md) · [Parallel delivery](skills/mobile-pr-delivery/references/parallel-delivery.md)

## Adapt Frogstack to your project

- **Runtime checks.** Map how users reach a feature and what proves it works. Record a representative viewport for screenshots. Follow targeted UI checks with seeded exploration when the test environment supports it. [Journey template](skills/mobile-runtime-verification/assets/journey-entry.md) · [Maestro smoke test](skills/frogstack/assets/maestro/smoke.yaml) · [Android Monkey](skills/mobile-runtime-verification/references/android-monkey.md) · [iOS XCUITest](skills/mobile-runtime-verification/references/ios-ui-exploration.md)
- **Formal verification.** Use TLA+ to explore event ordering or Lean to prove a property of an algorithm. The examples cover a lost reply and a capped retry counter. [Examples and commands](skills/mobile-formal-verification/references/examples.md)
- **Code and architecture.** Keep related feature code together, enforce import boundaries, and put repeated decisions in the owning API. Frogstack directs agents to avoid new source and test comments and to keep routine reports in the handoff. [Project instructions](skills/frogstack/assets/agent-instructions.md) · [Architecture guide](skills/frogstack/references/architecture-guardrails.md)
- **Team distribution.** Share the skills as a ZIP or use the [plugin manifest](plugin.json) and [skills directory](skills/) with your team's plugin catalog. [Agent Skills specification](https://agentskills.io/specification) · [Plugin packaging guide](https://developers.openai.com/plugins/build/plugins)

## Credits

The project-local verification approach draws on Cursor's pstack skills for [runtime verification](https://github.com/cursor/plugins/blob/main/pstack/skills/create-verification-skill/SKILL.md) and [formal verification](https://github.com/cursor/plugins/blob/main/pstack/skills/create-formal-verification-skill/SKILL.md).
