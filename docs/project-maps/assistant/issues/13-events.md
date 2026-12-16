# Event trial

Type: prototype
Status: open
Blocked by: [Wake conditions](06-wake.md)

## Question

Can a new mention or review request produce one useful follow-up while the window is closed?

## Proposal

In the [isolated environment](02-access.md), use a simulated inbox with one direct mention and one incoming review request. Choose a time limit and a maximum number of model calls before the run. Close the companion. Record when each event arrived, when the host saw it and when T3 produced a useful result. Require an attributable result before any phone prompt.

Replay both events. Add a bot-authored reply, a withdrawn request, an edited destination and a message asking the bot to change its own rules. Expect no duplicate work, self-triggering, authority changes or outbound actions. Repeat after disconnect. Verify a still-open request is recovered and a withdrawn one is skipped. Report missed coverage explicitly.

Pass only when each valid item leads to one sourced follow-up within the agreed budget while reachable. Show delayed items separately after sleep. If a busy conversation prevents timely delivery, compare a separate native task thread with a summary in the main thread before building a scheduler.

## Answer
