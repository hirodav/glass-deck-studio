# Contributing to Glass Deck Studio

Contributions are welcome! Whether you use **Claude Code**, **Google Antigravity / Gemini**, **OpenAI Codex / ChatGPT**, **Cursor**, or another AI coding agent, help make interactive HTML presentations even sharper and more expressive.

## What Makes a Great Contribution
- **New Editorial Slide Patterns:** Add reusable, zero-bloat interactive slide components (e.g., interactive architecture maps, timeline scrubbers, split-screen before/after sliders) to `references/css-gsap-recipes.md` and `examples/starter-deck.html`.
- **Theme Presets:** Carefully calibrated Dark + Light glass token palettes (maintaining WCAG AA+ contrast for projectors).
- **Agent Adapters:** Drop-in configuration files or install targets for additional AI IDEs/CLIs inside `adapters/` and `scripts/`.
- **QA & Accessibility Improvements:** Better reduced-motion handling, keyboard navigation, or headless screenshot automation scripts.

## Style Rules for Pull Requests
1. **Zero AI Slop:** No fake window chrome, no cluttered neon glows, no unverified layout claims.
2. **Self-Contained & Lightweight:** Keep HTML examples dependency-minimal (CDN GSAP + inline SVG/CSS, zero build step required).
3. **Visual Proof:** Include before/after `1280×720` screenshots rendered in headless Chromium/Chrome/Edge for any visual or motion change.
4. **No Personal Paths or Secrets:** Keep all paths relative or home-directory agnostic (`~/` / `$HOME` / `$env:USERPROFILE`).
