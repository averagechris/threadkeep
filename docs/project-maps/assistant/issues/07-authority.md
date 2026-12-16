# Delegated authority

Type: grilling
Status: resolved
Blocked by: none

## Question

What may the assistant do while the user is away?

## Answer

Support investigation, drafting and specific outward actions permitted in advance. A mention, review request, worker or chat message cannot authorize a post. Start with [one scheduled update](14-first-action.md). No rule is enabled here.

A separate sender checks the current user-controlled rule just before publishing. Only that sender can use the publishing credential. The assistant and its workers cannot edit the rule, schedule, template or source snapshot. The assistant, its workers and their tools must lack equivalent access. An ordinary T3 chat message is distinct from posting to an outside destination.

Pause, revocation, missing evidence and an unreadable or changed rule leave a private draft. An uncertain delivery requires checking the destination before any retry. Record only the schedule slot, rule version, decision and receipt reference privately. Before live use, decide how to store and revoke the narrow credential and demonstrate that no equivalent publishing path is available to the assistant.
