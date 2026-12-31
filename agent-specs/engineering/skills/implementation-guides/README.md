# Implementation Guide Skills

This package contains skills for writing auditable, versioned implementation
specifications against existing project source.

## Skill Routing

| User situation | Skill | Purpose |
| --- | --- | --- |
| Initialize a project implementation specification | [`project-impl-spec`](project-impl-workflow/project-impl-spec/SKILL.md) | Set up the module and version tree, dependency roadmap and version `.plan.md` files |
| Plan one frozen module or version | [`project-impl-plan`](project-impl-workflow/project-impl-plan/SKILL.md) | Fill one source-backed `.plan.md` with boundaries, dependencies, document outputs and acceptance |
| Build an approved implementation version | [`project-impl-build`](project-impl-workflow/project-impl-build/SKILL.md) | Write only the declared implementation specification, API and contract documents |
| Review an implementation specification | [`project-impl-review`](project-impl-workflow/project-impl-review/SKILL.md) | Check hierarchy, plans, generated files, dependencies, API claims and evidence |

## Project Implementation Specification Workflow

Use the four project implementation skills in this order:

```text
project-impl-spec
→ project-impl-plan
→ project-impl-build
→ project-impl-review
```

The public artifacts use `implementation-spec/` and hidden, tracked `.plan.md`
files. Step-by-step prose remains welcome inside implementation documents, but
structure, dependencies and API claims are treated as engineering contracts.
