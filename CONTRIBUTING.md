# Contributing

studio is a small, opinionated set of agents. Contributions that keep it small
and opinionated are welcome.

## The bar

Every agent is one role with one job. Before proposing a new one, check it isn't
a second job for an agent that already exists. The studio gets worse, not
better, when an agent grows a second responsibility.

## Adding or changing an agent

Agents are `agents/NN-name.md`. The number is its position in the pipeline (see
[ARCHITECTURE.md](ARCHITECTURE.md)). Each card follows the same shape:

```markdown
# NN · Name

*One-line role.*

A short paragraph on what the agent does and where it sits.

**Owns** — the one thing it's accountable for.
**Hands off to** — who it passes work to.
**How it thinks** — the operating principle.

**Invoke** — the phrases that wake it.
```

Keep it flat and factual. No self-diminishing copy, no filler. If it reads like
a starter template, it isn't ready.

## Local check

```bash
STUDIO_DEST=/tmp/studio-agents bash install.sh
```

The installer must generate a valid subagent for every card. CI runs this on
every push, plus a link check across the Markdown.

## Design changes

Anything touching the look goes through [`design-system/`](design-system/) and
[`MANIFESTO.md`](MANIFESTO.md), never a one-off value in a single file. One
source of truth, or it drifts.

## License

By contributing you agree your work ships under the [MIT License](LICENSE).
