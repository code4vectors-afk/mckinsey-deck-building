---
name: mckinsey-deck
description: >
  Complete McKinsey consulting-grade slide deck builder. Build, audit, and transform raw data into MBB-quality presentations.
  Triggers on: "McKinsey deck", "consulting slides", "build a consulting deck", "audit my slides", "transform data to slide", "pyramid principle slides", "action titles", "MBB presentation", "consulting-grade deck"
compatibility:
  - claude-code
  - antigravity
  - cursor
  - codex
  - openclaw
  - hermes-agent
---

# McKinsey Deck Building — Orchestrator

Master orchestrator for building, auditing, and transforming data into consulting-grade slide decks. Routes commands, enforces quality gates, manages context gathering, and loads reference methodology.

---

## Command Router

| Command | Sub-Skill | Trigger Phrases | Phase |
|---------|-----------|-----------------|-------|
| `/mckinsey:build` | `sub-skills/build-deck.md` | "build deck", "create presentation", "make slides", "build a consulting deck" | Build |
| `/mckinsey:audit` | `sub-skills/audit-deck.md` | "audit deck", "review slides", "fix my slides", "slide review", "deck audit" | Audit |
| `/mckinsey:transform` | `sub-skills/transform-data.md` | "transform data", "data to slide", "chart from data", "visualize data", "make a chart" | Transform |

**Routing logic:** Match the user's request against trigger phrases. If multiple phases match (e.g., "audit then fix"), execute sequentially: Audit → Build. If ambiguous, ask the user to clarify scope (build new, audit existing, or transform data).

---

## Context-Gathering Protocol

**Before invoking any sub-skill**, collect these inputs. Do not proceed until required fields are answered.

| # | Field | Required | Example |
|---|-------|----------|---------|
| 1 | **Topic / Purpose** | ✅ Required | "Q3 revenue decline root cause analysis" |
| 2 | **Audience** | ✅ Required | "Board of Directors", "VP of Sales", "Client C-suite" |
| 3 | **Format** | ✅ Required | `deck` / `audit` / `transform` — derived from command routing |
| 4 | **Brand colors / guidelines** | Optional | "#003DA5 (primary), #009CDE (accent)", or "use client logo palette" |
| 5 | **Slide count target** | Optional | "10–12 slides", "executive summary only (5 slides)" |
| 6 | **Existing deck (audit only)** | Conditional | File path or pasted content for `/mckinsey:audit` |
| 7 | **Raw data (transform only)** | Conditional | CSV path, table, or data description for `/mckinsey:transform` |

**When the user provides insufficient context**, ask the minimum clarifying questions needed to fill required fields. Do not guess audience or purpose.

---

## Reference File Registry

Load these references before any build or audit operation. Use `read_file` / tool equivalent to ingest the full methodology.

| File | Content | Load When |
|------|---------|-----------|
| `references/methodology.md` | Pyramid Principle, SCQA, Action Titles, MECE, 5 Slide Types, Chart Rules, Color System, Ghost Deck pattern | Build, Audit |
| `references/slide-patterns.md` | McKinsey transformation framework (5 beliefs, 5 levers, influence model), slide audit checklist, prompt templates | Build, Audit |

**Loading order:**
1. `references/methodology.md` — foundational theory and rules
2. `references/slide-patterns.md` — applied patterns and templates

For `/mckinsey:transform`, load methodology only if charts or slide-ready output is requested; skip if producing standalone data tables.

---

## Quality Gate Rules

**Run ALL checks before presenting any output to the user.** If a gate fails, fix it or flag it explicitly with a "Known Issues" callout.

| # | Gate | Rule | Critical? |
|---|------|------|-----------|
| 1 | **Action Titles** | Every slide title is a complete sentence with a verb expressing an insight. Never use noun-phrase titles. | 🔴 Critical |
| 2 | **SCQA Structure** | Full decks (6+ slides) must follow Situation → Complication → Question → Answer flow, visible in executive summary and slide sequencing. | 🔴 Critical |
| 3 | **One Idea Per Slide** | Each slide communicates exactly one insight. Split compound slides. | 🔴 Critical |
| 4 | **Takeaway Box** | Every slide has a bottom takeaway box summarizing the "so what" in 1–2 lines. | 🟡 High |
| 5 | **Max 3 Colors** | No more than 3 distinct colors per slide (excluding neutrals: white, black, gray). | 🟡 High |
| 6 | **No Accent Lines** | No decorative lines, bars, or rules under slide titles — this is a classic AI generation giveaway. | 🟡 High |
| 7 | **MECE Logic** | Arguments are Mutually Exclusive and Collectively Exhaustive where applicable (issue trees, frameworks). | 🟢 Standard |
| 8 | **Chart Integrity** | Charts have labeled axes, legends, data sources, and non-distorting scales. No 3D effects. | 🟢 Standard |

**Gate failure protocol:**
- **Build phase:** Fix the slide immediately before continuing to the next slide.
- **Audit phase:** Flag violations with severity, slide number, and suggested fix.
- **Post-build:** Re-run all gates after full deck generation before user delivery.

---

## Key Operating Instructions

### Hard Rules (Non-Negotiable)
- **Action titles are mandatory.** Every slide title must be a complete sentence with a verb. "Revenue Growth" → ❌ / "Revenue growth accelerated 12% YoY driven by new market entry" → ✅
- **The creator is never quality control.** The agent building the deck must not also be the agent signing off on quality. Run audit gates as a separate, deliberate pass after creation.
- **Load methodology before building or auditing.** Never attempt a build or audit without first reading `references/methodology.md` into context.

### Workflow Pattern
```
1. Gather context (ask user if incomplete)
2. Load references/methodology.md + references/slide-patterns.md
3. Route to correct sub-skill (build / audit / transform)
4. Execute sub-skill with methodology in context
5. Run quality gates on output
6. Report results + known issues to user
```

### Ghost Deck Principle
Before building a full deck, produce a **ghost deck** — a text-only outline of slide titles and takeaway boxes. Get user sign-off on the narrative arc, then build slides. This prevents rework and ensures the story flows before design work begins.

### Edge Cases
- **User provides data without a question:** Ask "What decision does this data need to support?" before transforming.
- **Audience is vague:** Push for specificity — "executive team" vs. "Board of Directors" changes detail level, risk framing, and financial language.
- **Brand colors missing:** Default to a clean, neutral consulting palette (dark navy, medium blue accent, gray). Do not invent bright or non-standard colors.
- **Single-slide request:** Still enforce action title, takeaway box, and color rules. SCQA is optional for standalone slides.
