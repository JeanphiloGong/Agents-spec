---
name: project-implementation-spec
description: v0.1.7 - Map business behaviors to independently verifiable implementation versions. Use when initializing an implementation specification or revising the scope of its version roadmap.
---

# Project Implementation Spec

## Purpose

Initialize the durable structure for an implementation specification before any
module or version is planned in detail. The specification is written against an
existing project and remains readable to both engineers and agents. Its prose
may use beginner-friendly steps, while its public identity is an implementation
specification.

This skill owns structure initialization. It freezes the root, module and
version tree, stable IDs, display outlines, dependency edges, implementation
waves and version plans. It does not write implementation lessons,
choose unresolved business rules, or invent runtime APIs.

## Output tree

Select the specification root before creating files. There are two supported
repository modes:

```text
production code repository
└── implementation-spec/
    ├── README.md
    ├── .plan.md
    └── modules and versions

dedicated implementation-spec repository
├── README.md
├── .plan.md
└── modules and versions
```

Use the requested destination when explicit. Otherwise, use the destination
repository's README and layout to identify its purpose. When the specification
lives alongside production source, use `implementation-spec/` under that
repository's Git root. When the destination is dedicated to the specification,
use its Git root directly, even if the source lives in another repository.
For an existing specification, reuse its established root. Preserve existing
README content and resolve module and version paths relative to the selected root.

After selecting the root, create the requested specification tree:

```text
<specification-root>/
├── README.md
├── .plan.md
├── contracts/
└── <module>/
    ├── .plan.md
    └── <leaf>/
        ├── .plan.md
        └── v0/
            ├── .plan.md
            └── design-and-contracts.md
```

For the requested capability, evaluate the complete implementation path during
initialization and create every version that belongs to that agreed scope.
Every module and version directory receives a tracked `.plan.md`, hidden by
filename but intentionally committed. A version may begin as a roadmap
placeholder, but its goal, kind, predecessor and expected outputs must be
recorded. Do not stop after creating V0 when the later implementation versions
are already implied by the request.

## Root `.plan.md` contract

The root plan records the frozen map, not detailed code steps. It contains:

- specification ID, source repository and baseline revision
- module and leaf nodes with stable semantic IDs, display outlines and paths
- `kind: composite|leaf`, parent and required/alternative/conditional path
- branch groups and selected branches where a fork exists
- version IDs and links to their `.plan.md` files
- dependency edges and topological implementation waves
- current execution pointer and explicitly deferred scope
- shared contract owners and links to actual source authorities

Numeric outlines are navigation labels. Stable IDs own dependencies and links.
Alphabetic labels identify alternatives or conditional branches under a branch
group. Do not use a version line on a composite node.

## Version sizing

Before creating directories, trace each business behavior from its trigger
to the agreed outcome. Keep that behavior in one leaf. Inspect the actual
baseline and record existing capabilities as dependencies. Size only the
changes still needed.

1. Look for points where a reader can stop, run the work so far and observe
   a new result. Consider a new rule, concurrency guarantee, durable state,
   external effect, asynchronous confirmation or recovery after failure.
2. At each point, ask whether the earlier result can be checked without later
   edits, kept as a useful Git checkpoint and reused by the remaining work.
   If the remaining work adds a distinct, independently testable result,
   split there. Repeat on both parts, including the final integration.
3. Keep edits together when splitting would break a required invariant or
   leave only setup, scaffolding or a layer with no testable behavior.
   A requested toolchain can stand alone if the project builds and tests
   with it. Installation alone proves too little.
   Keep multiple checks of the same guarantee within that version. Stop when
   each version delivers one such result. A simple capability may need just
   V1. Never choose a count from a template, file count or chapter number.
4. Record the proposed sequence in the leaf roadmap. For each version give
   the starting state, new result, immediate check and expected outcome,
   relevant failure case and handoff. Explain any decision to combine
   seemingly independent results. A checkpoint describes when a commit would
   be meaningful. It does not authorize a commit.

