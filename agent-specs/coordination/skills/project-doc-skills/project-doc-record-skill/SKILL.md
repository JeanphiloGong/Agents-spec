---
name: project-doc-record-skill
description: v0.4.13 - Record one concrete piece of durable project knowledge at the correct code-owned node; use for current-state explanations, accepted decisions, contracts, guides, operations notes, or long-lived direction with reader-first page choices, stable topic-first filenames, topic-tree role priority, README-vs-docs separation, and preserved local detail.
---

# Project Documentation Record Skill

## Overview

Use this skill when one concrete piece of durable project knowledge needs to
be written into repository docs at the right ownership node and connected to
the local reading context. Durable knowledge includes current state, accepted
decisions, contracts, guides, operations notes, and long-lived system
direction. It is the day-to-day writing skill in this package.

The skill turns the ownership-tree model into one bounded documentation wave.
It decides where one page belongs, whether it should stay standalone or join a
node-local topic tree, which page role fits best, and what light companion
updates are needed so the result remains discoverable.

The final page should read like normal technical prose for readers, not like
exposed planning scaffolding for the operator.

## Purpose

This skill exists to write the document at the correct node without losing
ownership boundaries, detailed local knowledge, or the local reading path.

In practice, it helps you:

- place docs by ownership node rather than by root-doc convenience
- preserve child-scope detail instead of flattening it into parent docs
- keep coverage, fixture, and verification docs under the owning tests subtree
  when the tests asset itself is the primary subject
- keep README pages focused on local purpose, boundaries, and logic before
  they mention the docs system around them
- choose when one local topic path needs a small node-local subject container
  instead of another loose sibling file in a root type bucket

## When To Use This Skill

Reach for this skill when the problem is one concrete documentation wave rather
than a repository-wide redesign. Common cases include:

- a module, submodule, or component change needs durable docs
- a test coverage, fixture, or verification note needs durable docs
- you need to decide create versus update without losing child detail
- you need to write one purpose doc, accepted decision, current-state page,
  guide, contract, operation note, or long-lived direction page
- one local subject now has multiple durable decisions, current-state pages,
  guides, contracts, operations notes, or long-lived direction pages and needs
  a small topic container, sometimes under a broader parent topic

Typical requests sound like:

- "write the right doc for this module change"
- "where should this accepted decision or current-state explanation live, and
  write it"
- "should this be a new child doc or an update to the parent doc?"
- "record the stable system direction that future maintainers need to know"

Do not use this skill to archive implementation plan outputs, task breakdowns,
one-off implementation plans, issue acceptance checklists, or transient
execution sequencing. Keep that material in issues, PR/MR descriptions,
planning artifacts, or comments unless it has become stable system knowledge,
an accepted design decision, a current-state explanation, a contract, a guide,
an operation note, or long-lived roadmap direction.

Do not use this skill for redesigning the overall docs tree, deciding
lifecycle progression for an entire doc family, or repairing the full reading
order of a repository or module. Those jobs belong to
`project-doc-architecture-skill` or `project-doc-lifecycle-skill`.

## How It Works

Every recording wave begins by settling five practical questions: who owns the
knowledge, what the document is for, what kind of page should carry it, how
much detail it must retain, and whether it belongs in a small topic tree.
Those decisions come before writing so the resulting page does not become
another misplaced summary or root-bucket orphan.

A normal recording pass should work in this order:

1. Inspect local docs around the relevant code node.
   - Look at root `README.md`, root `docs/README.md`, the nearest node
     `README.md`, nearby `*/docs/`, current accepted direction, and local
     current-state pages.
   - If architecture or lifecycle guidance exists for this scope, read the
     parts that constrain placement, role, or linkage.
2. Determine the ownership node.
   - Decide whether the knowledge belongs to the system, module, submodule,
     component, or test-suite.
   - Treat only real code-owned seams as nodes.
   - If the document primarily describes test coverage, fixtures, harnesses,
     regression matrices, or verification gaps, prefer the lowest common
     ancestor under `tests/` rather than the runtime module by default.
