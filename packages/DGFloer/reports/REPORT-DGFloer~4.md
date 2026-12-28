Triage (claude) of REPORT-DGFloer~4 at 4da5bd1
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is in the first Check of Layer 1 item 1.1 (Hurewicz in
degree one) of `TauCetiRoadmap/DGFloer/README.md`, unchanged on main. Item 1.1 does not choose a
sign convention of its own: it describes how Tau Ceti's declarations behave and cites them by
name. It makes the same assertion in three places:

1. Body of 1.1: the cubical form of the Hurewicz isomorphism sends a loop to minus the class of
   the same path read as a `1`-cube (`TauCeti.HurewiczOne.hurewiczCubicalHomologyAddEquiv_ofMul_of_mk`),
   because the cubical boundary of a `1`-cube `c` is `c(0) − c(1)`; and the comparison carries the
   class of the cube to Stage 8.3's Hurewicz class
   (`GenLoop.singularCubicalHomologyIso_inv_cubicalHurewicz`).
2. Check on `S¹` (the anchor): the comparison carries the class of the cube `t ↦ e^{2πit}` to
   minus the fundamental class (`TauCeti.singularCubicalHomologyIso_inv_cubicalHurewicz_circleGenLoop`),
   so the cubical Hurewicz isomorphism sends the standard loop to minus that generator, and a
   transport through Stage 8.3's map would send it to the generator.
3. Check over the model `1`-cube: `∂c = c(0) − c(1)`, a path and its cube have opposite classes,
   and the cubical Hurewicz homomorphism on `π₁` is minus the cubical Hurewicz isomorphism
   (`HomotopyGroup.cubicalHurewiczHom_zero_eq_neg_hurewiczCubicalHomologyAddEquiv`).

The anchor does not occur in `TauCetiRoadmap/DGFloer/Suggested.lean`, and that file has no
Hurewicz statement.

**At the roadmap's pin the text is true (read myself).** The pin of Tau Ceti in
`lake-manifest.json` is `f98bd9c` (2026-12-07). There,
`TauCeti/AlgebraicTopology/Singular/Cubical/Comparison/Circle.lean` states
`(singularCubicalHomologyIso k (TopCat.of Sphere1) 1).inv (GenLoop.cubicalHurewicz k circleGenLoop) = -(circleFundamentalClass (ModuleCat.of k k)).hom 1`,
and `TauCeti/AlgebraicTopology/Homotopy/Hurewicz/One/Cubical.lean` has
`cubicalHurewiczHom_zero_eq_neg_hurewiczCubicalHomologyAddEquiv` and the docstring sign
`c(0) - c(1)`. So the README was a correct description of the pinned library when written.

**On Tau Ceti main the text is false (read myself in the diff of the linked pull request, as
data).** TauCeti #71478 ("give the cubical boundary the textbook sign") is merged as `9b64fcb`
(2026-12-27); the pin `f98bd9c` is an ancestor of that commit and the commit is contained in
Tau Ceti main (GitHub compare: main is ahead of it, behind by 0). In its diff:

- `TauCeti/AlgebraicTopology/Singular/Cubical/Chains.lean`: `CubicalChain.boundary`,
  `boundaryCube`, `boundaryCube_def`, `boundary_single` change from
  `Σᵢ (−1)^i (face i 0 c − face i 1 c)` to `Σᵢ (−1)^i (face i 1 c − face i 0 c)`;
  `NormalizedCubicalChain.boundary_ofCube` in `.../Cubical/Normalized.lean` changes the same way.
  For a `1`-cube the single term `i = 0` gives `∂c = c(1) − c(0)`.
- `.../Hurewicz/One/Cubical.lean`: `hurewiczCubicalHomologyAddEquiv_ofMul_of_mk` now has right-hand
  side `GenLoop.cubicalHurewicz ℤ ((genLoopEquivOfUnique (Fin 1)).symm γ)` with no minus sign;
  `GenLoop.singularCubicalHomologyIso_inv_cubicalHurewicz` (and the two `HomotopyGroup` forms) now
  have right-hand side `-(hurewicz (ModuleCat.of k k) p).hom 1`; the theorem
  `cubicalHurewiczHom_zero_eq_neg_hurewiczCubicalHomologyAddEquiv` is removed and replaced by
  `cubicalHurewiczHom_zero_eq_hurewiczCubicalHomologyAddEquiv`, stating equality without sign.
- `.../Cubical/Comparison/Circle.lean`:
  `singularCubicalHomologyIso_inv_cubicalHurewicz_circleGenLoop` now has right-hand side
  `(circleFundamentalClass (ModuleCat.of k k)).hom 1`, no minus sign.
- `HomotopyGroup.hurewiczHom_hom_one_eq_neg_hurewicz₁` keeps its statement (only its proof
  changes), so "Stage 8.3's map in degree one is the negative of Tau Ceti's" stays true.

