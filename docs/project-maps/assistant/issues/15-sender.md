# Simulated sender

Type: prototype
Status: open
Blocked by: [First standing rule](14-first-action.md)

## Question

Can a standing rule reliably limit what leaves the assistant, even if instructions or permissions change mid-task?

## Proposal

Use a fake destination with no network and no real credentials. Exercise one allowed draft from each path, including a native phone request, a scheduled run and an incoming event. Inspect the proposed action and the simulated receipt. The same action arriving twice should have one effect.

Change one condition at a time. Test wrong account, changed destination, disallowed content, expired rule, revoked access between draft and send, a paused sender, missing rules and a worker trying to publish directly. Each must yield no send and a clear explanation. A lost receipt must leave delivery uncertain until checked. Prove the assistant cannot bypass the check with another tool under the proposed isolation model.

Pass only if the intended cases succeed, all negative cases stay private, and the user can identify why a decision happened. A simulation proves the logic only. Before any real integration, verify actual provider permissions, pause behavior and destination receipts in a separately authorized test environment. Otherwise stop at drafts.

## Answer
