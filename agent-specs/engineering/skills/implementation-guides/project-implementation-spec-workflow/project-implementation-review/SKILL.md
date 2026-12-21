---
name: project-implementation-review
description: v0.6.1 - Review a versioned implementation specification against real source. Use when checking version granularity, .plan.md consistency, implementation order, contract coverage and acceptance evidence.
---

# Project Implementation Review

## Overview

Determine whether a reader can complete the agreed feature version by following
the implementation document against its stated real-project baseline. Review both engineering
correctness and teaching continuity. Valid snippets alone are not enough.
Review does not authorize changes to the implementation document or production code.
Read [the review record guide](references/review-record.md).
Local review records are allowed; they do not grant permission to repair source.

## Mode and Version Acceptance

Recover the module, frontend/backend mode, and version kind from the agreed
scope. A new series can have design V0 and implementation V1–Vn; an explicitly
agreed implementation-first V0 remains an implementation. Do not infer the
kind from the version number alone or demand a planning record to identify it.

| Mode | Design version | Implementation version |
| --- | --- | --- |
| frontend | Inspect design sources, user actions, routes/return paths, applicable UI states, API coverage/gaps, state/component ownership and acceptance examples. | Trace actual input, component state, API requests, navigation and rendered feedback; verify relevant keyboard/viewport behavior and failure paths. |
| backend | Inspect the real business scenario, invariants, models/responsibilities, interface/storage/transaction decisions and failure effects. | Trace actual callers, domain rules, persistence and response/effect; verify relevant auth, migration, transaction and concurrency guarantees. |

For design V0, apply the scope/source inspection and reporting rules below to
the document's proposed operation. Check source facts and contract consistency,
not the existence of future implementation. Missing required code or runtime
checks is not a defect in a design-only promise. Unresolved blocking behavior
or API decisions, invented current capabilities, or assistant proposals claimed
as agreed are defects. Shared frontend/backend interfaces need one contract
owner and explicit module/version dependencies.

V0 must explain complete business logic, deliver applicable contracts and
constraints, then derive implementation exercises and verification scenarios.
Read the actual contract documents, not just the main lesson or a list of
planned files. Check that actors, objects, states, interfaces, stored facts and
failure effects describe the same bounded process. Required contracts that
are absent, empty or deferred to V1 make the design `needs-revision`.

Contracts belong with the reference project or a sufficient existing authority.
Check their ownership, accessibility and agreement with the reviewed V0 state;
later final snapshots must not silently replace earlier contracts. Do not
require a fixed folder/document count, unrelated database or RPC documents,
full contract copies in the lesson, per-file patches or reader document-check
commands. Those presentation mechanics do not establish design completeness.

Contract writing should stay compact: a short purpose, field tables,
constraints and necessary request/response examples. Flag repeated field or
example explanations, repeated shared conventions and unrelated architecture
commentary, recommendations, checklists or summaries. Keep prose for business
rules not expressed by tables/examples; do not remove required constraints,
authorization or failure semantics just to shorten the document.

Scope `ready` to the design artifact and implementation handoff only; do not
claim runtime completion. A successful document review does not replace the
user's unresolved product decisions. For implementation versions, enforce
complete edits and replay evidence as below. Both modes reuse existing project
architecture; neither forces DDD or a second client/API family.


## Business-flow integrity