**Consistency checked by hand.** With `∂c = c(1) − c(0)` the `1`-cube and the `1`-simplex of a
path have the same boundary, so a chain comparison that is the identity on points carries the
cube of a loop to a chain homologous to its simplex, with sign `+1`. Tau Ceti's degree-one
Hurewicz isomorphism sends a loop to the class of its simplex, hence its cubical form sends the
loop to the class of its cube; the fundamental class of `S¹` is the class of the standard loop
as a simplex, so the standard loop goes to the generator; Stage 8.3's class is the negative, so
the cube class goes to minus Stage 8.3's class and a transport through Stage 8.3's map gives
minus the generator. This agrees with every new statement above. Under the old boundary
`c(0) − c(1)` the same argument gives the signs the README has now. The two descriptions cannot
both hold of one library, and the README's sentence "the cubical boundary of a `1`-cube `c` is
`c(0) − c(1)`" is false of Tau Ceti main.

**Why confirmed and not a convention.** The roadmap imports the cubical chain complex and the
cubical Hurewicz isomorphism from Tau Ceti by name ("no independent map"); it does not define its
own boundary. Its sign statements are assertions about those declarations, and after #71478 they
are false of them, one cited name no longer exists, and a worker building item 1.1 on Tau Ceti
main cannot prove the Checks as written. The report's account of the three places matches what
I read.

**What is taken from the reporter only.** Nothing decisive: the statements above were read in
the pinned sources and in the diff. I did not compile Tau Ceti at `9b64fcb`; that it builds is
taken from its merge by Bors.

**Timing, for the person correcting.** The corrected name
`HomotopyGroup.cubicalHurewiczHom_zero_eq_hurewiczCubicalHomologyAddEquiv` is newer than the
roadmap's pin and is found on no roadmap, on main or at an open head (`roadmaps grep --fixed`);
a citation check against the pin will not find it until the Tau Ceti pin moves past `9b64fcb`.
The other three cited names exist at both commits with changed statements. The correction and
the pin bump belong together.

**Neighbouring text, same roadmap.** Layer 0 item 0.1's Checks say the identity cube of `I`, and
the interval part of `[0, 1] ⊔ S¹`, have boundary `(1) − (0)`. At the pin that is the wrong sign
(REPORT-DGFloer~2); with the new boundary it is right, so those two Checks need no change once
the pin moves, and must not be flipped to `(0) − (1)`. The second-layer inputs paragraph that
records `HomotopyGroup.hurewiczHom_hom_one_eq_neg_hurewicz₁` is unaffected.

## Correction

All in `TauCetiRoadmap/DGFloer/README.md`, Layer 1 item 1.1; no item is deleted, and
`TauCetiRoadmap/DGFloer/Suggested.lean` does not change.

1. **Body of 1.1, the cubical form.** Say: composing with `TauCeti.singularCubicalHomologyIso`,
   naturally in based maps and with no independent map, a loop goes to the class of the same
   path read as a `1`-cube (`TauCeti.HurewiczOne.hurewiczCubicalHomologyAddEquiv_ofMul_of_mk`),
   with no sign: the cubical boundary of a `1`-cube `c` is `c(1) − c(0)`, as the simplicial
   boundary of a `1`-simplex `σ` is `σ(1) − σ(0)`. The comparison carries the class of the cube
   to minus Stage 8.3's Hurewicz class (`GenLoop.singularCubicalHomologyIso_inv_cubicalHurewicz`),
   which is Tau Ceti's degree-one class.
2. **Check on `S¹`.** Say: the `1`-cube `t ↦ e^{2πit}` is a cycle generating `H^□_1(S¹)`; the
   comparison carries its class to the fundamental class of `S¹`
   (`TauCeti.singularCubicalHomologyIso_inv_cubicalHurewicz_circleGenLoop`), so the cubical
   Hurewicz isomorphism sends the standard loop to that generator; a transport through Stage
   8.3's map would send it to minus the generator.
3. **Check over the model `1`-cube.** Say: the two boundaries agree, `∂c = c(1) − c(0)` and
   `∂σ = σ(1) − σ(0)`, so a path and its cube have the same class in `H₁` under the comparison,
   and the cubical Hurewicz homomorphism on `π₁` is the cubical Hurewicz isomorphism
   (`HomotopyGroup.cubicalHurewiczHom_zero_eq_hurewiczCubicalHomologyAddEquiv`, replacing the
   removed `HomotopyGroup.cubicalHurewiczHom_zero_eq_neg_hurewiczCubicalHomologyAddEquiv`).

Land these together with a bump of the Tau Ceti pin to a commit containing `9b64fcb`; before
that bump the present wording is the true description of the pinned library. Layer 0 item 0.1's
Checks with `(1) − (0)` stay as they are.
