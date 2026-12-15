# Review of RiemannianGeometry (pull request #6212 at dc994a3)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `d311ad4` (0 changed lines), so this round read the pull request's title and description against the head and against the folder's change from `main`, re-resolved the supplier sections this roadmap cites in the folders the pull request changed since, and reran the dependency check and the elaboration. The previous review had no finding and none arises: accepted, with two small corrections (five stale library names in untouched text, carried; one omission in the description) and one format note, none blocking. For the human reviewers there is only the untested largest-share source.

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

For Varifolds, MinimalSurfaces and GeometricMeasureTheory the notes list the guide, Dependencies, Scope and contract paragraphs that gained sentences. For this roadmap they list R7.9, R5a.4, R4.9–R5b and the References only, while the head also changes existing text in: the overview's guide to the layers (the sentences on the fourth and fifth layers are rewritten to name the completeness of metrics with isolated singular points, normal graphs, Jacobi fields of minimal immersions and Steklov eigenvalues); the Dependencies of R4 and R5 (sentences for R4.10, R5a.4, R5a.5, R5d, R5e); the Scope's ownership paragraph and its list of what Tau Ceti has; and the Mathlib and Tau Ceti contracts (the path length and Riemannian distance for R4.10, the sphere bundle, the two-sidedness criteria, the normal exponential and the regular-sublevel declarations).

One sentence under the RiemannianGeometry notes would do: "The guide to the layers, the Dependencies of R4 and R5, the Scope's list of what the roadmap owns and of what Tau Ceti has, and the Mathlib and Tau Ceti contracts are extended to name the new sections." Every other sentence of the title and description that concerns this folder agrees with the head (rows below).

## N01 — R4.10, R5a.4, R5a.5 and R5d cite no source

These four sections carry no locator into the literature; their routes derive them from cited sections and the pinned libraries. A locator for the standard notions (Jacobi fields of a minimal immersion, normal graphs, metrics with isolated singular points) would let a reader compare generality and conventions with a text, as R5e's does.

## Previous findings

- R (none) — the previous report, of `d311ad4`, was an acceptance with no finding.
- C01 — not repaired: untouched; README line 181 still reads "identity `LinearMap.six_mul_apply_eq_of_cyclic_eq_zero`". It is C01 above.
- C02 — repaired: the description now has "R5e cites Girouard and Polterovich's survey of the Steklov problem (arXiv:1411.6567v1) … and the References gain it"; the head agrees (README lines 3499–3503, 5885–5889).
- N01 — not repaired: untouched; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Title and table: "34 sections in five roadmaps" | count of the table's rows | 13 (GeometricCurrents) + 6 (Varifolds) + 5 (this README) + 5 (MinimalSurfaces) + 5 (GeometricMeasureTheory 1.2, 2.5, 7.1–7.3) = 34 | agrees |
| Table row for this roadmap | headings added to the two READMEs of the folder against the merge base | R4.10, R5a.4, R5a.5, R5d, R5e here; 2.7, 6.3a–6.3d nested: 10 added, 0 removed | agrees |
| Description: R7.9 "stated the two-sided double cover for embedded hypersurfaces"; no statement changes | merge-base R7.9 against head R7.9 (line 4015) | base: covering, section criterion, connectedness criterion, odd functions, n=1; head: the same five, by R5a.4 and five named Tau Ceti declarations | agrees |
| Description: R4.10's comparison for n≥2 and completion (lines 2233–2295) | n=1: ℝ, S={0}; flat cone α=½, points (1,0), (−1,0) | d_g(−1,1)=2, regular part ∞; developed angle π/2, chord √(1+1−2cos(π/2))=√2 < 2; bounds α·2=1 ≤ √2 ≤ 2 | holds; n≥2 is needed |
| Description: R5e cites the disc's eigenvalues, the scaling, the σ₁ formula | r^k cos kθ; f=x; source (4.1.1) and the formula after (4.1.2) | ∂_r r^k=k at r=1; ∫_D\|dx\|²=π, ∫_∂D x²=π, quotient 1; source: c⁻¹ scaling, minimum over H¹ with zero boundary mean | agrees |
| Description: R5a.5, R5d, R5e heavier targets | the three sections at the head | immersion for C¹-small sections and embedding over a compact embedding (R5a.5); "Every Jacobi field is smooth" (R5d); "If D̄ is connected, σ₁(ρ)>0", Needs PDE A6 (R5e) | agrees |
| Description: "MinimalSurfaces 6.3 and 6.5 cite R5a.4, and 12.1 cites R5a.5" | nested README Needs lines | 6.3 (line 1394) and 6.5 (line 1691) name §R5a.4; 12.1 (line 2711) names §R5a.5 | agrees |

