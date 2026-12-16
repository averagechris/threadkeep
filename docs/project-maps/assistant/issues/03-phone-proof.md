# First experiment

Type: research
Status: resolved
Blocked by: none

## Question

What is the cheapest test that can rule out a separate companion?

## Answer

Use the [access boundary](02-access.md). Record the T3 server, iOS app and provider versions, connection method, effective mode and outcome for each case. Use the normal remote pairing path. No Threadkeep process runs during this test.

1. In the dedicated project, start a desktop thread about a fictional build. Ask for a unique reference. With the host awake and reachable, switch the phone to cellular, open that existing thread and ask a follow-up. Check the same thread identity on desktop, one request and one answer.
2. Change an approved fixture note outside the transcript. Ask for its new value without giving it away. Repeat after reopening and after context compaction if supported. Record history continuity separately from fresh recall. An explicit reread is a different result from automatic recall.
3. Disconnect the host before a send. Observe the phone, restore connectivity and inspect T3 history before retrying. Record whether the message was queued, rejected or ambiguous. Never assume delivery. Repeat with a running turn and a harmless approval prompt. Confirm the same pending state or record the gap.
4. Reopen the desktop client. Confirm that it shows the phone exchange exactly once. Archive the test thread and verify how T3 reports its absence.

Stop if the ordinary conversation splits or requires Threadkeep to stay open. If history works but recall or approvals fall short, narrow the promise or revisit the integration before building. Keep a redacted result table with no raw IDs or messages in the [compatibility decision](08-compatibility.md).
