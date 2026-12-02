# Formal verification record

Use this record in a requested project-local verifier or existing verification documentation. Fill it from the implementation and the executed checks.

| Field | Project detail |
| --- | --- |
| Property and user impact | [Plain-language rule and what users experience if it fails] |
| Implementation | [Paths and symbols for the modeled operations or function, plus code revision] |
| Tool and command | [Pinned tool version, formal artifact paths, and exact invocation] |
| Scope and assumptions | [Model size, transaction boundaries, failure modes, fairness, numeric limits, or proof hypotheses] |
| Result | [Checker status and useful trace or proof output] |
| Negative control | [Temporary break, expected failure, and result after restoring the original] |
| Implementation evidence | [Regression, conformance, or runtime check that connects the result to real code] |

When covered code changes, confirm the formalization and implementation still correspond. Advance the recorded revision after rerunning the relevant checks.
