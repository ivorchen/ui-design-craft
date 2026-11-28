# Design Archetypes & Concrete Token Ladders

Use these battle-tested archetypes—synthesized directly from `styles.refero.design`, `designeer.xyz`, `bencho.dev`, `piixpal.dvkk.dev`, and `stickitupx.com`—as starting systems when designing a UI. Pick **one** coherent system per project rather than blending conflicting styles.

---

## 1. Gallery Monochrome Chrome
*Best for: AI tools, component catalogs, SaaS marketing, design/dev platforms, clean product workspaces.*
*Inspired by: `styles.refero.design`, `bencho.dev`, `designeer.xyz`.*

- **Surface Ladder**:
  - Page canvas: `#FFFFFF`
  - Recessed stage / card mat / input fill: `#F4F5F8` or `#F5F5F5`
  - Subtle hairline border: `rgba(0, 0, 0, 0.07)` or `#E5E7EB`
  - Primary ink: `#111111` (near-black, softer than `#000000`)
  - Secondary / muted ink: `#6B7280` / `#71717A`
- **Accent Rule**:
  - Primary CTA: solid `#0A0A0A`–`#111111` pill (`#FFFFFF` text).
  - Optional single chromatic accent (e.g., electric cobalt `#2563EB` or live status emerald `#10B981`) reserved strictly for active states, primary links, or live indicators.
- **Typography**:
  - Display: High-contrast editorial serif (`Instrument Serif` / `Newsreader` / `Kalice`) OR tight geometric sans (`Plus Jakarta Sans` 600, tracking `-0.03em`).
  - UI & Body: `Inter` / `Neue Montreal` (400/500).
  - Metadata / Code: `JetBrains Mono` with `font-variant-numeric: tabular-nums`.
- **Shape & Elevation**:
  - Radii: `9999px` pills (buttons, search, filters), `16–24px` cards/modals, `12px` inner controls.
  - Elevation: Flat hairlines + surface contrast on cards; soft ambient shadow only on floating popovers/modals or 3D-tilted showcase cards.
  - Optional signature detail: Subtle dot-grid hero backdrop (`bencho.dev`) or `1px` dashed vertical architectural grid dividers (`designeer.xyz`).

---

## 2. Precision Dark Devtool
*Best for: Developer tools, issue trackers, observability dashboards, power-user apps, command palettes.*
*Inspired by: Linear & Raycast via `styles.refero.design`.*

- **Surface Ladder** (10-step dark neutral progression—never pure `#000000`):
  - Canvas (`Void`): `#08090A`
  - Cards (`Carbon`): `#0F1011`
  - Elevated panels (`Obsidian`): `#161718`
  - Hairline borders (`Graphite` / `Smoke`): `#23252A` / `#383B3F`
  - Text ladder: `#FFFFFF` primary, `#D0D6E0` secondary, `#8A8F98` muted, `#62666D` subtle.
- **Accent Rule**:
  - One high-signal brand accent (e.g., acid lime `#E4F222` or coral neon) capped to **1 primary CTA or active focus indicator per viewport**.
  - Semantic status accents (`#27A644` success, `#EB5757` danger, `#02B8CC` info, `#6366F1` accent) used strictly for status indicators, tags, and charts.
- **Typography**:
  - `Inter Variable` with OpenType features (`'cv01' on, 'ss03' on, 'zero' on`), **weights capped below 700** (`400`, `510`, `590`), Minor Third (`1.2`) scale, `-0.022em` tracking on `48–72px` display.
  - `Berkeley Mono` / `JetBrains Mono` at `12–14px` for IDs, keyboard shortcuts, and metrics.
- **Shape & Spacing**:
  - Compact `4px` base (`8 / 12 / 24 / 96px` rhythm, `1200px` max-width).
  - Tight radii: `2px` micro badges, `4–6px` buttons/inputs, `12px` panels/modals, `9999px` pills.
  - `0.5px` or `1px` inner-highlight hairline borders + subtle inset shadows.

---

## 3. Warm Editorial Paper
*Best for: Search interfaces, AI assistants, knowledge bases, writing tools, reading-heavy apps.*
*Inspired by: Perplexity AI & Kinfolk via `styles.refero.design`.*

- **Surface Ladder** (explicitly avoid harsh pure `#FFFFFF`):
  - Canvas (`Parchment`): `#FAF8F5`
  - Elevated cards (`Soft Paper`): `#FDFBFA`
  - Borders (`Warm Mist`): `#D1D1CD` (`1px`)
  - Text: `#27251E` (`Ink`), `#72706B` (`Graphite`), `#92918B` (`Ash`).
