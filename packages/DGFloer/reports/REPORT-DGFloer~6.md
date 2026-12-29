Triage (claude) of REPORT-DGFloer~6 at 82f869f
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/DGFloer/README.md` describes the behaviour of Tau
Ceti declarations it consumes; the passages are not targets. Two of them cite
`HomotopyGroup.hurewiczHom_hom_one_eq_neg_hurewicz₁`:

1. §1.1 (the anchor): AlgebraicTopology Stage 8.3's Hurewicz map in degree one is the negative of
   `TauCeti.HurewiczOne.hurewiczHomologyAddEquiv`, "this roadmap uses Tau Ceti's sign".
2. The supplier list, "Layer 1 inputs": `hurewiczHomologyAddEquiv` is "equal to minus the
   degree-one relative-class Hurewicz map".

The same §1.1 draws four consequences from that sign and from the cubical boundary convention:

3. The cubical form sends a loop to **minus** the class of the same path read as a `1`-cube
   (`TauCeti.HurewiczOne.hurewiczCubicalHomologyAddEquiv_ofMul_of_mk`), because the cubical
   boundary of a `1`-cube is `c(0) − c(1)`; the comparison carries the class of the cube to Stage
   8.3's Hurewicz class, "the negative of Tau Ceti's".
4. Check `S¹`: the comparison carries the class of the cube `t ↦ e^{2πit}` to minus the
   fundamental class (`TauCeti.singularCubicalHomologyIso_inv_cubicalHurewicz_circleGenLoop`); the
   cubical Hurewicz isomorphism sends the standard loop to minus the generator, and a transport
   through Stage 8.3's map would send it to the generator.
5. Check on the model `1`-cube: `∂c = c(0) − c(1)`, a path and its cube have opposite classes, and
   the cubical Hurewicz homomorphism on `π₁` is minus the cubical Hurewicz isomorphism
   (`HomotopyGroup.cubicalHurewiczHom_zero_eq_neg_hurewiczCubicalHomologyAddEquiv`).

The text of the folder is unchanged between the reporter's commit `8115e76f126a` and main
`82f869f`. `TauCetiRoadmap/DGFloer/Suggested.lean` has no statement or comment on this sign.

**At the pin the statement is true.** The pinned Tau Ceti is `9843f4f`. I read there
`TauCeti/AlgebraicTopology/Homotopy/Hurewicz/One/Comparison.lean`: the theorem
`HomotopyGroup.hurewiczHom_hom_one_eq_neg_hurewicz₁` states
`(hurewiczHom (ModuleCat.of ℤ ℤ) 0 a).hom 1 = -H₁AddEquivHomology ℤ _ (hurewicz₁ ... a)`, and the
module text gives the reason: the generator of `H₁(I¹, ∂I¹)` is transported from the zero-sphere
class `[-e₀] - [e₀]` and is minus the class of `t ↦ t`. In the pinned
`.../Hurewicz/One/Cubical.lean`, `hurewiczCubicalHomologyAddEquiv_ofMul_of_mk` has right-hand side
`-GenLoop.cubicalHurewicz ℤ _`, with boundary `c(0) - c(1)` in its docstring, and the pinned
`.../Singular/Cubical/Comparison/Circle.lean` has the circle statement with `-[S¹]`. So all five
passages describe the pinned library correctly, and the name the reporter gives
(`HomotopyGroup.hurewiczHom_hom_one_eq_hurewicz₁`) does not exist at the pin.

**After the reported change it is false.** Commit `8f6f9c20b642` of `TauCetiProject/TauCeti` (pull
request 73884, merged) is ahead of the pin and not an ancestor of it. I read its diff and two
files at that commit myself, as data:

- `.../Hurewicz/One/Comparison.lean`: `hurewiczHom_hom_one_eq_neg_hurewicz₁` is removed and
  `hurewiczHom_hom_one_eq_hurewicz₁` states the same equation without the minus sign; likewise
  `GenLoop.hurewicz_eq_ιHomology₁` (old `hurewicz_eq_neg_ιHomology₁`) and
  `HomotopyGroup.hurewiczHom_hom_one_eq_hurewiczHomologyAddEquiv`. The proof change is exactly the
  loss of one sign: `TauCeti.singularHomologyCubeBoundaryPairIso_one_inv` now gives the class of
  the standard simplex, the zero-sphere class being `[e₀] - [-e₀]`.
- `.../Hurewicz/Cubical/Sign.lean`: `GenLoop.singularCubicalHomologyIso_inv_cubicalHurewicz` is now
  stated in every degree `n + 1` and says the comparison carries the cubical Hurewicz class to the
  Hurewicz class with no sign.
- `.../Hurewicz/One/Cubical.lean` at `8f6f9c20b642`: `hurewiczCubicalHomologyAddEquiv_ofMul_of_mk`
  has right-hand side `GenLoop.cubicalHurewicz ℤ _` (no minus); the module text gives the cubical
  boundary of a `1`-cube as `c(1) - c(0)`; the last theorem is
  `HomotopyGroup.cubicalHurewiczHom_zero_eq_hurewiczCubicalHomologyAddEquiv`, an equality without
  sign, and the `_eq_neg_` name is gone.
- `.../Singular/Cubical/Comparison/Circle.lean` at `8f6f9c20b642`:
  `singularCubicalHomologyIso_inv_cubicalHurewicz_circleGenLoop` has right-hand side
  `(circleFundamentalClass _).hom 1`, no minus.

By hand the new statements are coherent: with `∂c = c(1) − c(0)` the prism between a `1`-cube and
the `1`-simplex of the same path has no sign, so the cube and the simplex of a loop have the same
class; the relative generator of `(I¹, ∂I¹)` with boundary `[1] − [0]` is the class of `t ↦ t`, so
the relative-class Hurewicz map sends a loop to the class of its simplex. All three degree-one maps
(Tau Ceti's `hurewiczHomologyAddEquiv`, Stage 8.3's map, the cubical class) then agree.

**What comes from another change.** The lines of the new `Cubical.lean` giving the boundary
`c(1) - c(0)` and the unsigned `hurewiczCubicalHomologyAddEquiv_ofMul_of_mk` are context lines of
the diff of pull request 73884, not changes of it: they were already on Tau Ceti's main before it
and after the pin. The pull request's description attributes the cubical boundary to an earlier
pull request (71478); I did not read that one. I checked only the end state at `8f6f9c20b642`.
Passages 3–5 are therefore outside what the reporter named, but they stand in the same paragraph,
rest on the same sign, and are false of the same commit.

**Timing.** Passages 1–5 are true of the pin and false of Tau Ceti's main. The correction belongs
with the move of the pin past `8f6f9c20b642`; made before it, the README would cite names that
the pinned library does not have. No target or pinned statement of `Suggested.lean` depends on the
old sign.

**Not triaged here.** The parts of the reporter's account about TangentialBordism,
DeRhamCohomologyAndDuality and AlgebraicTopology (including the two citations of the same name in
`TauCetiRoadmap/AlgebraicTopology/README.md`, Stage 8.3 and its supplier list) belong to those
roadmaps' reports. Whether the cubical boundary change touches other layers of DGFloer (Layer 0's
cubical chains) was not examined.

## Correction

To be applied to `TauCetiRoadmap/DGFloer/README.md` when the Tau Ceti pin is at or past
`8f6f9c20b642`. Each item is restated, none is deleted.

- **Layer 1, §1.1, first paragraph.** AlgebraicTopology Stage 8.3's Hurewicz map in degree one
  agrees with Tau Ceti's isomorphism: evaluated at `1`, it is the class of the singular
  `1`-simplex the loop traces (`HomotopyGroup.hurewiczHom_hom_one_eq_hurewicz₁`; for a
  path-connected space `HomotopyGroup.hurewiczHom_hom_one_eq_hurewiczHomologyAddEquiv`). The clause
  "this roadmap uses Tau Ceti's sign" has no content any more: there is one sign.
- **Layer 1, §1.1, the cubical form.** The composite with `TauCeti.singularCubicalHomologyIso`
  sends a loop to the class of the same path read as a `1`-cube, without sign
  (`TauCeti.HurewiczOne.hurewiczCubicalHomologyAddEquiv_ofMul_of_mk`): the cubical boundary of a
  `1`-cube is `c(1) − c(0)`, as the simplicial boundary of a `1`-simplex is `σ(1) − σ(0)`, and the
  comparison carries the class of the cube to Stage 8.3's Hurewicz class
  (`GenLoop.singularCubicalHomologyIso_inv_cubicalHurewicz`), which is Tau Ceti's.
- **Layer 1, §1.1, Check `S¹`.** The comparison carries the class of the cube `t ↦ e^{2πit}` to
  the fundamental class of `S¹`
  (`TauCeti.singularCubicalHomologyIso_inv_cubicalHurewicz_circleGenLoop`); the cubical Hurewicz
  isomorphism sends the standard loop to that generator, and so does a transport through Stage
  8.3's map.
- **Layer 1, §1.1, Check on the model `1`-cube.** The two boundaries agree, `∂c = c(1) − c(0)` and
  `∂σ = σ(1) − σ(0)`; a path and its cube have the same class in `H₁` under the comparison, and
  the cubical Hurewicz homomorphism on `π₁` is the cubical Hurewicz isomorphism
  (`HomotopyGroup.cubicalHurewiczHom_zero_eq_hurewiczCubicalHomologyAddEquiv`). The Check keeps its
  purpose as the test that no sign enters.
- **Supplier list, "Layer 1 inputs".** `TauCeti.HurewiczOne.hurewiczHomologyAddEquiv` is equal to
  the degree-one relative-class Hurewicz map (`HomotopyGroup.hurewiczHom_hom_one_eq_hurewicz₁`),
  not to its negative.

The person correcting it should also read the remaining statements of DGFloer that depend on the
cubical boundary convention (the items of Layer 0 on cubical chains) against the new pin, since
the boundary of a cube changed in Tau Ceti between the pin and `8f6f9c20b642`.
