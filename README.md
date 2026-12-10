![aaronfc's skills logo](https://github.com/user-attachments/assets/1442050f-72fa-412d-90f3-17faf866f599)


# skills

My coding workflow as it evolves, published so I can point at it.

<!-- skills:start -->

## Stable

| Skill | Description |
| --- | --- |
| [aa:afk](afk/SKILL.md) | Work a GitHub issue end-to-end on your own — use a supplied issue or find a ready unblocked task, then either implement it and open a PR or research it and post evidence-backed findings. |
| [aa:create-pr](pr-authoring/create/SKILL.md) | Create or update a GitHub PR only when explicitly requested or invoked with /aa:create-pr. |
| [aa:create-pr:screenshots](pr-authoring/screenshots/SKILL.md) | Add visual proof to a pull request for UI changes. |
| [aa:sharpen-skill](sharpen-skill/SKILL.md) | Use to simplify a skill to its essential ideas — "sharpen this skill", "make this SKILL.md shorter/simpler", or "/aa:sharpen-skill [path]". |

## Experimental

| Skill | Description |
| --- | --- |
| [aa:babysit-pr](testing/babysit-pr/SKILL.md) | Wait read-only for pull-request events, triage new human feedback, propose evidence-backed actions, and require approval before changing code while never posting PR replies. |
| [aa:gandalf](testing/gandalf/SKILL.md) | Guide a reviewer through an already reviewed pull request, one concept at a time. |
| [handoff](testing/mattpocock/handoff/SKILL.md) | Compact the current conversation into a handoff document for another agent to pick up. |
| [aa:my-words](testing/my-words/SKILL.md) | Walk through existing PR review findings one at a time. |
| [aa:publish-review](testing/publish-review/SKILL.md) | Walk Aaron through posting existing PR findings when he asks to publish them or invokes /aa:publish-review. |
| [aa:review-pr](testing/review-pr/SKILL.md) | Review changed code through a main-agent correctness review and independent security, consistency, and simplicity passes. |

<!-- skills:end -->

## Install

Use [skills.sh](https://www.skills.sh):

```bash
npx skills@latest add aaronfc/skills
```

Or use the local symlink install:

```bash
./scripts/install-skills.py
```

## Evaluations

Some skills ship with an `EVALUATIONS.yaml`. I'm using these to dogfood [unvibe](https://github.com/aaronfc/unvibe), a framework I built for writing evaluations for skills.

To contribute, enable the [pre-push hook](.githooks/pre-push) once per clone with `git config --local core.hooksPath .githooks`. The hook uses an installed `unvibe` or runs it through `uvx`. Configure your evaluation harness and models with `unvibe setup` or `uvx --from git+https://github.com/aaronfc/unvibe.git unvibe setup`. The hook evaluates changed skills at the branch tip being pushed, including changes under a skill’s scripts and tests. A failed evaluation blocks the push.

## Changelog

- **2026-12-10** — `aa:afk` now picks the smallest actionable issue when none is specified and skips work already underway. It no longer relies on or updates tracker labels.

- **2026-12-03** — Clean up and automate README.

- **2026-11-24** — Renamed `review-code` to `review-pr` and `walk-pr` to `gandalf`. Added `my-words` alongside `publish-review` to try drafting findings and review-thread replies with one skill.

- **2026-11-20** — Added `aa:publish-review` with [unvibe evaluations](testing/publish-review/EVALUATIONS.yaml).
- **2026-09-17** — Promoted `afk`, both `pr-authoring` skills, and `sharpen-skill` to the root. Deprecated and removed `work-mode`; removed the vendored Matt Pocock skills except `handoff`, which was restored.
- **2026-07-30** — Added `aa:babysit-pr` for PR monitoring.
- **2026-07-25** — Standardized evaluation filenames as `EVALUATIONS.yaml`.
- **2026-07-22** — Extended `aa:afk` to research issues.
- **2026-07-17** — Added `aa:review-code`.
- **2026-07-15** — Reorganized PR skills under `pr-authoring` as `aa:create-pr` and `aa:create-pr:screenshots`; added `aa:sharpen-skill`.
- **2026-07-09** — Switched PR screenshot capture to Playwright.
- **2026-06-10** — Added Matt Pocock's `teach` skill.
- **2026-05-26** — Added `aa:afk` for autonomous issue work.
- **2026-05-25** — Added PR authoring and screenshot skills (originally `aa:review` and `aa:review:screenshot`), plus unvibe evaluations.
- **2026-05-14** — Initial release: `work-mode` PRD workflow, Claude Code plugin, and `testing/` with vendored Matt Pocock skills.
