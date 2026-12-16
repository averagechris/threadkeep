# Client compatibility

Type: prototype
Status: open
Blocked by: [Build decision](10-build.md)

## Question

Can a narrowly scoped client read the bound thread and recover its state without gaining unrelated access?

## Proposal

Only if a specific missing capability justifies live access, test against a disposable T3 environment. Record the exact client and server revisions, operations, effective authorization and failure behavior. Compare a minimal adapter with the [upstream client runtime](https://github.com/pingdotgg/t3code/blob/v0.1.16/packages/client-runtime/package.json), which is marked private. Do not assume an installable SDK. Create a second synthetic thread with a distinct marker. Require server denial of search and direct reads of that thread, plus denial of writes. If unrelated reads succeed, reject the shared environment and evaluate a dedicated one with a separate identity and only approved content. Check whether an external thread link actually opens the exact target in T3. Fall back to a manual locator if it fails. Exercise wrong environment, expired access, duplicate observations, offline recovery, unknown response and archived thread. Pass only when the view converges to the native thread, stale state is obvious and access stays within the [boundary](02-access.md). Otherwise keep a fixture and document the missing upstream capability.

## Answer
