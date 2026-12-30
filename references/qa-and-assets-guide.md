# Visual QA & Real Asset Pipeline Guide

## 1. Mandatory Headless Browser Visual QA (`1280×720`)

Never declare a slide deck finished without rendering and inspecting actual `1280×720` screenshots. Always pass `?slide=N&noanim=1` (and `?step=K` for multi-step slides) so captures are deterministic.

### Windows (PowerShell 5.1+ with Microsoft Edge or Chrome)
Use `Start-Process -Wait` (GUI `.exe` binaries return asynchronously under `&`) and an isolated temporary `--user-data-dir`:

```powershell
$browser = 'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe' # or chrome.exe
$deckUrl = 'file:///C:/path/to/index.html'
$outDir  = '.\qa-renders'
$tmpProf = "$outDir\_tmp_profile"
New-Item -ItemType Directory -Force -Path $tmpProf | Out-Null

foreach ($s in 1..4) {
  $out = "$outDir\slide_0$s.png"
  Start-Process -FilePath $browser -ArgumentList @(
    '--headless=new','--disable-gpu','--window-size=1280,720',
    '--virtual-time-budget=2200',
    "--user-data-dir=`"$tmpProf`"",
    "--screenshot=`"$out`"",
    "`"${deckUrl}?slide=${s}&noanim=1`""
  ) -Wait
}
Remove-Item -Recurse -Force -ErrorAction SilentlyContinue $tmpProf
```

### macOS (Google Chrome / Edge / Chromium)
```bash
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
DECK="file://$(pwd)/index.html"
mkdir -p qa-renders
for s in 1 2 3 4; do
  "$CHROME" --headless=new --disable-gpu --window-size=1280,720 \
    --virtual-time-budget=2200 \
    --screenshot="qa-renders/slide_0${s}.png" \
    "${DECK}?slide=${s}&noanim=1"
done
```

### Linux (Chromium / Google Chrome)
```bash
CHROME="$(command -v google-chrome || command -v chromium || command -v chromium-browser)"
DECK="file://$(pwd)/index.html"
mkdir -p qa-renders
for s in 1 2 3 4; do
  "$CHROME" --headless=new --disable-gpu --no-sandbox --window-size=1280,720 \
    --virtual-time-budget=2200 \
    --screenshot="qa-renders/slide_0${s}.png" \
    "${DECK}?slide=${s}&noanim=1"
done
```

### Visual QA Checklist
- Zero horizontal/vertical text clipping or ellipsis (`...`) cutoff on collapsed cards.
- Zero visible circular rings in ambient background lighting.
- High readability in both Dark and Light themes (`?theme=light`).
- Zero ghost residue when closing modals or deep-linking (`?slide=N`).
- Balanced visual rhythm (no awkward empty bottom voids, no cramped text walls).

---

## 2. Real Assets Best Practices

- **Hardware / Product Cutouts:** Remove opaque white backgrounds (using `rembg`, Pillow flood-fill/alpha cleanup, or GrabCut) into `assets/photos/cutout/*.png` and float them with CSS `filter: drop-shadow(0 14px 22px rgba(0,0,0,0.42))`.
- **Real Code Screenshots:** Compile or run every code example first, capture directly from the real IDE, and slice long files into 2–3 native 1:1 parts paired with sliding-pill part tabs so code stays large and legible on classroom projectors.
- **3D Studio POV State Renders (Optional — Blender 4.5+):** Use Cycles + `AgX - Punchy` color management, calibrated 3-point softbox lighting, subtle exposure (`-0.35`), export lightweight `.webp` state frames, preload in JS, and wrap the stage with an inner dark vignette (`.robot-pov-stage::after`) so studio floors melt seamlessly into dark glass cards.
