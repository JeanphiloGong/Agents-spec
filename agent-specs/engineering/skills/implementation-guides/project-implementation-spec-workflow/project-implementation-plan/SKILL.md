---
name: project-implementation-plan
description: v0.8.1 - Plan one module or leaf version against real project source. Use when checking version boundaries or defining the increment, dependencies, documents and acceptance evidence in an existing .plan.md.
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

## Business capability boundary

Start from one complete user-observable business operation. Trace its input,
application orchestration, domain rules, persistence or external effects, and
result before selecting the leaf. The leaf owns the business behavior. Its V0–Vn
versions may deliver several coherent increments before the final version
completes that behavior.

Each implementation version needs one independently verifiable increment.
Only the final version targets the full business path. When extracting a
technical foundation from that path, verify it is reusable, independently
testable and consumed by a named business version.

Record both maps in the plan:

- business flow: the user action and end-to-end observable result
- technical dependencies: the modules, contracts, migrations and waves needed
  to deliver that result

## Planning model

Use stable semantic IDs for dependencies and numeric display outlines for
navigation. A composite node has children and no local V0–Vn line. A leaf owns one business
behavior and has a local V0–Vn roadmap. Each version is an observable increment
of that behavior. Required siblings use numeric outlines. Alphabetic
labels are reserved for alternatives or conditional branches under a
`branch_group`.

Keep implementation waves separate from outline order. Derive a topological
sequence from the actual dependency edges and record the current execution
pointer. A later-numbered module may be the first implementable prerequisite.

## Version plan contract

Update only the selected version `.plan.md` with:

- stable version ID, kind (`design` or `implementation`) and source baseline
- one-sentence business goal and observable before/after behavior
- business-flow position and observable increment, including required cross-module effects
- completion state: `intermediate` or `behavior-complete`
- included and explicitly excluded boundaries
- exact files and symbols the build will discuss or modify
- dependencies and required freeze evidence
- API changes delivered by the version, when applicable
- contract documents required by the bounded business flow
- ordered implementation steps and immediate checks
- acceptance evidence, freeze condition and next-version handoff

Use this shape:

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

## Contracts and source symbols

## Implementation path and steps

## Acceptance evidence

<Input, action, expected result and relevant failure outcome at this freeze>

## Freeze and next handoff
```

## Document selection

For each implementation version, compare the promised behavior with the
frozen baseline. Add each applicable output to `files` and name the change
and owning source or migration in the plan.

| Output | Change delivered by this version | What Build documents |
| --- | --- | --- |
| `api.md` | Public endpoint or API behavior | Operation, authorization, request, response and errors |
| `db.md` | Table, column, index, constraint or data migration | Dialect, before/after schema or data, migration order, existing rows and verification |
| `rpc.md` | RPC service or method contract | Service, method, messages and status codes |
| `event.md` | Published or consumed message contract | Producer, consumers, payload and delivery guarantees |
| `config.md` | Operator-facing key, default or required setting | Key, source, allowed values, default and effect of omission |
| `ui.md` | Page, interaction or state flow needing separate design | User actions, transitions, feedback and accessibility checks |

Link unchanged contracts under dependencies. Reading an existing table or
calling an unchanged API adds no output. An RPC-only change needs only
`rpc.md` among the interface documents. Keep small UI edits in the implementation
steps. For design versions, use `design-and-contracts.md` or the agreed design
references to describe proposed behavior without claiming runtime delivery.

## Operating loop

1. Recover the agreed scope, language, mode, selected node and user-observable business outcome. Separate user decisions, observed source facts, assumptions and open decisions.
2. Inspect the real baseline. Trace one complete operation from external input
   through orchestration, domain rules, persistence or external effects to the
   observable output. Name real paths and symbols.
3. Keep one behavior in its leaf. Recheck the
   [version sizing](../project-implementation-spec/SKILL.md#version-sizing)
   against actual edits and callers. Identify the earliest useful result a
   reader can run and keep without later edits. Check whether the rest adds
   another independently verifiable capability or finishes the same one.
4. If the frozen roadmap bundles distinct increments or separates inseparable
   edits, propose the smallest split or merge to Spec. Give each proposed
   version its check, handoff and affected dependencies. Leave the tree intact
   and withhold build readiness until the boundary is resolved. Otherwise
   record the before/after behavior, freeze condition and remaining scope.
5. Apply Document selection to the version's `files` list. Check every
   changed contract has an owner and every output has a reason.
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
   For each implementation increment, specify the scenario, input, runnable
   action or command, expected result and relevant failure outcome. Verify
   that no check requires a later version. Keep broader test guidance brief.

## Design and implementation versions

A design V0 explains the complete bounded business flow, delivers or reuses its
applicable contracts, and derives the implementation handoff. It is ready when
rules that affect data, authorization, timing, API semantics or failure effects
are settled. It does not claim runtime behavior.

An implementation version starts from a named freeze and describes complete
real-file edits, integration and a runnable check. Ordinary setup stays with
the capability that needs it. When a working toolchain is itself the requested
deliverable, demonstrate it on the project's build and tests. Installation
instructions alone do not qualify. Preserve an explicitly agreed
implementation-first V0 by its declared `kind`.

## Boundaries

- Do not initialize or renumber the specification tree.
- Do not defer required current-version behavior to an unnamed future version.
- Do not modify production source while planning.
- Do not create compatibility aliases for the removed implementation document skill name.

## Handoff

For a boundary defect, return the proposed roadmap correction to
`project-implementation-spec`. For a valid boundary, the output is the
selected `.plan.md`, plus a concise report of baseline,
selected node, dependencies, files, acceptance and unresolved
questions. The next invocation is `project-implementation-build` for the exact
version, or `project-implementation-review` when the plan itself needs review.

Read the applicable references for hierarchy, backend/frontend data flow,
contract writing and local planning records. These are heuristics. The real
source and the frozen specification remain authoritative.
