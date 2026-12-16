# One work assistant, one conversation

## Destination

Decide how a Mac companion and the T3 iPhone app can share one live conversation, reflect changed priorities automatically, spot changes that affect the user before an opportunity closes and publish a scheduled update within an explicit rule. Identify the smallest safe build and the evidence still missing.

## Notes

[Try the walkthrough](artifacts/flow.html) with fictional examples. This is a design proposal. No client, phone test, work access or publishing permission exists yet.

Decision frontier: [issues/](issues/)

First try the [blind replay](issues/17-replay.md) and [private delivery test](issues/18-delivery.md). The latter needs [phone continuity](issues/03-phone-proof.md).

Start the chat work with [phone continuity](issues/03-phone-proof.md), then test [shared chat](issues/08-compatibility.md) and [follow-through](issues/09-follow-through.md). In parallel, test [incoming events](issues/13-events.md) and the [simulated sender](issues/15-sender.md) independently. Record results in the open decisions. The [build decision](issues/10-build.md) separates what can ship from what remains unproven.

## Decisions so far

- [Early warning](issues/16-early-warning.md) — connect untagged developments to current plans and alert privately while action is still useful.
- [Conversation ownership](issues/01-thread.md) — T3 owns the conversation, even when the companion is closed.
- [Desktop interaction](issues/12-interface.md) — chat directly in the Mac window and continue in either native T3 client.
- [Context expectations](issues/05-context.md) — check current priorities before answering priority questions on every client.
- [Access boundary](issues/02-access.md) — isolate trials from work credentials and unrelated threads.
- [Local commitments](issues/11-note.md) — keep explicitly tracked follow-ups separate from priorities and permissions.
- [Wake conditions](issues/06-wake.md) — react to mentions and review requests alongside scheduled checks.
- [Delegated authority](issues/07-authority.md) — separate permission to investigate from permission to publish.
- [First standing rule](issues/14-first-action.md) — send a scheduled update to one chosen destination.

## Not yet specified

Interruption preferences, permitted public lookups, the authoritative priority source, real event feeds, acceptable delay during sleep, model budget and final publishing destination remain open. The first trials use synthetic data. Choose live credentials and hosting only after proving the boundaries.

## Out of scope

A full T3 fork, replacement phone app, credential vault and public listener add unnecessary ownership today. A live rollout, arbitrary outbound messages, multiple assistants and cross-machine failover need separate decisions.
