---
name: glass-deck-studio
description: >-
  Builds editorial, studio-grade interactive HTML presentations in a signature
  Refractive Glass, Aurora Ribbon, and Claro/Phenomenon motion aesthetic.
  Produces single-file 1280x720 GSAP slide decks with Dark/Light mode toggle,
  directional specular glass rims, spatial cross-dissolve transitions, living
  micro-motion, real screenshots, transparent hardware/product cutouts, optional
  3D studio POV renders, and mandatory headless browser visual QA. Works across
  Claude, Gemini, GPT, Codex, Cursor, and Antigravity.
---

# Glass Deck Studio — Universal Editorial Presentation Skill

Design, engineer, animate, and visually verify studio-grade single-file interactive HTML presentations modeled after **Linear, Apple Keynote, Claro, and Phenomenon Studio** — zero AI slop, zero rigid PowerPoint templates.

Before writing CSS or GSAP, read [references/css-gsap-recipes.md](./references/css-gsap-recipes.md) for the exact battle-tested materiality, aurora, and motion recipes, and [references/qa-and-assets-guide.md](./references/qa-and-assets-guide.md) for cross-platform visual QA and real asset pipelines.

---

## 1. Non-Negotiable Aesthetic & UX Principles (Anti-AI-Slop Lock)

1. **Zero Fake GUI Chrome:**
   - Never add fake macOS traffic lights, fake terminal title bars, fake IDE bottom status bars, neon rainbow borders, or redundant filename pills.
   - Keep top navigation ultra-minimal: one small floating filleted glass pill on the top-left (context emblem only) + a compact `← 01 / N →` nav capsule + an icon-only Lightbulb/Moon Dark–Light toggle on the top-right.
2. **Lit Refractive Glass, Not Flat Smoked Plastic:**
   - Replace uniform 4-sided `1px solid` borders with **directional top-left specular gradient rims** (`::before` + `mask-composite: exclude`) that fade cleanly toward the bottom-right.
   - Give active and accent cards an **internal top-left radial light bloom** (`radial-gradient(88% 68% at 14% 0%, ...)`).
   - Layer a subtle **1.8%–2.4% inline SVG `fractalNoise` film grain** across the canvas (eliminates dark gradient banding) and apply a **radial falloff mask** to background dot grids.
   - Avoid "box-inside-a-box-inside-a-box" cages: float editorial lead copy directly on the canvas and use borderless or hairline tonal elevation for inner rows.
3. **Seamless Moving Aurora Backlight (Zero Circle Edges):**
   - Use **elongated tilted aurora ribbons** (`border-radius: 42% 58% 64% 36% / 38% 52% 48% 62%`) with pure **`filter: blur(115px–125px)`** and `mix-blend-mode: screen` in dark mode (`normal` in light mode).
   - Never replace CSS blur with unblurred `radial-gradient` inside a sharp `border-radius: 50%` container (it creates visible circular ring artifacts).
   - Decouple continuous `@keyframes` breathing/drift (inner `.orb-drift`) from per-act GSAP lighting mood choreography (outer `.orb-wrap`).
4. **Presenter-First, Projector-Legible Canvas (`1280×720`):**
   - Scale a fixed `1280×720` `.slides-wrapper` viewport uniformly via `scaleToViewport()` so layouts never break across laptops, ultrawides, or lecture projectors.
   - Maintain generous projector typography (`h1` 56–74px, `h2` 32–36px, body 15–17.5px, code 13.5–16.5px) and concise scannable points (the speaker delivers the elaboration; slides never dump essays).
   - Always ship calibrated **Dark Mode (default)** + **Light Mode** tokens for bright rooms.
5. **Real Assets Only — Zero Lazy Placeholders:**
   - **Software & Code Demos:** Capture real screenshots from the actual application and slice readable 1:1 native-scale code parts into tabbed panels. Verify code compiles/runs before screenshotting.
   - **Hardware / Product Photos:** Remove backgrounds cleanly (`assets/photos/cutout/*.png`) so objects float over glass with realistic `drop-shadow(...)` — never drop white-box JPGs onto dark glass.
   - **Interactive 3D POV States (optional):** When spatial physics helps comprehension, render studio-lit PBR state frames in Blender (Cycles + AgX + 3-point softbox) into lightweight preloaded `.webp` frames driven by slide controls, feathered with an inner dark vignette.

---

## 2. Signature Motion & Interactive Component System

Mix patterns intentionally across a deck — never repeat the same static card grid back-to-back:

