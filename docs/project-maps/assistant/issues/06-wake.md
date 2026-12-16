# Wake conditions

Type: grilling
Status: resolved
Blocked by: none

## Question

Which events should initiate work without a new user message?

## Answer

Support incoming mentions and review requests as well as scheduled briefings and follow-ups on explicitly tracked work. Also check inferred needs before commitments and compare new developments with recent work, even when nobody asks. See [early warning](16-early-warning.md). A wake lets the assistant investigate. Publishing requires a separate [standing rule](07-authority.md).

Use an existing T3 host. The desktop companion can be closed. Start with a bounded check for new items using a native scheduled task and a read-only source. Compare delay and cost against signed event delivery if prompt response matters. Do not add a public listener or assume the source can reach a sleeping laptop.

For an assigned request, recheck that it is current and still assigned. For a discovered connection, check whether it still changes a decision. Collapse repeats, ignore self-generated updates and show a gap if the source cannot establish what was missed. Expire stale briefings separately from outstanding review requests. [T3 v0.1.16](https://github.com/pingdotgg/t3code/blob/v0.1.16/apps/server/src/scheduledTasks/Schedule.ts#L79-L87) gives fixed-time slots ten minutes of grace. Test inside and outside that window. One-time and interval jobs may behave differently.

Before recurring operation, settle sources, acceptable delay, provider and cost limits. If response during sleep is required, revisit hosting. The [event experiment](13-events.md) uses synthetic inputs only.
