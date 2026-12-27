# POSTER-AND-DESIGN.md — top-notch poster & graphic design by Jarvis

Jarvis can now **design posters and graphics at a top-notch level** —
either by **using online tools itself** (via its browser/shell tools) or
by **creating original, unique designs** from scratch. This document
covers the capabilities, how unique/aesthetic they can be, and concrete
examples.

---

## Part 1 — What Jarvis can do

### A. Built-in image generation
Jarvis has a built-in **`image_generate`** tool (DALL-E) — it generates
images from a text description, at 256/512/1024px, saved to a file.
This is the foundation for any visual creation.

### B. Four professional design skill sources (added to config)

| Source | What it adds |
|---|---|
| **ArnavPuri/designskills** | **29 design skills** — posters, ads, thumbnails, social posts, landing pages, emails, logos, design systems, video. **Learns your brand once** (colors, fonts, voice) and reuses it. Multi-model routing (Gemini/GPT Image/FLUX/Recraft). Self-checks output for spelling, contrast, crop, brand colors. |
| **Bexx1107/poster-design-skill** | **Layered, print- and cinema-grade** graphic design — not flat HTML. Custom typography doctrine, motion & copy rules, approved recipes, anti-patterns log. |
| **ConardLi/garden-skills** | **gpt-image-2 skill** — 18 visual categories, 79 structured prompt templates. Posters, UI mockups, infographics, comics, branding boards, product visuals. |
| **LEON-gittech/Skill2Poster** | **Academic posters** — build/critique/refine research posters from a paper, LaTeX, HTML, or figures. |

### C. Using online tools itself
Because Jarvis can access the browser (Obscura) and run shell commands,
it can **drive online design tools** (Canva, Figma via MCP, CapCut,
etc.) and **operate them** — not just generate images. Combined with
the design skills, Jarvis can both *generate* and *operate*.

---

## Part 2 — How unique and aesthetic can it be?

**Honestly: genuinely high-quality and distinctive, with caveats.**

**What makes it unique:**
- **Brand learning** — designskills learns *your* brand (colors, fonts,
  voice) once and applies it consistently, so output is coherent with
  *your* identity, not generic.
- **Multi-model routing** — picks the best model per job (photoreal
  products, precise edits, real vector logos, exact-number code).
- **Explore → commit** — generates cheap drafts, reviews a contact
  sheet itself, picks the best, then upscales. This iterative process
  produces more refined, considered results than a single flat prompt.
- **Layered/editable output** — layered SVGs with **real, editable
  text** (not baked-in pixels), so you can tweak in Figma or a text
  editor without regenerating.
- **Print-grade specs** — bleed, 300 DPI, CMYK, safe margins, correct
  sizes (A4, A3, US Letter, Tabloid, 18×24, 24×36, web, social).

**The aesthetic ceiling:**
- **Posters/flyers/social/ads:** top-notch — strong typographic
  hierarchy, composition, color, contrast. Competitive with good
  human-designed work.
- **Logos/branding:** strong with vector tools (Recraft for real
  vector logos).
- **Photoreal products:** excellent (FLUX-class models).
- **Academic/research posters:** excellent and precise (text/figures
  preserved).

**The honest limits:**
- **AI images can have text/spelling glitches** — the design skills
  self-check and fix, but you should still review the preview.
- **Long-tail CSS / some Web APIs** may differ from a real browser
  engine (relevant when rendering HTML/CSS designs).
- **"Unique" is bounded by the model** — it won't invent a wholly
  novel aesthetic beyond what the generation model can produce, but
  with brand learning + iteration, it will be *yours* and coherent.

---

## Part 3 — Examples of what Jarvis can make (accounts)

**You say → Jarvis delivers:**

1. **"Make a poster for a music event this Friday"**
   → Event poster, bold typographic hierarchy, correct date/venue/price,
   print-ready (A4, 300 DPI, bleed), editable text.

2. **"Design a Diwali safety-tips flyer"**
   → Festive-themed flyer, readable hierarchy, icons/graphics,
   social + print sizes.

3. **"Create a product poster for my phone case"**
   → Photoreal product visual on a clean background, brand colors,
   tagline, e-commerce ready.

4. **"Make 3 Instagram post variants for my brand"**
   → 3 distinct 1080×1350 designs, on-brand, self-checked for contrast
   and safe zones.

5. **"Design a logo for my startup"**
   → Real vector logo (Recraft), with brand palette, multiple variants.

6. **"Build an academic poster from this paper"**
   → Research poster with preserved figures/metrics, clean layout,
   A0-ready.

7. **"Rebuild this reference poster but in my brand colors"**
   → Matches the reference composition, recolored to your brand,
   editable text.

8. **"Edit this video's cover thumbnail to be more clickable"**
   → Thumbnail design with hook, contrast, face/subject emphasis.

9. **"Make a landing-page hero banner"**
   → Web banner, correct dimensions, on-brand, with editable headline.

10. **"Generate a comic page / infographic"**
    → Structured infographic or comic panel from your content.

**Edits work too:** *"make it darker", "change the headline",*
*"regenerate", "use a different color palette"* — Jarvis iterates.

---

## Part 4 — How to use

```bash
jarvis skill sync          # install/update from ALL configured sources
jarvis skill sync designskills   # sync one
jarvis skill list          # see what's installed
```

**From Jarvis (once running):**
- *"Design a poster for X"*
- *"Create 3 social post variants for my brand"*
- *"Build an academic poster from this paper"*
- *"Make a logo for my brand"*
- *"Edit this image / regenerate with different colors"*

Jarvis loads the right design skill on-demand, generates, self-checks,
and delivers — with a confirmation gate for anything that publishes
or posts publicly.

## Honest scope
- Jarvis's design output is **high-quality and on-brand**, competitive
  with good human work — but **review before publishing** (AI text can
  glitch).
- "Unique" comes from **your brand + iterative generation**, not magic.
- For the best results, **give Jarvis your brand context** (colors,
  fonts, audience) so it designs *for you*.
