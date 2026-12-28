Triage (claude) of REPORT-DGFloer~3 at 7614413
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is in Layer 1 item 1.1 (Hurewicz in degree one, its
cubical form) of `TauCetiRoadmap/DGFloer/README.md`, unchanged on main since the reporter's commit (only
`PROGRESS.md` and `STATUS.md` of the roadmap differ). The item does not plan a sign of its own:
it records how Tau Ceti's cubical chains behave and cites Tau Ceti declarations for it. It says
(a) the cubical boundary of a `1`-cube `c` is `c(0) − c(1)`; (b) hence the cubical Hurewicz
isomorphism sends a loop to minus the class of its `1`-cube
(`TauCeti.HurewiczOne.hurewiczCubicalHomologyAddEquiv_ofMul_of_mk`); (c) the comparison carries
the class of the cube to Stage 8.3's Hurewicz class
(`GenLoop.singularCubicalHomologyIso_inv_cubicalHurewicz`). Its first two Checks repeat this for
`S¹` (comparison gives minus the fundamental class) and for the model `1`-cube (opposite classes;
`HomotopyGroup.cubicalHurewiczHom_zero_eq_neg_hurewiczCubicalHomologyAddEquiv`). Nothing of this
is in `TauCetiRoadmap/DGFloer/Suggested.lean`.

**At the roadmap's pin the text is accurate (read myself).** In pinned Tau Ceti (`9a422c5`),
`TauCeti/AlgebraicTopology/Singular/Cubical/Chains.lean` defines `CubicalChain.boundary` as
`Σ_j (−1)^j (face j 0 − face j 1)`, so `∂c = c(0) − c(1)` for a `1`-cube;
`hurewiczCubicalHomologyAddEquiv_ofMul_of_mk` in
`TauCeti/AlgebraicTopology/Homotopy/Hurewicz/One/Cubical.lean` has right-hand side
`-GenLoop.cubicalHurewicz ℤ …`; `GenLoop.singularCubicalHomologyIso_inv_cubicalHurewicz` has
right-hand side `(hurewicz … p).hom 1` with no sign; the circle statement has
`-(circleFundamentalClass …).hom 1`; and the `_eq_neg_` theorem exists under that name. So the
roadmap was right when written; this is not an error of mathematics in the roadmap.

**Tau Ceti has since changed the definition (read myself, as data).** Pull request #71478 of
`TauCetiProject/TauCeti` is merged (commit `9b64fcb`), and Tau Ceti's default branch now has, in
the same file, `CubicalChain.boundary = Σ_j (−1)^j (face j 1 − face j 0)` (I read the current
file, not only the diff). In the diff I read these statements:

- `CubicalChain.boundary_single`: `∂(single c a) = Σ_j (−1)^j (single (face j 1 c) a − single (face j 0 c) a)`;
  for a `1`-cube this is `c(1) − c(0)`.
- `TauCeti.HurewiczOne.hurewiczCubicalHomologyAddEquiv_ofMul_of_mk`: right-hand side is now
  `GenLoop.cubicalHurewicz ℤ …`, with no minus.
- `GenLoop.singularCubicalHomologyIso_inv_cubicalHurewicz`: right-hand side is now
  `-(hurewicz … p).hom 1`.
- `TauCeti.singularCubicalHomologyIso_inv_cubicalHurewicz_circleGenLoop`: right-hand side is now
  `(circleFundamentalClass …).hom 1`, with no minus.
- `HomotopyGroup.cubicalHurewiczHom_zero_eq_neg_hurewiczCubicalHomologyAddEquiv` is renamed
  `HomotopyGroup.cubicalHurewiczHom_zero_eq_hurewiczCubicalHomologyAddEquiv`, and its statement
  loses the minus. The old name no longer exists.

