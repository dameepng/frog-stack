---
name: mobile-formal-verification
description: Model-check a critical mobile state machine or prove a property of an algorithm. Use when asked for formal verification, a TLA+ model of concurrency or retries, a Lean proof, or a repeatable verifier for a specific invariant.
---

# Mobile Formal Verification

Check one consequential property, grounded in the implementation and the behavior the user wants. Keep the check small enough to reproduce.

## Define the property and scope

- Describe the rule in plain language and state what failure would look like to the user. For example, reconnecting after a lost reply must create at most one server record per stable request ID.
- Trace the relevant code and record entry points, state, events, and interfaces. Match actual atomic operations. Treat persistence, delivery, acknowledgement, and restart as separate steps when they can fail independently. Record assumptions about storage, scheduling, fairness, numeric types, and external services when they affect the property.
- Use the repo's existing formal tooling when it fits. Use TLA+ and TLC for reachable states and event orderings in a finite configuration. Use Lean for a mathematical property of a precisely defined function or algorithm. For production code in another language, record how it corresponds to the formal definition and use a regression or conformance test for the implementation when feasible.

## Make the check informative

1. Set explicit finite bounds for model checking. Check safety invariants separately from eventual outcomes. State any fairness assumptions used to check progress. For Lean, inspect the theorem's hypotheses and allowed axioms, and reject incomplete proofs or assumptions that effectively restate the theorem.
2. Run the model checker or proof checker. Try a deliberately broken variant in scratch and confirm it fails for the intended reason. A syntax or environment failure provides no evidence about the property.
3. If the original check fails, turn the trace or proof error into a short sequence of user or system events. Compare it with the implementation and classify the result as an implementation defect, a mismatch in the formalization, or a missing precondition. Keep the intended property intact when adjusting the model. Fix product code when the task includes implementation.
4. Report the exact command, tool version, checked property, assumptions and bounds, trace or proof result, and the relationship to production code. When asked to create a repo-local Codex skill, update the existing verifier or create `.agents/skills/prove-<area>/SKILL.md` with a focused name and description. Use the [verification record](assets/verification-record.md) to document repeatable checks and the covered revision. Keep routine run notes in the handoff or scratch.

See [runnable TLA+ and Lean examples](references/examples.md) for patterns. For user-facing integration behavior, use the relevant runtime check alongside the formal result.
