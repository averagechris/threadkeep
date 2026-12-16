# First integration

Type: research
Status: resolved
Blocked by: none

## Question

What data does the desktop companion need for a useful first view?

## Answer

One local commitments note in the assistant workspace. Start with user-confirmed entries in a fictional fixture. T3 is authoritative for conversations and approvals. The note is authoritative only for the follow-ups the user chose to track. It is separate from enduring memory. A phone user asks the assistant to read it through T3.

Use a stable reference, next action, state, last observation and a human-readable source locator. For example, “B42 · Waiting · Ask for review after build passes · observed 09:12 · Build review, message 7.” Keep the item open until the user confirms closure. A passed build alone never implies approval. Explicitly requested tracking is the only way to add an item. Keep proposed edits in chat until permitted.

For the trial, only the main assistant edits the note with permission. No background or child writers. If edits conflict or evidence is missing, stop and ask. A stale snapshot is historical evidence only. The view shows when it last read the file and each item’s observation time. Invalid or missing data yields an unavailable state, never “all done.”

If [the comparison](04-desktop.md) earns a GUI, try a small Rust reader of one user-selected file. Render escaped text with no scripts from notes, arbitrary links, raw HTML, file includes or network fetches. Never feed note text back as instructions. Use a manual source locator before adding deep links. No database, listener, private RPC or new scheduler. The note contains work data and stays outside the repo.
