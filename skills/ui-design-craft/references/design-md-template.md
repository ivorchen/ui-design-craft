# `DESIGN.md` Specification Template

For any non-trivial UI build or redesign, define a compact `DESIGN.md` (either in the project root or as an upfront design contract before coding) modeled on `styles.refero.design` and `getdesign.md`. Keeping tokens and anti-patterns explicit prevents visual drift across screens and components.

```markdown
# DESIGN.md — <Product / Feature Name>

## 1. Aesthetic Direction
- **Archetype**: <e.g., Gallery Monochrome Chrome | Precision Dark Devtool | Warm Editorial Paper | Tactile Crisp + Pastel Bento>
- **Mood**: <3 concise adjectives, e.g., crisp, architectural, tactile>
- **Visual Reference Notes**: <What carries color, what stays neutral, signature physical detail>

## 2. Color System
- **Canvas**: `<hex>` (Primary background)
- **Recessed Surface**: `<hex>` (Stages, inputs, mats)
- **Elevated Surface**: `<hex>` (Cards, popovers, modals)
- **Borders**: `<hairline value>` (Primary divider), `<stronger value>` (Hover/focus)
- **Ink Ladder**: `<primary>` / `<secondary>` / `<muted>`
- **Primary Accent**: `<hex>` — *Usage rule: e.g., strictly primary CTAs and active states*
- **Semantic Accents**: Success `<hex>`, Warning `<hex>`, Danger `<hex>`, Info `<hex>`

## 3. Typography
- **Display Font**: `<family>` — weights `<e.g., 500–600>`, tracking `<-0.03em>`, line-height `<1.05>`
- **UI / Body Font**: `<family>` — weights `<e.g., 400, 500>` (explicit weight cap)
- **Monospace Font**: `<family>` — code, IDs, shortcuts, tabular metrics (`tabular-nums`)
- **Scale**: `<e.g., 12 / 14 / 16 / 20 / 28 / 44 / 64px>`

## 4. Spacing, Layout & Shape
- **Base Unit**: `4px`
- **Container Max-Width**: `<e.g., 1200px>` (Hero copy measure: `<460px>`)
- **Grid Rhythm**: `<e.g., 3-col gallery with 24px gutters; 2-col 48/52 inspector split>`
- **Concentric Radii**: Outer `<24px>`, Card `<16px>`, Control `<10–12px>`, Pill `<9999px>`
- **Elevation**: `<e.g., Hairlines + value contrast on flat cards; soft shadow on modals only>`

## 5. Interaction & Motion
- **Key Interaction Verbs**: `<e.g., Hover, Press, Slide, Select>`
- **Transitions**: `<e.g., snappy 150ms ease-out for controls; spring physics for tactile cards>`
- **Feedback Patterns**: `<e.g., instant "Copied" chip swap, subtle press scale(0.98), blur-fade reveal>`
- **Reduced Motion**: Respect `@media (prefers-reduced-motion: reduce)` by disabling transforms/parallax/tilt.

## 6. Guardrails (Do / Don't)
- **DO**: Keep chrome monochrome so content/previews supply the color.
- **DO**: Use `font-variant-numeric: tabular-nums` on every number, counter, and timestamp.
- **DON'T**: Stack heavy blurry drop shadows on flat cards.
- **DON'T**: Introduce competing accent hues or exceed the font-weight cap.
```