3. Determine lowest common ancestor placement.
   - Place the doc at the lowest node that fully owns the described knowledge
     or change.
4. Decide whether the wave stays standalone or becomes a topic tree.
   - Keep one standalone artifact when the content is a one-off local doc and
     no sibling alternatives or mixed-intent family already exists.
   - Promote to a topic container once the same node and topic path need a
     second durable page, not only when the folder already feels crowded.
   - Use a node-local topic container such as `<node>/docs/<topic_path>/`
     when the same local subject has 2 or more durable sibling docs, or mixes
     accepted decisions, current-state docs, guides, contracts, operations
     notes, and long-lived direction.
   - A topic path may be one segment such as `parser` or a small tree such as
     `core/comparable-result` when the local subject naturally has parent
     topics and subtopics.
   - Treat the topic container as a subject container for reader navigation,
     not as a new ownership node.
5. Decide the path shape and filename.
   - Organize in this order: owning node, then local topic path, then page
     role.
   - When one local subject still has only one durable page, prefer one stable
     topic-named file such as `<node>/docs/<topic_path>.md`.
   - When one local subject has multiple sibling docs, prefer a topic
     container such as `<node>/docs/<topic_path>/` and let the child filenames
     express role, such as `decision.md`, `current-state.md`, `guide.md`, or
     `operations.md`.
   - Prefer stable, topic-first names over churn-prone names such as
     `final`, `latest`, `new`, or `v2`.
6. Determine the page role.
   - Decide whether the artifact is a repository landing README, node entry
     README, docs landing README, or formal doc.
   - If the page is a README that is not a docs landing page, treat it as an
     entry page for the layer itself first, not as a docs index.
7. Determine the document intent.
   - Choose whether the page is primarily a purpose, accepted decision,
     current-state, contract, guide, operation, or long-lived direction
     document.
   - Keep one document, one job. If the page needs file change plans, execution
     order, or verification work, first ask whether that material belongs in an
     issue, PR/MR, or planning artifact instead of durable docs. Record it here
     only when it is intentionally long-lived project knowledge.
8. Decide create versus update.
   - Reuse an existing doc only when it already owns the exact same scope.
   - Create a new child doc when updating a parent would blur boundaries or
     erase detail.
9. Protect the summary/detail split.
   - Parent pages may receive a short summary, pointer, or index update.
   - Child docs retain detailed stable knowledge when it is durable. Transient
     task lists, issue acceptance checklists, and one-off execution order stay
     in issues, PR/MRs, or planning artifacts by default.
10. Keep README pages reader-first.
   - For repo or node READMEs, explain the layer before the documentation
     around the layer.
   - Use docs-routing-heavy structure only when the page itself is a docs
     landing README.
11. Decide companion updates.
    - Explicitly decide whether this wave also needs a parent summary update,
      current-state update, section or root index update, topic-family
      `README.md`, footer links, or neighbor links.
12. Write the document and update only the necessary companions.
    - Match the body to the page role and intent, not only to the file
      extension.
    - Use reader-facing section titles in the final page. Keep operator
      planning labels out of the finished document.
    - Update parent docs or indexes only with concise summaries, links, or
      discovery guidance.
13. Verify fit.
    - Confirm node, page role, intent, path, scope boundary, preserved detail,
      and companion updates all match the document's job.

## How To Read And Apply The Result

The result should describe one node-local documentation wave. In the simplest
case, that means one new or updated file plus a light parent or index repair.
When the local subject has become crowded, it may also mean introducing a
topic container and a small local reading path.

The result should not read like a repo-wide cleanup plan. If the wave keeps
discoverability local and keeps ownership clear, it is small enough. If the
wave starts repairing lineage, canonical versus historical status, or a whole
reader path, hand the problem to `project-doc-lifecycle-skill`.

## Limits And Boundaries

