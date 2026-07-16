# Design system

The real tokens behind [Maze](https://trymaze.app). This is the *what*. The
*why* lives in the [Manifesto](../MANIFESTO.md).

A system, not a vibe. Everything the studio ships pulls from these values, which
is why it all looks like one thing.

## Foundations

| Token | Value | Notes |
|-------|-------|-------|
| Ground | `#f2f2f2` | Warm grey, never pure white. Lets objects breathe. |
| Card | `#ffffff` | The object sits on white, on grey. |
| Ink | `#141414` | Near-black, never `#000`. |
| Muted | `#6b6b6b` | Labels, secondary text. |
| Typeface | Geist | `Geist, "Geist Fallback", system-ui`. One family. |

## Type

| Role | Size | Weight | Tracking |
|------|------|--------|----------|
| Heading | — | 500 | ≈ -0.05em (tight) |
| Body | 16px | 400 | normal |
| Card title | 14px | 500 | normal |
| Label (category / brand) | 12px | 400 | normal case, muted |

Weight 500 does the heavy lifting. The type *is* the design.

## Form

- **Pills.** Buttons use full radius. Dark fill `#141414`, light text, padding
  8×16.
- **No shadows.** Anywhere. Depth is space and contrast, never a drop shadow.
- **Grid.** 3 columns, 16px gap. Card image aspect ≈ 6:5.

## Files

- [`tokens.css`](tokens.css) — drop-in CSS custom properties.

Extracted live from the product, kept honest by
[Manifesto](../agents/10-manifesto.md).
