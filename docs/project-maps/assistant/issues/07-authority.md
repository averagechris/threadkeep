# Delegated authority

Type: grilling
Status: resolved
Blocked by: none

## Question

What may the assistant do while the user is away?

## Answer

Support investigation, drafting and specific outbound actions permitted in advance. The user chooses which actions qualify. No rule is enabled by this plan. A mention, review request, worker reply or model suggestion cannot grant authority.

An example rule might allow one status reply to the same conversation on a named project. That leaves posting elsewhere, approving a change and merging it outside the rule. Match the account, source, destination, action, permitted content, frequency and expiry. Show a plain-language preview of the limits and a way to pause all sends.

Require an independent check at the moment of action. Only a narrow sender may hold write access. The assistant, its workers and any other route through tools, shell or browser must lack equivalent access. If the environment cannot enforce this, keep drafts private. A separate window cannot police messages sent through T3.

Read current rules from user-controlled storage that the assistant cannot edit. Recheck the original request and target. Reject missing, changed, ambiguous, paused or expired permission. On unknown delivery, reconcile against the destination before considering another attempt. Keep a minimal private record of the source, rule version, decision and outcome. Never store credentials or raw conversation text in that record.

The [first action](14-first-action.md) and [simulated sender](15-sender.md) remain open. Live sending needs separate authorization.
