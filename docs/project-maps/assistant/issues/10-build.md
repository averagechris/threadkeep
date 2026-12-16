# Build decision

Type: task
Status: open
Blocked by: [Phone continuity](03-phone-proof.md), [Shared chat](08-compatibility.md)

## Question

Can we safely build the shared conversation, and what else is ready?

## Proposal

Record tested versions, evidence and failures by capability. Require the same thread on all clients, automatic priority checks and bounded access before proposing a chat build. A note viewer alone fails the requirement. If stock T3 cannot support a limit, identify the smallest upstream change and its maintenance cost. Do not silently widen access or promise freshness.

- **Chat** starts with a local Rust process and a separate Mac window. Use TypeScript where the UI or a supported client makes it worthwhile.
- **Agenda** earns its place through the [comparison](04-desktop.md). It does not gate chat.
- **Early warning** requires [blind replay](17-replay.md) and [private delivery](18-delivery.md). A direct mention test cannot establish this capability.
- **Direct follow-ups** require [follow-through](09-follow-through.md) and the [event trial](13-events.md).
- **Scheduled publishing** requires the [sender trial](15-sender.md) and separate approval of the live rule and credentials. Keep it disabled until then.

Report partial readiness honestly. Passing chat alone leaves the whole assistant unproven. Request a separate implementation decision before building.

## Answer
