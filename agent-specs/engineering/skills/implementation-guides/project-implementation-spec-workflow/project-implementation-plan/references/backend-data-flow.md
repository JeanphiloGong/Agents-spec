# Backend Data Flow Reference

Use this map to find the right boundaries before naming backend implementation document
submodules. The actual project architecture and contracts remain authoritative.

## Trace one real operation

```text
external input or worker event
→ parsing and boundary validation
→ application orchestration
→ domain decision
→ persistence or external effect
→ response, event or observable state
```

For each handoff record the value, owner, side effect, failure stop and
transaction or retry boundary. A type annotation or endpoint list does not
prove that this flow exists.

## Candidate capability boundaries

These are starting points, not mandatory modules:

- identity and authorization;
- input or external-event verification;
- rule evaluation;
- state or ledger mutation;
- external integration and effect delivery;
- confirmation and reconciliation;
- recovery and idempotency.

Split only when the candidate has its own contract, invariant and runnable
acceptance. Keep mapping, repositories and helpers inside the leaf that owns
their behavior unless they have an independent lifecycle or consumer.

## Invariant questions

- Which actor owns the transition?
- Which state changes together atomically?
- What must remain true after a retry or duplicate request?
- Which facts are authoritative, and which are derived projections?
- What does a caller observe before, during and after an external effect?
- Which failure leaves a durable record, and which failure leaves no effect?

## Boundary checks

For each leaf plan, include at least one check for the relevant boundary:

- invalid or unauthorized input;
- duplicate or concurrent request;
- persistence conflict or transaction rollback;
- external timeout or partial success;
- replay from the stored state;
- response mapping that does not expose persistence details accidentally.

Do not add defensive checks for impossible internal states merely to make a
diagram look complete. Add a check when a real caller, external system or
business invariant makes the boundary meaningful.

## Version progression

A useful backend leaf often progresses like this:

```text
V0  bounded behavior, contracts and decisions
V1  pure or in-memory rule with a runnable check
V2  owned persistence and the real caller
V3  external effect, transaction or authorization boundary
V4  duplicate, concurrency, retry and reconciliation behavior
```

Do not force every leaf to use all of these versions. Skip a stage when the
project already supplies it or the leaf does not own it. Never advertise an
external effect while leaving its caller, persistence or failure semantics for
a later version.
