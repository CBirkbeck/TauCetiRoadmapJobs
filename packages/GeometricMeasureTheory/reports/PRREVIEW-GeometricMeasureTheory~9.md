# Review of GeometricMeasureTheory (pull request #6212 at d311ad4)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `93fe9e5`, and a check of the pull request's title and description against this head. The two changed sentences (§7.1 and §7.3) now carry the source's hypothesis "oriented and connected", and the change in RiemannianGeometry R4.9.6a leaves the chart comparison of perimeters with a single owner, §7.3 *Charts*, so the deferred finding is resolved and the description's sentence about R4.9.6a is now true. No finding; one small correction, carried from the previous review and on untouched text, and no format note. Three points are left for the human reviewers.

## Deferred findings

- D01 — resolved: R4.9.6a no longer constructs the chart comparison; it consumes the *Charts* statement of §7.3 and derives only spherical compactness and lower semicontinuity.

## C01 — Untouched text: `TauCetiRoadmap/GeometricMeasureTheory/Suggested.lean`, Layer 5 — two theorems restate declarations that the pinned Tau Ceti proves

This is for a separate pull request, as in the two previous reviews. `countablyRectifiable_reducedBoundary` (line 171) and `perimeter_le_euclideanHausdorffMeasure_essentialBoundary_inter` (line 209) ask an implementer for nothing: the pin has `TauCeti.countablyRectifiable_reducedBoundary` (`TauCeti/Analysis/BoundedVariation/Rectifiable.lean`, for any additive Haar measure) and `TauCeti.perimeter_le_euclideanHausdorffMeasure_essentialBoundary_inter` (`TauCeti/Analysis/BoundedVariation/Slicing/Criterion.lean`). The repair is to name them on `*In Tau Ceti:*` lines in §5.3 and §5.4 and to drop the two restatements and their mention in the module docstring.

## Previous findings

- R01 (of the review before the last, carried as D01) — repaired: R4.9.6a reads "consume the *Charts* statement of §7.3 … for their comparison with Euclidean finite-perimeter sets in charts"; the sentence "Construct the smooth-chart/pullback and partition-of-unity comparisons … here" is gone.
- C01 (description against R4.9.6a) — repaired: the description's sentence "instead of constructing that comparison itself" now agrees with R4.9.6a at this head.
- C02 (connectedness in the attribution) — repaired: §7.1 "For an oriented and connected `M`, a smooth `W` and `μ(s ∩ U) < ∞`"; §7.3 "When `M` is oriented and connected and `s ∩ U` has finite volume". No new problem: both are attributions, no stated result changes.
- C03 (two restated theorems in `Suggested.lean`) — not repaired: untouched text; written again as C01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §7.1 attribution to Ambrosio–Ghezzi–Magnani (12), Def 2.1 | the paper's standing assumption against the sentence | source §2.1: `M` smooth, oriented, connected, `n`-dimensional; README: "oriented and connected `M`, a smooth `W`, `μ(s ∩ U) < ∞`" | agree | none |
| §7.3 attribution to Ambrosio–Ghezzi–Magnani Thm 3.3 | same | source: same standing assumption; README: "oriented and connected", finite volume and perimeter | agree | none |
| §7.1 definition without the attribution's hypotheses | `M` = two disjoint circles (not connected), `s` = one circle | no boundary: `∫_s div X = 0` for every `X`, so `P_g(s) = 0`; definition needs no connectedness, only the attribution does | consistent | none |
| §7.3 *Charts*, as consumed by R4.9.6a | conformal chart `G = λ² I`, dimension `n`, unit `σ` | `ρ = λⁿ`, `(σᵀG⁻¹σ)^{1/2} = 1/λ`: density `λ^{n−1}`, the `(n−1)`-area factor; `σ_s = σ/λ`, `g(σ_s, σ_s) = λ²/λ² = 1` | holds | none |
| C01: `countablyRectifiable_reducedBoundary` | `volume` | pin: any additive Haar `μ`; `Suggested.lean` line 171 restates it for `volume` with extra hypotheses | restated | C01 |

