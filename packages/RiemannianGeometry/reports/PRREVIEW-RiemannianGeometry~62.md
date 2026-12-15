# Review of RiemannianGeometry (pull request #6212 at 3e8b708)

**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `dc994a3`: the source line of MinimalSurfaces 2.7 now says that Hoffman and Karcher state the `n = 2` expansion for embedded ends of finite total curvature and prove it when the Gauss map is one-to-one at the end, which is what the source does at Proposition 2.1, p. 20. The previous review had no finding and none arises: accepted, with two small corrections (five stale library names in untouched text; one omission in the description, both carried) and one format note, none blocking. For the human reviewers there is only the untested largest-share source.

## C01 — Untouched text: five Tau Ceti names in the README are not declarations of the pinned library, which has them under other names

A reader who searches the library for these names finds nothing. The pull request did not write these lines; a separate pull request would update them. Each was searched again at the pin for this review.

| README line | Name in the README | Name at the pin | File |
|---|---|---|---|
| 181, 4929 | `LinearMap.six_mul_apply_eq_of_cyclic_eq_zero` | `LinearMap.six_nsmul_apply_eq_of_cyclic_eq_zero` | `TauCeti/LinearAlgebra/Multilinear/SectionalPolarization.lean` |
| 4930 | `LinearMap.eq_of_cyclic_eq_zero` | `LinearMap.eq_of_apply_self_eq` | same file |
| 4932 | `LinearMap.eq_of_cyclic_eq_zero_of_linearIndependent` | `LinearMap.eq_of_apply_self_eq_of_linearIndependent` | same file |
| 3719, 3753, 3780, 5323 | `TauCeti.isProperMap_norm_sq_sub_comp` | `TauCeti.isProperMap_norm_sq_sub_comp_iff` | `TauCeti/Topology/Maps/Proper/Metric.lean` |
| 5520 | `MvPolynomial.disjoint_ker_laplacian_map_mulLeft_normSq` | `MvPolynomial.disjoint_ker_laplacian_range_mulLeft_normSq` | `TauCeti/RingTheory/MvPolynomial/Harmonic.lean` |

## C02 — The description's "Everything else is new text" leaves out the existing RiemannianGeometry paragraphs that were extended to name the new sections

For Varifolds, MinimalSurfaces and GeometricMeasureTheory the notes list the guide, Dependencies, Scope and contract paragraphs that gained sentences. For this roadmap they list R7.9, R5a.4, R4.9–R5b and the References only, while the head also changes existing text in the overview's guide to the layers, the Dependencies of R4 and R5, the Scope's ownership paragraph and its list of what Tau Ceti has, and the Mathlib and Tau Ceti contracts.

One sentence under the RiemannianGeometry notes would do: "The guide to the layers, the Dependencies of R4 and R5, the Scope's list of what the roadmap owns and of what Tau Ceti has, and the Mathlib and Tau Ceti contracts are extended to name the new sections." The change of this round (the source line of MinimalSurfaces 2.7) makes no sentence of the title or description wrong: the description's "Hoffman and Karcher (n = 2) for 2.7" still holds.

## N01 — R4.10, R5a.4, R5a.5 and R5d cite no source

These four sections carry no locator into the literature; their routes derive them from cited sections and the pinned libraries. A locator for the standard notions (Jacobi fields of a minimal immersion, normal graphs, metrics with isolated singular points) would let a reader compare generality and conventions with a text, as R5e's does.

## Previous findings

- R (none) — the previous report, of `dc994a3`, was an acceptance with no finding.
- C01 — not repaired: untouched; README line 181 still reads "identity `LinearMap.six_mul_apply_eq_of_cyclic_eq_zero`". It is C01 above.
- C02 — not repaired: the description's RiemannianGeometry notes still list R7.9, R5a.4, R4.9–R5b and the References only. It is C02 above.
- N01 — not repaired: untouched; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| MinimalSurfaces 2.7, source line: HK "states the expansion for `n = 2` on embedded ends of finite total curvature and proves it when the Gauss map is one-to-one at the end" | HK Proposition 2.1, (2.20) and its proof, p. 20–21 (HK lines 773–784, 868–869) | Statement: complete embedded end of finite total curvature, `x₃ = α log ρ + β + ρ⁻²(γ₁x₁+γ₂x₂) + O(ρ⁻²)`. Proof: opens by restricting to the one-to-one case (`g = z`); `g = z^k` left to the reader | agrees |
| MinimalSurfaces 2.7, `n = 2` expansion against (2.20) | catenoid, upper end; plane | `arccosh ρ = log(2ρ) − 1/(4ρ²) + …`: α = a = 1, β = b = log 2, γ = c = 0, remainder O(ρ⁻²); plane: α = 0. README's `a log|x| + b + Σ c_j x_j|x|⁻² + O(|x|⁻²)` is (2.20) term by term | agrees |
| Printed page of the locator | running foot of the page holding Proposition 2.1 | the page's own number is 20 (HK line 835); the README says p. 20 | agrees |

