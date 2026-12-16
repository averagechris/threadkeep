# Phone continuity

Type: prototype
Status: open
Blocked by: [Context expectations](05-context.md)

## Question

Can an iPhone continue the same assistant thread, with the chosen recall behavior, while Threadkeep is closed?

## Proposal

Use the [access boundary](02-access.md). Record the T3 server, iOS app and provider versions, connection method, effective mode and outcome for each case. Use the normal remote pairing path. No Threadkeep process runs during this test.

Record whether T3 Desktop or a standalone service owns the server. Keep that process running and verify that both clients see the same environment. Quitting [T3 Desktop](https://github.com/pingdotgg/t3code/blob/v0.1.16/apps/desktop/src/app/DesktopLifecycle.ts#L96-L113) can stop its embedded backend even while the host is awake. A separately launched server may have a different data directory. Do not point competing servers at the same state. Test server shutdown separately from sleep.

1. In the dedicated project, start a desktop thread about a fictional build. Ask for a unique reference. With the host awake and reachable, switch the phone to cellular, open that existing thread and ask a follow-up. Check the same thread identity on desktop, one request and one answer.
2. Change the priority file outside the transcript, with a fresh marker. Ask “what’s next?” without a reminder. Require the latest priority, evidence of the read and no old answer when the file is unavailable. Repeat after reopening and after context compaction if supported. Record history continuity separately from fresh recall. A manual refresh fails the automatic check.
3. Disconnect the host before a send. The [mobile outbox](https://github.com/pingdotgg/t3code/blob/v0.1.16/apps/mobile/src/state/thread-outbox-manager.ts#L107-L139) persists queued messages and [retries some failures](https://github.com/pingdotgg/t3code/blob/v0.1.16/apps/mobile/src/state/thread-outbox-model.ts#L258-L267). Repeat once with the app open and once with the phone locked. Change a priority while offline. Restore the host, check the desktop before unlocking, then reopen the app. Record when delivery occurs. Require one answer reflecting the new priority. Check the queue and thread before any manual retry. During a running turn, reconnect without sending. Confirm that the native clients agree on the run state.
4. With a harmless approval pending, reconnect passively and check that it stays pending. Separately, test an explicit native response. In a fresh fixture, observe what sending a follow-up does. The [iPhone composer](https://github.com/pingdotgg/t3code/blob/v0.1.16/apps/mobile/src/features/threads/ThreadDetailScreen.tsx#L1429-L1464) can treat a send as feedback or a decline. Never use a chat message to test passive continuity.
5. Reopen the desktop client. Confirm that it shows the phone exchange exactly once. Archive a separate test thread. Check whether history remains readable and distinguish archived from missing. At the end of the trial remove the test pairing from the phone and revoke it on the host.

Stop if the ordinary conversation splits or requires Threadkeep to stay open. If history works but recall or approvals fall short, revisit the host integration before building. Keep a redacted result table with no raw IDs or messages below. Require one exchange in the original thread, no unexplained duplicates, passive preservation of approvals and the chosen recall behavior. Mark unavailable checks unverified.

## Answer
