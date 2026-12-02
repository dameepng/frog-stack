# Runnable formal verification examples

Run these examples in a scratch copy. They show the mechanics for a small model and a pure function. Apply the workflow to the actual repo's symbols and conditions for production verification.

## TLA+ and TLC

[Outbox.tla](../assets/tla/Outbox.tla) models a client sending each queued request under a stable ID. The server can commit, the response can be lost, and the client can resend. The invariant permits at most one commit per ID. The finite configuration uses two IDs and caps the recorded commit count at two, which is enough to exhibit a duplicate. It models atomic server deduplication and excludes eventual delivery, concurrent API servers, and failures inside a commit.

From `assets/tla/`, use Java and a local [TLC release JAR](https://github.com/tlaplus/tlaplus/releases). Set `TLA2TOOLS_JAR` to its absolute path.

```sh
java -jar "$TLA2TOOLS_JAR" -config Outbox.cfg Outbox.tla
java -jar "$TLA2TOOLS_JAR" -config WithoutDedup.cfg Outbox.tla
```

The first command should pass. The second is an intentional negative control. TLC should report an `AtMostOneCommit` violation after the server accepts a request, the reply is lost, and the same request is sent again. [TLC configuration reference](https://docs.tlapl.us/using:tlc:config_file)

## Lean

[RetryCounter.lean](../assets/lean/RetryCounter.lean) defines a retry counter on natural numbers. The proofs establish that the next attempt stays within the cap, increments below the cap, and stays at the cap once reached. A corresponding function using fixed-width integers needs an overflow argument or a conformance test for its valid input range.

Run the example from `assets/lean/` with [Lean 4](https://lean-lang.org/getting-started/).

```sh
lean RetryCounter.lean
```

As a negative control in a scratch copy, replace `min (attempt + 1) cap` with `attempt + 1`. Lean should reject the affected proofs. Restore the definition and rerun.
