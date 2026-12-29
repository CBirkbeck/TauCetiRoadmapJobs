Triage (claude) of REPORT-AlgebraicTopology~3 at d8d5579
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/AlgebraicTopology/README.md` §8.3 (Absolute Hurewicz,
README lines 3319–3322) says: "The native cubical map in degree one is the negative of that loop
class: by `HomotopyGroup.hurewiczHom_hom_one_eq_neg_hurewicz₁` its value at 1 on the class of a
loop is minus the class of the singular 1-simplex the loop traces." The supplier-contracts entry
for degree-one Hurewicz (README lines 6000–6002) repeats it: the comparison with
`HomotopyGroup.hurewiczHom` in degree one, "whose value at 1 on the class of a loop is minus that
class (`HomotopyGroup.hurewiczHom_hom_one_eq_neg_hurewicz₁`, `Comparison.lean`)". Both passages
describe what Tau Ceti supplies; neither is a target of the roadmap. A grep of the README and of
`TauCetiRoadmap/AlgebraicTopology/Suggested.lean` finds the name at these two places only, and
not in `Suggested.lean`.

What I checked at the pin (Tau Ceti `9843f4f` of `lake-manifest.json`).
`TauCeti/AlgebraicTopology/Homotopy/Hurewicz/One/Comparison.lean` declares
`HomotopyGroup.hurewiczHom_hom_one_eq_neg_hurewicz₁ (a : Additive (HomotopyGroup (Fin 1) X x))`
with conclusion `(hurewiczHom (ModuleCat.of ℤ ℤ) 0 a).hom 1 = -H₁AddEquivHomology ℤ (TopCat.of X)
(Multiplicative.toAdd (hurewicz₁ ℤ (TopCat.of X) x (homotopyGroupOfUniqueMulEquivFundamentalGroup
(Fin 1) a.toMul)))`. The module docstring gives the reason: the generator of `H₁(I¹, ∂I¹; R)` is
transported from the generator `[-e₀] - [e₀]` of reduced `H₀(S⁰)` and is minus the class of the
standard simplex `t ↦ t`. So the README is an accurate description of the pinned library.

What I checked after the pin. The declaration is newer than the pin, so I read it in the linked
pull request (TauCeti #73884, "give the generator of an oriented vector space the textbook
sign") and on Tau Ceti main.

- The diff of #73884 for `Comparison.lean` renames
  `hurewiczHom_hom_one_eq_neg_hurewicz₁` to `hurewiczHom_hom_one_eq_hurewicz₁` and removes the
  minus sign from its conclusion: the right-hand side is now `H₁AddEquivHomology ℤ (TopCat.of X)
  (Multiplicative.toAdd (hurewicz₁ ...))` with the same arguments. The docstring changes from
  "is **minus** the Hurewicz map" to "is the Hurewicz map". The companion
  `hurewiczHom_hom_one_eq_neg_hurewiczHomologyAddEquiv` becomes
  `hurewiczHom_hom_one_eq_hurewiczHomologyAddEquiv`, likewise without the sign, and
  `GenLoop.hurewicz_eq_neg_ιHomology₁` becomes `GenLoop.hurewicz_eq_ιHomology₁`. The module
  docstring now says the two maps agree, the generator of `H₁(I¹, ∂I¹; R)` being transported
  from `[e₀] - [-e₀]` and equal to the class of the standard simplex.
- The change is in the library, not only in the pull request: commit `8f6f9c20b642` exists on
  `TauCetiProject/TauCeti` with that title (committed 2026-12-29), main is 132 commits ahead of
  it and 0 behind, and `Comparison.lean` on main declares `hurewiczHom_hom_one_eq_hurewicz₁`
  (line 164) and `hurewiczHom_hom_one_eq_hurewiczHomologyAddEquiv` (line 181) and no longer
  contains either `_neg_` name.

The mathematics is consistent: `hurewiczHom` sends a class p to p_* of the cube generator, so
replacing the degree-one cube generator by its negative replaces the map by its negative; with
the generator equal to the class of `t ↦ t`, p_* of it is the class of the 1-simplex p traces.
I did not re-elaborate the new proof; I rely on the statement as merged.

Conclusion. The cited name no longer exists in Tau Ceti and the fact it was cited for is now the
opposite one: the two README passages hold at the pin and fail from `8f6f9c20b642` on. The roadmap
folder is unchanged in these lines between `8115e76f126a` and `d8d5579`. This is a stale name with
a stale sign, as reported. From the reporter I take only the pull request link and the commit id,
both of which I read myself.

The reporter's account also lists other passages (the zero-sphere pole of §§4.4 and 6.3, and
passages of other roadmaps). They are outside this job's anchor and I did not triage them here.

## Correction

Both items are restated, not removed; they take effect when the roadmap's Tau Ceti pin is at or
after `8f6f9c20b642`.

- `TauCetiRoadmap/AlgebraicTopology/README.md`, Layer 8, §8.3 (Absolute Hurewicz), the sentence
  beginning "The native cubical map in degree one is the negative of that loop class": say
  instead that the native cubical map in degree one agrees with the loop-class map: by
  `HomotopyGroup.hurewiczHom_hom_one_eq_hurewicz₁`, the value at 1 of
  `HomotopyGroup.hurewiczHom` with integer coefficients on the class of a loop is the class of
  the singular 1-simplex the loop traces, and for a path-connected space it is the value of
  `TauCeti.HurewiczOne.hurewiczHomologyAddEquiv` on the abelianized class
  (`HomotopyGroup.hurewiczHom_hom_one_eq_hurewiczHomologyAddEquiv`). The next sentence of §8.3
  (pin the degree-one sign of the comparison with the sphere normalization on the
  counterclockwise loop of S¹) stays as an obligation; whoever corrects the roadmap should
  recompute any value recorded for it from the new generator, since the native class of a loop
  has changed sign.
- Same file, supplier contracts, the entry "Degree-one Hurewicz in
  `AlgebraicTopology/Homotopy/Hurewicz/One/`": replace "whose value at 1 on the class of a loop
  is minus that class (`HomotopyGroup.hurewiczHom_hom_one_eq_neg_hurewicz₁`, `Comparison.lean`)"
  by: whose value at 1 on the class of a loop is that class
  (`HomotopyGroup.hurewiczHom_hom_one_eq_hurewicz₁`, `Comparison.lean`).

`TauCetiRoadmap/AlgebraicTopology/Suggested.lean` does not use the name and needs no change for
this report.
