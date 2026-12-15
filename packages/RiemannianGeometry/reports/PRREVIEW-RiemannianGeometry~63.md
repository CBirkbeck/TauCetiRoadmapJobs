# Review of RiemannianGeometry (pull request #6212 at f370337)

**Verdict:** accepted

**Summary.** An incremental re-review of the 25 lines changed since `3e8b708`, and a check of the title and description against this head. The five Tau Ceti names the previous review reported are now the names of the pinned declarations, the contract for the properness of the squared distance states the pinned equivalence correctly, and the description now names both the corrected names and the extended guide, Dependencies, Scope and contract paragraphs. No finding and no small correction; one format note is carried, not blocking. For the human reviewers there is only the untested largest-share source.

## N01 — R4.10, R5a.4, R5a.5 and R5d cite no source

These four sections carry no locator into the literature; their routes derive them from cited sections and the pinned libraries. A locator for the standard notions (Jacobi fields of a minimal immersion, normal graphs, metrics with isolated singular points) would let a reader compare generality and conventions with a text, as R5e's does.

## Previous findings

- R (none) — the previous report, of `3e8b708`, was an acceptance with no finding.
- C01 — repaired: lines 181, 3719, 3753, 3780, 4929–4932, 5323 and 5521 now read `LinearMap.six_nsmul_apply_eq_of_cyclic_eq_zero`, `LinearMap.eq_of_apply_self_eq`, `LinearMap.eq_of_apply_self_eq_of_linearIndependent`, `TauCeti.isProperMap_norm_sq_sub_comp_iff`, `MvPolynomial.disjoint_ker_laplacian_range_mulLeft_normSq`; each is declared at the pin.
- C02 — repaired: the description now has "The guide to the layers, the Dependencies of Layers 4 and 5, the Scope's ownership paragraph and its list of what Tau Ceti has, and the Mathlib and Tau Ceti contracts are extended to name the new sections."
- N01 — not repaired: untouched; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Tau Ceti contract (line 5323): along a continuous `i` into a proper normed group with continuous translations, `x ↦ ‖i(x) − a‖²` is proper exactly when `i` is | inclusion `ℝ∖{0} → ℝ`, `a = 0`; `ℤ → ℝ`; constant map `ℝ → ℝ` | punctured line: sublevel `[−1,1]∖{0}` not compact, inclusion not proper (range not closed); `ℤ`: both proper; constant: preimage of the value is `ℝ`, neither proper | agrees with the pinned `IsProperMap (fun x ↦ ‖i x − a‖ ^ 2) ↔ IsProperMap i`, hypotheses `Continuous i`, `SeparatelyContinuousAdd`, `ProperSpace` |
| R6 (lines 3719, 3753, 3780): the renamed theorem "makes h_q proper for every q along a closed embedding" | closed embedding `i` | a closed embedding is a proper map; the right-to-left direction of the equivalence gives properness for every `a` | holds |
| §1.1 item 4 (line 181), six-term identity under its pinned name | `T(x,y,z,w) = ⟨x,w⟩⟨y,z⟩ − ⟨x,z⟩⟨y,w⟩` on `ℝ²`, `x = w = e₁`, `y = z = e₂` | left `6·T = 6`; right `16 − 0 − 4 − 4 + 1 + 1 − 4 + 1 − 4 + 1 + 1 − 0 + 1 − 0 = 6` | agrees |
| Contract lines 4929–4932: equality of two forms with the same `k` | hypotheses read at the pin | `eq_of_apply_self_eq`: `IsSMulRegular N 6`, both forms skew in each pair with cyclic sum zero; the `_of_linearIndependent` form: `6 ≠ 0` in `R`, values torsion-free, agreement on independent pairs | the README's "6 is not a zero divisor" and "domain with 6≠0" are covered |
| Contract line 5521: Fischer disjointness | `σ` empty; the statement at the pin | `Disjoint (ker Δ) (range (mulLeft r²))`; for empty `σ`, `r² = 0` and the range is 0 | agrees with `P_(e+2) = H_(e+2) ⊕ r²P_e` |