This skill is for one concrete document wave. It should not redesign the
repository's overall docs tree, decide lifecycle progression for an entire doc
family, or migrate a whole docs tree in one pass.

It also should not use one parent doc as a dumping ground for unrelated local
changes. When a narrower child scope needs its own durable home, create it.

## Reference: Working Vocabulary

- Ownership node
  - Which code-owned seam actually owns this knowledge:
    - `system`
    - `module`
    - `submodule`
    - `component`
    - `test-suite`
- Document intent
  - What the page primarily does:
    - `purpose`
    - `decision`
    - `current-state`
    - `contract`
    - `guide`
    - `operation`
    - `long-lived-direction`
- Page role
  - What kind of page carries the content:
    - `repo landing README`
    - `node entry README`
    - `docs landing README`
    - `formal doc`
- Detail level
  - How much detail the page must retain:
    - parent summary or index
    - normal node-local durable doc
    - detailed child stable knowledge
- Container strategy
  - Whether the wave should stay:
    - one standalone artifact
    - one node-local topic container
- Topic path
  - The subject path under the owning node:
    - one segment such as `parser`
    - a small tree such as `core/comparable-result`
- Type bucket
  - A cross-subject sorting path such as:
    - `docs/plans`
    - `docs/rfcs`
    - `docs/guides`
  - Type buckets are not subject containers by default.

## Reference: Inputs

- Project or repository name
- The concrete durable purpose, current-state fact, accepted decision,
  contract, guide, operation note, or long-lived direction to record
- Relevant code path or ownership area if known
- Any known related parent doc, child doc, issue, current-state page, or
  lifecycle guidance

## Reference: Default Assumptions

- Operating target: `one-node-local-doc-wave`
- Ownership levels: `system`, `module`, `submodule`, `component`, `test-suite`
- Placement rule: lowest common ancestor
- Page-role rule: distinguish repo landing README, node entry README, docs
  landing README, and formal docs before choosing structure
- Node definition rule: only real code-owned seams count as nodes; docs-only
  grouping folders are containers unless they map to a real owned code seam
- Root docs rule: reserve root `docs/` for system-level or cross-module
  knowledge
- Root README rule: keep root `README.md` as a repository landing page with a
  brief pointer into docs, not as the full docs index
- Root README content rule: focus on repository purpose, core capabilities,
  quick orientation, and a short pointer into docs
- Docs landing rule: prefer `docs/README.md` for docs index, reading order,
  and formal-doc navigation
- Node-local rule: keep module, submodule, and component knowledge close to the
  owning node
- Test-suite-local rule: keep coverage, fixture, harness, and verification docs
  close to the owning tests node when the tests asset is the primary owner
- Node entry rule: prefer `<node>/README.md` as the node's summary and
  navigation page
- Node README content rule: focus on node purpose, boundaries,
  responsibilities, main flow, key areas, and short related-doc pointers
- Docs README content rule: focus on reading order, document categories,
  authority routes, and formal-doc discovery rather than repeating the node's
  runtime explanation
- Local docs rule: treat `<node>/docs/` as the node's formal-doc container, not
  a second default homepage
- Local docs README rule: only add `<node>/docs/README.md` when that local docs
  subtree has at least 4 durable docs, spans mixed intents, or has a
  non-obvious reader path that truly needs a secondary index
- Topic-path rule: a local topic path may be one segment such as `parser` or a
  small tree such as `core/comparable-result`; preserve useful parent-topic
  and subtopic structure instead of flattening it away
- Type-bucket rule: root `docs/plans`, `docs/rfcs`, `docs/guides`, and similar
  paths are type buckets or indexes by default, not subject containers for one
  node's local topic tree
- Topic-family rule: when one local subject has 2 or more durable sibling docs,
  or mixes accepted decisions, current-state docs, guides, contracts,
  operations notes, and long-lived direction, prefer
  `<node>/docs/<topic_path>/` over another loose file in root `docs/rfcs` or
  `docs/plans`