- **Accent Rule**:
  - Single calm chromatic accent (`Deep Teal #016A71`) for active nav, focus rings, badges, and subtle search glow.
- **Typography**:
  - Restrained single humanist/neo-grotesque sans (or serif display + clean sans) in **weights `400` and `500` only** (no bold weights); calm Minor Second (`1.067`) UI scale (`11px–16px`).
- **Shape & Spacing**:
  - Narrow readable measure (`900px` max-width), `32px` section gaps, `16px` card padding, `8px` element gaps.
  - Radii: `6px` ghost buttons, `12px` inputs/filled buttons, `16px` cards, `9999px` pills.
  - Elevation: Single ultra-subtle shadow (`0 1px 2px rgba(0,0,0,0.08)`).

---

## 4. Kinetic Dark Showcase
*Best for: Creative studios, animation libraries, product launches, interactive portfolios.*
*Inspired by: GSAP via `styles.refero.design`.*

- **Surface Ladder** (avoid pure `#000000` and `#FFFFFF`):
  - Canvas: `#0E100F` (`Just Black`) / `#191919` (`Off Black`)
  - Ink & borders: `#FFFCE1` (`Surface Cream`)
- **Accent Rule**:
  - Discipline-coded vivid taxonomy hues (e.g., `#ABFF84` green, `#FF8709` orange, `#FEC5FB` pink, `#9D95FF` lilac, `#00BAE2` cyan) reserved for category pills, code highlights, and kinetic visuals.
- **Typography**:
  - Binary scale contrast: monumental display (`64px–160px+`, line-height `0.9`, tracking `-0.02em`) paired directly with tight functional UI (`14–20px`).
- **Shape & Elevation**:
  - Zero drop shadows; ghost-pill buttons (`100px` radius, `1px` cream stroke), `8px` flat cards, `80px` generous section gaps, `1280px` max-width.

---

## 5. Neo-Brutalist Pixel & Shader Playground
*Best for: Indie developer tools, creative coding apps, AI playgrounds, maker products.*
*Inspired by: `piixpal.dvkk.dev`.*

- **Surface Ladder (3-Mode Theme)**:
  - `White`: `#FFFFFF` + subtle dot-grid background
  - `Paper`: `#F7F5EE` warm off-white
  - `Dark`: `#111214` charcoal + subtle muted dot grid
- **Accent & Material System**:
  - Primary accent: Electric Lime (`#C6F432`) for primary CTA fills, text highlights, and hard offset shadows.
  - Secondary punctuation: Hot coral/magenta (`#E63973`) + pastel preview stages (sage, peach, periwinkle, butter).
  - Optional cohesive material `look` across primitives: `Glow`, `Chrome`, `Glass`, `Riso`, or `Terminal`.
- **Typography**:
  - Display: `Bricolage Grotesque` (700–800, tracking `-0.03em` to `-0.04em`).
  - Eyebrows / Badges: Uppercase wide-tracked pixel bitmap (`Silkscreen`) with tiny colored square bullet prefixes.
  - Code: `JetBrains Mono`.
- **Borders & Shadows**:
  - Crisp `1.5px–2px` high-contrast borders (`#000000` light / `#FFFFFF` dark), `12–16px` card radii, `8–10px` buttons.
  - Hard offset shadows (`4px 4px 0 #C6F432` or `#000000`) on featured code windows and interactive stages.

---

## 6. Tactile Crisp + Pastel Bento
*Best for: Playful developer tools, consumer apps, launch landing pages, community products.*
*Inspired by: `stickitupx.com`.*

- **Surface Ladder**:
  - Base chrome: `#FFFFFF` canvas, `#F9FAFB` preview/code blocks, `#E5E7EB` `1px` borders, `#111827` primary ink, `#6B7280` secondary copy, `#0A0A0A` solid pill CTAs.
  - Feature Bento Cards: Joyful pastel fills (butter yellow `#FEF3C7`, coral salmon `#FECACA`, lime-mint `#DCFCE7`, soft periwinkle `#E0E7FF`) used selectively inside the bento section so the rest of the page stays calm and crisp.
  - Footer anchor: Soft atmospheric gradient (e.g., `#7CB9F8` -> `#FFFFFF`) with an oversized cropped white wordmark.
- **Physical Details**:
  - Die-cut visual accents (white border + soft ambient drop shadow + hover 3D tilt/peel).
  - Tactile micro-objects: skeuomorphic keycaps, paper-sleeve pocket cards holding fanned screens, stacked live notification cards.
  - Inspector modals with live contrast background swatches (white, black, warm yellow, cool blue) so assets/components are testable on every surface.
