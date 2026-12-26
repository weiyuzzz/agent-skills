# Component & Motion Library Catalog

Curated 2026-12-26 from two community lists
([@awe0_io](https://x.com/awe0_io/status/2135953856253284813),
[@halfxai](https://x.com/halfxai/status/2136105369546207293)), deduplicated.
Install commands assume npm; swap in the project's package manager.

## Functional components

### sonner — toast / message popup
- Repo: https://github.com/emilkowalski/sonner
- Install: `npm install sonner`
- Minimal: mount `<Toaster />` once at app root, then `toast.success("Saved")` anywhere.
- Pitfall: mount exactly one `<Toaster />`; theme via `toastOptions` to match design tokens.

### cmdk — command palette
- Repo: https://github.com/pacocoursey/cmdk
- Install: `npm install cmdk`
- Minimal: `<Command><Command.Input /><Command.List><Command.Item /></Command.List></Command>`
- Pitfall: ships unstyled by design — budget time to style it, or it looks broken.

### input-otp — verification code input
- Repo: https://github.com/guilhermerodz/input-otp
- Install: `npm install input-otp`
- Minimal: `<OTPInput maxLength={6} render={({slots}) => ...} />`
- Pitfall: render-prop API; style slots yourself, handle paste/autofill (built in).

### number-flow — animated numbers
- Repo: https://github.com/barvian/number-flow
- Install: `npm install @number-flow/react` (Vue/Svelte builds also exist)
- Minimal: `<NumberFlow value={count} />`
- Pitfall: value must be a number, not a formatted string; use `format` prop for currency/percent.

### embla-carousel — carousel
- Repo: https://github.com/davidjerleke/embla-carousel
- Install: `npm install embla-carousel-react`
- Minimal: `const [ref] = useEmblaCarousel(); <div ref={ref}><div>slides…</div></div>`
- Pitfall: needs the viewport/container/slide structure exactly as documented.

### dnd-kit — drag and drop
- Repo: https://github.com/clauderic/dnd-kit
- Install: `npm install @dnd-kit/core @dnd-kit/sortable @dnd-kit/utilities`
- Minimal: `<DndContext><SortableContext items={ids}>…</SortableContext></DndContext>`
- Pitfall: keyboard/ARIA support is built in — do not strip the activator props.

### react-day-picker — calendar / date picker
- Repo: https://github.com/gpbl/react-day-picker
- Install: `npm install react-day-picker`
- Minimal: `<DayPicker mode="single" selected={date} onSelect={setDate} />`
- Pitfall: import its stylesheet or provide full custom styling; locale via `date-fns` locales.

### react-dropzone — file upload
- Repo: https://github.com/react-dropzone/react-dropzone
- Install: `npm install react-dropzone`
- Minimal: `const {getRootProps, getInputProps} = useDropzone({onDrop})`
- Pitfall: validation (type/size/count) is your code via options — set `accept` and `maxSize` explicitly.

### TanStack Table — data table
- Repo: https://github.com/TanStack/table
- Install: `npm install @tanstack/react-table`
- Minimal: `useReactTable({data, columns, getCoreRowModel: getCoreRowModel()})`
- Pitfall: headless — you render the markup; add row models for sorting/filtering/pagination as needed.

### floating-ui — tooltip / popover positioning
- Repo: https://github.com/floating-ui/floating-ui
- Install: `npm install @floating-ui/react`
- Minimal: `useFloating({placement: "top", middleware: [offset(8), flip(), shift()]})`
- Pitfall: it is a positioning engine, not a component — you own rendering, triggers, and dismissal.

## Motion & feel

### interior — click micro-interactions (+ MCP)
- Repo: https://github.com/ddoemonn/interior
- Notes: React micro-interactions for the half-second after a click; ships a free MCP server agents can call. Check upstream README for install + MCP registration command.

### react-rewards — celebration bursts
- Repo: https://github.com/thedevelobear/react-rewards
- Install: `npm install react-rewards`
- Minimal: `const {reward} = useReward("id", "confetti"); <span id="id" />`
- Pitfall: anchor element must exist in DOM before firing.

### SpinKit — CSS loading animations
- Repo: https://github.com/tobiasahlin/SpinKit
- Notes: pure CSS collection; copy the one spinner's CSS/markup, do not import the whole set.

### lucide-animated — animated icons
- Repo: https://github.com/pqoqubbw/icons
- Notes: Lucide icons with hover motion; copy-paste per icon, check upstream for the current install path.

### meteocons — animated weather icons
- Repo: https://github.com/basmilius/meteocons
- Notes: hand-drawn animated weather icon set; use for any weather surface instead of emoji/static glyphs.

### micron — CSS micro-interactions
- Repo: https://github.com/webkul/micron
- Notes: attribute-driven shake/bounce/jelly effects; include its CSS+JS once, then `data-micron="bounce"` etc.

### Magic UI — premium effect components
- Repo: https://github.com/magicuidesign/magicui
- Notes: copy-paste collection (glow borders, shine buttons, marquees). Copy only used components; keep source URL comment.

### SmoothUI — animated component set
- Repo: https://github.com/educlopez/smoothui
- Notes: copy-paste set with built-in motion for buttons/cards/modals. Same rule: copy only what is used.

### tailwindcss-motion — Tailwind motion plugin
- Repo: https://github.com/romboHQ/tailwindcss-motion
- Install: `npm install tailwindcss-motion` and register in Tailwind config per upstream README.
- Notes: compose motion from utility classes instead of writing keyframes.