The rows of the previous reviews for the other statements of the folder stand as in the previous review, of `dc994a3`: no statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| MinimalSurfaces 2.7 (*Needs:*, unchanged) | RiemannianGeometry §R5a.2 | yes, README heading "R5a.2. First variation and immersion examples" | yes (minimal immersions) | the changed line itself, a source line, cites no roadmap |

- Change since `dc994a3`: 5 lines (3 insertions, 2 deletions), all in the source line of MinimalSurfaces 2.7; nothing changed outside the folder since then; the pull request changes nothing outside its eight roadmap folders.
- Source locators checked against the text: 1, HK Proposition 2.1 and (2.20), p. 20 (arXiv:math/9508213v1, HK lines 773–784 and 868–886). The seeded sample (1.1–2.3) lies in text unchanged since the earlier reviews read it; the README flags no locator as unverified.
- Library declarations opened at the pin: the 5 of C01 (absent under the README's names, present under the names in the table).
- Cross-roadmap citations resolved: 1 (the table above); the list of citations found nowhere is empty.
- Dependency check: `depcheck: 31 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head; none set aside.
- Elaboration: `lake env lean` on `TauCetiRoadmap/RiemannianGeometry/Suggested.lean` gives 30 `sorry` warnings and nothing else; the file is unchanged since the merge base (0 declarations removed, added or restated).
- Record: against the merge-base README no layer or heading is removed or retitled; no gap token.

Overlap check: as in the previous review, unchanged by this head: read RiemannianManifoldsWithConvexBoundary, RicciFlow and Surfaces (main), SemiRiemannianFoundations, DifferentialGeometry and ManifoldOptimization; shared objects are the outward unit normal and boundary measure (owner DifferentialGeometry 12.5, cited), the chart description of Riemannian perimeter (owner GeometricMeasureTheory §7.3, consumed by R4.9.6a) and two-sidedness with its continuous criteria (owner Tau Ceti, cited by R5a.4 and R7.9). The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only: 1 passage compared with 1 source (HK at Proposition 2.1), none shared: the changed sentence describes what the source states and proves in the roadmap's own words (longest run of shared consecutive words: "embedded end(s) of finite total curvature", a standard name). Largest share of the README's locators: milnor-morse-theory (uncertified, text not read). No layer is added, removed or reordered, so the arrangement was not compared.

Research link: R4.9's headline is Taimanov's theorem (1992) on three simple closed geodesics, and R7's vanishing theorems are those Petersen–Wink (2019) extend; R5e states the Steklov problem as in Girouard–Polterovich (2014), and R5a.5, R5d supply normal graphs and Jacobi fields to the MinimalSurfaces sub-roadmap. Rests on the README and its sources.

## Not verifiable

- milnor-morse-theory, oneill-submersion, lee-irm, fulton-harris: settled as uncertified, text not read; cited only in passages unchanged since the merge base.
- The description beyond what concerns this folder (the notes on the other six folders): outside this review; each folder has its own.

## Source issues

- **Gap** in HK at Proposition 2.1, p. 20: the source says the expansion (2.20) holds for every complete embedded end of finite total curvature, and proves it only when the Gauss map is one-to-one at the end; it should also carry out the case `g = z^k`, `k > 1`, which it leaves to the reader; affects the proof.
- **Misprint** in girouard-polterovich-steklov at the formula for σ₁ after (4.1.2), p. 9: the source says the minimum runs over all H¹ functions with zero boundary mean, which includes those with zero trace, where the quotient is undefined; it should be restricted to functions with nonzero trace; affects nothing.

## For the human reviewers

- **Not tested.** milnor-morse-theory has the largest share of the README's locators and is uncertified. The passages this pull request changes cite it nowhere, so neither their wording nor the arrangement was compared against it.
