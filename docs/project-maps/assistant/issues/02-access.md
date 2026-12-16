# Access boundary

Type: research
Status: resolved
Blocked by: none

## Question

What can we safely test before choosing an autonomy policy?

## Answer

Use an isolated test environment with synthetic work and no access to work accounts, personal repositories, inherited connectors or secrets. Inspect the tools visible to the provider and the child session before any test. If effective permissions cannot be verified, stop there. A separate folder or a prompt cannot restrict a process.

Keep T3 responsible for approval prompts. Never forward a general T3 credential to a web view. Prefer no credential for fixtures. A live reader needs an authenticated, documented access path with a measured scope. If it can control unrelated threads, record that fact and stop before connecting a work profile. Do not read the live T3 database.

Keep transcripts out of logs, Git and analytics. Store only local references and user-approved notes outside this checkout. New dependencies or updates require pinned inputs, a diff review and a repeat of the compatibility checks. [Delegated authority](07-authority.md) governs any later expansion.
