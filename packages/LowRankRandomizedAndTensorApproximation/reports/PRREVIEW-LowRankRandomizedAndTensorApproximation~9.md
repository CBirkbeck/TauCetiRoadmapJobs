# Review of LowRankRandomizedAndTensorApproximation (pull request #8422 at 9924448)
**Verdict:** accepted

**Summary.** An incremental re-review of the three lines added since `3406cbf`: the new paragraph of **Downstream consumers**, which names PressureLawsAndTaggedPacketsPartIV as the user of 3.1 and 3.6. Accepted: the paragraph is true at this head (the consumer's 5.10(e) cites §§3.1 and 3.6 and uses them as stated), it repairs the earlier C01, and the pull request's description states it. There are no findings, two small corrections on old lines and one format note, none blocking; one licence fact is left for the humans.

## C01 — Untouched text: Scope and ownership, item 3, and the two guides to Layer 3 leave out 3.6
Item 3 of **Scope and ownership** in `TauCetiRoadmap/LowRankRandomizedAndTensorApproximation/README.md` (under "The roadmap is complete when Tau Ceti proves all of the following") lists chi means, widths of subspaces and finite sets, concentration, the upper comparison, Gordon's tails and the two embeddings, so by the roadmap's own criterion it would be complete without 3.6; the Summary's bullet on Layer 3 and the Layer 3 paragraph of **How to read the build** do not name it either. These are old lines that a supplier addition leaves alone, so nothing is asked of this pull request: a later revision would add "the width increment along a polyhedral cone" to item 3 and a clause to the Layer 3 guide.

## C02 — Untouched text: Prior formalization, last paragraph, says no Lean library formalizes Gaussian widths
The paragraph of `TauCetiRoadmap/LowRankRandomizedAndTensorApproximation/README.md` reads "No Lean library known to us formalizes Gaussian widths". The openai/math library does, at the commit 25d68c0 that PressureLawsAndTaggedPacketsPartIV cites: `lean/OAI/NumberTheory/RankCircuits/GWidth.lean` defines `gwidth s` as `√(2π)·∫ ⨆ x : s, ⟪x, g⟫` against `stdGaussian E`, and `lean/OAI/NumberTheory/EllipticRank/Apex/Wind/Width.lean` proves `width_limit`, the sector case of 3.6 (read in the previous review). A separate pull request could add a sentence saying so.

## N01 — The *Needs:* line of 3.6 leaves out the Mathlib inputs of two steps of its route
That a hyperplane `⟪a, ·⟫ = 0` with `a ≠ 0` is γ-null rests on the law of a linear form under `stdGaussian` (Mathlib `ProbabilityTheory.IsGaussian.map_eq_gaussianReal`, `ProbabilityTheory.variance_dual_stdGaussian`, `ProbabilityTheory.gaussianReal_absolutelyContinuous`), and that `‖q‖` is γ-integrable on `ProbabilityTheory.IsGaussian.integrable_id`. Naming them would make the line complete.

## Previous findings

The previous report (of `3406cbf`) had no finding. Its other remarks at this head:
- C01 (no consumer entry for 3.6) — repaired: "PressureLawsAndTaggedPacketsPartIV uses 3.1 and 3.6 for the limit of the width increments along the normals of a slope sector (its §5.10, clause (e))."
- C02 (completion list and Layer 3 guides omit 3.6) — not repaired: item 3 still ends "the subspace embedding and the Johnson–Lindenstrauss embedding". Carried as C01, old lines.
- C03 (Prior formalization) — not repaired: "No Lean library known to us formalizes Gaussian widths" stands. Carried as C02, untouched text.
- N01 (*Needs:* line of 3.6) — not repaired: the line names `stdGaussian`, `stdGaussian_map` and the dominated-convergence lemma only. Carried as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.6 (cited by the new paragraph) | `ℝ²`, `N = {e₁}`, `U = {0}`, `U′ = {0, e₂}`, on a 721² grid | LHS 0.28209, 0.20951, 0.20147, 0.20145 at t = 1, 10, 100, 1000; RHS on the same grid 0.20145 (exact `1/(2√(2π))` = 0.199471, the grid counts the line `x = 0` whole) | holds | none |
| New paragraph of Downstream consumers | the consumer's 5.10(e), its *Needs:* line, its Dependencies paragraph and its supplier list | 5.10(e) applies §3.6 on Mom with `N` the normals of a sector; *Needs:* cites "LowRankRandomizedAndTensorApproximation §§3.1 and 3.6"; 5.10 is a section of PressureLawsAndTaggedPacketsPartIV at this head | true | none |

The rows for the untouched statements stand as in the previous review, of `3406cbf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (new paragraph) | PressureLawsAndTaggedPacketsPartIV §5.10, clause (e) | yes, at this head | yes: it uses §§3.1 and 3.6 for the width increment over a slope sector | a consumer entry, no supplier edge |

- Placement: the three added lines (one blank, two of text) lie inside **Downstream consumers**, after its last old line and before `## Scope and ownership`; no old line changed, no heading, layer or unit added or removed; 0 fingerprints change; `Suggested.lean` is unchanged since `3406cbf`.
- The pull request's text: its paragraph on supplier additions says this roadmap gains §3.6 with its Lean statement and "a paragraph under Downstream consumers naming this roadmap as the user of its §§3.1 and 3.6 (in clause (e) of 5.10); nothing else in those folders changes", which the head bears out (57 inserted lines, 0 deleted, in `README.md` and `Suggested.lean`); the validation sentence on changes outside the roadmap folder also holds (two supplier folders, `README.md` and `Suggested.lean` each). No remark.
- Cross-roadmap citations resolved: 1 (PressureLawsAndTaggedPacketsPartIV 5.10(e), with its *Needs:* line and its supplier entry for §3.6).
- Elaboration of `Suggested.lean`: 43 `sorry` warnings, no other warning, no error.
- Automatic checks: all pass at this head. The dependency check ends `depcheck: 128 roadmaps, 599 edges, 0 problem(s)`, no UPWARD or CYCLE line; the section check ends `sections: 0 finding(s) against 5006ff29e224`; the check of citation signs reports 0 problems. `metadata.toml` has `core = true` and is unchanged.
- Overlap check: read CompressedSensingRecovery, GaussianComparisonInequalities, RandomProjectionsAndSketching (as in the previous review; the change adds no object); nothing shared. The other open pull request that changes this roadmap merges cleanly with this one.
- Filed text: none found.

Source independence: changed passages only; 1 passage (the new consumer paragraph) compared with the consumer's 5.10(e), not shared and no source's wording; the change adds no locator, so the largest share stays Hackbusch 2012's as the earlier reviews counted it; the diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Layer 2 states the range-finder bounds of Halko–Martinsson–Tropp (2011) as surveyed by Martinsson–Tropp (2020); Layer 3, Gordon's (1988) bounds through Gaussian widths; Layer 4, border rank after De Silva–Lim (2008) and Lim (2021); Layers 5–7, Hackbusch (2012, 2015). 3.6 serves PressureLawsAndTaggedPacketsPartIV 5.10(e). Rests on the README and the texts of MT and HMT.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the added §3.6, unrefereed: its sector case is `width_limit` of openai/math (EllipticRank/Apex/Wind/Width.lean, 25d68c0). Field: probability, numerical analysis; no cited work is the author's; the roadmap's headlines are refereed (HMT, SIAM Review 53, 2011; MT, Acta Numerica 29, 2020; venues per README).

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample (1.1, 1.3, 2.1, 2.3, 2.4, 3.2, 3.3, 3.4, 4.1, 4.4, 4.5, 5.2, 6.3, 7.2, 7.3) lies wholly in text the change neither touches nor affects and was not read again; the changed paragraph cites no source.

## Source issues

- none

## For the human reviewers

- Licence: 3.6 names no source. Its sector case and its dominated-convergence idea are `width_limit` in openai/math, `lean/OAI/NumberTheory/EllipticRank/Apex/Wind/Width.lean`, commit 25d68c0; the Lean name, binders and statement differ. That file carries no licence header; the repository's licence was not read.
