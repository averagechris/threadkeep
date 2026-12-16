# Client compatibility

Type: prototype
Status: open
Blocked by: [Context expectations](05-context.md)

## Question

Can a narrowly scoped client read the bound thread and recover its state without gaining unrelated access?

## Proposal

After the phone experiment, test against a disposable T3 environment. Record the exact client and server revisions, operations, effective authorization and failure behavior. Compare an upstream client with a minimal adapter. Exercise wrong environment, expired access, duplicate observations, offline recovery, unknown response and archived thread. Pass only when the view converges to the native thread, stale state is obvious and access stays within the [boundary](02-access.md). Otherwise keep a fixture and document the missing upstream capability.

## Answer
