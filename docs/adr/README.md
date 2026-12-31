# Architecture decision records

Short records of the decisions this template is built on: what the situation was, what was decided, and what follows. They describe the code as it is; when a decision changes, add a new record that supersedes the old one instead of rewriting history.

| # | Decision |
|---|----------|
| 1 | [Clean architecture with DDD layers](0001-clean-architecture-with-ddd-layers.md) |
| 2 | [Make invalid states unrepresentable](0002-make-invalid-states-unrepresentable.md) |
| 3 | [Errors are values: Either, Option and Unit](0003-errors-are-values-either-option-and-unit.md) |
| 4 | [Interfaces everywhere, wired with injectable](0004-interfaces-everywhere-wired-with-injectable.md) |
| 5 | [A pub workspace of opt-in packages](0005-a-pub-workspace-of-opt-in-packages.md) |
| 6 | [Local storage: namespaced key-value stores with versioned data](0006-local-storage-namespaced-key-value-stores-with-versioned-data.md) |
| 7 | [Offline reads fall back to the last good copy](0007-offline-reads-fall-back-to-the-last-good-copy.md) |
| 8 | [Bloc for state, hooks for widget lifecycle](0008-bloc-for-state-hooks-for-widget-lifecycle.md) |
| 9 | [Typed routes, with an auth gate decided by a pure policy](0009-typed-routes-with-an-auth-gate-decided-by-a-pure-policy.md) |
| 10 | [An adaptive design system: native Apple look](0010-an-adaptive-design-system-native-apple-look.md) |
| 11 | [The tooling enforces the rules](0011-the-tooling-enforces-the-rules.md) |
| 12 | [Logs are scrubbed before they are reported, and gated per environment](0012-logs-are-scrubbed-before-they-are-reported-and-gated-per-environment.md) |
| 13 | [One shared refresh when the server answers 401](0013-one-shared-refresh-when-the-server-answers-401.md) |
| 14 | [Time, ids and randomness are interfaces](0014-time-ids-and-randomness-are-interfaces.md) |
| 15 | [Desktop updates from a static HTTPS feed](0015-desktop-updates-from-a-static-https-feed.md) |
| 16 | [Liquid Glass over the map on every platform](0016-liquid-glass-over-the-map-on-every-platform.md) |
| 17 | [Visa rules are bundled data, read by one function](0017-visa-rules-are-bundled-data-read-by-one-function.md) |
| 18 | [A real globe, dark, with colours to choose](0018-a-real-globe-dark-with-colours-to-choose.md) |
| 19 | [A solid drawer under Apple's own glass](0019-a-solid-drawer-under-apples-own-glass.md) |
| 20 | [Visa advice is the map with one more visa](0020-visa-advice-is-the-map-with-one-more-visa.md) |
| 21 | [Every page is a drawer over the map](0021-every-page-is-a-drawer-over-the-map.md) |
| 22 | [Only the cross closes a page](0022-only-the-cross-closes-a-page.md) |
| 23 | [Countries change colour together](0023-countries-change-colour-together.md) |
| 24 | [Say what a visa is the best at](0024-say-what-a-visa-is-the-best-at.md) |
| 25 | [Residence permits in the plan](0025-residence-permits-in-the-plan.md) |
| 26 | [The visa data is checked every week](0026-the-visa-data-is-checked-every-week.md) |
| 27 | [An AI assistant changes the rules through MCP](0027-an-ai-assistant-changes-the-rules-through-mcp.md) |
| 28 | [Every design value is a theme token](0028-every-design-value-is-a-theme-token.md) |
| 29 | [Collections in value types are immutable types](0029-collections-in-value-types-are-immutable-types.md) |
| 30 | [Contracts on domain rules, checked by pur (advisory)](0030-contracts-on-domain-rules-checked-by-pur-advisory.md) |
| 31 | [Demo mode keeps its documents in memory](0031-demo-mode-keeps-its-documents-in-memory.md) |
| 32 | [Reminders are planned again from the documents](0032-reminders-are-planned-again-from-the-documents.md) |
| 33 | [A trip is checked on the day of arrival](0033-a-trip-is-checked-on-the-day-of-arrival.md) |
| 34 | [Friends share a code, not an account](0034-friends-share-a-code-not-an-account.md) |

## Adding one

Copy the shape of any record (title, status, context, decision, consequences), number it next, and add it to the table above.
