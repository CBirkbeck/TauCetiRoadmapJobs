Triage (claude) of REPORT-FoliationCStarAlgebras~1 at 56b665d
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/FoliationCStarAlgebras/README.md`, Layer Fo1, §1.1
(Fo1.1), third item of "Prove": for a foliation `F` of `M` there is a locally finite family of
foliation charts `U_i` with transversals `T_i ⊂ U_i` whose closures are pairwise disjoint, every
leaf meeting some `T_i`; on a compact `M` the family is finite and each `T_i` is relatively compact
in a larger transversal. No hypothesis on the leaf dimension `p` is in force: the Conventions take
`F : TauCeti.Foliation 𝓘(ℝ, E) ∞ M p` for any rank `p`, and the README uses `p = 0` (the foliation
by points) as a legitimate case in the checks of Fo2.2 ("for the foliation by points (`p = 0`)
`Hol` is the unit groupoid"), Fo4.1 ("the unit groupoid of `M` (`p = 0`)"), Fo5.2 ("Leaf dimension
zero") and in the Examples of Layer Fo5. Only Fo5.2 restricts to `p ≥ 1`, and only for stability. The file is the same
at the commit the reporter read and at main. `Suggested.lean` pins nothing for this item.

**Counterexample, worked by hand.** Let `p = 0`, so `F` is the zero distribution and the leaves are
the points of `M`. By the Conventions a transversal is a smooth embedding `ι : N → M` with
`dim N = q = n` and `T_{ι z}M = range(dι_z) ⊕ 0`, so `ι` is an open embedding and `T` is an open
subset of `M`. A foliation chart has `φ(U) = B^0 × B^n`, so `U` is diffeomorphic to an open ball.
"Every leaf meets some `T_i`" says `⋃ T_i = M`. The `T_i` are pairwise disjoint (under either
reading of "whose closures": closures of the `T_i`, or of the `U_i ⊇ T_i`), so they form a
partition of `M` into open sets. If `M` is connected and nonempty, one `T_i` is all of `M`, hence
`M = U_i` is diffeomorphic to an open ball of `ℝ^n`. For `M = ℝ/ℤ` this is false: the circle is
compact and an open interval is not. So the item fails for the circle foliated by points, and more
generally for `p = 0` it holds only when every connected component of `M` is diffeomorphic to
`ℝ^n`; it fails on every compact `M` of positive dimension. The reporter's argument is this one and
is correct.

**The reporter's declarations**, read as data in the diff of TauCeti pull request 77329 (file
`TauCeti/Geometry/Manifold/Foliation/DisjointCharts.lean`; the names are newer than the pin and are
absent from the pinned Tau Ceti):

- `TauCeti.Foliation.IsDisjointChartFamily F φ`: foliation charts onto products of balls, each
  extending across the closure of its domain, with compact and pairwise disjoint closures of the
  domains, locally finite, every leaf meeting a domain.
- `TauCeti.Foliation.exists_isDisjointChartFamily`: on a Hausdorff σ-compact manifold with
  boundaryless finite-dimensional model, a foliation of rank `k` with `0 < k` has a countable such
  family; `IsDisjointChartFamily.finite` gives finiteness on a compact manifold, and
  `exists_slice_inter_leaf_nonempty`, `pairwise_disjoint_closure_slice`,
  `exists_closure_slice_subset` give the transversal slices `T_i` with the roadmap's properties.
  This is the roadmap's item with the hypothesis `p ≥ 1`. I take its truth from the merged proof;
  the mechanism (a plaque of positive dimension is uncountable and meets the finitely many slices
  already placed in countably many points, so a new slice can be moved along the leaves off them)
  is exactly what is unavailable for `p = 0`.
- `TauCeti.Foliation.not_isDisjointChartFamily_ofSubmodule_bot`: no such family for the foliation
  of a nontrivial normed space by its points. Note that this formal counterexample uses the
  compact-closure field of the structure, which the roadmap asserts only in the compact case; on
  `ℝ^n` the roadmap's own wording is satisfied by the single chart `U = T = ℝ^n`. The roadmap's
  wording is refuted by the circle (above), not by this declaration.

**Not checked.** I did not read Hilsum–Skandalis, Lemme 2, p. 202 (no extraction is available in
this job); the verdict does not depend on it, since the counterexample refutes the item as the
roadmap states it. The paper's theorem (Théorème 1) is for leaf dimension at least one, as the
roadmap's Fo5.2 already records.

**Consumers of the item.** Fo5.2 uses the family only under `p ≥ 1` and is unaffected. Fo7.3 cites
"on a compact `M`, the relatively compact `T` of Fo1.1" as a complete transversal on which `Λ_T`
is finite, with no restriction on `p`; for `p = 0` that `T` does not exist in general, but `T = M`
(the identity embedding) is then a compact complete transversal, so Fo7.3 survives with a changed
pointer.

## Correction

Layer Fo1, §1.1 (Fo1.1), `TauCetiRoadmap/FoliationCStarAlgebras/README.md`, third item of "Prove":
restate with the hypothesis on the leaf dimension. For `p ≥ 1` there is a countable locally finite
family of foliation charts `U_i`, each the restriction of a foliation chart defined on a
neighbourhood of the closure of `U_i`, with relatively compact domains whose closures are pairwise
disjoint, and transversals `T_i ⊂ U_i` (slices `φ_i⁻¹({a_i} × B^q)`), every leaf meeting some
`T_i` (Hilsum–Skandalis, Lemme 2, p. 202); then `T = ⋃ T_i` is a complete transversal, each `T_i`
is relatively compact in a larger transversal, and on a compact `M` the family is finite. Tau Ceti
now has this as `TauCeti.Foliation.exists_isDisjointChartFamily` (hypothesis `0 < k`) with
`TauCeti.Foliation.IsDisjointChartFamily`, once the pin includes it.

Same section, "Checks": add the check that `p ≥ 1` is needed. For the circle foliated by its
points the transversals are the open subsets, a family meeting every leaf covers the circle, and
pairwise disjointness with connectedness forces one `T_i` to be the whole circle, which lies in no
chart domain; for `p = 0` the complete transversal to use is `M` itself.

Layer Fo7, §7.3 (Fo7.3), same file: the parenthesis "on a compact `M`, the relatively compact `T`
of Fo1.1" should read: on a compact `M`, the relatively compact `T` of Fo1.1 when `p ≥ 1`, and
`T = M` when `p = 0`.

Summary list near the end of the same file, item Fo1 ("good covers and disjoint transversal
families of a foliation"): qualify the disjoint transversal families as those of a foliation of
positive leaf dimension.

Fo5.2 needs no change: it already assumes `p ≥ 1` where it takes the chart domains of Fo1.1.