The rows of the previous review for the statements of the folder stand as in that review, of `d311ad4`: no statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R4.9, R4.9.6a | GeometricMeasureTheory §7.1–§7.3 (*Charts* of §7.3) | yes, this pull request | yes | the change to that README since `d311ad4` touches §5.3 and §5.5 only |
| R4.9.6b (prose) | Varifolds §6.3b | yes, this pull request | yes | the change to that README since `d311ad4` adds *In Tau Ceti:* lines in Layers 1–4 only |

- Change since `d311ad4`: 0 lines in the folder; outside it, 7 files in GeometricCurrents, GeometricMeasureTheory, Poincare3D and Varifolds, each the pull request's own with its own review; none alters a section this README cites.
- Description sentences about this folder checked against the head: 14 (the table row, the four RiemannianGeometry notes, the References note, the open-points paragraph, the citations note); 13 agree, one omission (C02).
- Source locators checked against the text: 2, girouard-polterovich-steklov (4.1.1) and the formula after (4.1.2), p. 9 (lines 386, 402–409). The seeded sample (1.1–2.3) lies in unchanged text that the previous reviews read; the README flags no locator as unverified.
- Library declarations opened at the pin: the 5 of C01 (absent under the README's names, present under the names in the table).
- Dependency check: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head; none set aside. The pull request changes nothing outside its eight roadmap folders.
- Elaboration: `lake env lean` on `TauCetiRoadmap/RiemannianGeometry/Suggested.lean` gives 30 `sorry` warnings and nothing else; the file is unchanged since the merge base (0 declarations removed, added or restated).
- Record: against the merge-base README no layer or heading is removed or retitled; no gap token.

Overlap check: as in the previous review, unchanged by this head: read RiemannianManifoldsWithConvexBoundary, RicciFlow and Surfaces (main), SemiRiemannianFoundations, DifferentialGeometry and ManifoldOptimization; shared objects are the outward unit normal and boundary measure (owner DifferentialGeometry 12.5, cited), the chart description of Riemannian perimeter (owner GeometricMeasureTheory §7.3, consumed by R4.9.6a) and two-sidedness with its continuous criteria (owner Tau Ceti, cited by R5a.4 and R7.9). The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only: the folder has none since `d311ad4`, so no passage was compared this round (the previous review compared 6 passages with 1 source, none shared). Largest share of the README's locators: milnor-morse-theory (uncertified, text not read). No layer is added, removed or reordered, so the arrangement was not compared.

Research link: R4.9's headline is Taimanov's theorem (1992) on three simple closed geodesics, and R7's vanishing theorems are those Petersen–Wink (2019) extend; R5e states the Steklov problem as in Girouard–Polterovich (2014), and R5a.5, R5d supply normal graphs and Jacobi fields to the MinimalSurfaces sub-roadmap. Rests on the README and its sources.

## Not verifiable

- milnor-morse-theory, oneill-submersion, lee-irm, fulton-harris: settled as uncertified, text not read; cited only in passages unchanged since the merge base.
- The description beyond what concerns this folder (the notes on the other six folders): outside this review; each folder has its own.

## Source issues

- **Misprint** in girouard-polterovich-steklov at the formula for σ₁ after (4.1.2), p. 9: the source says the minimum runs over all H¹ functions with zero boundary mean, which includes those with zero trace, where the quotient is undefined; it should be restricted to functions with nonzero trace; affects nothing.

## For the human reviewers

- **Not tested.** milnor-morse-theory has the largest share of the README's locators and is uncertified. The passages this pull request changes cite it nowhere, so neither their wording nor the arrangement was compared against it.