Usually start with a design V0. Review its flow, decisions and contracts
as documents.
Preserve an agreed implementation-first V0 and apply the same sizing test
as for V1–Vn. Mark design and partial increments `intermediate`. Reserve
`behavior-complete` for the final implementation version targeting the full
end-to-end check. A planned check is not evidence of execution.

## Module and version `.plan.md` contracts

A module plan records its boundary, child leaves, owner, inputs and outputs,
invariants, failure paths, dependencies and local version roadmap. It does not
repeat the entire root map.

Seed each version's `.plan.md` from its roadmap entry and list its known
deliverables under `files`. Apply the
[document selection rules](../project-implementation-plan/SKILL.md#document-selection)
to known changes. For example, seed both `api.md` and `db.md` when a version
adds an endpoint and a table. Leave uncertain outputs for Plan to resolve
against source. Create no placeholder documents.

```markdown
# V2 Plan

- id: identity-wallet/gitea-user-identity/V2
- kind: implementation
- baseline: V1 freeze `<commit-or-document>`
- files: [implementation-spec.md, api.md, db.md]

## Goal

## Business behavior and increment

- behavior: <complete business behavior owned by this leaf>
- completion: intermediate | behavior-complete
- increment: <observable result delivered by this version>
- full-flow handoff: <prior state, next state and remaining steps>

## Included boundary

## Excluded boundary

## Dependencies

## Contract changes and document ownership

## Implementation steps

## Acceptance evidence

<Input, action, expected result and relevant failure outcome at this freeze>

## Handoff to the next version
```

The spec skill owns the complete version roadmap and file skeletons. The plan
skill deepens one existing version plan. A spec initialization may leave
unresolved decisions explicitly marked as open, but it must not silently select
behavior that changes data, authorization, timing or API semantics. If an open
decision changes the version boundary, record the affected alternatives and
their downstream versions instead of omitting the rest of the roadmap.

## Operating loop

1. Identify the existing source repository, specification repository and
   baseline revision. Classify the current checkout as a production code
   repository or a dedicated specification repository. Read project rules and
   preserve existing files.
2. Inspect the requested capability broadly enough to identify composite nodes,
   bounded leaves, shared contracts and genuine alternatives.
3. Assign stable IDs and display outlines independently. Keep ordinary required
   children numeric and use alphabetic branch labels only for forks.
4. Select the specification root using the destination rules above.
5. Apply [version sizing](#version-sizing) to every selected leaf before
   freezing its V0–Vn roadmap. For an authorized revision, preserve completed
   checkpoints and update the affected plans, dependencies and navigation.
6. Freeze module, leaf and every planned version directory. Add root, module
   and version `.plan.md` files with their ownership, predecessor and status.
7. Write the root roadmap with version plan links, dependency edges,
   implementation waves and the current pointer.
8. Write README navigation that points to the actual paths and explains the
   spec/build/review lifecycle.
9. Validate paths, links, YAML examples and duplicate IDs. Report unresolved
   decisions instead of filling them with guessed implementation details.

## Boundaries

- Do not write `implementation-spec.md`, `api.md` or contract bodies as part of
  initialization unless the user explicitly requests a same-turn build.
- Do not create production code, migrations, routes or external services.
- Do not create a nested `implementation-spec/` when the current repository is
  already a dedicated specification repository.
- Do not rename or reorganize an existing specification without explicit scope.
- Do not create compatibility aliases for old skill or directory names.

## Completion

Initialization is complete when every frozen node has a stable ID and path, the
full agreed V0–Vn roadmap exists, each module and planned version has a
`.plan.md`, the root roadmap records dependencies, each version plan lists its
known deliverables, each proposed implementation check depends only on
work through its own version, and README navigation resolves. Use
`project-implementation-plan` to detail the selected module or version.
