---
name: project-implementation-spec
description: v0.1.6 - Initialize a complete in-scope implementation specification for an existing project. Use when selecting the specification root, creating all planned version directories and seeding their .plan.md files.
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

## Module and version `.plan.md` contracts

A module plan records its boundary, child leaves, owner, inputs and outputs,
invariants, failure paths, dependencies and local version roadmap. It does not
repeat the entire root map.

A leaf owns one complete business behavior. Its version plans record
independent increments toward that behavior. During spec initialization, create
this file for every planned V0–Vn version and list its
known deliverables under `files`. Apply the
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

## Included boundary

## Excluded boundary

## Dependencies

## Contract changes and document ownership

## Implementation steps

## Acceptance evidence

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
5. Derive the complete local version line for every selected leaf. Usually this
   includes a design V0 and the implementation versions needed to reach the
   requested capability. Stop at the agreed scope, not at the first unresolved
   detail.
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
known deliverables, and README navigation resolves. Use
`project-implementation-plan` to detail the selected module or version.
