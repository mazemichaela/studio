# studio

One founder. Eleven agents. One product.

I'm Michaela, a photographer and designer building [Maze](https://trymaze.app),
an aesthetic profile of everything you've ever bought, built automatically from
your email. I'm not a career engineer. I learned to code from zero starting in
June 2026.

So I don't build alone. I run a **studio**: eleven specialist AI agents, each
with one job, each with real taste and a real point of view. This repo is that
studio, in the open. Its org chart, its manifesto, and the design system that
keeps everything looking like one thing.

It's here because the way you build in 2026 is the product now, as much as what
you ship.

---

## The studio

Ordered the way work actually moves through it, not by seniority.

| # | Agent | Role | Owns |
|---|-------|------|------|
| 01 | [Ryo](agents/01-ryo.md) | Architect | What to build, in what order |
| 02 | [Turrell](agents/02-turrell.md) | Builder | Ships scoped work, complete, no stubs |
| 03 | [Picasso](agents/03-picasso.md) | Web | Everything on the web product |
| 04 | [DaVinci](agents/04-davinci.md) | iOS parity | Makes iOS match web, then beat it |
| 05 | [Monet](agents/05-monet.md) | iOS first-run | The first 60 seconds feel like magic |
| 06 | [Modigliani](agents/06-modigliani.md) | Ship-readiness | 🟢/🟡/🔴 verdict before anything ships |
| 07 | [Matisse](agents/07-matisse.md) | Security | Secrets, OAuth scopes, threat models |
| 08 | [Dali](agents/08-dali.md) | Hygiene | Dead code, drift, lint, clutter |
| 09 | [Captain Hook](agents/09-captain-hook.md) | Growth | The funnel, the leak, the one experiment |
| 10 | [Manifesto](agents/10-manifesto.md) | Taste | The design POV and the design system |
| 11 | [Renoir](agents/11-renoir.md) | Context | Pulls the exact conversation context on demand |

Each agent is a specialist. One job, owned completely. They hand off to each
other along a pipeline: Ryo decides and delegates, the builders build, the
reviewers verify, the guardians protect, growth measures, taste judges.

---

## How it's laid out

```
README.md          the story
MANIFESTO.md       the point of view (why the work looks the way it looks)
agents/            eleven specialists, numbered in pipeline order
design-system/     the real tokens, so everything reads as one system
skills/            reusable workflows the studio runs
```

The numbers on the agent files aren't decoration. Read them in order and the
pipeline reads itself: decide, build, verify, protect, grow, judge.

---

## The idea behind it

A single person with AI can now build what used to take a team of twenty. The
engineering barrier is mostly gone. What's left is taste, judgment, and the
willingness to do the complete thing instead of the shortcut.

That's the bet this studio is built on. The agents carry the judgment so I can
carry the taste.

The workflow layer borrows heavily from [gstack](https://github.com/gtanner/gstack)
and its ethos. The taste is mine.

---

Built by [Michaela Plesner](https://trymaze.app). Photography in Vogue Italia,
ex-combat, now building Maze solo.
