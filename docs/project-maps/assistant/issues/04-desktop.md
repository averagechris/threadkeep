# Desktop scope

Type: research
Status: resolved
Blocked by: none

## Question

What would justify a separate GUI over the existing T3 client?

## Answer

Show a short list of outstanding commitments with source links. For example, a fictional build finishes while the user is away. On return the user sees what changed, which decision is waiting, and can jump to its original thread. Chat and approval actions stay in T3.

First compare a static fixture with the normal thread view. A user should be able to identify the next decision and find its evidence without reading the entire transcript. If the native view already does that well, stop.

Then prove a bounded read of one thread. Rebuild on reconnect from T3, deduplicate by stable IDs and show the last successful refresh. A missing source is unavailable, never complete. Do not infer a commitment or approval from arbitrary prose. Start with explicit user-selected follow-ups and native pending states. A source link can fall back to a thread locator if no supported deep link exists.

Prefer a Rust process with a narrow typed adapter. Consider TypeScript if the upstream client materially reduces private protocol handling. Defer persistence, background processes and framework selection until the [compatibility decision](08-compatibility.md).
