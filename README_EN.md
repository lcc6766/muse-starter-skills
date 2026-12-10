# Muse Starter Skills

> 12 skills that cover 90% of a beginner's needs. Picked from 28 installed skills after a month of daily use.
>
> Bilingual version (Chinese first): [README.md](README.md) ｜ Full table: [SKILLS.md](SKILLS.md)

## What is this

A battle-tested starter pack for Muse: not all 28 skills we installed, but the 12 a beginner will actually use — tiered as Essential / Recommended / Advanced.

## Three rules behind the picks

1. **Spec first, then build** — check the official spec before writing code, running a model or submitting anything. Never guess.
2. **Failures become rules** — fixing the surface is not done; turn the same class of error into a checklist.
3. **Verify claims** — posts, offers, jobs and open-source projects: read the original source before deciding.

## Quick start

```bash
git clone https://github.com/<your-account>/muse-starter-skills.git
cd muse-starter-skills
bash install.sh
```

`install.sh` copies the 3 bundled original skills (`spec-first`, `self-correct`, `claim-check`) into `~/workspace/custom-skills/`, then fetches third-party skills from their original repos (see [SKILLS.md](SKILLS.md)). Check each upstream license before installing.

Manual install also works: copy `skills/<name>/` into `~/workspace/custom-skills/<name>/`, then verify with `muse.skill_search`.

## At a glance

| Tier | Skill | In one line |
|---|---|---|
| Essential | spec-first | Check the official spec before building; never guess |
| Essential | self-correct | Turn failures into rules, don't just patch the surface |
| Essential | claim-check | 7-step verification for posts, offers and projects |
| Essential | frontend-design | UI that doesn't look like an AI template |
| Essential | humanizer | Remove AI writing tells without changing meaning |
| Essential | caveman | Terse replies; every technical fact kept |
| Recommended | pdf | Read, merge, split, fill, OCR PDFs |
| Recommended | last30days | What people actually said in the last 30 days |
| Recommended | better-interface | Cross-discipline interface review |
| Recommended | better-typography | Type scale, spacing and wrapping, measured not preferred |
| Advanced | better-colors | Palettes, tokens and contrast, measured |
| Advanced | upskill | Proposes the skills your own history says you need |

Full table (purpose / source / license / who it's for): [SKILLS.md](SKILLS.md).

## What is NOT included

Personal workflows, accounts and schedules are excluded on purpose:

- `makefun`, `flow-ops`, `trigger-ops`, `memory-curator` — they contain personal flows, accounts, schedules and paths.
- Everything else not listed — not bad, just not needed in week one. Install from the upstream repo when you need it.

## License

- Original content in this repo (`skills/spec-first`, `skills/self-correct`, `skills/claim-check`, READMEs): MIT, see [LICENSE](LICENSE).
- Third-party skills keep their upstream licenses; `install.sh` only fetches them from their original repos.
