# Early warning

Type: grilling
Status: resolved
Blocked by: none

## Question

Should the assistant notice changes that affect the user even when nobody tags them and they never asked to track the topic?

## Answer

Yes. Give the user time to make a better decision. A calendar entry, recent conversation or unresolved question can be reason enough to investigate. The user should not have to predict the disruption, name a source for each topic or maintain a list of alerts.

For example, a client expects a feature at a demo. An unassigned change rolls it back for their release channel. The useful message explains why the demo is at risk and offers a fallback while there is still time. The user can act without opening five tools.

## Proposed behavior

1. **Notice what matters.** Before a commitment, ask what the plan relies on and when a different choice would still help. Also look back from a new development to recent discussions and upcoming commitments. A time-based check catches a quiet change even without an incoming event.
2. **Look beyond direct requests.** Search approved sources for the missing fact. Start with a short recent window and upcoming work. Follow concrete links such as the same customer environment, feature, dependency or decision. Also look for work someone else has already done that could save the user effort. A keyword match alone is weak evidence. If a public fact could change the decision, use an approved public lookup with non-sensitive terms. Keep confidential identifiers, private text and inferred plans out of public queries. Skip a lookup if it would reveal them. No user-curated feed is required.
3. **Verify the consequence.** Check the original source, current status, affected audience and timing. A proposed code change does not prove a deployment. Name the uncertain part when the risk is credible and a cheap check would help. Drop stale, contradicted or irrelevant matches.
4. **Choose how to help.** Interrupt privately when a concrete option could disappear before the next normal check. Put useful, less urgent context in the next private briefing. Stay quiet when there is nothing new to do. Group related evidence. Interrupt again only if the recommendation materially changes, including a correction.
5. **Let the connection expire.** A passing interest is a hypothesis. It does not add a durable commitment, rewrite priorities or grant permission. Forget it when the decision passes, the user dismisses it or the evidence goes stale. Offer a way to mute a topic or correct a mistaken connection.

A useful alert says what changed, why it matters to this person now, what they can still do and where to verify it. Keep sensitive details behind an unlocked device. Asking a team member, changing a booking, replying to a client or posting a review all need separate authority. Nothing inferred here can enter the scheduled team digest.

## Artifacts

- [Blind replay](17-replay.md) tests relevance, timing and restraint.
- [Private delivery](18-delivery.md) tests whether a useful warning reaches the person in time.
