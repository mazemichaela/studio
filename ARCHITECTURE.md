# Architecture

How the studio is put together, and why it's shaped this way.

## The model

studio is eleven single-purpose agents wired into one pipeline. Each agent is a
Markdown file with frontmatter (`name`, `description`, `tools`) and a system
prompt body that defines one role. That's the entire primitive. There is no
runtime to install and no service to run; the agents live inside Claude Code and
are invoked by name.

The design goal is separation of concerns at the agent level. One agent decides,
another builds, another verifies, another protects. No agent does two jobs, so
none of them drifts into a generalist that's good at nothing.

## The pipeline

Work moves left to right. The file numbers (`01`…`11`) are the order.

```
        decide            build                 verify            protect
   ┌──────────┐   ┌───────────────────┐   ┌──────────────┐   ┌──────────────┐
   │ 01 Ryo   │──▶│ 02 Turrell        │──▶│ 06 Modigliani│──▶│ 07 Matisse   │
   │ architect│   │ 03 Picasso  (web) │   │ ship-ready   │   │ security     │
   │          │   │ 04 DaVinci  (iOS) │   │ 🟢/🟡/🔴     │   │ 08 Dali      │
   │          │   │ 05 Monet (1st-run)│   │              │   │ hygiene      │
   └──────────┘   └───────────────────┘   └──────────────┘   └──────────────┘
        │                                                            │
        │            grow                    judge                   │
        │      ┌──────────────┐        ┌──────────────┐              │
        └─────▶│ 09 Capt. Hook│        │ 10 Manifesto │◀─────────────┘
               │ funnel/AAARRR│        │ taste + DS   │
               └──────────────┘        └──────────────┘

   11 Renoir (context) feeds every stage on demand.
```

- **Decide.** Ryo owns architecture and sequencing. He turns intent into a
  locked spec and delegates. He does not implement.
- **Build.** Turrell builds the general case; Picasso owns web; DaVinci owns iOS
  parity; Monet owns the iOS first-run. A builder ships the complete thing or it
  isn't done.
- **Verify.** Modigliani runs the ship-readiness pass and returns a 🟢/🟡/🔴
  verdict with evidence. Anything security-shaped is routed to Matisse.
- **Protect.** Matisse owns secrets, OAuth scopes, and threat models. Dali keeps
  the code clean behind the pod. These are the two guardians nothing ships past.
- **Grow.** Captain Hook owns the funnel: find the leak, form a hypothesis, run
  the smallest experiment, measure the number.
- **Judge.** Manifesto owns the written point of view and the design system. It
  decides whether the work reads senior before it ships.
- **Context.** Renoir retrieves the exact conversation context any agent needs,
  read-only, and returns the narrow slice.

## The loop each agent runs

Every builder and reviewer runs the same underlying loop, borrowed from
[gstack](https://github.com/gtanner/gstack):

```
office-hours / spec  →  plan-*-review  →  build  →  review / qa  →  ship
```

Ryo enters at `spec`, the builders own `build`, Modigliani owns `review`, and
`ship` closes the loop. The loop is why the output stays complete instead of
shortcut: the review and QA stages are not optional.

## One source of truth for the look

Everything the studio ships pulls from [`design-system/`](design-system/). The
tokens (color, type, spacing, radius) live in one `tokens.css`, and the reasoning
behind them lives in [`MANIFESTO.md`](MANIFESTO.md). Manifesto enforces both.
This is what keeps two products (Maze and filmmmmm), built by different agents on
different platforms, looking like one studio.

## Install mechanics

[`install.sh`](install.sh) reads each `agents/NN-name.md` card, prepends valid
subagent frontmatter, and writes it to `~/.claude/agents/name.md`. The card and
the installed agent are the same content, so the human-readable doc and the
runnable agent never drift. Set `STUDIO_DEST` to install elsewhere. CI runs the
installer on every push as a smoke test.
