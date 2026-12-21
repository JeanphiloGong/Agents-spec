---
name: project-implementation-build
description: v0.5.1 - Build declared implementation specification documents against real project source. Use when turning an approved version .plan.md into one verifiable increment with ordered steps, contracts and reader checks.
---

# Project Implementation Build

## Overview

Read the selected version `.plan.md` and produce only its declared implementation specification documents in
frontend or backend mode. For an implementation version, produce the declared implementation specification,
not a production patch or a standalone mock application.
For coding versions use the actual baseline and replay implementation document changes in an
isolated copy to establish what the document really delivers. Design versions
follow the document workflow below without an artificial implementation replay.

The reader must be able to apply implementation code in order. Every code step
shows the real file path, the symbol or insertion point, the complete code
needed for that step, and the next observable result. At each capability
checkpoint give the reader a scenario, input, runnable action or command, and
expected result. Prefer an existing command, a manual check through the real
entry point, or a supplied verification asset. Keep broader test guidance in
brief prose. Include test source only when the user requests it, the project
requires it, or testing is the feature. If the checkpoint otherwise has no
runnable check, supply the smallest executable invocation needed to verify it.

Reuse the mode, module, version kind (`design` or `implementation`) and design authority recorded in the root, module and version `.plan.md` files. If those records are absent or contradictory, stop and report the specification defect. A new module series can use V0 for design and V1–Vn for coding. Preserve explicitly agreed implementation-first numbering, including an executable V0.

Version planning and document building are separate responsibilities. Build only after the selected version `.plan.md` is present and approved.
Read `references/teaching-and-verification.md` before drafting.
Also read [the writing progress guide](references/writing-progress.md).
Persist execution state locally; keep the implementation document independent of these records.


## Business-flow completeness

Build the declared version as one coherent increment of its business behavior.
Before writing steps, locate the increment in the full operation from external
input through orchestration, domain rules, persistence or external effects to
the user-observable result. Include every cross-module change required by this
increment in the declared files and implementation guidance.

Respect the plan's completion state. An intermediate version must state its
handoff and remaining path. Only a version marked `behavior-complete` may claim
the full business outcome. Report a boundary defect when the increment has no
observable result or when a version claims completion without covering the full
path.

## Specification boundary

