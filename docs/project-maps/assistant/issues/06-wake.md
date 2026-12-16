# Wake conditions

Type: grilling
Status: open
Blocked by: none

## Question

Which events should initiate work without a new user message?

## Proposal

Start with a scheduled briefing and status changes on explicitly tracked work. Compare with message-only use and incoming mentions. Event subscriptions add permissions, deduplication and a policy for missed work. Prefer native T3 scheduling where available. Assume an existing host that sometimes sleeps. Recommend dropping stale briefings and showing the last successful observation on demand. If immediate response during sleep is essential, stop and revisit hosting before promising continuous service. Agree on a provider, cadence and cost ceiling before recurring work.

Verify missed runs by schedule type. [T3 v0.1.16](https://github.com/pingdotgg/t3code/blob/v0.1.16/apps/server/src/scheduledTasks/Schedule.ts#L79-L87) applies a ten-minute grace period to fixed-time slots. Test inside and outside that window. Do not assume one-time or interval runs expire the same way.

## Answer
