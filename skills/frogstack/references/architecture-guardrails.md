# Architecture guardrails

Dune illustrates how directory names provide context and dependency rules enforce it. Apply that pattern through the mobile app's existing framework and toolchain. [Lauren Tan's talk on Dune](https://www.youtube.com/watch?v=O_zcc6Xl12g&t=300s)

## Make feature ownership visible

Give each user-facing feature a clear owning directory, package, or module. Keep its implementation and tests near that owner according to the repo's conventions. In the feature map, point to the framework's route or screen entry and the owning code when they live separately. Use names that describe responsibilities, such as `profile`, `notifications`, or `storage`. For adoption in an existing repo, start with one feature and preserve build and routing conventions.

## Enforce one dependency direction

1. Trace a recurring violation to its source and destination. Identify the public interface, composition point, or adapter that provides the intended route. Use the [architecture boundary template](../assets/architecture-boundary.md) when recording the rule helps the repo maintain it.
2. Use an existing compiler target, module visibility rule, lint rule, or dependency test that can resolve the references the repo actually uses. Prefer a build-level dependency restriction where the target graph already expresses it. If the rule needs a resolved import check, verify applicable aliases, relative imports, and re-exports. Otherwise describe the narrower coverage.
3. Add a useful diagnostic where the tool supports it. A feature reaching into another feature's internal persistence might receive `Use the profile feature's public interface. Its storage implementation is private.`
4. Prove the rule with one allowed reference and one forbidden reference. Use the checker's test harness or a temporary fixture, and confirm the forbidden reference fails for the intended reason. Run the clean check after removing the temporary violation. Wire the check into the repo's existing verification command or CI when adopting it.

For example, a mobile feature can depend on a storage interface, while the platform adapter depends on and implements that interface. App composition wires them together. If the feature target has access only to the interface, a direct import of the adapter should fail. Choose the direction that matches the repo's actual architecture.

## Move repeated decisions into the API

Look for callers that repeat an ordering requirement, duplicate a precondition, or construct invalid combinations of options. Give those callers a single operation that owns the sequence or exposes only valid choices. Keep business decisions that genuinely vary per caller explicit in its inputs. Add a test at the API boundary for the behavior the old callers had to coordinate.

For example, screens can call `submitOrder(order)` and let that operation own local persistence and sync queueing. Verify at that boundary that a failed local save leaves the order unqueued.

Move enforceable constraints into module APIs, checks, or tests. Translate recurring review feedback into targeted diagnostics and clean up old examples that would teach the same mistake. Include compatibility rationale or external constraints in the handoff, or update the existing documentation when it needs that information to stay accurate.

## Enforce the comment policy on the PR diff

Compare parsed comment tokens in changed source and test files against the PR's merge base. Use the language parser so URLs, strings, and similar literals are read as code values. Account for existing comments when code around them changes and for legacy comments in detected renames. Report added or rewritten comments with the current path and line. Respect the repo's documented generated-file scope.

Wire the check into the existing PR workflow. Verify that a new source comment fails, an unchanged legacy comment passes, and a removed legacy comment passes. Clean up obsolete comments in the affected code as part of the relevant change. Keep required headers and functional directives while they serve the project.
