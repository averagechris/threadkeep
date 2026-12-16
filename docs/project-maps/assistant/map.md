# One assistant across desktop and phone

## Destination

Plan a persistent assistant that follows mentions and review requests, continues in one T3 thread on iPhone, and can send specific replies under standing rules. Decide which desktop features earn a separate window. The result should say what works on a real phone, what needs a person, and which software we can leave out.

## Notes

Try the [interactive explanation](artifacts/flow.html) with fictional data. No client, test result or deployment exists yet. This map authorizes no access to a work profile.

Decision frontier: [issues/](issues/)

Start with [context expectations](issues/05-context.md) and [phone continuity](issues/03-phone-proof.md). Decide [what the window must do](issues/12-interface.md). In parallel compare the [desktop fixture](issues/04-desktop.md) with a plain note. Then test [follow-through](issues/09-follow-through.md). Test [event handling](issues/13-events.md) and choose a [first standing rule](issues/14-first-action.md) for the [simulated sender](issues/15-sender.md). Record evidence in the open decisions. Close discovery with the [build decision](issues/10-build.md).

## Decisions so far

- [Wake conditions](issues/06-wake.md) — react to mentions and incoming reviews as well as planned checks.
- [Delegated authority](issues/07-authority.md) — allow specific outbound actions under standing rules, with no live permissions granted here.

- [Conversation ownership](issues/01-thread.md) — T3 owns the thread and handles every phone message, even when Threadkeep is closed.
- [Access boundary](issues/02-access.md) — isolate trials and keep the first desktop fixture free of credentials.
- [First integration](issues/11-note.md) — start with one local commitments note, rendered as plain text.

## Not yet specified

Provider differences after compaction, delivery after long disconnects and the actual cost of unattended runs need measurements. Live T3 integration is a conditional investigation only if the file leaves a demonstrated gap.

## Out of scope

A T3 fork, replacement phone app, credential vault and public network listener expand the trust boundary too early. Defer multiple assistants, failover, new host infrastructure and work-account access.
