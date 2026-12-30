# Glass Deck Studio — Universal Agent Instructions (`AGENTS.md`)

This repository provides the **Glass Deck Studio** skill for building editorial, studio-grade interactive HTML presentations (`1280×720` single-file GSAP decks with Refractive Glass materiality, seamless Aurora lighting, Claro/Phenomenon motion patterns, Dark/Light mode, and mandatory headless browser visual QA).

## How Any Coding Agent Should Use This Skill
When asked to design, build, redesign, or polish an interactive HTML presentation or slide deck:
1. Read `SKILL.md` in full before writing any code.
2. Reuse the verified CSS tokens, specular rim masks, aurora ribbons, spatial cross-dissolve engine, Phenomenon accordion, Claro 3D glass stack, and Tier 2 living micro-motion patterns from `references/css-gsap-recipes.md`.
3. Follow `references/qa-and-assets-guide.md` for real asset preparation (screenshots, background-removed cutouts, optional 3D renders) and mandatory `1280×720` headless Chromium/Chrome/Edge screenshot verification.
4. Reference `examples/starter-deck.html` as a working minimal baseline you can fork and customize.

## Hard Guardrails
- **Zero AI Slop:** No fake terminal/macOS window chrome, no bottom status bars, no flat 4-sided neon outlines, no white-box photos on dark glass, and no paragraphs dumped on slides.
- **No Unverified Visual Claims:** Always render and visually inspect `1280×720` PNG screenshots of created or edited slides before finishing.
- **Respect Accessibility & QA Modes:** Support `?slide=N&step=K&noanim=1&theme=dark|light` URL query parameters and `prefers-reduced-motion: reduce`.
