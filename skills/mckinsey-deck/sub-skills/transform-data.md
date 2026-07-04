# /mckinsey:transform-data — Transform raw data into a consulting slide

**Phase:** Data-to-Insight Conversion — takes raw numeric data, CSV tables, or unstructured data descriptions and produces a complete single-slide specification: action title (insight-first), optimal chart type with design specs (accent color, gray-out strategy), takeaway box text, and source line.

## Inputs Required

| Input | Description | Required? |
|---|---|---|
| data | Raw data in any form: structured numbers, CSV-style tables, bulleted figures, or a prose description of the dataset (e.g., "Revenue: 2021=$120M, 2022=$135M, 2023=$148M, 2024=$132M; COGS rose from 60% to 72% of revenue over the period") | ✅ Required |
| insight_direction | A hint about what the data is expected to show — optional guidance to narrow the pattern-search (e.g., "margin erosion story," "market share gains in APAC," "cost takeout opportunity") | Optional |

## Reference Files

| File | What It Contains |
|---|---|
| methodology.md | Full methodology: the pattern-finding framework (comparison, trend, composition, distribution, relationship), chart-type selection heuristics per pattern, action-title formation rules, takeaway-box standards, chart-design rules (≤3 colors, hero accent + gray-out, chart-junk removal, no accent lines under titles), and the "So What?" test for validating that an insight, not just a description, has been surfaced |

## Execution Steps

### Step 1 — Load the methodology
Read `methodology.md`. Focus particularly on the **pattern-finding framework** (the five data patterns: comparison, trend-over-time, composition/part-to-whole, distribution, and relationship/correlation), the **chart-type selection heuristics** (which chart fits which pattern), and the **action-title formula** (full sentence, starts with the answer, contains the insight — not just "X over time" but "X declined 22% as Y accelerated").

### Step 2 — Find the pattern in the data
Parse the raw `data` input. Identify which of the five data patterns is dominant:

| Pattern | Signal | Best Chart Types |
|---|---|---|
| **Comparison** | Ranking, differences between categories, A vs. B | Horizontal bar (sorted), grouped column, dot plot |
| **Trend** | Change over time, trajectories | Line, slope chart, waterfall (for cumulative change) |
| **Composition** | Parts of a whole, share shifts | Stacked bar (100%), waterfall, treemap, pie (only ≤3 slices) |
| **Distribution** | Spread, range, concentration | Histogram, box plot, scatter |
| **Relationship** | Correlation, causation, two-variable dynamics | Scatter with trendline, bubble chart, connected scatter |

If `insight_direction` was provided, use it to focus the pattern search. If the data shows multiple patterns, pick the **most surprising, decision-relevant** one — the one that passes the "So What?" test for a senior audience.

### Step 3 — Form the insight and write the action title
Transform the pattern into a **single-sentence insight** using this formula:

> **[What changed / What the pattern reveals] + [by how much / over what period] + [why it matters / the "so what"]**

Then convert the insight into an **action title** — a full declarative sentence that:

- Starts with the answer (Pyramid Principle).
- Contains the magnitude and direction (numbers).
- Implies or states the business implication.
- Uses active, plain-English phrasing.
- Avoids labeling (never "Revenue by Quarter 2023–2024" — instead "Revenue growth decelerated from 14% to 3% YoY as market saturation set in").

Validate: if the title were the only thing an executive read on the slide, would they know the answer? If not, rewrite.

### Step 4 — Select the optimal chart type
Map the dominant pattern to the **single best chart type** from the table in Step 2. Apply these tiebreaker rules:

- Prefer horizontal bar over column when labels are long (>4 words).
- Prefer line over bar for time-series with 8+ data points.
- Waterfall wins for "bridge" stories (how we got from A to B).
- Stacked 100% bar for share-of-wallet or composition shifts.
- Never use pie unless ≤3 categories and differences are large and obvious.
- Never use 3D — flat only.

### Step 5 — Specify chart design
Produce the visual spec:

1. **Hero data point(s):** Which series, bar, or segment carries the insight? This gets the **accent color** (from the default McKinsey blue palette: accent = `#003DA5` or client brand primary).
2. **Gray-out strategy:** Every other data element gets a neutral gray (`#B0B7C3` or similar), creating the "spotlight effect." The audience's eye must land on the insight immediately.
3. **Color budget:** Total colors on the slide ≤ 3 (accent, gray, and optionally one secondary accent for a comparison line or benchmark — `#00B140` green or `#E87722` orange).
4. **Declutter checklist:**
   - Remove all gridlines unless the chart has 10+ data points and direct labels are impractical.
   - Replace legends with direct labels on the data.
   - Remove chart borders and background fills.
   - No 3D effects, shadows, or gradients.
   - Y-axis starts at zero for bar/column charts (unless waterfall).
   - No accent line or decorative rule under the action title.

### Step 6 — Write the takeaway box
The takeaway box is one sentence that either:

- (a) Restates the action title as the conclusion the audience should draw, or
- (b) Adds the "so what" implication — the action or decision the insight drives.

Place it at the bottom of the slide. Format: sentence case, 10–14 words maximum, no bullet points inside the takeaway.

Also add the **source line** (bottom-left, 8pt, gray): data provenance (e.g., "Source: Company 10-K FY2024; McKinsey analysis").

## Output Template

```
=== DATA-TO-SLIDE TRANSFORMATION ===
Data Input: [summary of what was provided]
Insight Direction: [provided hint or "none — full exploratory scan"]

--- PATTERN IDENTIFIED ---
Dominant Pattern: [comparison | trend | composition | distribution | relationship]
Rationale: [Why this pattern is the most decision-relevant signal in the data]

--- ACTION TITLE ---
[Full-sentence action title with insight, magnitude, and implication]

--- CHART RECOMMENDATION ---
Chart Type: [e.g., Horizontal bar — sorted descending]
Why This Chart: [Justification: pattern mapped to chart heuristic + tiebreaker applied]

--- CHART DESIGN SPECS ---
Accent Color: [Hex code — applied to hero data]
Gray-Out Color: [Hex code — applied to all non-hero data]
Secondary Accent: [Hex code or "none"]
Gridlines: [Yes/No — with justification]
Direct Labels: [Yes/No]
Legend: [Yes/No — "removed; direct labels used" or "kept because..."]
Chart Orientation: [horizontal | vertical | scatter plane]
Y-Axis Zero Baseline: [enforced | not applicable]
3D / Effects: None (flat design only)

--- TAKEAWAY BOX ---
[One-sentence takeaway — the conclusion or action implication]

--- SOURCE LINE ---
Source: [Data provenance, analysis note, confidentiality]
```
