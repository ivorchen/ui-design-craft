# Reference Websites Teardown

Detailed design-engineering notes extracted from the five websites shared in `@anuragdotdev`'s X post (`https://x.com/anuragdotdev/status/2121937604019179676`).

---

## 1. Refero Styles (`https://styles.refero.design/`)

### What It Provides
- Curated library of 2,000+ AI-readable design systems reverse-engineered from real websites (Linear, Perplexity, GSAP, Apple, Raycast, Ramp, Notion, Vercel, Teenage Engineering, Monocle, Kinfolk, etc.).
- Exports every style as **`DESIGN.md`** (Compact & Extended), **Tailwind v4 `@theme`**, **CSS Variables `:root`**, and **W3C Design Tokens JSON** (`$value`/`$type`).
- Organized by aesthetic prompt chips (*Matte black poster*, *Butter-yellow paper*, *Blueprint & hairlines*, *Zero border radius*, *Light minimal SaaS*, *Botanical & organic*) and page types (Landing pages, Dashboards, Pricing, Onboarding, Forms, Settings, API Docs).

### Design Patterns to Steal
- **Two-column workbench for specs/tools**: Scrollable reference on the left (`~48%`), sticky code/export pane on the right (`~52%`) with independent scroll contexts.
- **Gallery-frame neutrality**: Pure `#FFFFFF` canvas paired with cool pale-slate card mats (`#F4F5F8`) that frame colorful screenshots with generous padding so third-party work breathes.
- **Editorial-meets-tooling type trio**: High-contrast display serif (`Kalice`) + clean neo-grotesque UI (`Neue Montreal`) + crisp monospace (`JetBrains Mono`) for hex values and tokens.
- **Visual token communication**: Proportional bar gauges for spacing scales, corner-radius wireframe previews for shape tokens, and click-to-copy color swatches with instant `"Copied"` feedback.
- **Strict Do/Don't guardrails**: Good design systems explicitly forbid anti-patterns (e.g., forbidding `#FFFFFF` on parchment themes, capping font weights below `700`, restricting brand accent to 1 primary CTA per viewport).

---

## 2. Designeer (`https://designeer.xyz/`)

### What It Provides
- Independently hand-curated catalogue of interface craft across five tracks:
  1. **Finds**: Visual & motion UI captures filterable across 14 types (`Interface`, `Motion`, `3D`, `Typography`, `Dashboard`, `Mobile app`, `Game UI`, etc.) and interactive HSV/Hex color matching.
  2. **Inspiration**: Curated galleries (`60fps`, `Minimal Gallery`, `Seesaw`, `Navbar Design`) and craft reading (`Interface Craft`, `Josh Comeau`, `Design System Checklist`, `Good UI`).
  3. **Resources**: Modern UI primitives (`shadcn/ui`, `Base UI`, `Radix`, `21st.dev`, `Component Gallery`, `Motion Primitives`, `NumberFlow`, `Prompt Kit`), type foundries (`Fontshare`, `Klim`, `Departure Mono`, `Utopia`), perceptual color tools (`OKLCH`, `APCA`, `Huetone`, `Color.review`), and 3D/shaders (`Three.js`, `React Three Fiber`, `Paper Shaders`).
  4. **Tools**: Design/dev tools including `getdesign.md`, `DialKit`, `Dither Lab`, `SVGOMG`, `Ray.so`.
  5. **Portfolios**: Design engineers and studios (`Emil Kowalski`, `shadcn`, `Adam Argyle`).

### Design Patterns to Steal
- **Blueprint architectural shell**: Centered workspace (`208px` fixed left rail + main canvas) framed by subtle diagonal hatched outer margin gutters and `1px` dashed/dotted vertical rules.
- **Single electric cobalt accent**: Pure white canvas + cool light-gray recessed surfaces (`#F4F4F5`) + muted metadata, reserving saturated cobalt strictly for primary action pills and active states.
- **Master-detail & blurred modal overlays**: Detail views keep the left navigation rail visible while overlaying a blurred backdrop + slim inspector column (showing tabular stats, clickable extracted color-swatch dots, and similar items) + rounded preview card.
- **Graceful fallbacks & responsive filter collapsing**: Overflow filter pills collapse cleanly into `+ N more`; failed embeds fall back cleanly to recorded previews with clear toast feedback.

---

## 3. Bencho (`https://bencho.dev/`)

### What It Provides
- Interactive React UI component & micro-interaction library (190+ blocks, free MIT flagship blocks like *Huddle*, *Card swap*, *Asset swap*, *Stacked bars*, *Wake slider*, *ASCII wake*) plus **182 synthesized Web Audio UI sounds** (zero external audio files) and an MCP server.
- **Interaction-first taxonomy** organized by physical verb: `Hover`, `Press`, `Drag`, `Slide`, `Swipe`, `Type`, `Select`, `Loading`.
- **Sound taxonomy**: `Actions`, `Feedback`, `Navigation`, `Notifications`, `Selection`, `Movement`, `Progress`, `System`.

