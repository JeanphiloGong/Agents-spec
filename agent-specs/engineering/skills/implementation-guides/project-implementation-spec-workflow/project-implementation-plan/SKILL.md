---
name: project-implementation-plan
description: v0.6.1 - Plan one module or leaf version inside an existing implementation specification against real project source. Use when defining a .plan.md boundary, dependencies, API surface, implementation order and acceptance evidence.
---

# Project Implementation Plan

## Purpose

Fill one already-created module or leaf-version `.plan.md` inside an existing
implementation specification. The structure must already have been initialized
by `project-implementation-spec`. This skill turns a frozen location into a
build-ready plan against the real source repository.

It does not create modules, versions, branches or the specification root. It
does not write `implementation-spec.md`, `api.md` or contract bodies. It may
update the selected `.plan.md` and the root execution pointer when the selected
work changes the agreed implementation order.

## Required inputs

Read, in order:

1. the specification root `.plan.md` and README
2. the selected module `.plan.md`
3. the selected leaf-version `.plan.md`
4. declared dependencies and their freeze evidence
5. the real project rules, source baseline, callers, contracts and tests

If the target directory or `.plan.md` is absent, stop and report a spec defect.
Do not repair the tree by silently creating a new node. If the requested scope
is composite, map its child candidates and select a bounded leaf before writing
a version plan.

## Planning model

Use stable semantic IDs for dependencies and numeric display outlines for
navigation. A composite node has children and no local V0–Vn line. A leaf has
one local version line. Required siblings use numeric outlines. Alphabetic
labels are reserved for alternatives or conditional branches under a
`branch_group`.

Keep implementation waves separate from outline order. Derive a topological
sequence from the actual dependency edges and record the current execution
pointer. A later-numbered module may be the first implementable prerequisite.

## Version plan contract

Update only the selected version `.plan.md` with:

- stable version ID, kind (`design` or `implementation`) and source baseline
- one-sentence goal and observable before/after behavior
- included and explicitly excluded boundaries
- exact files and symbols the build will discuss or modify
- dependencies and required freeze evidence
- API status, with endpoint ownership only when this version implements it
- contract documents required by the bounded business flow
- ordered implementation steps and immediate checks
- acceptance evidence, freeze condition and next-version handoff

Use this shape:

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

## Contracts and source symbols

## Implementation path and steps

## Acceptance evidence

## Freeze and next handoff
```

`api.md` is planned only when the version actually delivers an API contract.
Use `api_status: none` for design or domain-only versions and
`planned-for-later` when a future interface is mentioned without claiming it
exists. A future endpoint list is not an implemented API.

## Operating loop

1. Recover the agreed scope, language, mode and selected node. Separate user
   decisions, observed source facts, assumptions and open decisions.
2. Inspect the real baseline. Trace one complete operation from external input
   through orchestration, domain rules, persistence or external effects to the
   observable output. Name real paths and symbols.
3. Check the selected node's boundary. Split again only when independent
   invariants, state ownership, failure paths or outputs make the current leaf
   unverifiable. Record the split as a spec change requiring the user's scope,
   rather than creating an untracked directory.
4. Define the version's smallest observable capability. State what the reader
   can do before and after this version, what it reuses and what remains later.
5. Derive exact document outputs and API status from that capability. Every
   required document must have an owner, consumer and acceptance evidence.
6. Choose an implementation path from the business operation and existing code.
   For a rule-heavy backend, explain the core objects, invariants and state
   transitions before the methods that enforce them. Then order orchestration,
   data access or external effects, and interface wiring by actual dependencies.
   Use DDD patterns where they express a distinct invariant, transition, or
   lifecycle. A simple query can reuse the existing repository and response
   mapping directly. For frontend work, start with the user action, interaction
   states and data needs. Briefly explain why this path fits and what it reuses.
   Keep version boundaries tied to observable capabilities. Order the edits
   within the version separately, mapping them to real files and symbols.
   Include the callers, configuration and migrations the version needs.
7. Derive dependency order, wave membership, current pointer and next unlock.
8. Validate the `.plan.md` links, IDs, paths, YAML snippets and acceptance
   commands. Keep execution records local and separate from public plan prose.
   Specify a reader check with the scenario, input, runnable action or command,
   and expected result. Keep broader test guidance brief and in prose by default.

## Design and implementation versions

A design V0 explains the complete bounded business flow, delivers or reuses its
applicable contracts, and derives the implementation handoff. It is ready when
rules that affect data, authorization, timing, API semantics or failure effects
are settled. It does not claim runtime behavior.

An implementation version starts from a named freeze and describes complete
real-file edits, integration and a runnable check. Setup, a file inventory or a
contract summary is not an implementation checkpoint. Preserve an explicitly
agreed implementation-first V0 by its declared `kind`.

## Boundaries

- Do not initialize or renumber the specification tree.
- Do not invent API behavior to fill a file list.
- Do not defer required current-version behavior to an unnamed future version.
- Do not modify production source while planning.
- Do not create compatibility aliases for the removed implementation document skill name.

## Handoff

The output is the selected `.plan.md`, plus a concise report of baseline,
selected node, dependencies, files, API status, acceptance and unresolved
questions. The next invocation is `project-implementation-build` for the exact
version, or `project-implementation-review` when the plan itself needs review.

Read the applicable references for hierarchy, backend/frontend data flow,
contract writing and local planning records. These are heuristics. The real
source and the frozen specification remain authoritative.
