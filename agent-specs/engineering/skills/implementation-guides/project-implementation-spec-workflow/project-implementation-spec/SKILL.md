---
name: project-implementation-spec
description: v0.1.2 - Initialize a complete in-scope implementation specification for an existing project. Use when selecting the correct specification root, creating all planned version directories, hidden .plan.md files and the declared document manifest before detailed planning.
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
waves and declared file manifest. It does not write implementation lessons,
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
README content and resolve manifest paths relative to the selected root.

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
are already implied by the request. Generated documents are created only when
their version manifest declares them.

A version manifest distinguishes files required by the version from files that
are merely possible later outputs:

```yaml
versions:
  - id: identity-wallet/gitea-user-identity/V2
    kind: implementation
    directory: 02-identity-wallet/01-gitea-user-identity/v2
    files:
      - .plan.md
      - implementation-spec.md
      - api.md
    api_status: implemented-by-this-version
    depends_on:
      - identity-wallet/gitea-user-identity/V1
```

Use `api_status: none` for a design or domain-only version, and
`api_status: planned-for-later` when the plan names a future interface without
claiming that it exists. `api.md` is declared only for a version that owns an
API contract. Build must not create undeclared files.

## Root `.plan.md` contract

The root plan records the frozen map, not detailed code steps. It contains:

- specification ID, source repository and baseline revision
- module and leaf nodes with stable semantic IDs, display outlines and paths
- `kind: composite|leaf`, parent and required/alternative/conditional path
- branch groups and selected branches where a fork exists
- version IDs, version kinds, declared files and API status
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

A version plan records the intended work for one leaf version. During spec
initialization, create this file for every planned V0–Vn version. The later
`project-implementation-plan` invocation fills the selected version's exact
symbols, steps and acceptance evidence:

```markdown
# V2 Plan

- id: identity-wallet/gitea-user-identity/V2
- kind: implementation
- baseline: V1 freeze `<commit-or-document>`
- files: [implementation-spec.md, api.md]
- api_status: implemented-by-this-version

## Goal

## Included boundary

## Excluded boundary

## Dependencies

## API delivered by this version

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
7. Write the root manifest, dependency edges, implementation waves and current
   pointer. Declare only files that the later build is authorized to produce.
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
`.plan.md`, the root manifest declares dependencies and files, README navigation
resolves, and no generated document is falsely marked as implemented. The next
invocation is `project-implementation-plan` for one selected module or version,
not for discovering the missing version tree.
