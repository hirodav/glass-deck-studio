# Glass Deck Studio — Copy-Ready CSS & GSAP Recipes

Verified production patterns for **Tier 1 (Refractive Glass Materiality, Seamless Aurora, Spatial Transitions, Phenomenon Accordion, Claro 3D Stack)** and **Tier 2 (Living Micro-Motion, Cursor-Reactive Specular Glass, Viewport Vignette, Data Contrast Punch)**.

---

## 1. Design Tokens (Dark Default + Bright-Room Light Mode)

```css
:root {
  --bg-outer:       #070B0C;
  --bg:             #0C1214;
  --glass:          rgba(22, 32, 35, 0.62);
  --glass-strong:   rgba(26, 38, 42, 0.78);
  --glass-soft:     rgba(255, 255, 255, 0.035);
  --glass-border:   rgba(255, 255, 255, 0.095);
  --glass-rim:      rgba(255, 255, 255, 0.14);
  --glass-shadow:   0 18px 42px rgba(0, 0, 0, 0.34);

  --text:           #F1F6F7;
  --text-muted:     #96ABB0;
  --text-dim:       #5F7479;
  --teal:           #00979C;
  --teal-bright:    #22D3D8;
  --teal-soft:      rgba(0, 151, 156, 0.16);
  --amber:          #F0AE4A;
  --amber-soft:     rgba(240, 174, 74, 0.14);
  --mint:           #55D6BE;
  --coral:          #F0747E;

  --orb-1:          rgba(0, 206, 224, 0.28);
  --orb-2:          rgba(255, 138, 61, 0.22);
  --orb-3:          rgba(46, 154, 248, 0.18);
  --grid-dot:       rgba(255, 255, 255, 0.048);

  --rim-grad:       linear-gradient(155deg, rgba(255,255,255,0.24) 0%, rgba(255,255,255,0.07) 42%, rgba(255,255,255,0.01) 100%);
  --rim-teal:       linear-gradient(155deg, rgba(34,211,216,0.56) 0%, rgba(34,211,216,0.16) 44%, rgba(255,255,255,0.02) 100%);
  --rim-amber:      linear-gradient(155deg, rgba(240,174,74,0.56) 0%, rgba(240,174,74,0.16) 44%, rgba(255,255,255,0.02) 100%);
  --rim-mint:       linear-gradient(155deg, rgba(85,214,190,0.54) 0%, rgba(85,214,190,0.15) 44%, rgba(255,255,255,0.02) 100%);
  --bloom-teal:     radial-gradient(88% 68% at 14% 0%, rgba(34,211,216,0.14), transparent 65%);
  --bloom-amber:    radial-gradient(88% 68% at 14% 0%, rgba(240,174,74,0.13), transparent 65%);
  --bloom-mint:     radial-gradient(88% 68% at 14% 0%, rgba(85,214,190,0.13), transparent 65%);
  --bloom-soft:     radial-gradient(90% 60% at 15% 0%, rgba(255,255,255,0.045), transparent 60%);
}

[data-theme="light"] {
  --bg-outer:       #DCE6E8;
  --bg:             #F2F7F8;
  --glass:          rgba(255, 255, 255, 0.72);
  --glass-strong:   rgba(255, 255, 255, 0.88);
  --glass-soft:     rgba(0, 135, 143, 0.045);
  --glass-border:   rgba(16, 48, 54, 0.10);
  --glass-rim:      rgba(255, 255, 255, 0.92);
  --glass-shadow:   0 14px 34px rgba(15, 45, 52, 0.08);
  --text:           #112023;
  --text-muted:     #4C6469;
  --text-dim:       #7F979C;
  --teal:           #00878F;
  --teal-bright:    #00777E;
  --amber:          #BD6F00;
  --mint:           #0D8270;
  --orb-1:          rgba(0, 174, 198, 0.20);
  --orb-2:          rgba(242, 144, 56, 0.18);
  --orb-3:          rgba(46, 168, 224, 0.16);
  --grid-dot:       rgba(16, 48, 54, 0.055);
  --rim-grad:       linear-gradient(155deg, rgba(255,255,255,0.96) 0%, rgba(16,48,54,0.12) 48%, rgba(16,48,54,0.04) 100%);
  --rim-teal:       linear-gradient(155deg, rgba(0,135,143,0.50) 0%, rgba(0,135,143,0.16) 46%, rgba(16,48,54,0.04) 100%);
  --bloom-teal:     radial-gradient(88% 68% at 14% 0%, rgba(0,151,156,0.11), transparent 65%);
  --bloom-soft:     radial-gradient(90% 60% at 15% 0%, rgba(255,255,255,0.65), transparent 60%);
}
```

