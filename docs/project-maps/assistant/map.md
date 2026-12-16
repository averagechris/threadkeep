# One assistant across desktop and phone

## Destination

Decide whether a persistent assistant can reliably follow up in one ordinary T3 thread, and whether a separate desktop view saves enough effort to build. The result should say what works on a real phone, what needs a person, and which software we can leave out.

## Notes

Try the [interactive explanation](artifacts/flow.html) with fictional data. No client, test result or deployment exists yet. This map authorizes no access to a work profile.

Decision frontier: [issues/](issues/)

Start with [context expectations](issues/05-context.md) and [phone continuity](issues/03-phone-proof.md). Decide [what the window must do](issues/12-interface.md). In parallel compare the [desktop fixture](issues/04-desktop.md) with a plain note. Then test [follow-through](issues/09-follow-through.md). Record evidence in the open decisions. Close discovery with the [build decision](issues/10-build.md).

## Decisions so far

- [Conversation ownership](issues/01-thread.md) — T3 owns the thread and handles every phone message, even when Threadkeep is closed.
- [Access boundary](issues/02-access.md) — keep experiments isolated and give the desktop view no T3 credentials.
- [First integration](issues/11-note.md) — start with one local commitments note, rendered as plain text.

## Not yet specified

Provider differences after compaction, delivery after long disconnects and the actual cost of unattended runs need measurements. Live T3 integration is a conditional investigation only if the file leaves a demonstrated gap.

## Out of scope

A T3 fork, replacement phone app, credential vault and public network listener expand the trust boundary too early. Defer multiple assistants, failover, new host infrastructure and work-account access.
