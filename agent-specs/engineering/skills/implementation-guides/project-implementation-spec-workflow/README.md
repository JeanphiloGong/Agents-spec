# Project Implementation Specification Workflow

| Spec | Plan | Build | Review |
| --- | --- | --- | --- |
| v0.1.7 | v0.8.1 | v0.5.1 | v0.6.1 |

This package creates a business-capability-first implementation specification for an existing project.
The documents can be written as clear, step-by-step guidance for implementers,
while the package itself presents an auditable engineering structure.

## Lifecycle

```text
project-implementation-spec
  → select the specification root and initialize modules, versions and .plan.md files
project-implementation-plan
  → fill one existing module or version .plan.md against real source
project-implementation-build
  → build only the files declared by that version .plan.md
project-implementation-review
  → review structure, dependencies, boundaries, contract coverage and evidence
```

## Choose a skill

| Situation | Skill | Deliverable |
| --- | --- | --- |
| No specification tree exists | [spec](project-implementation-spec/SKILL.md) | Complete in-scope module/version tree, hidden `.plan.md` files and navigation |
| A frozen module or version needs concrete planning | [plan](project-implementation-plan/SKILL.md) | One source-backed `.plan.md` with boundaries, files, dependencies and acceptance |
| An approved version plan is ready | [build](project-implementation-build/SKILL.md) | Declared implementation and contract documents with executable guidance |
| The specification or built version needs acceptance | [review](project-implementation-review/SKILL.md) | Findings and readiness verdict for the four layers |

## File ownership

In a production code repository, the specification root defaults to
`implementation-spec/`. In a dedicated specification repository, the Git
repository root is the specification root. All module and version paths are
relative to the selected root.

- `README.md` is reader navigation.
- `.plan.md` is the tracked agent and engineer planning contract.
- `implementation-spec.md` is the detailed implementation document produced by
  build when declared by the version plan.
- Select `api.md`, `db.md`, `rpc.md`, `event.md`, `config.md` and `ui.md` by
  [the changes each version delivers](project-implementation-plan/SKILL.md#document-selection).
  Reference unchanged contracts without duplicating them.
- `design-and-contracts.md` records the design and contract state when declared.

The root `.plan.md` freezes the complete business-capability tree, version
roadmap and implementation waves. Module plans own boundaries and local
roadmaps. Version plans own one observable increment, its `files` list and
acceptance for each V0–Vn. Build reads that list to produce the documents.
Review checks the delivered increment and the final behavior completion against
the actual source baseline.

## Hierarchy

A broad capability is mapped before a version line is created:

```text
implementation specification
└── module or composite capability
    └── leaf capability
        └── V0–Vn
            └── implementation steps and checks
```

Stable semantic IDs own dependencies. Numeric outlines support navigation. An
alphabetic label is reserved for an alternative or conditional branch. A
composite node does not receive a local V0–Vn line.

Use the [version sizing rules](project-implementation-spec/SKILL.md#version-sizing)
before freezing a leaf. A reader should be able to stop at each implementation
version, run its check and keep the result as a Git checkpoint. The number of
versions follows the work still needed from the actual baseline. See the
[project creation example](project-implementation-review/references/acceptance-scenarios.md#business-behavior-with-incremental-versions).

## Boundaries

The package does not modify production source, create compatibility aliases for
removed names, or claim that a future API exists. Runtime implementation and
external delivery remain separate user-authorized actions.