---

## 2. Seamless Aurora Ribbons + Radial-Masked Dots + Optical Film Grain

```css
.ambient-bg { position: absolute; inset: 0; pointer-events: none; z-index: 0; overflow: hidden; }
.ambient-dots {
  position: absolute; inset: 0; z-index: 2;
  background-image: radial-gradient(var(--grid-dot) 1px, transparent 1px);
  background-size: 26px 26px;
  mask-image: radial-gradient(ellipse 74% 64% at 50% 45%, #000 22%, transparent 86%);
  -webkit-mask-image: radial-gradient(ellipse 74% 64% at 50% 45%, #000 22%, transparent 86%);
}
.film-grain {
  position: absolute; inset: 0; pointer-events: none; z-index: 3;
  opacity: 0.024; mix-blend-mode: overlay;
  background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='180' height='180'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.82' numOctaves='3' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)'/%3E%3C/svg%3E");
}
[data-theme="light"] .film-grain { opacity: 0.015; }

.orb-wrap { position: absolute; pointer-events: none; z-index: 1; mix-blend-mode: screen; }
[data-theme="light"] .orb-wrap { mix-blend-mode: normal; }
.orb-wrap-1 { width: 680px; height: 420px; top: -155px; right: -120px; }
.orb-wrap-2 { width: 620px; height: 390px; bottom: -165px; left: -120px; }
.orb-wrap-3 { width: 520px; height: 340px; top: 34%; left: 36%; }

.orb-drift {
  width: 100%; height: 100%;
  border-radius: 42% 58% 64% 36% / 38% 52% 48% 62%;
  filter: blur(118px);
  will-change: transform, opacity;
}
```

---

## 3. Directional Specular Glass Card + Cursor Spotlight

```css
.glass-card {
  background-color: var(--glass);
  background-image: var(--bloom-soft);
  backdrop-filter: blur(22px) saturate(142%);
  -webkit-backdrop-filter: blur(22px) saturate(142%);
  border: 1px solid rgba(255, 255, 255, 0.035);
  border-radius: 20px;
  position: relative;
  isolation: isolate;
}
.glass-card::before {
  content: ''; position: absolute; inset: 0; border-radius: inherit;
  padding: 1px;
  background: var(--rim-grad);
  -webkit-mask: linear-gradient(#fff 0 0) content-box, linear-gradient(#fff 0 0);
  -webkit-mask-composite: xor;
  mask-composite: exclude;
  pointer-events: none; z-index: 2;
}
.glass-card::after {
  content: ''; position: absolute; inset: 0; border-radius: inherit;
  background: radial-gradient(300px circle at var(--mx, -999px) var(--my, -999px), rgba(34,211,216,0.13), transparent 68%);
  opacity: 0; transition: opacity 0.28s ease;
  pointer-events: none; z-index: 1;
}
.glass-card:hover::after { opacity: 1; }
.glass-card.accent { background-image: var(--bloom-teal); }
.glass-card.accent::before { background: var(--rim-teal); }
```

---

## 4. Spatial Cross-Dissolve Slide Engine (Spam-Safe, Zero Ghost Bleed)

```css
.slide { position: absolute; inset: 0; display: none; flex-direction: column; z-index: 10; }
.slide.active { display: flex; z-index: 12; }
.slide.leaving { display: flex; z-index: 8; pointer-events: none; }
```

