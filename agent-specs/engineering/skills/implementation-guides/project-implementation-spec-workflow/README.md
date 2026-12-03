# Project Implementation Specification Workflow

Versions: **v0.1.2** (spec); **v0.6.0** (plan); **v0.3.0** (build); **v0.4.0** (review).

This package creates an implementation specification for an existing project.
The documents can be written as clear, step-by-step guidance for beginners,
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
  → review structure, dependencies, boundaries, API claims and evidence
```

## Choose a skill

| Situation | Skill | Deliverable |
| --- | --- | --- |
| No specification tree exists | [spec](project-implementation-spec/SKILL.md) | Complete in-scope module/version tree, hidden `.plan.md` files, manifest and navigation |
| A frozen module or version needs concrete planning | [plan](project-implementation-plan/SKILL.md) | One source-backed `.plan.md` with boundaries, files, dependencies, API status and acceptance |
| An approved version plan is ready | [build](project-implementation-build/SKILL.md) | Declared `implementation-spec.md`, `api.md`, contracts and executable guidance |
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
- `api.md` exists only in a version that implements an API.
- `design-and-contracts.md` records the design and contract state when declared.

The root `.plan.md` freezes the complete in-scope tree, version roadmap and
implementation waves. Module plans own boundaries and local roadmaps. Version
plans exist for every planned V0–Vn and own exact document outputs and
acceptance. Plan deepens one existing version at a time. Build never invents
structure while writing. Review checks all four layers against the actual source
baseline.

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

## Boundaries

The package does not modify production source, create compatibility aliases for
removed names, or claim that a future API exists. Runtime implementation and
external delivery remain separate user-authorized actions.
