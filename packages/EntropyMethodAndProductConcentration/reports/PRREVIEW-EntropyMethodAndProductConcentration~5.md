# Review of EntropyMethodAndProductConcentration (pull request #3446 at 19e49eb)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `32638b4`. Accepted: the one changed sentence, the constant-variable Check of 1.4, was recomputed on both forms of the Paley–Zygmund inequality and is true, and the sentence it replaces was false (`Y = 1`, `θ = 1/2` gives `1/4 < 1`, not an equality). There are no findings and no small corrections, and one format note. For the humans, as before: the two sources cited for 1.4 could not be read, so their locators remain unchecked.

## N01 — The new Check line is not wrapped

README line 219 is 140 characters long; every other line of the file is wrapped at 100. Breaking it after "the first form is an" keeps the file's shape.

## Previous findings

- none: the previous review of this folder accepted with no finding and no small correction, and its text merged; this change touches none of the passages it discussed.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 new Check, variance form, `Y = m` constant | `m > 0`, `0 ≤ θ < 1`; `m = 0` | `m > 0`: `P(m > θm) = 1`, `Var = 0`, both sides `(1−θ)² m²`. `m = 0`: `P(0 > 0) = 0`, both sides `0` | equality throughout, as stated | none |
| 1.4 new Check, first form, `Y = m` constant | `m > 0`, `θ = 0`; `m > 0`, `θ = 1/2`; `m = 0` | `m > 0`: left `(1−θ)² m²`, right `1 · m²`; equal iff `(1−θ)² = 1` iff `θ = 0` on `[0,1)`. `m = 1`, `θ = 1/2`: `1/4 < 1`. `m = 0`: `0 = 0` | equality exactly when `m = 0` or `θ = 0` | none |
| 1.4 Check at the merge base ("both forms are equalities") | `Y = 1`, `θ = 1/2` | first form: left `1/4`, right `1` | old sentence false; the change repairs it | none |
| 1.4 new Check at the excluded endpoint | `θ = 1`, `m > 0` | `P(m > m) = 0`: both forms read `0 = 0`, so `θ < 1` is what makes "exactly when" true | range correctly stated | none |
| 1.4 `paleyZygmund` (untouched, cited by the Check) | `Y ∈ {0, 2}` fair, `θ = 1/2`; `Y = 1`, `θ = −1` | `m = 1`, `E Y² = 2`: left `1/4`, right `1/2 · 2 = 1`. `θ = −1`: left `4`, right `1`, so `0 ≤ θ` is needed | holds; agrees with the new Check (`1/4 < 1` strict) | none |
| 1.4 `paleyZygmund_variance` (untouched, cited by the Check) | `Y ∈ {0, 2}` fair, `θ = 1/2`; constant `Y = m > 0` | `Var = 1`: right `1/2 · (1 + 1/4) = 0.625 ≥ 1/4`. Constant: right `1 · (0 + (1−θ)² m²)`, the extremal case | holds; new Check is its equality case | none |
| Lean `paleyZygmund`, `paleyZygmund_variance` against the README | signatures read | strict event `θ * ∫ Y < Y ω`, `0 ≤ θ ≤ 1` and `0 ≤ᵐ Y` in the first; `0 ≤ ∫ Y`, `θ ≤ 1` only in the second; probability measure in both binders | agree with the README statements the Check is evaluated on | none |

- Source locators checked against the text: 0 (the changed sentence carries none; the statement it tests cites two texts that could not be read, below).
- Library declarations opened at the pin: none needed by the change; the pinned Mathlib and Tau Ceti were searched for the Paley–Zygmund inequality and neither states it, so 1.4 duplicates nothing.
- Cross-roadmap citations resolved: the change adds none; the README has no cross-roadmap citation that resolves nowhere. Among all roadmaps on main and at the open heads, only ConstructiveFieldTheoryPhi4 (2.1, the tail-control route) mentions the Paley–Zygmund inequality, and it derives its instance inline from Cauchy–Schwarz rather than stating a target.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line; nothing changed outside the folder.
- Elaboration: `Suggested.lean` is unchanged and elaborates with no error, `sorry` the only warning (45 declarations); one `import Mathlib`, no `set_option`, no `lemma`.
- Record: the README at the merge base and at the head have the same 7 layers, the same headings and the same Lean declarations; one Check sentence differs.
- Pull request text: each sentence of the description was recomputed and agrees with the head (probability one for the strict event when `m > 0`, `(1−θ)² m² ≤ m²` with equality at `θ = 0`, both sides `0` at `m = 0`, the variance form an equality, `1/4 < 1`); the title describes the change.
- Headline theorems and padding: unchanged by this diff; no declaration was added, removed or restated.

Overlap check: read LogConcaveFunctionalInequalities, PACBayesBounds, StatisticalLearningTheory (headings and scope, searched for the second-moment bound) and ConstructiveFieldTheoryPhi4 2.1; nothing shared: the Paley–Zygmund inequality and its variance form are stated only by this roadmap, 1.4.

Source independence: changed passages only; 1 changed passage (the Check of 1.4) is the roadmap's own computation and was set beside 0 sources, the two texts cited in 1.4 being unreadable; largest share Boucheron–Lugosi–Massart, most of the README's roughly 90 page locators, unread; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 3–6 state the entropy and transport methods (Ledoux 2001; Boucheron–Lugosi–Massart 2013; Marton's inequality) and reach Talagrand's convex distance inequality (Talagrand 1995) and Bousquet's inequality for suprema of empirical processes (Bousquet 2002), used in empirical-process and model-selection theory (Massart 2007); this rests on the README's summary and references.

## Not verifiable

- Boucheron–Lugosi–Massart 2013, Exercise 2.4, p. 47, and Ledoux 2001, (8.12), p. 163 (the locators of the statement the changed Check tests): no legal copy, as in the earlier reviews; the statement was recomputed, the locators were not checked.
- The seeded sample of locators (1.3, 2.1, 2.3, 2.4, 3.1, 3.2, 4.1, 4.2, 4.5, 5.2, 5.3, 6.1, 6.3, 7.1, 7.2) falls entirely in untouched text the change does not affect, and rests on the same unreadable books; it was not rechecked.
- The description's link to a verified Lean example in the Tau Ceti repository points at a commit that is not the pinned one; the pinned Tau Ceti has no such file, so the example was recomputed by hand instead.

Automatic checks set aside as false positives: the remark that a section comment in `Suggested.lean` has no declaration under it concerns the final block of `#check` lines that pin library declarations, which is what that heading is for.

## Source issues

- none

## For the human reviewers

- **Not tested.** Boucheron–Lugosi–Massart 2013 carries most of the README's page locators; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it (unchanged by this pull request).
- **Not tested.** Ledoux 2001, (8.12), p. 163, cited for 1.4, could not be read; the inequality was recomputed, the locator was not checked.
