# Private delivery

Type: prototype
Status: open
Blocked by: [Blind replay](17-replay.md), [Phone continuity](03-phone-proof.md)

## Question

Can a warning reach a locked iPhone while the user still has a useful choice, without opening Threadkeep or asking for an update?

## Proposal

Start with the existing T3 notification path. The [mobile client routes notifications to threads](https://github.com/pingdotgg/t3code/blob/v0.1.16/apps/mobile/src/features/agent-awareness/notificationPayload.ts#L37-L98). That does not prove that a background task can cause the right notification or suppress an unimportant one.

Use an isolated account, paired test device and synthetic inputs. Record the source change, detection, verification, thread entry, observed phone notification and last useful action time. Keep Threadkeep closed. Put the phone on cellular, lock it and leave the T3 app in the background. Observe delivery without sending a prompt. Tap through to the original thread and verify that the evidence and suggestion are available. Use generic lock-screen text.

Require one timely interruption per decision, no unrelated completion alerts for silent checks and no private content on the lock screen. A completed task or an unread message alone fails. First repeat with a duplicate and an expired warning. Before any live pilot, also check foreground behavior, muted topics, revoked access, lost connectivity, a busy thread and a host asleep past the cutoff. Recheck facts on reconnect. Never urge an expired action. Record late or suppressed warnings as such. Respect device notification settings.

If stock T3 cannot deliver selectively, document the exact gap before considering a separate private delivery path. If the host sleeps through the useful window, report the coverage gap and revisit availability with the user. A different host or a new external messaging channel requires a separate choice.

## Answer
