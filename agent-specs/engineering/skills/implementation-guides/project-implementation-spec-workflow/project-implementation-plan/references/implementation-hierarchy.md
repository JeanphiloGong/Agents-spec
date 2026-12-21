# Implementation specification Hierarchy Reference

Use this reference when a requested implementation document covers more than one independent
behavior, subsystem or failure path. It defines how to choose the business
behavior boundary and how to stage its V0–Vn increments.

## Node types

```text
implementation specification
└── chapter or top-level capability
    └── composite node
        └── leaf node
            └── V0–Vn
                └── implementation steps and checks
```

- A **chapter** names the user-facing or system-facing capability being implemented.
- A **composite node** groups children and owns their map, boundaries, order and
  dependency edges. It does not receive a local version line.
- A **leaf node** owns one independently verifiable business behavior. It
  receives a `.plan.md` and its own V0–Vn roadmap.
- A **version** adds one coherent observable increment to the same leaf. It may
  contain multiple file edits, but they share one behavioral checkpoint. The
  final version is marked `behavior-complete` only when the full behavior runs
  from input to result.

## Identity, outline and branches

Give every node two identifiers:

- `id`: a stable semantic path used by links and dependencies, such as
  `share-ledger/rule-engine`;
- `outline`: a display label used for navigation, such as `05.2`.

Store `parent`, `path_kind`, `directory`, `wave` and `sequence` separately.
Do not use a renumberable outline as the dependency ID or as the implementation
order.

Use numeric children for required capabilities that all belong to the parent:

```text
05-share-ledger/
├── 05.1-share-model/
├── 05.2-rule-engine/
└── 05.3-issuance-ledger/
```

Use alphabetic labels only for alternative or conditional routes under a
`branch_group`:

```text
05.2-rule-engine/
└── branches/
    ├── 05.2.a-table-based/
    └── 05.2.b-expression-based/
```

`05.2.a` and `05.2.b` are not two required siblings. The plan must identify the
selected route, merge condition or unresolved decision. A leaf's `V0–Vn` stays
below the selected route; the branch label never replaces its version line.

## Planning order

1. State the chapter outcome and the real project baseline.
2. Identify independent actors, state owners, invariants and failure paths.
3. Create composite children when those boundaries cannot be taught and frozen
   together.
4. Assign stable IDs, outline labels and parent relationships. Mark branches as
   required, alternative or conditional.
5. Draw dependency edges between children. Use qualified IDs such as
   `share-ledger/rule-engine` and `share-ledger/share-model/V1`.
6. Topologically group ready nodes into implementation waves and record the
   current execution pointer.
7. Select the first leaf whose prerequisites are observable in the source.
8. Derive that leaf's V0–Vn from its own baseline and contracts. Mark each
   version `intermediate` or `behavior-complete`, and give every intermediate
   version a concrete handoff to the next increment.
9. Keep sibling leaves as a roadmap until their prerequisites and current scope
   are intentionally selected.

## Business node boundaries

Create sibling leaves only for separately meaningful business behaviors.
Look for at least two signs of distinct ownership or acceptance boundaries.

- independent business invariant;
- different input or output contract;
- different state owner or transaction boundary;
- different failure, retry or recovery path;
- reusable result consumed by another child;
- independently runnable and freezeable check.

## Version boundaries within a leaf

Apply [version sizing](../../project-implementation-spec/SKILL.md#version-sizing)
within each behavior. A version can add a new guarantee under the same owner.
For example, saving and reading a project can precede proving that concurrent
submissions create only one project. Keep the constraint, caller and conflict
handling needed for that guarantee together. An extra assertion about the
same result belongs with the check. File and layer boundaries alone never
justify a new version.

## Leaf gate

A node may receive V0–Vn only when the plan can answer all of these questions:

- Who or what triggers it?
- What input does it accept and what output or effect does it produce?
- Which invariant does it own?
- Where does its state live and who may change it?
- What happens on invalid input, conflict, timeout and retry?
- Which existing source symbols and callers form the baseline?
- What can a reader run to freeze the current version?

If an answer requires an unplanned sibling, keep the node composite or mark the
dependency explicitly before writing its version line.

## Stop rule

Stop recursive decomposition when another split would produce a file-layer,
helper-layer or table-layer lesson without a separate observable outcome. The
version then explains those implementation steps in dependency order.

## Parent and leaf documents

Composite `.plan.md` files should contain:

- outcome and scope;
- child map and split reasons;
- dependency graph and suggested order;
- reference maps used;
- selected next leaf and its prerequisite status;
- stable IDs, outline labels and directory paths;
- required children versus alternative or conditional branches;
- implementation waves and the current execution pointer;
- deferred children and why they are deferred.

Leaf `.plan.md` files should contain:

- bounded business flow and contracts;
- leaf-local V0–Vn table;
- exact source baseline and affected callers;
- implementation steps and reader checks for the selected version;
- freeze condition and next leaf/version dependency.

Do not make every future leaf fully specified before one leaf can be built and
verified. A complete parent map and one complete selected-leaf plan are enough
for a planning checkpoint.
