# Access boundary

Type: research
Status: resolved
Blocked by: none

## Question

What can we safely test before choosing an autonomy policy?

## Answer

Use an isolated test environment with synthetic work and no access to work accounts, personal repositories, inherited connectors or secrets. Inspect the tools visible to the provider and the child session before any test. If effective permissions cannot be verified, stop there. A separate folder or a prompt cannot restrict a process.

Keep T3 responsible for approval prompts. Never forward a general T3 credential to a web view. Prefer no credential for fixtures. A live reader needs an authenticated, documented access path with a measured scope. In [T3 v0.1.16](https://github.com/pingdotgg/t3code/blob/v0.1.16/apps/server/src/auth/RpcAuthorization.ts#L54-L68), thread subscriptions and cross-thread search share a read scope. A filtered view does not constrain the credential. Reject a reader that can write or read unrelated work. If T3 cannot enforce that boundary, use a dedicated environment containing only the assistant’s data or stay offline. A dedicated environment still needs separate OS permissions. Do not read the live T3 database.

Keep transcripts out of logs, Git and analytics. Keep local references, the commitments note and approved memory outside this checkout. Purge test data and revoke test pairing after the trial. New dependencies or updates require pinned inputs, a diff review and a repeat of the compatibility checks. [Delegated authority](07-authority.md) governs any later expansion.
