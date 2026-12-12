# Ledger and Settlement Reference

Use this map for share ledgers, treasury balances, redemption, token movement
and other flows where an internal record and an external settlement must agree.
It is a planning aid; accounting, product and contract decisions still belong
to the project and its authoritative documents.

## Common flow

```text
source event
→ qualification and rule match
→ amount calculation
→ internal issuance or reservation
→ external settlement request
→ confirmation
→ reconciliation and recovery
```

Each arrow may be a separate child when it owns a different invariant,
transaction boundary or failure path.

## Useful child boundaries

- **model and invariants:** units, identifiers, total supply, ownership and
  allowed state transitions;
- **rule engine:** contribution input, rule version, matching and calculated
  amount;
- **internal ledger:** issuance, balance mutation, total update and query;
- **idempotency:** event key, duplicate request, concurrent request and retry;
- **settlement adapter:** credential or signed certificate, contract call and
  transport result;
- **confirmation:** pending, confirmed, failed and unknown transaction states;
- **reconciliation:** comparison of internal and external facts, repair policy
  and operator-visible evidence.

These boundaries should not be treated as a fixed seven-module template. Merge
two only when they share ownership and can be frozen together; split one when
its state transitions or recovery semantics cannot be explained in one leaf.

## Invariants to settle before implementation

- Internal supply and balance changes obey the issuance or redemption rule.
- Every externally meaningful event has a stable identity for replay and
  duplicate detection.
- A retry cannot create a second issuance or deduction.
- Pending external work is not reported as confirmed.
- An unknown external result remains recoverable and auditable.
- Reconciliation can identify disagreement without silently rewriting history.

## Version progression

For a selected leaf, choose only the versions its promise needs. A typical
line is:

```text
V0  business flow, state machine and contract decisions
V1  deterministic calculation or state transition
V2  durable record and query path
V3  idempotent or concurrent execution
V4  external settlement and confirmation
V5  reconciliation and recovery
```

Do not put all of these stages into one version merely because they belong to
one business feature. Do not split a single balance mutation into separate
versions for its model, repository and service when the reader cannot observe a
meaningful capability between them.

## Acceptance evidence

At each freeze, name the facts a reader can inspect:

- input event and matched rule;
- before and after balances or supply;
- stored idempotency key and repeated-request result;
- transaction status and confirmation boundary;
- reconciliation report for matching, missing or conflicting facts.