- Topic-family promotion rule: when the same node and topic path need a second
  durable page, promote to `<node>/docs/<topic_path>/` rather than continuing
  to flatten sibling files
- One-off artifact rule: keep a single durable local doc as one file unless
  sibling alternatives or mixed intents justify a topic-family container
- Topic-family README rule: add `<node>/docs/<topic_path>/README.md` when the
  topic family has 2 or more durable sibling pages, spans mixed intents, or
  otherwise needs a local reading order
- Topic-family role rule: inside `<node>/docs/<topic_path>/`, `README.md` acts
  as the reading entry and role map, `decision.md` records accepted
  conclusions or stable boundaries, `current-state.md` records current
  implemented truth, `guide.md` records reader workflows, `operations.md`
  records operational knowledge, and `direction.md` records long-lived
  evolution direction by default
- File naming rule: use lowercase kebab case for long-lived topic folders and
  doc filenames
- Topic-first naming rule: filename should name the local subject before it
  names the doc role whenever the file stands alone
- Stable-name rule: prefer names that can survive status changes; avoid
  churn-prone suffixes such as `final`, `latest`, `new`, `temp`, or `v2` for
  durable docs
- Abbreviation rule: avoid filename abbreviations unless the repository already
  uses that abbreviation as a stable, widely understood term
- Date-in-name rule: keep dates out of durable doc filenames unless the page is
  inherently time-scoped, such as a log, note, or meeting record
- Standalone path rule: when a local topic path has one durable page, prefer
  `<node>/docs/<topic_path>.md`
- Topic-family path rule: when a local topic path has multiple durable sibling
  docs, prefer `<node>/docs/<topic_path>/` and let child filenames express
  page role such as `decision.md`, `current-state.md`, `guide.md`,
  `operations.md`, or `direction.md`
- Topic specificity rule: topic folder names should stay specific enough to
  distinguish the local subject within the node; do not over-shorten them just
  because the folder now carries the topic
- Standalone clarity rule: a standalone filename should still communicate its
  subject when read outside its directory context
- README priority rule: README pages explain the layer first and the docs
  system second unless the page itself is a docs landing
- README structure rule: prefer `Purpose`, `Responsibilities or Boundaries`,
  `Main Flow`, `Key Areas or Child Nodes`, and optional `Related Docs`
- Parent-summary rule: parent docs summarize and link, but do not keep child
  detail by default
- Child-detail rule: stable child-scope knowledge, ownership boundaries, and
  durable local risks stay in the child doc; transient file change plans,
  execution slices, verification slices, and issue acceptance checklists stay
  in issues, PR/MRs, or planning artifacts by default
- Tests-ownership rule: docs about test suites, fixtures, harnesses, golden
  data, verification contracts, or coverage gaps belong under the owning
  `tests/` subtree by default, not under the runtime module they exercise
- Linkage maintenance rule: when discoverability or reading order would
  otherwise break, add the minimum parent, neighbor, or follow-up links needed
  to situate the new page
- Create or update rule: update only when the existing doc already owns the
  exact same scope
- Index rule: update indexes when discoverability changes
- Root bucket rule: treat root `docs/rfcs` and `docs/plans` as entry
  containers or system-level indexes by default, not as the long-term home for
  one node's local topic tree
- Body structure rule: choose structure from intent, not from one generic
  formal-doc template
- Single-job rule: each final page should do one clear job; direction notes,
  decisions, current-state pages, guides, and contracts should not blur
  together by default
- Reader-title rule: final document headings should read like normal chapter
  or section names for readers, not like control labels, schema keys, or
  review fields
- Operator-output rule: labels such as `Recording Goal`, `Page Role`,
  `Create or Update Decision`, or `Scope Boundary Decision` are planning
  scaffolds for the operator, not final page headings

## Reference: Lookup Pages

- `references/ownership-node-check.md`
  - Use when the real owning code seam is still ambiguous.
- `references/path-selection-and-placement.md`
  - Use when deciding between root docs, node docs, docs landings, and
    node-local topic-family containers.
