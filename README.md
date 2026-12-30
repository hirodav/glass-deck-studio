# Glass Deck Studio

**An open-source, model-agnostic AI Agent Skill for building editorial, studio-grade interactive HTML presentations.**  
Works natively across **Claude Code**, **Google Antigravity / Gemini**, **OpenAI Codex / ChatGPT**, **Cursor**, and any LLM supporting the open `SKILL.md` / `AGENTS.md` convention.

![Glass Deck Studio Cover](assets/preview/preview_01_cover.png)

<p align="center">
  <img src="assets/preview/preview_02_accordion.png" width="49%" alt="Phenomenon Horizontal Expanding Accordion" />
  <img src="assets/preview/preview_03_claro_stack.png" width="49%" alt="Claro 3D Frosted Glass Stack" />
</p>

![Living Micro-Motion and Specular Glass](assets/preview/preview_04_motion.png)

---

## Why Glass Deck Studio?

Most AI-generated presentations suffer from the same tells: flat outlined boxes, fake macOS terminal chrome, walls of text, white-box photos pasted onto dark backgrounds, and stiff 1-frame slide cuts.

**Glass Deck Studio** encodes a repeatable editorial craft system inspired by **Linear, Apple Keynote, Claro, and Phenomenon Studio**:

- **Lit Refractive Glass Materiality** — Directional top-left specular gradient rims (`mask-composite: exclude`), internal radial light blooms, 2.4% SVG optical film grain (zero dark banding), and radial-masked dot grids.
- **Seamless Moving Aurora Ribbons** — Elongated tilted `filter: blur(118px)` aurora lights with `mix-blend-mode: screen`, decoupled continuous breathing, and per-act mood choreography (zero visible circular ring artifacts).
- **Signature Interactive Archetypes** — Phenomenon horizontal expanding accordion (zero text reflow jitter), Claro `perspective: 1200px` 3D stacked frosted glass cards, 3D flip-and-expand detail modals, sliding-pill tabbed code walkthroughs, and unobstructed app screenshot zoom + drag-select.
- **Spatial Continuity & Living Micro-Motion** — Overlapping exit–enter cross-dissolves (spam-click safe, zero ghost bleed), 3-beat Keynote headers, live SVG `<animateMotion>` traveling signal beads, zero-g cutout levitation, and cursor-reactive `--mx`/`--my` specular glass spotlights.
- **Projector-Ready & Zero Build Step** — Single-file `1280×720` viewport-scaled HTML + GSAP deck with Dark & Light mode toggle, keyboard/wheel/touch navigation, fullscreen (`F`), and deterministic `?slide=N&step=K&noanim=1` headless browser visual QA.

---

## Quick Install (Any AI Agent or Model)

### Option 1: Open Agent Skills CLI (`npx skills`)
Works with **Claude Code, Antigravity, Gemini CLI, Codex, Cursor, Windsurf**, and other compatible agents:
```bash
npx skills add hirodav/glass-deck-studio
```

### Option 2: 1-Click Installer Script (Clone + Install)

**Windows (PowerShell):**
```powershell
git clone https://github.com/hirodav/glass-deck-studio.git
cd glass-deck-studio
.\scripts\install.ps1                  # installs for Antigravity, Claude Code & Codex
.\scripts\install.ps1 -Target claude   # or: antigravity | codex | cursor
.\scripts\install.ps1 -Target all -Scope project -ProjectDir "C:\path\to\your\project"
```

**macOS / Linux:**
```bash
git clone https://github.com/hirodav/glass-deck-studio.git
cd glass-deck-studio
chmod +x scripts/install.sh
./scripts/install.sh                   # installs for Antigravity, Claude Code & Codex
./scripts/install.sh --target claude   # or: antigravity | codex | cursor
./scripts/install.sh --target all --scope project --project-dir /path/to/your/project
```

### Option 3: Web Chat (ChatGPT Custom GPT / Claude Projects / Gemini Gems)
Copy and paste [`adapters/universal-system-prompt.md`](adapters/universal-system-prompt.md) directly into your Custom GPT instructions, Claude Project instructions, or Gemini Gem instructions — no CLI needed.

---

## Compatibility Matrix

| Tool / Model Ecosystem | Entry File Used | Install Path (User Scope) |
|---|---|---|
| **Claude Code** (Claude Sonnet / Opus) | `SKILL.md` + `adapters/claude-code/glass-deck-studio.md` | `~/.claude/skills/glass-deck-studio/` & `~/.claude/agents/` |
| **Google Antigravity / Gemini** | `SKILL.md` | `~/.gemini/config/skills/glass-deck-studio/` |
| **OpenAI Codex / Universal `.agents`** | `SKILL.md` + `AGENTS.md` | `~/.agents/skills/glass-deck-studio/` |
| **Cursor** | `adapters/cursor/glass-deck-studio.mdc` | `<project>/.cursor/rules/glass-deck-studio.mdc` |
| **ChatGPT / Claude Web / Gemini Gems** | `adapters/universal-system-prompt.md` | Copy-paste into system instructions |

---

## Repository Structure

```text
glass-deck-studio/
├── SKILL.md                               # Core open-standard Agent Skill instructions
├── AGENTS.md                              # Universal Codex / multi-agent root guide
├── references/
│   ├── css-gsap-recipes.md                # Copy-ready Tier 1 & Tier 2 CSS + GSAP patterns
│   └── qa-and-assets-guide.md             # Headless Chrome/Edge QA & real-asset pipeline
├── adapters/
│   ├── claude-code/glass-deck-studio.md   # Claude Code subagent definition
│   ├── cursor/glass-deck-studio.mdc       # Cursor rule adapter
│   └── universal-system-prompt.md         # Web LLM system prompt (GPT / Claude / Gemini)
├── scripts/
│   ├── install.ps1                        # Windows installer
│   └── install.sh                         # macOS / Linux installer
├── examples/
│   └── starter-deck.html                  # Working 4-slide live starter showcase
└── assets/preview/                        # Headless-rendered 1280×720 showcase captures
```

---

## Try the Live Starter Deck

Open [`examples/starter-deck.html`](examples/starter-deck.html) directly in any modern browser — no npm install or bundler required:
- `←` / `→` or `Space`: Step through accordions, 3D glass card stacks, and slides
- `F`: Fullscreen presentation mode
- Top-right bulb/moon icon: Toggle **Dark / Light** classroom themes
- URL params for QA & deep-linking: `?slide=2&step=1&theme=light&noanim=1`

---

## Example Prompt

> *"Use `glass-deck-studio` to design a 10-slide interactive presentation introducing Embedded Systems & PID Control for university freshmen. Start with `STORYBOARD.md`, include a Phenomenon accordion slide and a Claro 3D setup stack, support Dark/Light mode, and run headless visual QA before finishing."*

---

## Contributing & License

Contributions (new slide archetypes, accessible color themes, agent adapters, QA tooling) are welcome! See [CONTRIBUTING.md](CONTRIBUTING.md).  
Released under the [MIT License](LICENSE).
