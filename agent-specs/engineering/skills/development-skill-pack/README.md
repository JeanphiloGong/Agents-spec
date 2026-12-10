# Development Skill Pack

This directory contains a project-local copy of the development
skills adapted from Addy Osmani's `agent-skills` project:

- Upstream project: https://github.com/addyosmani/agent-skills
- Local source used for this import:
  `/home/gong/date/2026/may/week3/13,Wed/agent-skills`
- Upstream license at import time: MIT License

The copied skills are kept here as a curated reference pack for this repository.
They are not generated files.

## Layout

`supporting-skills/` contains supporting skills from the same
pack plus locally curated supporting workflows. Use those when a task needs a
specialized workflow, such as frontend UI, security hardening, API design,
debugging, performance work, CI/CD, documentation, semantic naming review, or
prompt architecture.

## Codex Usage

Codex invokes skills by skill name, for example:

```text
$frontend-ui-engineering
$git-workflow-and-versioning
```

This directory is a source location for project curation. If Codex needs to
auto-discover these skills, expose the desired skill directories through the
project's `.agents/skills/` path or another supported skill root.

## Maintenance Notes

When refreshing this pack from upstream, preserve bundled resources next to
their owning `SKILL.md` files.
