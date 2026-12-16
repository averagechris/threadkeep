# First standing rule

Type: grilling
Status: resolved
Blocked by: none

## Question

Which action should the bot publish first under a standing rule?

## Answer

A scheduled update to one specific destination. The schedule, real destination and actual content need user approval before enabling anything.

For the [simulation](15-sender.md), use a fictional weekday slot at 09:00 in a fixed time zone and destination “Team digest.” Allow one update per slot before 09:10. Use a fixed template, “Open reviews {count} · Waiting on me {count}”, filled with nonnegative counts from an approved snapshot. The sender builds the text itself. No arbitrary text, recipients or attachments come from the assistant.

Test a pause switch and an expiry date. An incoming event may change the next digest’s counts. It cannot trigger an immediate post.
