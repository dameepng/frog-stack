# Architecture boundary

| Field | Project detail |
| --- | --- |
| Feature and entry point | [Feature owner and route or screen entry] |
| Source scope | [Directory, package, or build target subject to the rule] |
| Allowed dependency | [Public interface or target the source may use] |
| Forbidden dependency | [Private implementation or layer the source may not use] |
| Repair guidance | [The supported entry point or where the dependency belongs] |
| Enforcement | [Compiler, lint, or dependency test and local command] |
| Proof | [Allowed example that passes and forbidden example that fails] |

Add the boundary to the project's existing architecture documentation when it needs to be discoverable. Keep the executable rule in the project's check configuration or test suite.