The rows for the untouched statements stand as in the previous review, of `93fe9e5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | GaussianIsoperimetryAndClusters §2.1 | yes, on `main` (*Weighted variation and weighted perimeter*) | yes | flat case |
| §7.1 (Check) | GaussianIsoperimetryAndClusters §2.3 | yes, on `main` (*Frontier bound, convex sets and explicit perimeters*) | yes | Check only |
| §7.3 | no other roadmap | — | — | Tau Ceti and Mathlib declarations only, unchanged |

- Source locators read against the text, 1: AmbrosioGhezziMagnani2015 §2.1, the standing assumption (line 199). The seeded target 7.3 falls in the change; the other seeded targets lie in untouched text.
- Library declarations opened at the pin, 2: the two theorems of C01 (`TauCeti/Analysis/BoundedVariation/Rectifiable.lean`, `…/Slicing/Criterion.lean`). The pins are unchanged since `93fe9e5`.
- Cross-roadmap citations resolved, 6: GaussianIsoperimetryAndClusters §2.1, §2.3, §3.1 on `main`; at this head RiemannianGeometry R4.9 (*Needs:* "GeometricMeasureTheory Layers 1, 3–6 and §7.1–§7.3"), R4.9.6a, and GeometricCurrents G6.2 (*Needs:* §7.1–§7.3). The Downstream consumers of this README name both.
- Title and description: 34 sections counted in the table (13 + 6 + 5 + 5 + 5); the GeometricMeasureTheory paragraph and the R4.9.6a sentence agree with this head; the folder's change is 7 headings added, none removed, no Lean declaration changed, as the description says. No sentence is contradicted.
- Dependency check: `depcheck: 29 roadmaps, 119 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. No file outside the pull request's own folders is changed.
- Elaboration: `Suggested.lean` gives 14 `sorry` warnings and nothing else. The file is unchanged, so no `#check` comparison changed.
- Record: no layer, id or heading changes since `93fe9e5`.

Overlap check: read Isoperimetry, GaussianIsoperimetryAndClusters and Varifolds (on `main` and at this head), FirstDirichletEigenvalueAndFaberKrahn (open) and GeometricCurrents and RiemannianGeometry (this head). Shared objects: the flat weighted perimeter and clusters, owned by GaussianIsoperimetryAndClusters §2.1 and §3.1 and cited here; the chart description of Riemannian perimeter, owned here (§7.3 *Charts*) and now only consumed by RiemannianGeometry R4.9.6a. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only. 2 changed passages compared with 1 source (AmbrosioGhezziMagnani2015); the added words "and connected" are a hypothesis, nothing shared. Largest share: Simon1983, 11 of 36 locators. No layer added, removed or reordered since `93fe9e5`, so the contents were not compared again.

Research link: Layers 2 and 5 are the rectifiability and De Giorgi–Federer theory of Simon 1983 and Maggi 2012. §2.5 states the β-numbers of Jones 1990, Badger–Schul 2017 and Bortz et al. 2023; Layer 7 the perimeter of Ambrosio–Ghezzi–Magnani 2015 in the Riemannian case, used by GeometricCurrents G6.2. This rests on the README and those sources.

## Not verifiable

- Federer1969 4.5.11 (§5.4, untouched): paywalled, cited by locator only.
- Maggi2012 §13.2 and Chapter 16 (Layer 5, untouched): only the author's extract is legally readable.

Automatic checks set aside as false positives: none failed.

## Source issues

- none

## For the human reviewers

- Licence: the README's References list prior formalisations (MovingSofa, a Hugging Face problem archive, hojonathanho/isoperimetric and its LeanPool copy, kim-em/isoperimetric). The declarations of `Suggested.lean`, unchanged here, were not compared with them.
- Licence: Hajłasz 2003 is linked and was read from the author's own page at sites.pitt.edu; the published volume is Contemp. Math. 338.
- Scope: the description says the new sections were selected from an external census of definitions used in recent papers (a cbirkbeck.github.io page). The README cites refereed sources for each new section.
