# ui-design-craft

An AI coding agent skill for designing and building polished web and app user interfaces—distilled from five modern design-engineering references shared by [@anuragdotdev](https://x.com/anuragdotdev/status/2121937604019179676):

- **[styles.refero.design](https://styles.refero.design/)** — Reverse-engineered `DESIGN.md` token systems from real products (Linear, Perplexity, GSAP, Apple, Raycast, etc.)
- **[designeer.xyz](https://designeer.xyz/)** — Architectural layout craft, perceptual color/type tooling (`OKLCH`, `APCA`, `Huetone`), and curated UI primitives (`Base UI`, `Radix`, `shadcn/ui`, `Motion Primitives`, `NumberFlow`)
- **[bencho.dev](https://bencho.dev/)** — Physical verb-driven micro-interactions (`Hover`, `Press`, `Drag`, `Slide`, `Swipe`, `Type`, `Select`, `Loading`), monochrome gallery framing, and synthesized Web Audio UI cues
- **[piixpal.dvkk.dev](https://piixpal.dvkk.dev/)** — Cohesive shader surface materials (`Glow`, `Chrome`, `Glass`, `Riso`, `Terminal`), 6-stop Bayer-dithered palettes, 3-mode theming, neo-brutalist accents, and living UI micro-delight
- **[stickitupx.com](https://stickitupx.com/)** — Physical tactility on clean developer-tool chrome: die-cut peel/tilt stickers, pastel bento storytelling, skeuomorphic keycaps, and contrast-swatch inspectors

When installed, your agent automatically activates **`ui-design-craft`** for UI design, frontend styling, landing pages, dashboards, component styling, design systems, and visual redesign tasks.

---

## Quick Install

### One-line remote install

```bash
curl -fsSL https://raw.githubusercontent.com/ivorchen/ui-design-craft/main/install.sh | bash
```

By default, `install.sh` auto-detects installed agent directories on your machine (or defaults to Antigravity and `~/.agents/skills`) and installs the skill globally.

### Target a specific agent

```bash
# Antigravity (global: ~/.gemini/config/skills/ui-design-craft)
curl -fsSL https://raw.githubusercontent.com/ivorchen/ui-design-craft/main/install.sh | bash -s -- --agent antigravity

# Claude Code (global: ~/.claude/skills/ui-design-craft)
curl -fsSL https://raw.githubusercontent.com/ivorchen/ui-design-craft/main/install.sh | bash -s -- --agent claude

# Cursor (global: ~/.cursor/skills/ui-design-craft)
curl -fsSL https://raw.githubusercontent.com/ivorchen/ui-design-craft/main/install.sh | bash -s -- --agent cursor

# Multiple agents or all supported agents
curl -fsSL https://raw.githubusercontent.com/ivorchen/ui-design-craft/main/install.sh | bash -s -- --agent antigravity,claude,cursor
curl -fsSL https://raw.githubusercontent.com/ivorchen/ui-design-craft/main/install.sh | bash -s -- --agent all
```

### Install from a local clone

```bash
git clone https://github.com/ivorchen/ui-design-craft.git
cd ui-design-craft
./install.sh

# Or symlink for live local edits:
./install.sh --agent antigravity --symlink

# Or install into a single project repository:
./install.sh --agent antigravity --scope project --project-dir /path/to/your-project
```

### Uninstall

```bash
./install.sh --uninstall --agent all
```

---

## Supported Agents & Paths

| `--agent` value | Global Path (`--scope global`) | Project Path (`--scope project`) |
| :--- | :--- | :--- |
| `antigravity` | `~/.gemini/config/skills/ui-design-craft` | `<project>/.agents/skills/ui-design-craft` |
| `agents` / `codex` | `~/.agents/skills/ui-design-craft` | `<project>/.agents/skills/ui-design-craft` |
| `claude` | `~/.claude/skills/ui-design-craft` | `<project>/.claude/skills/ui-design-craft` |
| `cursor` | `~/.cursor/skills/ui-design-craft` | `<project>/.cursor/skills/ui-design-craft` |
| `gemini` | `~/.gemini/skills/ui-design-craft` | `<project>/.gemini/skills/ui-design-craft` |

You can also install into any custom parent directory with `--dest /custom/skills/dir`, or preview actions with `--dry-run`.

---

## Repository Structure

```text
ui-design-craft/
├── install.sh                                         # Cross-agent local & remote installer
├── README.md
├── LICENSE
└── skills/
    └── ui-design-craft/
        ├── SKILL.md                                   # Core workflow, principles & verification checklist
        └── references/
            ├── source-teardowns.md                    # Deep teardowns of all 5 reference websites
            ├── design-archetypes.md                   # 6 concrete token ladders & aesthetic systems
            └── design-md-template.md                  # Reusable DESIGN.md spec template
```

## License

MIT
