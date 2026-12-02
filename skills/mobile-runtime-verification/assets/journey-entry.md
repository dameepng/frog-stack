# Feature map entry for a device run

| Field | What to record |
| --- | --- |
| Feature and path ID | A stable identifier and what the user is trying to achieve. |
| Entry paths | Where users start the journey, such as Settings, a deep link, or a notification. Give different paths distinct IDs when their behavior differs. |
| Preconditions | The test build and target, fixture, role, connectivity, and permissions needed. |
| Interaction | Ordered user actions with the repo's runner commands or exact manual steps. Name the selectors or routes used by each path. |
| Passing observation | The specific UI state, stored value after restart, or independently observable side effect. |
| Evidence and reset | Artifacts to capture, what to reset, and where proof survives cleanup. |

In the handoff, record the path ID, build and target, expected and observed behavior, result, and the evidence location. Mark an unreachable path as blocked and name the attempted step and missing prerequisite.