The rows of the previous reviews for the other statements of the folder stand as in the previous review, of `3e8b708`: no statement of the roadmap changed, only names of library declarations and the wording of one contract.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R6 (*Needs:*, line 3753) | no other roadmap: Tau Ceti `TauCeti.isProperMap_norm_sq_sub_comp_iff` | yes, `TauCeti/Topology/Maps/Proper/Metric.lean` | yes (properness along a closed embedding) | the changed passages cite library declarations only |

- Change since `3e8b708`: 25 lines (13 insertions, 12 deletions), all in `TauCetiRoadmap/RiemannianGeometry/README.md`; the files changed outside the folder since then are in GeometricCurrents, one of the pull request's own folders with its own review. The pull request changes nothing outside its eight roadmap folders.
- Library declarations opened at the pin: 5 (the renamed ones, in `TauCeti/LinearAlgebra/Multilinear/SectionalPolarization.lean`, `TauCeti/Topology/Maps/Proper/Metric.lean`, `TauCeti/RingTheory/MvPolynomial/Harmonic.lean`); none of the five former names occurs any more in the folder's README files or in `Suggested.lean`.
- Source locators checked: none fall in the changed passages (the seeded sample 1.1–2.3 touches the change only at line 181, a library name); the README flags no locator as unverified.
- Title and description against the head: the 5 new RiemannianGeometry sections of the table are the 5 headings the head adds (R4.10, R5a.4, R5a.5, R5d, R5e); the 34 of the title is 13 + 6 + 5 + 5 + 5; the notes on R7.9, R5a.4, R4.9–R5b, the References and the guide, Dependencies, Scope and contracts each correspond to a changed hunk of the README, and every changed hunk is covered by one of them; the five corrected names are in §1.1, Layer 6 and the Tau Ceti contracts as the description says; no heading, layer or Lean declaration is removed. No sentence about this folder is contradicted by the head.
- Dependency check: `depcheck: 33 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head; none set aside.
- Elaboration: `lake env lean` on `TauCetiRoadmap/RiemannianGeometry/Suggested.lean` gives 30 `sorry` warnings and nothing else; the file is unchanged since the merge base.
- Record: against the merge-base README no layer or heading is removed or retitled; no gap token.

Overlap check: as in the previous review, unchanged by this head: read RiemannianManifoldsWithConvexBoundary, RicciFlow and Surfaces (main), SemiRiemannianFoundations, DifferentialGeometry and ManifoldOptimization; shared objects are the outward unit normal and boundary measure (owner DifferentialGeometry 12.5, cited), the chart description of Riemannian perimeter (owner GeometricMeasureTheory §7.3, consumed by R4.9.6a) and two-sidedness with its continuous criteria (owner Tau Ceti, cited by R5a.4 and R7.9). The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only: 1 passage of prose compared (the contract sentence for the properness of the squared distance, against the docstring of the pinned declaration, no literature source being cited in the changed lines), none shared: the sentence is the roadmap's own wording of the equivalence. Largest share of the README's locators: milnor-morse-theory (uncertified, text not read). No layer is added, removed or reordered, so the arrangement was not compared.

Research link: R4.9's headline is Taimanov's theorem (1992) on three simple closed geodesics, and R7's vanishing theorems are those Petersen–Wink (2019) extend; R5e states the Steklov problem as in Girouard–Polterovich (2014), and R5a.5, R5d supply normal graphs and Jacobi fields to the MinimalSurfaces sub-roadmap. Rests on the README and its sources.

## Not verifiable

- milnor-morse-theory, oneill-submersion, lee-irm, fulton-harris: settled as uncertified, text not read; cited only in passages unchanged since the merge base.
- The description beyond what concerns this folder (the notes on the other folders): outside this review; each folder has its own.

## Source issues

- none

## For the human reviewers

- **Not tested.** milnor-morse-theory has the largest share of the README's locators and is uncertified. The passages this pull request changes cite it nowhere, so neither their wording nor the arrangement was compared against it.
