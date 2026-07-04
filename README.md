# McKinsey Deck Building — Agent Skill

Complete McKinsey/consulting-grade slide deck creation system — ported as an Agent Skills format skill for Claude Code, Antigravity, Cursor, Codex, OpenClaw, and Hermes Agent.

Built from analysis of 169 real McKinsey presentations, 43 Analyst Academy transcripts (153K words from ex-McKinsey consultant Paul), and internal McKinsey training materials.

## Install

```bash
npx skills add code4vectors-afk/mckinsey-deck-building
```

Or manual:

```bash
# Claude Code
cp -r skills/mckinsey-deck ~/.claude/skills/mckinsey-deck

# Antigravity
cp -r skills/mckinsey-deck ~/.antigravity/skills/mckinsey-deck

# Cursor / Codex
cp -r skills/mckinsey-deck ~/.cursor/skills/mckinsey-deck
```

## Commands

| Command | What It Does |
|---------|-------------|
| `/mckinsey:build` | Build a complete consulting-grade deck from a topic |
| `/mckinsey:audit` | Audit existing slides against MBB quality standards |
| `/mckinsey:transform` | Transform raw data into a polished consulting slide |

## What's Inside

```
skills/mckinsey-deck/
├── SKILL.md                      # Orchestrator — command router, quality gates, context protocol
├── sub-skills/
│   ├── build-deck.md             # Build decks from scratch
│   ├── audit-deck.md             # Quality audit existing slides
│   └── transform-data.md         # Raw data → consulting slide
├── references/
│   ├── methodology.md            # Complete slide methodology (Pyramid, SCQA, Action Titles, MECE, charts, color)
│   └── slide-patterns.md         # McKinsey transformation framework, audit checklist, prompt templates
└── templates/
    └── voice-profile.md          # Consulting voice/style profile (optional override)
```

## Methodology (8-Layer System)

1. **Thinking** — Pyramid Principle, SCQA, MECE, Action Titles, "So What?" Test
2. **Slide Architecture** — 5 universal consulting slide types
3. **Visual System** — Chart design rules, color strategy, layout conventions
4. **Data Storytelling** — From numbers to narrative, one-idea-per-slide
5. **McKinsey Transformation Framework** — 5 beliefs, 5 levers, influence model
6. **Slide Audit** — 15-point QA checklist
7. **Prompt Templates** — Ready-to-use prompts for any AI platform
8. **Deck Patterns** — Executive summary, persuasive proposal, research findings

## Quality Standards

- Every slide has an action title (full sentence with insight)
- SCQA structure in full decks
- Max 3 colors per slide
- No accent lines under titles (hallmark of AI-generated slides)
- Takeaway box on every slide
- One idea per slide — non-negotiable

## Sources

- **Analyst Academy** — 43 transcripts (153,759 words) from Paul, ex-McKinsey consultant
- **Slideworks.io** — 169 real McKinsey presentations, deconstructed by ex-MBB consultants
- **McKinsey "Secret of Transformations"** (2019, 37 pages) — Internal training deck
- **McKinsey "Veteran Opportunity"** (2012, 46 pages) — Client-facing deliverable example

## License

MIT