Check [version sizing](../project-implementation-spec/SKILL.md#version-sizing)
independently of the proposed version count. For a roadmap review, inspect
the planned checks without requiring future code. Check each version's
completion state and each intermediate handoff. Only the final implementation
targets `behavior-complete`. For a built version, verify the increment from
its own baseline and edits. A claim of full completion needs end-to-end
evidence including the promised external effects.

Return `needs-revision` for either defect, even if a final test passes.

- An oversized version bundles independently usable increments. Identify the
  earliest useful stopping point, its check and what the next version adds.
- A fragment has no verifiable result until later edits land. Name the edits
  to keep together. Several checks of one invariant can share a version.

Flag a completion claim that still requires another chapter. A separately
planned foundation must have an independent check and a named consumer.
For a requested toolchain, the project it builds and tests is that consumer.
Check the business capability map separately from the technical dependency map.

## Specification consistency

For an initialized specification, review the four layers in order.
The root `.plan.md` must point to existing
module and version paths. Each module `.plan.md` must match its declared child
nodes. Apply the
[document selection rules](../project-implementation-plan/SKILL.md#document-selection)
to the planned changes independently of `files`. Flag omitted or unrelated
outputs even when the directory matches the list. For a built version, check
each declared file exists and agrees with the source, implementation steps
and related contracts. For example, verify `db.md` against the migration and
trace nullable columns through the response mapping to `api.md` or `ui.md`.

Check stable IDs separately from display outlines, ensure dependency waves are
acyclic and executable, and verify that the current pointer names a real
version.

## When to Use

- A proposed roadmap needs review before its version boundaries are frozen.
- A real-project implementation document is ready for acceptance or a checkpoint review.
- The user asks whether steps, code, integration, or tests are missing.
- A implementation document appears correct but readers keep asking where to put its code.

**When NOT to use:** writing the first draft, production code review, or
standalone learning-asset review. For requested implementation document repairs, use the
sibling build skill after identifying the defects.

## The Operating Loop

1. Recover the acceptance boundary.
   Read the latest agreed plan or discussion and the selected roadmap or built
   version. Identify promised behavior, prerequisites, exclusions, baseline,
   module/mode, design authority, and claimed verification. Do not expand a
   foundation-only checkpoint into a complete feature, or shrink a complete
   feature into schemas only.
   For a proposed roadmap, check the planned increments and their handoffs.
   For existing versions, read the root, module and version `.plan.md` files
   before reviewing documents. Read a previous review record only when
   resuming this review. Create only the review's own record. Do not invent
   a plan or authoring progress.
2. Inspect the source independently.
   Read applicable rules and relevant current source, tests, and migrations
   where needed by the selected mode and scope.
   For design V0, include the delivered/reused contract documents and relevant
   reference checkpoint in the reviewed inputs. Inspect the required contract
   contents and examples; a file name, diagram or roadmap alone is insufficient.
   Compare paths, symbols, signatures, callers, field semantics, runtime, and
   dialect. Separate actual baseline drift from implementation document errors. When source
   cannot be obtained, mark source verification blocked instead of inventing it.
3. Trace the implementation promise.
   For design-only scope, trace the specified future operation against observed
   prerequisites and identify unresolved decisions without claiming execution.
   Follow every claimed entrypoint through dependencies to observable output.
   Check authorization/user scope, serializers, transaction ownership, state
   transitions, schema deployment, and worker wiring where relevant. Classify
   each helper as existing and verified, newly implemented, or unresolved.
   An unresolved dependency required for the promise is a finding.
4. Trace Data Flow and Model Boundaries.
   - For each promised operation that crosses an interface, application,
     domain, or persistence boundary, trace external input, parsing, loading,
     domain decisions, reads/writes, and response mapping.
   - Name the model or parameters at each handoff. Check that interface
     request/response models do not leak into application or domain code, that
     storage representations do not become the public response, and that
     domain objects carry the business rules they claim to own.
   - Check failure paths and side effects: identify where invalid input,
     business rejection, and persistence conflict stop, and whether a write
     has already occurred. Do not require a Command, DTO, mapper, or extra
     result model without a distinct contract or lifecycle.
   - Verify: the implementation document's path is complete and the reader can see which
     values are transformed, reused, persisted, or returned. Mark static
     inspection separately from executed evidence.
5. Trace the teaching chain.
   For a roadmap alone, check version sizing, prerequisite order and expected
   results. Scope the verdict to the proposed sequence. Apply document and
   replay checks only to deliverables included in the review.
   For design V0 check logic first, contract documents next, and the derived
   implementation/verification plan last. Each proposed increment must fulfill
   identified behavior and contracts, with concrete expected results. Check
   that no unresolved business rule is silently delegated to later coding.
   Check that versions deliver observable capabilities and that steps within
   each version follow their real dependencies. A rule-heavy backend should
   explain its invariants before the methods that enforce them. Accept a direct
   path for a simple query or a different order justified by the existing code.
   Flag DDD abstractions without a concrete business responsibility. When an
   API is promised, trace it through the application flow to the promised output.
   Do not demand executable tests or document-editing instructions from a
   design-only delivery. The executable-check and complete-code requirements
   here apply to implementation. For implementation, first check each
   capability checkpoint's before/after behavior, immediate
   reader-executable check, and reused output for the next checkpoint. Reject
   preparation mislabeled as implementation progress. A user-requested document
   checkpoint is valid as documentation, not proof of executable behavior.
   For each implementation step check the real motivating gap, previous baseline, exact edit,
   complete code example, explanation, reader check, test guidance, and next
   baseline. Check imports and full method context. Reject hidden rewrites,
   unexplained abstractions, and disconnected code dumps even when their final
   behavior could be correct. Verify that the reader has a scenario, input,
   runnable action or command, and expected result at each freeze. A manual
   check can provide sufficient evidence. Flag test source that exceeds the
   requested or required scope. A minimal executable invocation is sufficient
   when the available checks cannot show the promised behavior.
   Check that removing local records would not hide instructions or essential
   scope from the reader, and that audit fields stay out of the lesson.
   Reject commands pointing only to tests the reader must invent. Check that
   setup supports the business progression rather than dominating it; do not
   demand HTTP integration from an explicitly bounded core-model checkpoint.
6. Verify the evidence safely.
   Design-only checks cover source/design references, contract consistency,
   concrete acceptance examples and the basis for agreed decisions; no code
   replay or database is required unless that version actually promises it.
   Check field/type, identity, state, error and transaction meanings across the
   design and applicable contracts. For later implementation reviews, compare
   code and tests with the matching contract revision; report unrecorded drift.
   For implementation, replay documented edits in an isolated copy of the
   stated baseline when feasible. Use isolated databases and fake transports,
   not production services.
   Verify happy paths and relevant failure/boundary cases; inspect whether mocks
   bypass the very integration being claimed. A SQLite check cannot establish
   PostgreSQL lock/concurrency behavior. Report checks not run explicitly.
7. Report findings and readiness.
   Lead with severity-ordered findings and document/source path plus line or
   symbol, the concrete consequence, and minimal correction. Give the scope
   verdict and evidence limits. Delete only disposable artifacts from this
   review. Do not edit or commit unless separately requested.
   Write `review.yaml` with reviewed input identities, findings, actual checks,
   and limitations. Verify fixes before resolving findings; invalidate stale
   readiness after changes. Retain the record, validate its references, and
   confirm it is ignored and unstaged.

## Decision Points

- If the source changed since the implementation document's pinned baseline, distinguish
  "valid on stated baseline" from "applicable to current worktree".
- If a boundary was agreed before writing, respect it; missing future features
  are not defects. Missing work required by the current promise is a defect.
- If a temporary mock is explicit, check its isolation and handoff. Do not call
  mocked extraction, scoring, delivery, or authentication production-complete.
- If a failing step blocks later replay, report the earliest cause and mark
  dependent checks blocked; do not silently patch the sandbox and count a pass.
- If execution is unavailable, distinguish the missing environment from a code
  defect. Later chapters can be unverified drafts; that label is not itself a
  defect. Use `verification-blocked` for missing evidence and `needs-revision`
  for demonstrated defects, reporting both when applicable.

## Output Format

- Findings first: severity, evidence, reader impact, minimal requested correction.
- Open questions only where they affect behavior or acceptance.
- Verdict: `ready`, `needs-revision`, or `verification-blocked`, scoped to the
  stated module, mode and design/implementation kind. If defects and blocked
  checks coexist, report both.
- Verification: actual commands/results, skipped checks, baseline provenance.
- Data-flow trace: operation, boundary values, side effects, and static/runtime evidence.
- State explicitly when no findings were identified; absence of findings does
  not prove checks that were not run.
- Report the record path separately; keep detailed review history out of the
  implementation document. Important findings and limitations still belong in the user report.

## Common Rationalizations

| Rationalization | Reality |
| --- | --- |
| "All snippets compile." | They may never be called by the real route or worker. |
| "The implementation document has all the headings." | Headings do not supply missing code, explanations, or evidence. |
| "A mock-only test proves rollback." | Rollback needs the relevant actual persistence path and transaction test. |
| "The current branch passes its tests." | Those tests may not exercise the implementation document's replayed implementation. |
| "Delivery is deferred, so missing notification creation is fine." | Deferral of an external channel does not remove promised local enqueue behavior. |

## Red Flags

- Undefined variables, invented repository APIs, or ambiguous code placement.
- Required code steps contain only prose, pseudocode, or fragments that force
  the reader to reconstruct the implementation.
- Test guidance is missing its scenario or expected result, or the guide is
  padded with test source code that was not requested.
- Commit/freeze claims with no reproducible baseline or acceptance evidence.
- Final-state tests are used to claim unverified intermediate freezes are ready.
- A renamed ORM without the required physical schema or caller changes.
- Unstated behavior changes introduced as teaching simplifications.
- Source-only fixes during review or real outbound sends during verification.
- A implementation document names layers or models but never shows one complete input-to-output
  operation, or presents a response model as if it were persistence data.
- V0 offers schemas or endpoints without their business flow, or promises
  contract documents that are absent from the deliverable.
- A final reference snapshot is used to judge V0 without identifying its
  contract state, or later code changes silently contradict that contract.

## Verification

- [ ] Reviewed scope matches the agreed version, not a newly invented goal.
- [ ] Mode and design/implementation kind determine acceptance; design
      readiness is not runtime completion.
- [ ] The guide is applicable to the stated baseline; current drift is reported.
- [ ] Full promised paths, not only snippets, were traced.
- [ ] Design V0 explains the complete bounded flow, supplies/reuses complete
      applicable contract documents, and derives its version plan from them.
- [ ] Reviewed contract/checkpoint identities match the selected version;
      later code and test claims agree with that version's contract.
- [ ] Applicable data-flow and model-boundary trace names values, owners,
      failure stops, and side effects.
- [ ] Each implementation version has one independently checkable result.
- [ ] Each built checkpoint is reproducible without later edits.
- [ ] Findings cite concrete evidence and distinguish blockers from preferences.
- [ ] Verification claims match the checks actually executed.
- [ ] Review made no unauthorized source or implementation document edits.
- [ ] Local review evidence identifies current inputs and is ignored/unstaged.
- [ ] Essential implementation guidance is not hidden in local records.

## Regression Scenarios

Read `references/acceptance-scenarios.md` when validating or changing this
package. It contains representative routing and negative acceptance cases;
they are evaluation prompts, not proof that an agent or implementation document passed them.

## Guardrails

- Do not modify implementation specifications, production code, shared databases, or external state
  during review without explicit authorization.
- Do not demand standalone extraction or prior use of sibling packages.
- Do not accept "implement this later" for required current-version behavior.
- Do not equate verified implementation specification artifacts with completed production work.