1. **Spatial Exit–Enter Cross-Dissolve Engine (Global):**
   - Keep inactive slides `display: none` (zero GPU waste and zero ghost bleed).
   - During transitions (`0.26s`), assign `.leaving` (`display: flex; pointer-events: none; z-index: 8;`) to the outgoing slide (`opacity: 0, scale: 0.975, x: -dir*26, blur(5px)`) while the incoming `.active` slide (`z-index: 12`) fades smoothly in and clears `opacity` on settle so `backdrop-filter` stays razor sharp.
   - Kill in-flight timelines (`flushActiveTl()`, `leavingTween.kill()`) on rapid navigation for 100% spam-click safety, and pass `skipExit = true` on initial URL deep-links (`?slide=N`).
2. **3-Beat Editorial Header Cadence:**
   - `0.00s` mono `.eyebrow` slide → `0.05s` `h2` blur-to-sharp rise (`blur(7px) → 0`) → `0.11s` right pill/tabs pop (`back.out(1.25)`).
3. **Phenomenon Horizontal Expanding Accordion (Concept Pillars):**
   - De-box the top lead sentence directly onto the canvas so the accordion commands ~70% of vertical stage height.
   - Control via both `←` / `→` arrow keys (with header step pips) and direct click.
   - Prevent text reflow jitter: never animate `font-size`; scale `.acc-title` via GPU `transform: scale()` and lock `.acc-body-inner` to a fixed `width` inside `overflow: hidden`. Anchor each card with an oversized translucent watermark numeral (`01`–`04`).
4. **Claro 3D Stacked Frosted Glass Deck (Step-by-Step Setup / Flows):**
   - Use `perspective: 1200px` with stacked cards (`data-pos="0"`, `"1"`, `"2"`, `"past"`).
   - Lift back-card surface luminance and top specular lips (`inset 0 1.5px 0 rgba(255,255,255,0.28)`) so the 3D stack reads unmistakably on dark canvases.
   - Peel passed cards forward in 3D (`translate3d(0, 82px, 60px) rotateX(-8deg) scale(1.04) blur(7px)`).
5. **3D Flip-and-Expand Detail Modals (Catalog / Component Grids):**
   - Two-beat 90° edge-on flip (`rotateY: 0 → 88°` proxy, then `-88° → 0°` glass modal over dark blurred backdrop).
   - **Critical safety rule:** On modal close, clear `sourceCard.style.visibility = ''` (never set `'visible'`) and clear any hover `transform` before measuring the bounding rect.
6. **Unobstructed Interactive App Zoom + Drag-Select (UI Tours):**
   - Click numbered zones `1..N` or drag-select any region to smoothly pan-zoom into a real screenshot; hide all pin badges while zoomed (`is-zoomed`) and display a non-blocking bottom-left HUD pill.
7. **Sliding-Pill Tabbed Walkthroughs (Multi-Part Code / Architecture):**
   - Inject `.part-tab-slider` inside `.part-tabs` so the active highlight glides under crisp 1-word monochrome-SVG tabs, triggering directional panel transitions and `pathLength="1"` SVG line-draws.
8. **Living Micro-Motion & Cursor-Reactive Glass (Tier 2 Polish):**
   - Keep slides gently alive while presenting (paused offscreen and in `?noanim=1`): repeating loop scanners, native SVG `<animateMotion>` traveling signal beads, staggered `±4.5px` zero-g cutout levitation (paused on hover), and rAF-throttled `--mx`/`--my` cursor-reactive specular glass spotlights (+ subtle `±2.2°` 3D micro-tilt on catalog cards).

---

## 3. End-to-End Execution Workflow

1. **Storyboard First (`STORYBOARD.md`):** Confirm audience, slide sequence, language/tone, and which slides require real app captures, transparent cutouts, or interactive simulators before coding.
2. **Prepare Real Assets:** Organize cleanly in `assets/screenshots/`, `assets/photos/cutout/`, `assets/renders/`, and `qa-renders/`.
3. **Build Single-File `index.html`:** Wire `?slide=N&step=K&noanim=1&theme=dark|light` URL parameters from the start for deterministic testing and deep-linking.
4. **Mandatory Headless Browser Visual QA:** Capture PNGs of key slides at `1280×720` using headless Chrome/Edge/Chromium (`--headless=new`, `--window-size=1280,720`, `?slide=N&noanim=1`) and visually inspect every rendered image. Fix any clipping, overlap, low contrast, text truncation, or awkward whitespace before calling the deck done.
5. **Adversarial Design & Motion Review (Optional):** Run an independent critique pass (or review against the Anti-AI-Slop rules above) to catch flat borders, box-in-box clutter, or static dead zones before final delivery.