### Design Patterns to Steal
- **Monochrome gallery framing**: Strictly neutral `#FFFFFF` / `#F4F4F5` / `#F5F5F5` chrome with solid `#111111` primary pills and faint dot-grid hero backdrop so live interactive components and gradient sound orbs provide all the color.
- **Concentric generous radii**: Full pills (`9999px`) on buttons/search/filters, `16–24px` on masonry/bento cards and modals, `12px` on nested demo cards and inspector rows.
- **Live parameter inspector pattern**: Large modal split into a neutral `#F5F5F5` preview stage (top `Preview | Code` pill switch, bottom-right floating circular action buttons) and a `292px` right-hand `#FFFFFF` inspector of stacked light-gray rounded rows (`Fill`, `Colour`, scrubbable numeric sliders, pill toggles) with a pinned bottom near-black CTA.
- **Tactile sound representation**: Representing invisible audio interactions as clean soft-gray cards containing a single centered pastel radial-gradient orb—zero visual clutter, instant curiosity.
- **High-contrast dark-section shift**: Transitioning cleanly from a bright gallery to a deep `#0A0A0A` obsidian band with subtle dot-matrix radial texture and inverted white pill CTAs for pricing/conversion moments.

---

## 4. Piixpal (`https://piixpal.dvkk.dev/`)

### What It Provides
- MIT-licensed, zero-dependency Web Components + shared WebGL shader engine offering:
  - **133 living pixel components**: DOM-aware creatures (`<piix-pal>`) that climb headings, perch on buttons, peek from cards, and dangle from navs; cursor-tracking inline sprites (`<piix-sprite>`); interactive page widgets/games; extruded `<piix-type>` pixel typography.
  - **137 GPU-rendered Pixel UI components** with **10 built-in 6-stop palettes** (`lime`, `aurora`, `sunset`, `ocean`, `candy`, `violet`, `fire`, `gameboy`, `paper`, `mono`) rendered via an **8×8 Bayer ordered dither** matrix.
  - **5 cohesive surface "Looks"** applied uniformly across buttons, cards, inputs, and dialogs:
    1. `Glow`: Dark pixel face, animated border light band, cursor spotlight.
    2. `Chrome`: Y2K liquid metal with sky reflection, horizon ripple, cursor hotspot.
    3. `Glass`: Frosted blur over underlying scenes with lit rim and sweeping cursor glare.
    4. `Riso`: Two-ink risograph print with halftone edge shadows and off-register hover ink drift.
    5. `Terminal`: Green/amber phosphor on black with scanlines, double rules, subtle flicker.
  - **76 animated hero templates** (toggleable `Full hero` vs `Background only`).

### Design Patterns to Steal
- **3-mode theming**: Offer `White` (crisp pure white), `Paper` (warm off-white), and `Dark` (`#111214` charcoal) via `data-theme`.
- **Expressive typographic contrast**: Heavy tight-tracked grotesque display (`Bricolage Grotesque` 700–800, `-0.03em` to `-0.04em`) paired with uppercase wide-tracked bitmap micro-eyebrows (`Silkscreen`) anchored by tiny colored square bullets, plus `JetBrains Mono` for code/keycaps.
- **Neo-brutalist tactile containers**: Crisp `1.5px–2px` high-contrast borders (`#000` light / `#fff` dark), `12–16px` radii, dotted grid canvas background, and hard offset electric-lime (`#C6F432`) or black drop shadows on featured cards.
- **Blur-fade scroll reveals & reduced-motion safety**: Clean `.rv -> .rv.in` blur-to-sharp entrance animations and automatic tilt/motion disable under `prefers-reduced-motion`.

---

## 5. Stick It Up (`https://stickitupx.com/`)

### What It Provides
- Open-source (MIT) interactive UI sticker library (`stick-it-up` on npm + standalone SVGs) with 73 stickers across `Tech Founders` (photo die-cut), `Mascots` (pixel-art poses), `Characters` (bold flat vector), and `Symbols` (retro stamps/badges/decals).
- React API (`<Sticker name="flame" size={96} peel />`) featuring 3D tilt, drag, and peel-on-hover physics.

### Design Patterns to Steal
- **Inline personality inside clean typography**: Embedding small physical/vector accents directly inside a tight grotesque display headline while keeping surrounding chrome ultra-clean (`#FFFFFF` canvas, `#E5E7EB` hairlines, `#111827` ink, `#0A0A0A` pill CTAs).
- **Asymmetric pastel bento storytelling**: Pairing neutral developer-tool chrome with joyful pastel feature cards (butter yellow, coral salmon, lime-mint, soft periwinkle) holding physical metaphors—paper-sleeve pockets with fanned UI screens, skeuomorphic square keycaps (`Vector`, `Drag`, `Pop`), and stacked notification cards.
- **Physical die-cut craft**: Giving stickers crisp white borders and subtle ambient elevation shadows so they feel physically adhered to the surface rather than pasted flat PNGs.
- **High-utility catalog ergonomics**: Single pill toolbar combining category chips with item counts + search input; 4-column card grid with hover quick-copy; centered blurred-backdrop inspector modal with live size slider, 4 contrast background swatches (white, black, warm yellow, cool blue), effect toggle, and direct copy/download.
- **Memorable footer anchor**: Sky-blue-to-white atmospheric gradient footer grounded by an oversized cropped white brand wordmark.
