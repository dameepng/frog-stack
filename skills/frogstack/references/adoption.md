# Adopt or audit the workflow

## Start with one journey

1. Locate the supported build and existing quick checks, including any current CI job, fixtures, and device test runner. Map each missing capability to the concrete behavior it blocks.
2. Pick one representative user journey small enough to run locally. Navigation works for a first UI smoke test. Use a critical product flow when the app already has a reliable fixture for it.
3. Record the executable command or exact manual steps in the handoff or the repo's maintained verification instructions. If the setup calls for a feature map or agent guidance, adapt [the feature-map entry](../assets/feature-map-entry.md) or [the project instructions](../assets/agent-instructions.md) where the repo maintains that information.
4. Run the journey from its documented starting condition. Run it again from that same condition before relying on it. Look for leaked session data, incidental network requirements, selectors tied to layout, and failures hidden by retries.
5. When the team is ready to run it in CI, install the same build flavor, prepare fixtures, and retain useful failure artifacts. Reuse the project's CI provider and review rules. Before making the check required, confirm a deliberate failed assertion causes a visible failed run.

## Turn recurring corrections into repo checks

Use an owning-module regression test for behavior, an import boundary check or API change for architectural mistakes, and a device scenario when integration or user-visible behavior is at issue. If agents keep copying a workaround, find its existing uses and update the examples within the requested scope. Keep prose for product decisions that still require judgment.

## Review an existing setup

For a read-only review, trace one normal user journey through its test commands and available evidence. Report the first specific gap, the verification layer that would catch it, and the smallest change that closes it. Cite the actual commands and files. For example, a test that reaches a success screen may still leave an offline persistence gap if the app has never been relaunched with the saved data in place.
