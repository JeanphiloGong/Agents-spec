# Planning Record

## Purpose

Preserve version decisions and unresolved planning questions, not implementation document writing progress or review findings. This record belongs to plan alone. No
build/review files, shared task ID, or sibling skill instructions are required.

## Recording Loop

1. Identify the chapter, frontend/backend mode, implementation document nodes, source baseline
   and latest agreed requirements.
2. Complete the version reasoning before translating conclusions into YAML.
   An unfinished decision stays an open question, not an invented agreement.
3. Write or update `planning.yaml` for this planning task. Reuse a supplied
   matching record, or default to `.agent-runs/implementation-plan/<topic>/planning.yaml`
   in the implementation-spec workspace. Announce the location; distinguish unrelated
   planning tasks instead of overwriting them.
4. Update after a material decision or before handoff. On resume compare the
   source baseline and requirement changes before reusing version decisions.
5. Verify stable node IDs are unique, each node has a frontend/backend mode,
   every node is explicitly `composite` or `leaf`, and every outline label has
   the correct parent. Qualify version IDs with their leaf, for example
   `share-ledger/share-model/V0` and `share-ledger/rule-engine/V1`; local V0
   labels can repeat across leaves. Verify child IDs and dependency edges exist
   and are acyclic, branch groups identify alternatives or conditions, the
   selected leaf/version exists, implementation waves form a topological order,
   and acceptance matches its design/implementation kind and public plan.
   External prerequisites name their source and promised version.

## Template

Populate with observed facts and concise conclusions. Null means unknown;
`proposed` does not mean the user has agreed. Do not retain placeholder values.

```yaml
feature: "Capability being planned"
requirements_source: "Decision document or conversation summary"
source_baseline:
  repository: "/path/to/project"
  revision: null
  relevant_changes: []
nodes:
  - id: "workspace"
    outline: "01"
    kind: "composite"
    parent: null
    path_kind: "required"
    branch_group: null
    branch: null
    directory: "01-workspace"
    mode: "frontend"
    outcome: "Workspace capability map"
    children: ["workspace/file-research"]
    depends_on: []
    wave: 0
    sequence: 0
    split_reason: "The chapter contains separate user actions and contracts"
  - id: "workspace/file-research"
    outline: "01.1"
    kind: "leaf"
    parent: "workspace"
    path_kind: "required"
    branch_group: null
    branch: null
    directory: "01.1-file-research"
    mode: "frontend"
    design_document: "/path/to/implementation specifications/workspace/file-research/.plan.md"
    contract_documents:
      - "/path/to/reference/docs/contracts/file-selection.md"
    children: []
    depends_on: []
    wave: 1
    sequence: 0
    status: "ready"
    unlocks: []
    blocked_by: []
decisions:
  - rule: "Confirmed behavior or proposed design choice"
    status: "agreed"
    reason: "Concise tradeoff, not a reasoning transcript"
versions:
  - id: "workspace/file-research/V0"
    kind: "design"
    starts_from: "Observed file UI, design sources and existing API"
    depends_on: []
    outcome: "Complete logic and contract documents ready for the bounded V1 implementation"
    includes: ["Complete user flow", "Delivered or reused interaction/API contracts", "Implementation and verification plan"]
    excludes: ["Production implementation"]
    targets: []
    acceptance: ["Source facts checked; blocking behavior/API choices resolved"]
    commit_when: ["Design document matches agreed decisions and V1 acceptance"]
selected_node: "workspace/file-research"
selected_version: "workspace/file-research/V0"
current_execution:
  node: "workspace/file-research"
  version: "workspace/file-research/V0"
  status: "ready"
  start_here: "Complete the bounded file-selection design and contracts"
  done_when: ["Source facts and blocking API choices are resolved"]
  next: []
implementation_order:
  - wave: 0
    nodes: ["workspace"]
    reason: "Parent capability map and boundaries"
    unlocks: ["workspace/file-research"]
  - wave: 1
    nodes: ["workspace/file-research"]
    depends_on: ["workspace"]
open_questions: []
next_planning_action: "Confirm the outstanding scope choice"
```

Use `agreed` or `proposed` for decision status. Targets name actual files and
symbols; acceptance names observable conditions. `commit_when` is a proposed
freeze condition, never permission to commit. No test-pass flags belong here.
For design V0, `contract_documents` lists actual delivered or reused authorities;
record the applicable reference checkpoint/revision when it is separate from
the source baseline. This list records delivery, not a substitute for writing
the documents. Keep their contents and explanations outside local records.

For implementation use `kind: implementation`, supply before/after runtime
behavior, executable reader checks and prerequisites. Do not relabel an
existing implementation-first V0 as design. Reuse supplied records without
bulk rewriting unrelated numbering. Design acceptance means decision/document
readiness, not successful execution. Keep proposed API changes and unresolved
user choices visibly unagreed. Composite nodes have no local version entries;
their record is the child map and dependency graph. Only selected or otherwise
explicitly planned leaf nodes receive qualified versions. `outline` is for
navigation, while `wave` and `sequence` are for implementation order; do not
derive one from the other.

## Boundaries

Keep the public plan readable: scenario, version rationale, scope and acceptance
remain visible. Local planning bookkeeping must not be its only source of
essential decisions. Report the record path separately. Record decisions and
evidence, not raw deliberation, credentials or private data.

Use the implementation-spec workspace, not an unrelated production repository. Keep the
record uncommitted. In Git resolve `git rev-parse --git-path info/exclude`,
preserve existing entries and add a local ignore rule only if needed; verify
with `git check-ignore` and `git ls-files`. Report already-tracked records rather
than untracking them. For an explicitly read-only request do not persist; report
that limit. Retain the planning record across sessions and report save failures.

Handoff is optional: provide this record or the public plan to build when the
user wants to continue. Build need not adopt its file format, location or IDs.
