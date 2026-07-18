# studio

[![ci](https://github.com/mazemichaela/studio/actions/workflows/ci.yml/badge.svg)](https://github.com/mazemichaela/studio/actions/workflows/ci.yml)
[![agents](https://img.shields.io/badge/agents-11-141414)](agents/)
[![license](https://img.shields.io/badge/license-MIT-141414)](LICENSE)

studio is a set of specialist AI agents for building software solo. Each agent
is one role with one job, owned end to end: architect, builder, web, iOS,
review, security, hygiene, growth, taste. Together they run the full pipeline,
decide through ship.

It's how I build [Maze](https://trymaze.app) and [filmmmmm](https://filmmmmm.com)
as one person. The workflow layer is built on
[gstack](https://github.com/gtanner/gstack). The agents and the taste are mine.

## Install

One command drops all eleven agents into your Claude Code:

```bash
curl -fsSL https://raw.githubusercontent.com/mazemichaela/studio/main/install.sh | bash
```

Then invoke one by name, e.g. `/ryo`. The installer generates a valid subagent
from each role card, so the docs you read and the agents you run are the same
files. Set `STUDIO_DEST` to install somewhere other than `~/.claude/agents`.

## Agents

Agents live in `agents/`, numbered in the order work moves through them. Invoke
by name (e.g. `/ryo`).

| # | Agent | Role | Owns |
|---|-------|------|------|
| 01 | [Ryo](agents/01-ryo.md) | Architect | What gets built, in what order |
| 02 | [Turrell](agents/02-turrell.md) | Builder | Scoped work, shipped complete, no stubs |
| 03 | [Picasso](agents/03-picasso.md) | Web | The web product, scope through ship |
| 04 | [DaVinci](agents/04-davinci.md) | iOS parity | iOS matches web, then beats it |
| 05 | [Monet](agents/05-monet.md) | iOS first-run | The first 60 seconds |
| 06 | [Modigliani](agents/06-modigliani.md) | Ship-readiness | 🟢/🟡/🔴 verdict before push |
| 07 | [Matisse](agents/07-matisse.md) | Security | Secrets, OAuth scopes, threat models |
| 08 | [Dali](agents/08-dali.md) | Hygiene | Dead code, drift, lint, clutter |
| 09 | [Captain Hook](agents/09-captain-hook.md) | Growth | The funnel, the leak, the experiment |
| 10 | [Manifesto](agents/10-manifesto.md) | Taste | The design POV and the design system |
| 11 | [Renoir](agents/11-renoir.md) | Context | The exact conversation context, on demand |

Ryo decides and delegates. The builders build. The reviewers verify. The
guardians protect. Growth measures. Taste judges. Renoir feeds context to all of
them.

## What it builds

- **[Maze](https://trymaze.app)** — an aesthetic profile of everything you've
  bought, built automatically from your email. React, Convex, Vercel, native
  iOS.
- **[filmmmmm](https://filmmmmm.com)** — a gallery of ~3,900 film cameras as
  stickers, sourced from camera-wiki. Next.js, Convex, Vercel.

## Layout

```
README.md          what this is
MANIFESTO.md       the design point of view
agents/            eleven specialists, numbered in pipeline order
design-system/     the real tokens, one source of truth for the look
skills/            reusable workflows the studio runs
```

The numbers on the agent files are the pipeline. Read them in order and it reads
itself: decide, build, verify, protect, grow, judge.

## How it works

One person with AI can build what used to take a team of twenty. The engineering
barrier is mostly gone; what's left is taste and judgment. The agents carry the
judgment, so the work stays complete instead of shortcut, and consistent instead
of drifting. The taste is enforced by one system, in `design-system/` and
`MANIFESTO.md`.

## Docs

- [ARCHITECTURE.md](ARCHITECTURE.md) — the pipeline, the per-agent loop, install
  mechanics.
- [MANIFESTO.md](MANIFESTO.md) — the design point of view.
- [CONTRIBUTING.md](CONTRIBUTING.md) — the bar for adding or changing an agent.
- [CHANGELOG.md](CHANGELOG.md) — what shipped, when.

MIT licensed. Fork it, make it yours.