Read the root and module `.plan.md` for context and verify the selected version's
baseline. Build the documents listed under `files` in the version `.plan.md`.
Check the list against the
[document selection rules](../project-implementation-plan/SKILL.md#document-selection)
before writing. If the version requires an undeclared document, report the
missing output and its source evidence to Plan. Keep the approved list intact.
For each declared contract, cover the applicable details in the table and link
the implementation steps and checks to it. For example, connect `db.md` to
the migration and show how stored values map to `api.md` response fields.

## When to Use

- "We agreed on the feature; write the implementation document against my current code."
- "Discuss this frontend/backend module's V0 and write its design document."
- The user needs exact file and method changes, not pseudocode or a mock app.
- An existing implementation guide has missing callers, tests, or explanations.

**When NOT to use:** implementing production changes, extracting a standalone
learning module, or review-only requests. Use the sibling plan skill only if
version boundaries still need meaningful design; use the sibling review skill
for review-only work.

## Design Document Version

For a selected design V0, follow this path instead of the implementation replay
loop below. Do not produce code merely to make a design version executable.

1. Recover existing decisions and inspect the actual baseline plus the relevant
   design/contract sources. Start discussion from a concrete user or business
   operation, not a fixed questionnaire.
2. In **frontend mode**, resolve consequential action semantics, routes/return
   paths, applicable UI states, API data needs and gaps, state/component owners,
   and keyboard/viewport behavior. Distinguish Figma or mocked states from
   capabilities the backend actually supports.
3. In **backend mode**, resolve business invariants and state transitions,
   models/responsibilities, API/error contracts, storage/transaction ownership,
   concurrency and failure side effects where applicable. Reuse the project
   architecture; do not impose DDD or database-first steps without a need.
4. Write one module design document in the user's language, linking its Figma,
   API, schema, and source authorities. Include decisions and unresolved
   questions, acceptance examples, and the V1–Vn implementation handoff. A
   shared API has one owner; frontend/backend documents reference that same
   contract rather than duplicating it.
5. Verify source references, internal consistency, acceptance examples, and
   evidence for agreed decisions. Mark assistant proposals as proposed. A
   blocking open decision leaves the design a draft; continue independent
   work, but do not declare dependent coding ready. Already sufficient design
   can be reused after checking drift without repeating the discussion.

Record module/mode/kind in this document's progress. Design checks are static
or decision-review evidence, not runtime passes. Finishing V0 means the
bounded design is ready to implement; it does not mean the feature runs.
The user need not approve another copy of a decision already made in context.

## Implementation Modes

- **frontend:** teach complete user actions through actual layouts, components,
  state owners and API clients. Include relevant loading/error/empty states,
  late-response or workspace isolation, navigation/return context, keyboard and
  viewport behavior. Verify interaction claims in a browser; state mock and
  unavailable-backend limits. Do not duplicate server domain logic in the UI.
- **backend:** teach the business rule through the actual entrypoints,
  models, services and persistence needed by the promise. Check authorization,
  transactions, migrations and concurrency when relevant. Do not equate a
  schema or signature with an integrated feature or demand a UI for a bounded
  backend checkpoint.

Use the selected module's sufficient design/contract as the implementation
baseline. Resolve material drift before teaching changed behavior. Steps below
apply to implementation versions; setup and document-only agreement are not
executable capability gains.

## The Operating Loop

1. Confirm the selected version.
   Recover the latest requirements and decisions, intended reader, module/mode,
   starting version, kind, promised outcome, exclusions, and document location.
   When clear, proceed without requesting another plan. Ask before choosing
   missing rules that affect contracts, data, authorization, or scope.
   Read this implementation document's progress record if resuming. Accept an agreed conversation
   directly; do not create a planning record. Read upstream plan/review artifacts
   only when explicitly supplied as inputs. Reconcile source and document drift
   before reusing prior verification evidence.
2. Read the baseline and trace the path.
   Read project rules and the mode's actual entrypoints, state/models, API
   clients/services, callers, and tests; inspect persistence/migrations when
   needed by the promise. Record revision and relevant dirty changes. Check
   source names and applicable database dialect rather than
   inferring them from old prose. Distinguish observed behavior from proposed
   changes. Identify the full input -> state -> output path for this version.
   Before drafting, check [version sizing](../project-implementation-spec/SKILL.md#version-sizing).
   If this version bundles a useful, independently verifiable result with a
   second capability, report the boundary and both checks to Plan. Likewise
   flag a version that needs future edits to run. Pause the affected draft
   without silently dropping scope or changing the roadmap.
3. Establish safe verification.
   Use a disposable copy containing the actual relevant baseline, including
   relevant uncommitted files; do not use HEAD alone if the implementation document targets
   dirty code. Record provenance, exclude credentials, and use isolated test
   databases and fake external transports. Run relevant baseline checks and
   record pre-existing failures. Never send real notifications to verify prose.
4. Open with the real scenario and bounded model.
   Explain who triggers the feature, what is missing today, and what the reader
   will observe after this version. Name the few concepts and invariants needed
   to understand the change. Preserve the increment's required authentication,
   persistence, caller and transaction boundaries.
   Start with its business behavior, not a tour of configuration files. Keep
   setup in brief prerequisites unless the deliverable is a working toolchain
   verified by a real project build and test. For a rule-heavy backend,
   introduce the model, its invariants and state changes before showing the
   methods that enforce them.
   For a simple query, explain the existing data shape and reuse its access
   path. For frontend work, lead with the user action, state and data flow.
5. Write and verify one connected code step.
   Show a concrete input, call, or failure exposing the baseline's gap. Explain
   the requirement and why the selected change solves it. Name the exact file,
   class/method, and `patch` or `checkpoint` operation. Supply a code example
   that the reader can paste or apply at that point, including imports,
   signatures, surrounding context, and affected callers. Do not replace a
   required implementation with a prose instruction such as "add this in the
   Service". Explain new fields and helper inputs/outputs, side effects, and
   ownership where non-obvious. Replay this step in the verification copy. At
   its capability freeze, run the reader's exact check against only the edits
   taught so far and state what now works. Apply the failure and environment-
   blocking decisions below before dependent work. A final replay cannot
   retroactively establish intermediate checkpoints. If several edits must land
   together, group them and give that group one small observable result.
   Update `progress.yaml` after this step with its stable ID, drafting status,
   actual check result, input identity, blocker, and next action. Record results
   when checks finish, not by marking all steps verified at the end.
6. Continue through the promised integration.
   Follow the version plan and the real dependency order. Explain where the
   existing code already provides a dependency and how the next step uses it.
   Include API registration, worker invocation,
   transaction ownership, migrations, serializers, or configuration only where
   this capability requires them. Existing code is reused by verified path and
   symbol; newly proposed helpers must be fully implemented before the
   checkpoint that calls them is declared runnable.
   Keep code changes in numbered implementation steps. A migration, model,
   repository, service, route, worker, or caller that the reader must add gets
   its own code example or is included in a clearly ordered complete example.
   Place the runnable reader check after the corresponding change, then describe
   broader test scenarios, setup, expected results, and boundaries in prose.
7. Freeze the complete version.
   Ensure the final connected step leaves all declared targets fully specified;
   no hidden edits or new logic in an appendix. Replay the final implementation document state
   and execute focused plus risk-appropriate regression checks. Record actual
   commands, results, and limits. Inspect the replay diff for undocumented work.
   For `behavior-complete`, also replay the agreed operation from its entrypoint
   to its final observable result. Mark missing integration evidence explicitly.
8. Review and hand off.
   Apply this skill's verification checklist, repair implementation document defects, and remove only
   temporary artifacts created for this verification. Report the implementation document path,
   verified baseline, outcome, unverified dependencies, and next agreed version.
   A `commit_when` condition is guidance, not authorization to commit.
   Retain local task records for resumption; verify they parse, reference the
   implementation document chapters, and are ignored and unstaged. Do not delete them with the
   replay sandbox. Keep self-review repair notes in progress, not the lesson;
   do not create a formal review record as a prerequisite to completion.

## Decision Points

- If no separate plan exists but the discussion is sufficient, form a compact
  step list and build. Do not force the user through plan again.
- If an existing method already works, explain and reuse it. Do not rewrite it
  into a deliberately broken naive implementation for dramatic progression.
- If several files must change together to keep imports or contracts valid,
  make them one coherent step with one behavioral check.
- If source has drifted, reconcile the affected steps with current code; ask
  when the drift conflicts with an agreed rule rather than silently changing it.
- If a reader check exposes a defect in the documented code, fix the earliest
  failing step and rerun it before drafting dependent checkpoints.
- If a required runtime, credential, or service is unavailable, record the
  exact check and missing prerequisite. Continue independent checks and, if
  the writing scope calls for later chapters, draft them with affected and
  dependent checkpoints explicitly unverified. Once access is available,
  replay those intermediate states in order before marking them verified.
  Deliver remaining blocked work as an unverified draft with its limits.
- If the user asks for mock responses, mark their exact fields and activation
  boundary, reuse actual routes and models, and explain what the mocks do not
  prove. Do not replace the project with a separate mock server by default.

## Output Format

Write in the user's language and match existing implementation document conventions.

1. Version goal, baseline, prerequisites, and explicit exclusions.
2. A short real scenario and the behavior/contracts to preserve.
3. Numbered implementation steps: why, exact target, complete code example,
   reader check, and test guidance.
4. Each capability checkpoint: before/after behavior, runnable check and expected
   result, and what the next checkpoint reuses (or the final delivered capability).
   State actual verification limits separately from expected reader outcomes.
5. The next agreed capability, without pulling it into this version.

Use natural explanatory paragraphs and ordered code blocks, not repeated
internal compliance forms. Explain decisions and tricky mechanics; do not
narrate every assignment. Keep test guidance concise and prose-based.
Do not add an isolated final code dump that introduces unexplained behavior.
Keep execution logs, step statuses, audit fields, and detailed review history
in local records. Give a concise verification summary and record path in the
handoff. Keep reader-facing checks and essential design reasons in the lesson;
it must remain understandable without the records.

## Common Rationalizations

| Rationalization | Reality |
| --- | --- |
| "The reader can fill in the Service." | Missing required integration means the implementation document has not delivered its promise. |
| "Full code means replacing every large file." | Full new files or full changed methods plus exact import/caller edits are sufficient; preserve unrelated code. |
| "Runnable means standalone." | Runnable can mean inside the actual project's runtime and test harness. |
| "The final code passed, so the implementation document passed." | Replay the documented edits; hidden fixes cannot count as evidence. |
| "Only the schema is ready, so defer the route." | A schema-only checkpoint needs an upfront boundary; do not redefine a promised endpoint as finished. |

## Red Flags

- `pass`, ellipses, undefined helpers, or omitted caller changes in required code.
- A required implementation step has only prose or a fragment the reader
  cannot apply without guessing surrounding code.
- Test source code takes more space than the feature code even though the user
  asked for test guidance only.
- "Put this somewhere in a Service" without a real file and method.
- A function-body fragment is not identified as a patch inside a named method.
- An ORM-only change is described as a completed database migration.
- Teaching code uses different auth, tables, dialect, or API envelopes from source.
- Success claims come only from mocked repositories or JSON parsing.
- The reader must guess which of several competing final snippets to keep.
- The only check is a command targeting tests the reader has not been given.
- A design V0 is claimed as executable progress, or an implementation version
  supplies only setup or prose-only agreement.

## Verification

- [ ] The baseline and agreed version are explicit and source-backed.
- [ ] Mode, module and version kind match the request and design handoff.
- [ ] Design-only acceptance is checked as a document; the code/replay items
      below apply to implementation promises, not to a design V0.
- [ ] Every code block is an applicable change or clearly labeled illustration.
- [ ] Each required implementation step has an ordered, complete code example
      with a real path, symbol, imports, and application point.
- [ ] Every changed/new symbol, import, caller, and test fixture is accounted for.
- [ ] Each step explains a real gap, changes it, and checks the new behavior.
- [ ] Each capability checkpoint has a runnable reader check; broader test
      guidance names locations, inputs, expected results, and boundaries.
- [ ] The complete entrypoint-to-output path exists for the promised scope.
- [ ] Checks cover the relevant invariants and failure paths.
- [ ] Replayed implementation document changes match the verified implementation.
- [ ] Actual results are distinguished from planned or blocked checks.
- [ ] Production worktree, shared data, and external services were not mutated.
- [ ] Progress is current, evidence is not stale, and local records are unstaged.
- [ ] The lesson stands alone without execution bookkeeping or `.agent-runs/`.

## Guardrails

- Write only implementation specification documents, disposable verification artifacts, local task
  records, and their necessary local Git exclusion entry by default.
- Production edits, external sends, shared database writes, commits, and pushes
  require the appropriate explicit request; implementation document authoring does not authorize them.
- Do not add adapters, optional configuration, or alternate interfaces without
  a requirement and approval where applicable.
- Never embed credentials or use production connection settings for tests.
- Preserve user changes and clean up only artifacts created by this task.