**Check by hand.** With `∂c = c(1) − c(0)`: on the pair `(I, ∂I)` the identity cube and the
identity simplex both have connecting image `(1) − (0)` in `H₀(∂I)`; the comparison is the
identity on points in degree zero and commutes with the connecting maps, which are injective on
`H₁(I, ∂I)`; so the cube and the simplex have the same class, and by naturality along a loop the
class of a loop's cube corresponds to the class of its simplex. With the old boundary the two
connecting images are opposite, which is the minus sign the roadmap records. Since Tau Ceti's
isomorphism sends a loop to the class of its simplex, and Stage 8.3's class is minus that
(`HomotopyGroup.hurewiczHom_hom_one_eq_neg_hurewicz₁`, unchanged), the new statements above are
consistent with each other.

**Why confirmed and not rejected.** The passage is a description of a supplier's declarations,
and the supplier's merged definition now contradicts it in three places and makes one cited name
disappear. It is not a convention the roadmap may keep: the roadmap builds on Tau Ceti's cubical
chains and plans no complex of its own. The correction is only true against a Tau Ceti that
contains `9b64fcb`; against the present pin the present text is the true one and the new name
does not resolve. It should therefore land with the bump of the Tau Ceti pin, not before.

**Interaction with REPORT-DGFloer~2 (my own reading).** That triage, made against the pin,
asked to change the two Checks of Layer 0 item 0.1 from `(1) − (0)` to `(0) − (1)`. They are
still `(1) − (0)` on main. Under the new boundary the identity cube of `I` has boundary
`(1) − (0)`, so those two Checks are right as they stand once the pin moves, and the correction
of REPORT-DGFloer~2 should not be applied on top of this one.

**Not checked.** The pull request changes about 110 statements, including the twisted cubical
boundary and trajectory-space signs. I checked only Layer 0 item 0.1 and Layer 1 item 1.1. Other sign
statements of the README that rest on the cubical boundary (for instance the Layer 5 Check
`∂s_{x,y} = −Σ_z s_{x,z} × s_{z,y}`) were not compared with the new library and need a reading when
the pin is bumped.

From the reporter I take only the pointer to the pull request and the list of three places; the
statements above are read from the pin, the diff and Tau Ceti's default branch.

## Correction

All in `TauCetiRoadmap/DGFloer/README.md`, Layer 1 item 1.1, to be made together with a Tau Ceti
pin that contains commit `9b64fcb`:

1. **Cubical form (item text).** A loop goes to the class of the same path read as a `1`-cube
   (`TauCeti.HurewiczOne.hurewiczCubicalHomologyAddEquiv_ofMul_of_mk`), with no sign: the cubical
   boundary of a `1`-cube `c` is `c(1) − c(0)` and the simplicial boundary of a `1`-simplex `σ`
   is `σ(1) − σ(0)`. The comparison carries the class of the cube to minus Stage 8.3's Hurewicz
   class (`GenLoop.singularCubicalHomologyIso_inv_cubicalHurewicz`), that is, to Tau Ceti's
   degree-one class.
2. **Check `S¹`.** The comparison carries the class of the `1`-cube `t ↦ e^{2πit}` to the
   fundamental class of `S¹`
   (`TauCeti.singularCubicalHomologyIso_inv_cubicalHurewicz_circleGenLoop`), so the cubical
   Hurewicz isomorphism sends the standard loop to that generator; a transport through Stage
   8.3's map would send it to minus the generator.
3. **Check over the model `1`-cube.** The two boundaries agree, `∂c = c(1) − c(0)` and
   `∂σ = σ(1) − σ(0)`, so a path and its cube have the same class in `H₁` under the comparison,
   and the cubical Hurewicz homomorphism on `π₁` is the cubical Hurewicz isomorphism
   (`HomotopyGroup.cubicalHurewiczHom_zero_eq_hurewiczCubicalHomologyAddEquiv`, replacing the
   name with `_eq_neg_`).

Layer 0 item 0.1 keeps its Checks with boundary `(1) − (0)`. The item's statement that this
roadmap uses Tau Ceti's sign for the degree-one Hurewicz isomorphism, and the third Check
(`S¹ ∨ S¹`), are unchanged.