- `references/scope-boundary-and-split-rules.md`
  - Use when deciding create versus update, parent summary versus child detail,
    and whether one topic has become its own local family.
- `references/body-structure-by-intent.md`
  - Use when shaping prose for purpose, decision, current-state, contract,
    guide, operation, or long-lived direction pages.
- `references/navigation-and-companion-updates.md`
  - Use when deciding which parent, index, related-doc, or local README
    updates are actually needed.
- `references/example-output.md`
  - Use when the operator wants a concrete sample of the final output.

## Reference: Operator Planning Shape

Use this shape only for the operator's planning note or internal reasoning.
Do not copy these labels directly into the final document. Translate them into
reader-facing sections such as `Summary`, `Context`, `Scope`,
`Proposed Change`, `Verification`, or `Related Docs` as appropriate.

```text
planning note
- recording_goal:
- ownership_node:
  - node:
  - parent_node:
  - lowest_common_ancestor:
- page_role:
- document_intent:
- why_this_node:
- container_strategy:
- primary_artifact:
- create_or_update_decision:
- scope_boundary_decision:
- immediate_companion_updates:
  - parent_summary:
  - current_state:
  - indexes:
  - footer_links:
  - neighbor_links:
- body_structure_plan:
- linkage_notes:
- index_update_plan:
- follow_up_docs:
- notes_and_risks:
```

## Reference: Constraints

- Do not place a doc before the ownership node is explicit.
- Do not append child module or component detail into a broader parent doc when
  that would erase scope boundaries.
- Do not sacrifice durable local risks or stable child-scope knowledge just to
  reduce file count.
- Do not archive implementation plan task lists, one-off implementation plans, issue
  acceptance checklists, or transient execution sequencing in repository docs by
  default.
- Do not use root `docs/` for local module detail unless the knowledge is
  truly cross-module.
- Do not attach a test coverage or fixture overview to a runtime module docs
  tree when the tests subtree is the real lowest common ancestor.
- Do not treat `docs/guides`, `docs/rfcs`, topic buckets, or similar docs-only
  folders as ownership nodes by default.
- Do not add `docs/README.md` to a tiny or single-intent subtree just for
  symmetry.
- Do not keep one node's multi-option or mixed-intent family in root
  `docs/rfcs` or `docs/plans` by default when a node-local topic container is
  the clearer home.
- Do not confuse a root type bucket with a node-local subject container.
- Do not create a topic-family container for a one-off local doc that has no
  sibling alternatives or mixed-intent family.
- Do not create a topic-family container that contains only `README.md` or
  placeholder siblings unless the same wave also creates a concrete second
  durable page.
- Do not name durable docs only by role, such as `decision.md` or `guide.md`,
  when they stand alone outside a topic-family container.
- Do not use churn-prone filename suffixes such as `final`, `latest`, `new`,
  `temp`, or `v2` for long-lived docs.
- Do not use opaque abbreviations in filenames unless the abbreviation is
  already stable and repository-wide.
- Do not put dates into durable document filenames unless the document is
  inherently time-scoped.
- Do not use overly broad standalone filenames such as `architecture.md`,
  `design.md`, or `plan.md` when the topic is not already expressed in the
  filename.
- Do not name a topic-family folder so broadly that multiple distinct local
  subjects would have to share it.
- Do not flatten a useful parent-topic and subtopic tree into one generic
  topic path when the narrower subject needs its own readable family.
- Do not use a type-bucket name such as `plans` or `rfcs` as the local topic
  path unless that name is genuinely the subject readers are looking for.
- Do not keep unaccepted proposals or pending implementation plans in docs by
  default; use issues, PR/MRs, or planning artifacts unless the material is
  explicitly long-lived project knowledge.
- Do not turn root `README.md` into the repository's full docs index, long
  reading order, or detailed formal-doc inventory by default.
- Do not let README-to-docs relationship explanation dominate a repo or node
  README that should primarily explain local purpose, boundaries, or logic.
