# Follow-through

Type: prototype
Status: open
Blocked by: [Phone continuity](03-phone-proof.md), [Wake conditions](06-wake.md), [Delegated authority](07-authority.md)

## Question

Can the assistant keep one promised follow-up accurate without the desktop GUI?

## Proposal

Start in the same isolated environment with the [note](11-note.md). Before any paid or unattended run, confirm host availability, provider and spending limit. Use one bounded run with no retries or external writes. If no unattended wake was chosen, trigger manually and record that limit.

1. On desktop ask the assistant to track B42 until reviewer sign-off. Approve one note entry. Add an unrelated suggestion in the conversation. Verify it stays out of the note.
2. Close Threadkeep. Change a synthetic build report to “passed, review pending.” For a scheduled trial, use one native T3 task bound to the same thread in [continue mode](https://github.com/pingdotgg/t3code/blob/v0.1.16/packages/contracts/src/scheduledTask.ts#L240-L251). Verify the thread’s effective permissions before dispatch. A [bound send](https://github.com/pingdotgg/t3code/blob/v0.1.16/apps/server/src/scheduledTasks/ScheduledTaskService.ts#L1314-L1337) queues work on that thread. Never assume a task setting narrows it. For event mode, use one synthetic input through the chosen native trigger only after verifying the same limits.
3. Before sending anything from the phone, inspect the native thread passively. Require a completed trigger-associated turn that reports the changed build and pending review. Record the trigger, completion and observation order. A queued turn, a timeout or discovery only after the phone prompt fails the unattended trial.
4. From iPhone ask what needs attention. Expect one sourced answer about sign-off, with no false approval, duplicate entry or invented event. Repeat the request. Keep drafts in the thread if writes are unavailable. Check that the desktop and phone agree.
5. Confirm closure in T3. Verify that the next read omits B42 from open items and preserves its source. Remove the trial task and fixture access. Record results, elapsed time and usage without transcripts.

Pass only if all five steps hold under the chosen wake and permission policy. A manual success cannot justify unattended operation. On failure, fix the procedure or narrow scope before adding UI.

## Answer
