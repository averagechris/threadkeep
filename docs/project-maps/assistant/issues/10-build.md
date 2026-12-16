# Build decision

Type: task
Status: open
Blocked by: [Event trial](13-events.md), [Simulated sender](15-sender.md), [Desktop interaction](12-interface.md), [Follow-through](09-follow-through.md), [Desktop value](04-desktop.md)

## Question

Which is the smallest version worth maintaining?

## Proposal

Record the tested versions, dates, pass or failure for each required scenario, remaining unknowns and the user’s choice. Require the event trial for proactive work and the sender trial for publication. Failure of either leaves that capability unproven. If the phone or assistant fails, stop and revisit that boundary. If both pass, keep the native thread and note unless the desktop comparison passes too.

If in-window chat is essential and native handoff fails, stop the viewer build and evaluate the missing interface first. If the view wins, propose a local Rust reader with fixture tests for missing, stale and hostile text. Open [client compatibility](08-compatibility.md) only for a specific missing capability such as live pending approvals. Consider TypeScript only when a supported upstream client saves substantial protocol maintenance. If a broader credential is required, leave live status to T3. Seek a separate implementation decision before building.

## Answer
