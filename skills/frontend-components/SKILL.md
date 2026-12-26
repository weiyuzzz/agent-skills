---
name: frontend-components
description: Choose proven open-source component and motion libraries instead of hand-building UI primitives. Use when building or modifying a web frontend — toasts, command palettes, tables, drag-and-drop, uploads, calendars, carousels, tooltips, OTP inputs, animated numbers, loading states, icons, or micro-interactions — or when the user says the UI looks cheap, generic, or hand-made.
metadata:
  author: zephyr
  version: "1.0.0"
---

# Frontend Components

Hand-built UI primitives are the main source of the cheap, generic look in
AI-generated frontends. For every common primitive below, install the proven
library and wire it up. Do not re-implement it from scratch.

Full entries (install command, minimal usage, pitfalls) live in
[references/catalog.md](references/catalog.md). Ready-made bundles for common
project shapes live in [references/recipes.md](references/recipes.md).
Machine-readable list: `catalog/components.yaml` at the repository root.

## Selection rules (hard rules)

| Need | Use | Never |
| --- | --- | --- |
| Toast / message popup | `sonner` | hand-written toast state + timers |
| Command palette (⌘K search) | `cmdk` | hand-written filterable dropdown |
| OTP / verification code input | `input-otp` | row of hand-managed inputs |
| Animated number change | `@number-flow/react` | instant text swap or hand-rolled counter |
| Carousel | `embla-carousel-react` | hand-written scroll-snap slider logic |
| Drag and drop / sortable | `@dnd-kit/core` + `@dnd-kit/sortable` | raw HTML5 drag events |
| Calendar / date picker | `react-day-picker` | hand-built month grid |
| File upload dropzone | `react-dropzone` | bare `<input type=file>` as the whole UX |
| Data table (sort/filter/page) | `@tanstack/react-table` | hand-rolled sorting/pagination state |
| Tooltip / popover positioning | `@floating-ui/react` | absolute-position guessing |
| Celebration / reward burst | `react-rewards` | hand-drawn confetti canvas |
| Loading spinner | SpinKit CSS | default border spinner |
| Animated icons | lucide-animated (`pqoqubbw/icons`) | static icon where motion is expected |
| Weather icons | `meteocons` | emoji or static glyphs |
| CSS micro-interactions | `micron` | ad-hoc keyframes per button |
| Premium effects (glow border, shine) | Magic UI (copy-paste) | hand-tuned gradient hacks |
| Animated component set | SmoothUI (copy-paste) | rebuilding button/card/modal motion |
| Tailwind motion utilities | `tailwindcss-motion` | scattered custom keyframes |
| Click micro-interactions | `interior` (has an MCP server) | no feedback on click |

## Workflow

1. Identify every primitive the screen needs before writing code.
2. Check `package.json` first — reuse what is already installed; do not add a
   second library for the same primitive.
3. Install missing libraries with the project's package manager
   (`npm`/`pnpm`/`yarn`/`bun` — match the lockfile). For a whole bundle, use
   `scripts/add-components.sh` / `scripts/add-components.ps1` from this repo.
4. Wire the library with its documented minimal usage from
   [references/catalog.md](references/catalog.md), then theme it to the
   project's design tokens (colors, radius, font) — default library styling
   left untouched still looks generic.
5. Verify in the browser: trigger the toast, open the palette, drag the item,
   watch the number roll. A component that is installed but never exercised
   is not done.

## Copy-paste libraries

Magic UI and SmoothUI are copy-paste collections, not npm packages. Copy only
the components actually used into the project (e.g. `components/ui/`), keep
the source URL in a comment, and adapt them to the project tokens. Do not
vendor whole collections into this repository.

## interior MCP

`interior` ships a free MCP server so agents can call its micro-interactions
directly. Register it once per machine, e.g. for Codex:
`codex mcp add interior -- <command from the interior repo README>`.
Check the upstream README for the current command; do not guess it.

## Boundaries

- This skill decides *which parts*; design skills (frontend-design,
  design-taste-frontend, impeccable, emil-design-eng) decide *how it looks*.
  Use both.
- Do not add a library for a one-off decorative element that is 10 lines of
  CSS. The rule targets interactive primitives with edge cases (focus,
  keyboard, ARIA, positioning, gestures).
- Respect the project's framework: most entries are React-first. For Vue /
  Svelte, number-flow has native builds; check catalog notes before forcing
  a React-only library into a non-React project.