```js
function goTo(index, explicitStep = null, skipExit = false) {
  if (index < 0 || index >= slides.length) return;
  flushActiveTl();
  if (leavingTween) { leavingTween.kill(); leavingTween = null; }
  slides.forEach(s => {
    if (s.classList.contains('leaving')) {
      s.classList.remove('leaving');
      if (window.gsap) gsap.set(s, { clearProps: 'transform,opacity,filter' });
    }
  });

  const prevSlide = slides[current];
  const dir = index >= current ? 1 : -1;
  current = index;
  const activeSlide = slides[current];

  if (prevSlide !== activeSlide) {
    prevSlide.classList.remove('active');
    if (!skipExit && !NO_ANIM && window.gsap) {
      prevSlide.classList.add('leaving');
      leavingTween = gsap.fromTo(prevSlide,
        { opacity: 1, scale: 1, x: 0, filter: 'blur(0px)' },
        {
          opacity: 0, scale: 0.975, x: -dir * 26, filter: 'blur(5px)',
          duration: 0.26, ease: 'power2.in',
          onComplete: () => {
            prevSlide.classList.remove('leaving');
            gsap.set(prevSlide, { clearProps: 'transform,opacity,filter' });
            leavingTween = null;
          }
        }
      );
    }
  }

  activeSlide.classList.add('active');
  if (!skipExit && !NO_ANIM && window.gsap && prevSlide !== activeSlide) {
    gsap.fromTo(activeSlide, { opacity: 0 }, { opacity: 1, duration: 0.24, ease: 'power2.out', clearProps: 'opacity' });
  }
}
```

---

## 5. Phenomenon Accordion (Zero Reflow Jitter) & Claro 3D Glass Stack

```css
/* Phenomenon Accordion: scale title on GPU + lock body inner width */
.acc-card { flex: 0.72; min-width: 0; overflow: hidden; transition: flex 0.62s cubic-bezier(.22,1,.36,1); }
.acc-card.active { flex: 2.95; }
.acc-title { font-size: 20px; transform-origin: left top; transform: scale(1); transition: transform 0.52s cubic-bezier(.22,1,.36,1); }
.acc-card.active .acc-title { transform: scale(1.28); }
.acc-body-inner { width: 470px; max-width: 100%; }

/* Claro 3D Frosted Glass Stack */
.claro-stack-wrap { position: relative; perspective: 1200px; transform-style: preserve-3d; }
.claro-card[data-pos="0"]    { z-index: 30; opacity: 1;    transform: translate3d(0, 22px, 0px) rotateX(0deg) scale(1); }
.claro-card[data-pos="1"]    { z-index: 20; opacity: 0.84; transform: translate3d(0, -14px, -55px) rotateX(2deg) scale(0.94); filter: blur(0.6px); }
.claro-card[data-pos="2"]    { z-index: 10; opacity: 0.56; transform: translate3d(0, -48px, -110px) rotateX(4deg) scale(0.88); filter: blur(1.4px); }
.claro-card[data-pos="past"] { z-index: 35; opacity: 0;    transform: translate3d(0, 82px, 60px) rotateX(-8deg) scale(1.04); filter: blur(7px); pointer-events: none; }
```

---

## 6. Living Micro-Motion (SVG `<animateMotion>` Beads & Zero-G Cutouts)

```xml
<!-- Native SVG live signal bead (exact path tracking, zero external plugins) -->
<g class="live-bead">
  <circle r="7.5" fill="rgba(34,211,216,0.26)">
    <animateMotion dur="3.4s" repeatCount="indefinite" path="M 20 82 L 78 82 L 78 24 L 162 24 L 162 82 L 224 82 L 224 24 L 290 24"/>
  </circle>
  <circle r="3.6" fill="#22D3D8">
    <animateMotion dur="3.4s" repeatCount="indefinite" path="M 20 82 L 78 82 L 78 24 L 162 24 L 162 82 L 224 82 L 224 24 L 290 24"/>
  </circle>
</g>
```

```css
@keyframes hwZeroG { 0%,100% { transform: translate3d(0,0,0); } 50% { transform: translate3d(0,-4.5px,0); } }
.slide.active .hw-stage img { animation: hwZeroG 4.8s ease-in-out infinite; }
.hw-stage:hover img { animation-play-state: paused; }
.no-anim .live-bead { display: none; }
```
