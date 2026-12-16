# Access boundary

Type: research
Status: resolved
Blocked by: none

## Question

Where can we test the assistant without exposing unrelated work?

## Answer

Use a disposable VM or a separate unprivileged OS account with synthetic work, a clean home and a test provider identity. Exclude shared home mounts, forwarded agents, inherited connectors, work credentials and access to personal repositories. A separate T3 profile changes state storage only. [T3 runs as its OS user](https://github.com/pingdotgg/t3code/blob/v0.1.16/SECURITY.md#the-model-in-one-paragraph).

Check OS permissions and provider configuration before pairing. Test denial with a harmless fixture outside the allowed workspace, including from a worker if delegation is enabled. Never probe real private files. Inspect effective tool access as well. If effective permissions cannot be verified, stop there. A separate folder or a prompt cannot restrict a process.

Keep T3 responsible for approval prompts. Never forward a general T3 credential to a web view. Prefer no credential for fixtures. A live reader needs an authenticated, documented access path with a measured scope. In [T3 v0.1.16](https://github.com/pingdotgg/t3code/blob/v0.1.16/apps/server/src/auth/RpcAuthorization.ts#L54-L68), thread subscriptions and cross-thread search share a read scope. A filtered view does not constrain the credential. Reject credentials that allow unrelated reads or writes. Limit chat to sending ordinary messages in the bound thread. Treat all displayed messages as untrusted text. If T3 cannot enforce that boundary, use a dedicated environment containing only the assistant’s data or stay offline. A dedicated environment still needs separate OS permissions. Do not read the live T3 database.

Keep transcripts out of logs, Git and analytics. Keep local references, the commitments note and approved memory outside this checkout. Purge test data and revoke test pairing after the trial. New dependencies or updates require pinned inputs, a diff review and a repeat of the compatibility checks. [Delegated authority](07-authority.md) governs any later expansion.
