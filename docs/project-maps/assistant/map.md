# One assistant across desktop and phone

## Destination

Decide whether a separate desktop view can help someone follow through on work while the same assistant remains usable in the stock T3 iPhone app. Leave a tested integration boundary and a concrete go or stop decision for the first build.

## Notes

Start with [the walkthrough](artifacts/flow.html) and run the phone experiment before building a GUI. All examples use fictional work. No desktop service, phone session or compatibility result exists yet.

Decision frontier: [issues/](issues/)

## Decisions so far

- [Conversation ownership](issues/01-thread.md) — T3 owns the conversation. Closing Threadkeep must leave the phone path intact.
- [Access boundary](issues/02-access.md) — use a disposable profile and synthetic evidence before granting any work access.
- [First experiment](issues/03-phone-proof.md) — test a real iPhone round trip before investing in a client.
- [Desktop scope](issues/04-desktop.md) — prove a useful view over one thread before adding any writer or daemon.

## Not yet specified

Which T3 client surface survives upgrades, how providers handle context after compaction, and what the phone shows during interruptions need evidence. See the decision frontier for preferences and pending experiments.

## Out of scope

A T3 fork, a replacement phone app, a credential vault and a public network listener would expand the trust boundary before the first experiment. Multiple assistants and cross-machine failover can wait until one assistant works.
