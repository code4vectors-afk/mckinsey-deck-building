# /mckinsey:build-deck — Build a consulting deck from scratch

**Phase:** Deck Creation — takes a topic and audience and produces a complete, slide-by-slide consulting deck specification grounded in the Pyramid Principle, SCQA story framing, and action-title-driven design.

## Inputs Required

| Input | Description | Required? |
|---|---|---|
| topic | The core subject or business question the deck must answer (e.g., "Should Acme Corp enter the EV charging market?") | ✅ Required |
| audience | Who will consume the deck — role, seniority, and decision authority (e.g., "CEO and board of directors") | ✅ Required |
| slide_count | Number of slides to generate — governs depth vs. breadth of the outline | Optional (default: 10) |
| brand_colors | Hex codes for the client's primary, secondary, and accent colors (e.g., "#003DA5, #00B140, #E87722") | Optional (default: McKinsey blue palette) |

## Reference Files

| File | What It Contains |
|---|---|
| methodology.md | Full Analyst Academy / McKinsey methodology: Pyramid Principle, SCQA framework, action-title rules, MECE logic, the five slide archetypes (table / chart / framework / comparison / timeline), "So What?" test, takeaway-box conventions, three-color palette constraint, chart-junk removal checklist, and one-idea-per-slide rule |

## Execution Steps

### Step 1 — Load the methodology
Read `methodology.md` from the parent skill directory. Internalize the SCQA framework (Situation → Complication → Question → Answer), the action-title recipe (full sentence, contains the insight, starts with the answer), and the five slide-type archetypes. Confirm you have the "So What?" test and quality-gate checklist available.

### Step 2 — Apply SCQA to frame the story
Using the `topic` as the Question anchor, construct a four-part SCQA skeleton:
- **Situation:** The uncontested, shared-reality context the audience already knows.
- **Complication:** The problem, tension, or change that makes the status quo untenable.
- **Question:** The implicit or explicit strategic question the deck must answer (derived from `topic`).
- **Answer:** The one-sentence recommendation or insight that the entire deck will prove (the Pyramid Principle apex).

Validate that the SCQA passes the "So What?" test for the stated `audience`.

### Step 3 — Generate the slide outline with action titles
Decompose the SCQA Answer into a MECE argument using the Pyramid Principle. For each of the `slide_count` slides (default 10), create:

- **Slide number and role** (title slide, executive summary, situation, context, core argument, supporting evidence, synthesis, next steps).
- **Action title** — a full sentence that states the insight on that slide. Example: *"Market entry via JV delivers 40% higher NPV than organic build-out over 5 years."*
- **Key message** — the one-thing-the-audience-must-remember, distilled to one sentence.
- **Slide archetype** — assign one of the five types: `table`, `chart`, `framework`, `comparison`, or `timeline`.

Run the "So What?" test on every action title. If an action title merely describes data (e.g., "Revenue by region, 2023–2026"), rewrite it to state the insight.

### Step 4 — Specify chart types and layout for each slide
For each slide, define:
- **Chart type** (if archetype is `chart`): bar, stacked-bar, waterfall, line, scatter/bubble, Mekko, or heatmap — chosen to reveal the pattern, not just display data.
- **Layout** — describe the slide skeleton: title position, chart/data placement, source line, and space reserved for the takeaway box (bottom or right rail).
- **Color strategy** — which data series gets the accent color (the "hero" data point); all other series go gray. Maximum three colors on any slide, drawn from `brand_colors` (or the default palette).
- **Chart-junk removal checklist** — confirm no 3D effects, no gridlines unless essential, no accent lines under the title, and no legends when direct labels are clearer.

### Step 5 — Add takeaway boxes
For every slide, write the **takeaway box** text: a single sentence that either (a) restates the action title as the conclusion, (b) adds the "so what" implication, or (c) bridges to the next slide. Place it at the bottom of the slide with a subtle fill (from the brand palette, 10% opacity).

