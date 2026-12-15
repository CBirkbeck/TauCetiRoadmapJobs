# Review of GeometricMeasureTheory (pull request #6212 at ee374c0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 38 lines changed since `d311ad4`, and a check of the pull request's title and description against this head. The change repairs the one small correction carried from the previous review: §5.3 and §5.4 keep their statements and now name, on `*In Tau Ceti:*` lines, the two declarations of the pinned Tau Ceti that prove the rectifiability of the reduced boundary and the perimeter bound, and `Suggested.lean` no longer restates them. No finding, no small correction and no format note; the description states the change. Three points are left for the human reviewers.

## Previous findings

- C01 (two restated theorems in `Suggested.lean`) — repaired: §5.3 "*In Tau Ceti:* (the rectifiability, for every `s` and every additive Haar measure) `TauCeti.countablyRectifiable_reducedBoundary`"; §5.4 "*In Tau Ceti:* (the bound) `TauCeti.perimeter_le_euclideanHausdorffMeasure_essentialBoundary_inter`"; both restatements gone. No new problem: the prose statements of both items stay.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §5.3 rectifiability, against `TauCeti.countablyRectifiable_reducedBoundary` | README hypotheses against the pinned signature; `n = 1`; `s` not of locally finite perimeter | pin: `[μ.IsAddHaarMeasure]` only, any `Ω`, `s`; conclusion `CountablyRectifiable (finrank ℝ E − 1) (reducedBoundary μ Ω s)`. README: locally finite perimeter, `volume`. `n = 1`: exponent `0`, set countable | pin is more general; the parenthesis on the line says so | none |
| §5.4 bound, against `TauCeti.perimeter_le_euclideanHausdorffMeasure_essentialBoundary_inter` | README statement against the pinned signature; `s = ∅`; `s` = unit ball | pin: `(Ω : Opens E)`, `NullMeasurableSet s volume`, `perimeter volume Ω s ≤ μHE[finrank ℝ E − 1] (essentialBoundary volume s ∩ Ω)`; README: Lebesgue-measurable `s`, open `Ω`, `[0, ∞]`. `∅`: `0 ≤ 0`; ball: `n ω_n ≤ n ω_n` | same statement | none |
| §5.3 measure identity (`variationMeasure_indicator_eq_comap_restrict_reducedBoundary`, kept in `Suggested.lean`) | `s = (0,1) ∪ (2,3)` in `ℝ` | `|Dχ_s|` = counting measure on `{0,1,2,3}`, total `4`; `H⁰⌊∂*s` total `4` | holds; still declared, so the backticked name in §5.3 is true | none |
| Module docstring of `Suggested.lean` | its list of headlines not restated, against the file | Layer 5 headlines: blow-up, measure identity, Federer stated (3 theorems); rectifiability and bound named as Tau Ceti declarations in §5.3, §5.4; both lines exist | agrees | none |

The rows for the untouched statements stand as in the previous review, of `d311ad4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.3 | no other roadmap | — | — | Tau Ceti and Mathlib declarations only |
| §5.4 | no other roadmap | — | — | Tau Ceti declarations only |

- Source locators read against the text, 0: the changed lines add or alter no locator. Of the seeded sample only 5.4 falls in the change, and its locators (Maggi2012 Chapter 16, Federer1969 4.5.11) are untouched and stand as below.
- Library declarations opened at the pin, 2: `TauCeti.countablyRectifiable_reducedBoundary` (`TauCeti/Analysis/BoundedVariation/Rectifiable.lean`) and `TauCeti.perimeter_le_euclideanHausdorffMeasure_essentialBoundary_inter` (`TauCeti/Analysis/BoundedVariation/Slicing/Criterion.lean`), both in the namespace `TauCeti`; signatures read in the source files (their object files are not built on this worker, so no `#check` was run on them).
- Backticked names of the two changed sections, 2 of this roadmap's own (`variationMeasure_indicator_eq_comap_restrict_reducedBoundary`, `euclideanHausdorffMeasure_essentialBoundary_inter_diff_reducedBoundary`): both declared in `Suggested.lean`. The two removed names occur in the README only on the `*In Tau Ceti:*` lines.
- Title and description: 34 sections counted in the table (13 + 6 + 5 + 5 + 5); the GeometricMeasureTheory paragraph states the two `*In Tau Ceti:*` lines and that `Suggested.lean` no longer restates the two theorems, which is the whole change since `d311ad4` and accounts for the 2 Lean declarations removed against the base; 7 headings added and none removed, as the table says; "No existing statement of Layers 1–6 changes" holds (both items keep their statements). No sentence is contradicted.
- Record: 6 layers at the merge base, all kept with their titles; Layer 7 added; no item removed. §5.3 and §5.4 keep their full statements beside the declaration names.
- Dependency check: `depcheck: 32 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. No file outside the pull request's own folders is changed.
- Elaboration: `Suggested.lean` gives 12 `sorry` warnings (14 before, less the two removed theorems) and nothing else; no remaining declaration changed, so no elaborated type changed.

Overlap check: read Isoperimetry, GaussianIsoperimetryAndClusters and Varifolds (on `main` and at this head); the change since `d311ad4` touches no shared object. As before: the flat weighted perimeter and clusters are owned by GaussianIsoperimetryAndClusters §2.1 and §3.1 and cited here; the chart description of Riemannian perimeter is owned here (§7.3 *Charts*). The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only. 2 changed passages (the two `*In Tau Ceti:*` lines and the reworded lead sentences of §5.3 and §5.4) compared with 2 sources (Simon1983 Theorem 14.3, Maggi2012 Chapter 16 extract): they add declaration names and no prose of a source, nothing shared. Largest share: Simon1983, 11 of 36 locators. No layer added, removed or reordered since `d311ad4`, so the contents were not compared again.

Research link: Layers 2 and 5 are the rectifiability and De Giorgi–Federer theory of Simon 1983 and Maggi 2012. §2.5 states the β-numbers of Jones 1990, Badger–Schul 2017 and Bortz et al. 2023; Layer 7 the perimeter of Ambrosio–Ghezzi–Magnani 2015 in the Riemannian case, used by GeometricCurrents G6.2. This rests on the README and those sources.

## Not verifiable

- Federer1969 4.5.11 (§5.4, locator untouched): paywalled, cited by locator only.
- Maggi2012 §13.2 and Chapter 16 (Layer 5, locators untouched): only the author's extract is legally readable.

Automatic checks set aside as false positives: none failed.

## Source issues

- none

## For the human reviewers

- Licence: the README's References list prior formalisations (MovingSofa, a Hugging Face problem archive, hojonathanho/isoperimetric and its LeanPool copy, kim-em/isoperimetric). The declarations of `Suggested.lean` were not compared with them.
- Licence: Hajłasz 2003 is linked and was read from the author's own page at sites.pitt.edu; the published volume is Contemp. Math. 338.
- Scope: the description says the new sections were selected from an external census of definitions used in recent papers (a cbirkbeck.github.io page). The README cites refereed sources for each new section.
