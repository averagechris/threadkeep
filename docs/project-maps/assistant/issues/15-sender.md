# Simulated sender

Type: prototype
Status: open
Blocked by: [First standing rule](14-first-action.md)

## Question

Does the first rule permit exactly the intended update and keep everything else private?

## Proposal

Have the sender read the approved snapshot directly, without calling the assistant. Use a fake clock and a local destination with no network or real credentials. For the [first rule](14-first-action.md), observe one correct receipt for one scheduled time. Repeat the delivery and trigger a distinct run for the same slot. Expect one total effect.

Pause or revoke after drafting. Change the destination, expire the rule, move outside the time window, remove the source, or supply extra text. Each case must produce no send. Include a review withdrawn after drafting. Recompute the counts from the latest approved snapshot or keep the draft private. Simulate a missing receipt and require reconciliation instead of blind retry. Verify a direct mention cannot initiate a send or change the rule.

Pass only if the expected receipt, negative cases and user-visible reasons agree. A simulation proves logic only. Require separately authorized tests of actual credential isolation, pause behavior and destination receipts before live use.

## Answer
