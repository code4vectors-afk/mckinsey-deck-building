# /mckinsey:audit-deck — Audit existing slides against consulting best practices

**Phase:** Deck Review & Diagnostics — takes raw slide content (text, descriptions, or full decks) and returns a prioritized, slide-by-slice audit with severity ratings, fix recommendations, and rewritten action titles where needed. Covers three lenses: thinking (logic/structure), visual (design/color/chart), and story (narrative/SCQA/flow).

## Inputs Required

| Input | Description | Required? |
|---|---|---|
| slides_content | Raw text of the slides, pasted content, or a structured description of each slide (title, body, chart area, any existing takeaway). Multi-slide input is expected. | ✅ Required |
| focus_area | Which dimension to audit: `thinking` (MECE, Pyramid, action-title logic), `visual` (color, chart junk, layout, takeaway boxes), `story` (SCQA flow, narrative arc, "So What?"), or `all` (comprehensive audit across all three) | Optional (default: `all`) |

## Reference Files

| File | What It Contains |
|---|---|
| methodology.md | Full methodology: SCQA framework, action-title rules, Pyramid Principle, MECE logic, "So What?" test, takeaway-box standard, five slide archetypes, max-three-color rule, chart-junk checklist, one-idea-per-slide rule |
| slide-patterns.md | Catalog of proven consulting slide patterns: common structural layouts per archetype, valid/invalid action-title patterns with corrected examples, layout templates with annotated zones (title bar, data zone, takeaway rail, source line), and the pattern-matching rubric for diagnosing slides |

## Execution Steps

### Step 1 — Load the references
Read both `methodology.md` and `slide-patterns.md`. Build a mental checklist from the methodology covering all three audit dimensions:

| Dimension | Checklist Items |
|---|---|
| Thinking | Action title is a full sentence with insight? Pyramid Principle holds (titles-only = full argument)? MECE? One idea per slide? |
| Visual | ≤3 colors? Hero data accented, rest grayed? No accent lines under titles? No chart junk (3D, gratuitous gridlines, redundant legends)? Takeaway box present and correctly placed? Font hierarchy consistent? |
| Story | SCQA flow traceable? Transitions between slides have logical bridges? "So What?" answered on every slide? Audience-appropriate framing? |

### Step 2 — Analyze each slide against the checklist
For every slide in `slides_content`:

1. **Parse** the slide into its components: title, body/chart area, any annotations, and takeaway box (if present).
2. **Diagnose** against the three-dimensional checklist (or only the `focus_area` dimension if specified).
3. **Rate severity** using the stoplight system:
   - 🔴 **Critical** — breaks a core rule (e.g., no action title, two ideas on one slide, no "So What?," chart misleads).
   - 🟡 **Moderate** — weakens the deck (e.g., action title describes data instead of stating insight, chart has unnecessary gridlines, colors exceed limit).
   - 🟢 **Minor** — polish issue (e.g., source-line missing, takeaway box wording could be tighter, font size inconsistency).

Log every issue found with the exact slide number, the violation, and the checklist item it maps to.

### Step 3 — Identify the top issues across the deck
After slide-level analysis, aggregate to find **top 3–5 systemic issues** that recur across multiple slides. These are the highest-ROI fixes. Present them as a summary table before the slide-by-slide detail (so the deck owner can fix the pattern, not just the instances).

### Step 4 — Rewrite the weakest action titles
Identify the **three weakest action titles** in the deck (the ones that describe data, use labels, or lack insight). For each, produce a rewritten version that:

- Is a full sentence.
- Contains the key insight (the "so what").
- Starts with the answer (Pyramid Principle).
- Uses the active voice and avoids jargon.

Show the before/after in the output.

### Step 5 — Produce the prioritized fix list
Synthesize all findings into a single **prioritized fix list** ordered by:
1. Severity (🔴 before 🟡 before 🟢)
2. Systemic impact (deck-level patterns before single-slide issues)
3. Slide number (early slides carry more narrative weight)

Each fix item includes the slide number, the issue, severity, a concrete fix recommendation, and — where the fix is an action-title rewrite — the new action title.

## Output Template

```
=== DECK AUDIT REPORT ===
Slides Audited: [count]
Focus Area: [thinking | visual | story | all]
Date: [audit date]

--- TOP SYSTEMIC ISSUES ---
1. 🔴 [Systemic issue 1 — e.g., "7 of 12 slides lack action titles; titles are topical labels"]
2. 🔴 / 🟡 [Systemic issue 2]
3. 🟡 [Systemic issue 3]

--- ACTION TITLE REWRITES (Top 3 Weakest) ---

BEFORE: "[Original weak title]"
AFTER:  "[Rewritten full-sentence action title with insight]"
Reason: [Why the rewrite matters — which checklist item it fixes]

BEFORE: "[Original weak title]"
AFTER:  "[Rewritten full-sentence action title with insight]"
Reason: [Why the rewrite matters]

BEFORE: "[Original weak title]"
AFTER:  "[Rewritten full-sentence action title with insight]"
Reason: [Why the rewrite matters]

--- SLIDE-BY-SLIDE AUDIT ---

SLIDE 1 — [Existing slide title or label]
  🔴 Issue: [Description — linked to checklist item]
     Fix: [Concrete recommendation]
  🟡 Issue: [Description]
     Fix: [Concrete recommendation]
  🟢 Issue: [Description]
     Fix: [Concrete recommendation]

SLIDE 2 — [Existing slide title or label]
  🔴 Issue: [Description]
     Fix: [Concrete recommendation]
  🟡 Issue: [Description]
     Fix: [Concrete recommendation]

... [Repeat for all slides] ...

SLIDE N — [Existing slide title or label]
  [Issues as above]

--- PRIORITIZED FIX LIST ---

Priority | Slide | Severity | Issue | Fix Recommendation | Rewritten Action Title (if applicable)
---------|-------|----------|-------|-------------------|------------------------------------------
1        | 2     | 🔴       | [Issue] | [Fix] | [New title or N/A]
2        | 5     | 🔴       | [Issue] | [Fix] | [New title or N/A]
3        | 1     | 🟡       | [Issue] | [Fix] | N/A
4        | 3     | 🟡       | [Issue] | [Fix] | [New title or N/A]
...      | ...   | ...      | ...     | ...   | ...

=== AUDIT COMPLETE ===
```
