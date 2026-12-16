# Shared chat

Type: prototype
Status: open
Blocked by: [Phone continuity](03-phone-proof.md)

## Question

Can a Mac client send to exactly the same thread as the phone without taking control of the rest of T3?

## Proposal

Use the [isolated host](02-access.md). Record exact versions and effective access. Try T3’s [read-only MCP interface](https://github.com/pingdotgg/t3code/blob/v0.1.16/apps/server/src/mcp/McpToolAccess.ts#L126-L135) for the history test before writing a custom client. Measure which threads it can read. This alone cannot supply chat. Evaluate sending separately and reject any solution that needs blanket control. The [client runtime](https://github.com/pingdotgg/t3code/blob/v0.1.16/packages/client-runtime/package.json) is private. [T3’s authorization table](https://github.com/pingdotgg/t3code/blob/v0.1.16/apps/server/src/auth/RpcAuthorization.ts#L54-L68) groups unrelated operations. Treat a general session as too broad.

1. Create two unrelated synthetic threads. Require server denial of unrelated search, reads, sends and terminal access. If native grants are broader, reject the shared work server. Evaluate a dedicated assistant environment first. Add a narrow host interface for history and plain messages only if the remaining grant still exceeds those needs. Record who holds broader access. Never expose that credential to a renderer. If this cannot be contained, stop and propose a small upstream hook.
2. Send a unique question in Threadkeep, reply on iPhone, then respond in T3 desktop. Verify identical ordered messages on all three clients, one thread ID, no mirrored transcript. Change priorities outside the chat between turns and repeat the [freshness test](05-context.md).
3. Disconnect after sending but before confirmation. Reconcile from T3 before retry. Submit from both devices while busy. Require no silent loss, duplicate turn or cross-thread delivery. With an approval pending, disable ordinary sends in Threadkeep and direct the user to T3. Check what happens if an approval arrives mid-send.
4. Test revocation, a project move, an [archived thread](https://github.com/pingdotgg/t3code/blob/v0.1.16/apps/server/src/project/ThreadWorkspaceService.ts#L196), a missing thread and duplicate titles separately. Disable sends on a stale binding even when history remains readable. Identify the state and require explicit rebinding. Never fall back to a new thread. Test reconnect and version mismatch.

Pass only when every required behavior and access limit holds. Keep binding and access checks in a local Rust process. Compare a small TypeScript adapter if it avoids maintaining a private protocol. Do not build the rest of the GUI to answer this question.

## Answer