- Do not leave a repo or node README as a raw file inventory when the layer has
  real responsibilities or runtime flow that readers need first.
- Do not duplicate a docs landing page inside root or node `README.md`.
- Do not use control-language or schema-like section titles such as `Role`,
  `Document Role`, `Target Shape`, `Output Contract`, `Trigger and Scope`, or
  `Recommended Next Step` in the final document.
- Do not copy operator planning labels such as `Recording Goal`, `Page Role`,
  `Create or Update Decision`, or `Body Structure Plan` into the final page.
- Do not mix direction-only prose with implementation-plan sections such as
  `File Change Plan`, `Execution Order`, or `Verification` unless those details
  have durable value beyond the immediate issue or PR/MR.
- Do not describe a document as only directional or high-level once it already
  contains concrete file changes, execution ordering, rollout slices, or test
  expectations; move transient execution detail back to issues or PR/MRs.
- Do not let parent updates become the only durable home of child detail.
- Do not silently perform repo-wide editorial repair here; use
  `project-doc-lifecycle-skill` when the reading path itself is broken.
- Do not write one generic formal-doc shape for every intent.

## Reference: Review Checks

- Verify that nearby local docs were inspected before placement was chosen.
- Verify that relevant architecture or lifecycle guidance was consulted when it
  exists.
- Verify that the ownership node and lowest common ancestor are explicit.
- Verify that the chosen node is a real code-owned seam rather than a docs-only
  grouping folder.
- Verify that the container strategy is explicit and that any topic-family
  folder is treated as a subject container under the chosen node rather than
  as a new node.
- Verify that topic-family promotion happens once a second durable page exists
  for the same local topic path, rather than continuing to flatten sibling
  docs.
- Verify that the path distinguishes a real local topic path from a generic
  type-bucket name.
- Verify that the file or folder name is stable, lowercase kebab case, and
  topic-first for its context.
- Verify that filenames avoid opaque abbreviations unless the abbreviation is
  already stable in the repository.
- Verify that a standalone filename remains understandable outside directory
  context and is not overly broad.
- Verify that a standalone durable page uses a topic-named filename rather than
  a bare role name.
- Verify that a topic-family container is only used when multiple durable
  sibling docs actually justify it.
- Verify that a topic-family container is not an empty shell with only
  `README.md` or placeholder role files.
- Verify that the topic-family folder name is specific enough to identify one
  local subject within the node.
- Verify that the chosen topic path preserves useful parent-topic and subtopic
  structure when the local subject naturally forms a tree.
- Verify that topic-family role priority is clear: `README.md` routes and
  current authority pages such as `decision.md` and `current-state.md` are
  explicit.
- Verify that test coverage, fixture, or verification docs are owned by the
  appropriate tests subtree when that subtree is the primary subject.
- Verify that create-versus-update does not collapse a narrower child scope
  into a broader parent doc.
- Verify that durable child-scope knowledge remains preserved when it matters
  to the document's job.
- Verify that the document has one clear job and that its body structure
  matches that job.
- Verify that top-level section titles are reader-facing names rather than
  control labels, template keys, or review fields.
- Verify that operator planning labels were translated into natural document
  sections instead of being copied into the final page.
- Verify that implementation plan outputs, task lists, issue acceptance checklists,
  and transient implementation sequencing stayed in issues, PR/MRs, planning
  artifacts, or comments unless they became durable project knowledge.
- Verify that the resulting page has the minimum linkage needed to be
  discoverable in context.
- Verify that any repo or node README answers what this layer is and how it
  works before it explains where deeper docs live.
- Verify that README body sections prioritize local purpose, boundaries, and
  flow over docs-system navigation unless the page itself is a docs landing.
- Verify that root `README.md` stays lightweight and points readers to
  `docs/README.md` when a docs landing page exists.
- Verify that any proposed `docs/README.md` is justified by a real secondary
  index need.
- Verify that parent docs only summarize and link to child detail.
- Verify that the final path matches the node that owns the knowledge.
