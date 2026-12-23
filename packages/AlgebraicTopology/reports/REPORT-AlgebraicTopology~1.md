Triage (claude) of REPORT-AlgebraicTopology~1 at 98fe295
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/AlgebraicTopology/README.md` §6.3 (unchanged between
`8936d770708f` and `98fe295`; the diff of the roadmap folder between the two touches only
`STATUS.md` and `metadata.toml`) says, in the half-space paragraph (README lines 2615–2638):

- `or_M` is defined "exactly once ... by groupoid transport from the fresh Euclidean interior";
- `C` is the carrier of that interior, with `κ : val^* or_M ≃ or_C`, and the support-pair map
  `(C, C∖K; or_C) → (M, M∖val(K); or_M)` is coefficient change by the inverse of κ followed by
  `TopPair.twistedHomologyMap` of the open embedding;
- the anchor: for that map, "prove independence of the recharting equivalence".

The "fresh Euclidean interior" is the object of the earlier paragraph of §6.3 (README lines
2415–2419): choose `E ≃L[ℝ] EuclideanSpace ℝ (Fin m)`, reparameterize `I`, and put a Euclidean
boundaryless atlas on a fresh copy of the interior subtype. So the anchor is an obligation about a
chosen linear equivalence e, and it has content only if `or_M`, `or_C` or the support map are
built from e.

What I checked in the pinned Tau Ceti (pin `f98bd9c` of `lake-manifest.json`).

- `TauCeti/AlgebraicTopology/Singular/LocalHomology/Orientation/Corners.lean`:
  `ModelWithCorners.orientationLocalSystem I M d` is
  `(I.interiorFundamentalGroupoidEquivalence M).inverse ⋙ localHomologySystem (ModuleCat.of ℤ (ULift ℤ)) (I.interior M) E d`,
  for any `ModelWithCorners ℝ E H` with `E` finite-dimensional and `M` Hausdorff. Its arguments are
  `I`, `M`, `d` only: no linear equivalence, no `EuclideanSpace`, no second carrier (a grep of this
  file, of `TauCeti/Geometry/Manifold/Boundary/Interior.lean` and of
  `TauCeti/Geometry/Manifold/Boundary/FundamentalGroupoid.lean` for `EuclideanSpace` and `≃L[`
  finds nothing).
- `TauCeti/Geometry/Manifold/Boundary/Interior.lean`: `ModelWithCorners.instChartedSpaceInterior`
  is `ChartedSpace E (I.interior M)`, with charts the restricted extended charts of `M`; the
  interior is charted on `E` itself, on Mathlib's subtype `I.interior M`.
- `TauCeti/Geometry/Manifold/Boundary/FundamentalGroupoid.lean`:
  `interiorFundamentalGroupoidEquivalence : FundamentalGroupoid (I.interior M) ≌ FundamentalGroupoid M`
  is `(FundamentalGroupoid.map (ContinuousMap.subtypeVal _)).asEquivalence`, again with no choice
  of e.
- `TauCeti/AlgebraicTopology/Singular/LocalHomology/System.lean`: the fibre of
  `localHomologySystem R M E k` at x is `localHomology R {x.as} k`, which does not mention `E`;
  `E` enters only as the model of the charts used to prove the transport well defined.
- `ModelWithCorners.orientationLocalSystemInteriorIso` in the same `Corners.lean` is the roadmap's
  κ, stated as `functor ⋙ or_M ≅ localHomologySystem ... (I.interior M) E d`.

So at the pin the object §6.3 calls `or_M` already exists, in the generality of every
finite-dimensional model with corners, and is not transported from a recharted Euclidean copy.

`ModelWithCorners.orientationLocalSystemSupportIso` is newer than the pin; I read it in the merged
commit `3da41ddf39b9` (the commit of the linked pull request), new file
`TauCeti/AlgebraicTopology/Singular/LocalHomology/Orientation/Corners/Support.lean`. Its statement:
for `hK : closure K ⊆ I.interior M`, an isomorphism from
`twistedLocalHomology (localHomologySystem ... (I.interior M) E d) (Subtype.val ⁻¹' K) k` to
`(I.orientationLocalSystem M d).twistedLocalHomology K k`, defined as the coefficient isomorphism
along the inverse of `orientationLocalSystemInteriorIso` followed by
`twistedLocalHomologyExcisionIso` for the open set `I.interior M`. The same file proves the
defining formula (`orientationLocalSystemSupportIso_hom`) and the restriction law
(`twistedHomologyComplRestriction_comp_orientationLocalSystemSupportIso_hom`), which covers the
pointwise local maps (S a point) and support enlargement. This is the roadmap's support-pair map,
with C = `I.interior M`; nothing in its statement or definition depends on a linear equivalence.
The diff contains no `EuclideanSpace` and no `≃L[`.

Conclusion. The reporter's account is accurate on every point I could check. The anchor's
obligation quantifies over a datum (the recharting equivalence e) that the library's `or_M`, κ and
support map do not take, so for these objects it states nothing. The fault is in the roadmap's
definition, not only in the one clause: §6.3 prescribes building `or_M` from "the fresh Euclidean
interior" while the roadmap is bound to build on Tau Ceti, whose pinned `or_M` is built from
`I.interior M` charted on `E`. The roadmap's construction is not mathematically false (the two
agree, since the fibres are local homology groups of the same topological space), but as written
it asks for a second definition of an object the supplier owns and for an independence proof
that only that second definition would need. Hence `confirmed` as `wrong-definition`, in the
sense "right in substance, stated against the wrong construction".

Scope of what is confirmed. Only the half-space paragraph's definition of `or_M`, of C and of the
anchor clause. The recharted Euclidean carrier of README lines 2415–2437 and the "Pin every
interior local image" paragraph (README lines 2673–2687) are a different matter: there e is a
real datum (the Euclidean point generator and the tangent-orientation pullback are taken on the
recharted carrier), and "independent of e" there has content. The report does not address those
and I leave them as they are.

Taken from the reporter and not independently re-derived: that the merged commit compiles (I read
its statements and definitions, I did not build it).

## Correction

`TauCetiRoadmap/AlgebraicTopology/README.md`, Layer 6, §6.3, the paragraph beginning "On the
half-space ambient carrier, define `or_M` exactly once" (README lines 2615–2638). No item is
deleted; three clauses are restated.

1. Definition of `or_M`. Instead of "by groupoid transport from the fresh Euclidean interior":
   `or_M` is Tau Ceti's `ModelWithCorners.orientationLocalSystem I M m`, the native local homology
   system of Mathlib's interior `I.interior M`, charted on `E` by
   `ModelWithCorners.instChartedSpaceInterior`, transported to `M` along the inverse of
   `ModelWithCorners.interiorFundamentalGroupoidEquivalence`. It is a supplier contract, valid
   for every finite-dimensional model with corners and not only for `𝓡∂ (n+1)`; no linear
   equivalence and no second charted space enter it. The paragraph's existing instruction not to
   install a second Euclidean charted space on M stays.

2. The carrier C and κ. In this paragraph C is `I.interior M` with that native charted-space
   instance and val its subtype inclusion; κ : val^* or_M ≃ or_C is
   `ModelWithCorners.orientationLocalSystemInteriorIso`. The interior-inclusion equivalence of
   fundamental groupoids, whose proof sketch the paragraph gives, is likewise the native
   `interiorFundamentalGroupoidEquivalence` and is consumed, not re-proved.

3. The anchor clause. Replace "prove independence of the recharting equivalence" by the
   statement that has content: the support-pair map
   `(C, C∖K; or_C) → (M, M∖val(K); or_M)` for `closure K ⊆ I.interior M` is canonical (it is
   `ModelWithCorners.orientationLocalSystemSupportIso`, an isomorphism by excision, with its
   restriction law giving the pointwise local maps and support enlargement); and for each linear
   equivalence e : E ≃L[ℝ] EuclideanSpace ℝ (Fin m), the support open-embedding map of the
   recharted interior carrier C_e used in the "Pin every interior local image" paragraph equals
   this canonical map composed with the map induced by the homeomorphism C_e ≅ `I.interior M`
   that is the identity on underlying points, compatibly with the identification of the two
   orientation systems along it. Independence of e for classes pushed to M is then a consequence
   stated where e is actually chosen, not an obligation on the native map.

The rest of the sentence (isomorphism by excision, pointwise local maps, transported section) and
the following sentences (`K_C = val⁻¹(K)`, the ban on the boundaryless-target naturality theorem
on the boundary ambient M, the derivation of `[M,∂M]`) are unaffected.

`TauCetiRoadmap/AlgebraicTopology/Suggested.lean` is not affected by this report.