### Step 6 — Run the quality gate
Audit the full outline against this checklist before output:
- [ ] Every action title is a full sentence containing the insight.
- [ ] The deck passes the Pyramid Principle — if you read only the action titles (and takeaway boxes), you get the full argument.
- [ ] One idea per slide — no slide tries to make two distinct points.
- [ ] All arguments are MECE (mutually exclusive, collectively exhaustive).
- [ ] Slides 2+ use no more than three colors; no accent lines under titles.
- [ ] Every chart explicitly accents the "hero" data and grays out everything else.

## Output Template

```
=== DECK SPECIFICATION: [Topic] ===
Audience: [Audience]
Total Slides: [slide_count]
Brand Palette: [brand_colors or "McKinsey Blue default"]

--- SCQA STORY FRAMEWORK ---
SITUATION: [Shared-reality context]
COMPLICATION: [Tension or problem]
QUESTION: [Strategic question]
ANSWER: [The deck's one-sentence recommendation (Pyramid apex)]

--- SLIDE-BY-SLIDE SPECIFICATION ---

SLIDE 1 — TITLE SLIDE
  Title: [Deck title, derived from SCQA Answer]
  Subtitle: [Audience, date, confidentiality notice]

SLIDE 2 — EXECUTIVE SUMMARY
  Action Title: [The SCQA Answer, stated as a full-sentence insight]
  Layout: Framework (3–5 key-proof-point boxes)
  Key Proof Points:
    1. [Proof point 1]
    2. [Proof point 2]
    3. [Proof point 3]
  Takeaway Box: [Restatement of the recommendation + expected impact]

SLIDE 3 — [SCQA Situation / Context]
  Action Title: [Full-sentence insight about the current state]
  Archetype: [chart | framework | table]
  Chart Type: [e.g., horizontal bar — market sizing]
  Accent Color: [Hex — the hero bar]
  Gray-Out: [All competitor/market bars not in focus]
  Layout: Title top-left, chart center, source-line bottom-left, takeaway box bottom
  Takeaway Box: [So-what implication for this slide]

SLIDE 4 — [SCQA Complication]
  Action Title: [Full-sentence insight about the problem]
  Archetype: [chart | framework | table]
  Chart Type: [e.g., waterfall — profit bridge showing the margin compression]
  Accent Color: [Hex]
  Gray-Out: [Non-focal bridge elements]
  Layout: Title top, chart center 60%, takeaway bottom-rail
  Takeaway Box: [Implication + link to why status quo is unsustainable]

SLIDE 5 — [Core Argument — Proof Point 1]
  Action Title: [Full-sentence insight]
  Archetype: [chart]
  Chart Type: [e.g., stacked bar — NPV comparison across scenarios]
  Accent Color: [Hex — the recommended scenario]
  Gray-Out: [All alternative scenarios]
  Layout: Standard chart layout with takeaway box
  Takeaway Box: [The recommendation in context]

... [Repeat for slides 6 through N-2, each a MECE proof point] ...

SLIDE N-1 — SYNTHESIS / RISKS & MITIGATION
  Action Title: [Full-sentence insight about feasibility or risks]
  Archetype: framework
  Layout: 2×2 or 2×3 risk/mitigation matrix, title top, takeaway bottom
  Takeaway Box: [Overall risk posture and go/no-go posture]

SLIDE N — NEXT STEPS / CALL TO ACTION
  Action Title: [Full-sentence recommendation for what happens next]
  Archetype: timeline or structured-list framework
  Layout: Title top, timeline/checklist center, responsible owners noted
  Takeaway Box: [Deadline, decision required, and accountable executive]

=== QUALITY GATE RESULTS ===
✅ / ❌  Action titles are full sentences with insight: [PASS/FAIL]
✅ / ❌  Pyramid Principle holds (titles-only read gives full argument): [PASS/FAIL]
✅ / ❌  One idea per slide: [PASS/FAIL]
✅ / ❌  MECE structure: [PASS/FAIL]
✅ / ❌  ≤3 colors per slide, no accent lines under titles: [PASS/FAIL]
✅ / ❌  Chart hero accenting + gray-out applied: [PASS/FAIL]
```
