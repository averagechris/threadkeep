# Conversation ownership

Type: research
Status: resolved
Blocked by: none

## Question

Which system owns a conversation started on desktop and continued on iPhone?

## Answer

Use one ordinary thread in a dedicated assistant project on one reachable T3 server. Run trials under the [isolated identity](02-access.md). Bind by environment, project and thread ID. A title is a label. If the binding disappears, show it as unavailable and require explicit rebinding. Never choose a similar thread or create a replacement silently.

T3 owns history, dispatch, run state, approvals and delegation. Both native clients talk directly to T3. Threadkeep sends through the [same T3 thread](08-compatibility.md). The [local note](11-note.md) only supplies optional follow-ups. A phone message bypasses Threadkeep entirely, so any guarantee that depends on intercepting that message is invalid.

Keep standing instructions and approved notes in the assistant workspace, outside work repositories. Reference a small, explicit file from the instructions. Keep drafts separate. A provider may skip a reread, especially on resume. [Context expectations](05-context.md) determine what counts as success.

The [T3 v0.1.16 mobile composer](https://github.com/pingdotgg/t3code/blob/v0.1.16/apps/mobile/src/state/use-thread-composer-state.ts#L943-L955) and [thread detail screen](https://github.com/pingdotgg/t3code/blob/v0.1.16/apps/mobile/src/features/threads/ThreadDetailScreen.tsx#L1418) support the design. Source inspection cannot establish pairing, background delivery or provider behavior on a specific phone.
