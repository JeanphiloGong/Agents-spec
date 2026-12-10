# Engineering Skills

This directory contains reusable engineering skills grouped by workflow family.
Each skill keeps its own `SKILL.md` as the executable instruction entrypoint;
the package README files explain when to use each group.

## Packages

| Package | Purpose |
| --- | --- |
| [`find-skills`](find-skills/SKILL.md) | Discover and evaluate community skills through Vercel's Skills CLI. |
| [`development-skill-pack`](development-skill-pack/README.md) | General development lifecycle skills imported as a curated local pack. |
| [`implementation-guides`](implementation-guides/README.md) | Skills for structuring, planning, writing, and reviewing versioned implementation specifications. |
| [`delivery-workflow`](delivery-workflow/README.md) | Skills for issue traceability, commits, PR/MR publishing, reviews, and releases. |
| [`engineering-communication`](engineering-communication/README.md) | Skills for engineering diagrams, HTML reports, and business-readable work summaries. |
| [`virtual-machine-workflow`](virtual-machine-workflow/README.md) | QEMU desktop control and independent browsers running inside a Windows VM, without MCP. |

## Usage

Invoke a skill by its `name` from the target `SKILL.md`. For example:

```text
$git-commit-skill
$single-doc-checkpoint-commit-skill
$project-implementation-build
$code-review-and-quality
```

When exposing these skills to a tool that auto-discovers skills, point the tool
at the specific skill directories or create the appropriate project-local skill
links. Keep package directories as organizational containers rather than skill
entrypoints.
