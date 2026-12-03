# Implementation Guide Skills

This package contains skills for turning an existing project into auditable,
versioned implementation specifications and runnable learning assets.

## Skill Routing

| User situation | Skill | Purpose |
| --- | --- | --- |
| Initialize a project implementation specification | [`project-implementation-spec`](project-implementation-spec-workflow/project-implementation-spec/SKILL.md) | Freeze `implementation-spec/`, module and version paths, `.plan.md` files and the document manifest |
| Plan one frozen module or version | [`project-implementation-plan`](project-implementation-spec-workflow/project-implementation-plan/SKILL.md) | Fill one source-backed `.plan.md` with boundaries, dependencies, API status and acceptance |
| Build an approved implementation version | [`project-implementation-build`](project-implementation-spec-workflow/project-implementation-build/SKILL.md) | Write only the declared implementation specification, API and contract documents |
| Review an implementation specification | [`project-implementation-review`](project-implementation-spec-workflow/project-implementation-review/SKILL.md) | Check hierarchy, plans, generated files, dependencies, API claims and evidence |
| Learn a core mechanism from first principles | [`from-scratch-tutorial-build`](from-scratch-tutorial-workflow/from-scratch-tutorial-build/SKILL.md) | Build connected code versions in a compressed learning model |
| Extract a core chain as a standalone asset | [`reference-core-scan`](reference-core-workflow/reference-core-scan/SKILL.md) | Inventory candidate chains before selecting a runnable reference asset |

## Project Implementation Specification Workflow

Use the four project implementation skills in this order:

```text
project-implementation-spec
→ project-implementation-plan
→ project-implementation-build
→ project-implementation-review
```

The public artifacts use `implementation-spec/` and hidden, tracked `.plan.md`
files. Step-by-step prose remains welcome inside implementation documents, but
structure, dependencies and API claims are treated as engineering contracts.

## Other Workflows

`from-scratch-tutorial-workflow/` remains the package for first-principles
tutorial writing. `reference-core-workflow/` remains the package for standalone
runnable learning modules. They are independent of the project implementation
specification lifecycle.
