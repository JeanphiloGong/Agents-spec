# Tutorial Hierarchy Reference

Use this reference when a requested tutorial covers more than one independent
behavior, subsystem or failure path. It defines how to choose the level at
which V0–Vn should begin.

## Node types

```text
tutorial project
└── chapter or top-level capability
    └── composite node
        └── leaf node
            └── V0–Vn
                └── implementation steps and checks
```

- A **chapter** names the user-facing or system-facing capability being taught.
- A **composite node** groups children and owns their map, boundaries, order and
  dependency edges. It does not receive a local version line.
- A **leaf node** owns one independently teachable behavior. It receives a
  `plan.md` and its own V0–Vn line.
- A **version** adds one observable capability to the same leaf. It may contain
  multiple file edits, but they share one behavioral checkpoint.

## Planning order

1. State the chapter outcome and the real project baseline.
2. Identify independent actors, state owners, invariants and failure paths.
3. Create composite children when those boundaries cannot be taught and frozen
   together.
4. Draw dependency edges between children. Use qualified IDs such as
   `share-ledger/rule-engine` and `share-ledger/share-model/V1`.
5. Select the first leaf whose prerequisites are observable in the source.
6. Derive that leaf's V0–Vn from its own baseline and contracts.
7. Keep sibling leaves as a roadmap until their prerequisites and current scope
   are intentionally selected.

## Split test

Split a node when at least two of these describe different ownership or
acceptance boundaries, and the split produces meaningful behavior:

- independent business invariant;
- different input or output contract;
- different state owner or transaction boundary;
- different failure, retry or recovery path;
- reusable result consumed by another child;
- independently runnable and freezeable check.

Do not split merely because the code uses different files, classes, tables,
routes or packages. Those remain ordered steps inside a leaf version when they
implement one behavior.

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

Composite `plan.md` files should contain:

- outcome and scope;
- child map and split reasons;
- dependency graph and suggested order;
- reference maps used;
- selected next leaf and its prerequisite status;
- deferred children and why they are deferred.

Leaf `plan.md` files should contain:

- bounded business flow and contracts;
- leaf-local V0–Vn table;
- exact source baseline and affected callers;
- implementation steps and reader checks for the selected version;
- freeze condition and next leaf/version dependency.

Do not make every future leaf fully specified before one leaf can be built and
verified. A complete parent map and one complete selected-leaf plan are enough
for a planning checkpoint.
