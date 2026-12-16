# Context expectations

Type: grilling
Status: open
Blocked by: none

## Question

If a priority changed outside the chat, should “what’s next?” reflect the change automatically?

## Proposal

Imagine the old plan says to review build B42. You move it to tomorrow in a note on the Mac. The phone still sees yesterday’s chat. The assistant can either check that note before answering, or rely on the conversation until you ask it to refresh.

Automatic checks take time and require the assistant to find the current note even when the desktop window is closed. Explicit refresh is easier to support but can give an outdated answer. In both cases, [permission to send](07-authority.md) must be checked separately every time. Test the [phone path](03-phone-proof.md) before considering upstream changes.

## Answer
