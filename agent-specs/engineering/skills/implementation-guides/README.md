# Implementation Guide Skills

This package contains skills for writing auditable, versioned implementation
specifications against existing project source.

## Skill Routing

| User situation | Skill | Purpose |
| --- | --- | --- |
| Initialize a project implementation specification | [`project-implementation-spec`](project-implementation-spec-workflow/project-implementation-spec/SKILL.md) | Set up the module and version tree, dependency roadmap and version `.plan.md` files |
| Plan one frozen module or version | [`project-implementation-plan`](project-implementation-spec-workflow/project-implementation-plan/SKILL.md) | Fill one source-backed `.plan.md` with boundaries, dependencies, document outputs and acceptance |
| Build an approved implementation version | [`project-implementation-build`](project-implementation-spec-workflow/project-implementation-build/SKILL.md) | Write only the declared implementation specification, API and contract documents |
| Review an implementation specification | [`project-implementation-review`](project-implementation-spec-workflow/project-implementation-review/SKILL.md) | Check hierarchy, plans, generated files, dependencies, API claims and evidence |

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
