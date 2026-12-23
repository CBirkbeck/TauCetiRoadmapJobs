Triage (claude) of REPORT-ConvexityToric~1 at 3ab0b10
Verdict: rejected

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/SymplecticGeometry/ConvexityToric/README.md`, Layer 2,
§2.1 (line 345, unchanged between `e416ac6bf1bf` and `3ab0b10`): on the finite models
`ET_N=(S^(2N+1))^m → BT_N=(CP^N)^m` consumed from CharacteristicClasses C1, the line of the
coordinate character χ_i has class `u_i=−h_i`, with h_i the positive hyperplane class, so a weight
Σa_iχ_i has class Σa_i u_i = −Σa_i h_i; the §2.1 check (lines 380–381) gives 2u=−2h for a weight-2
circle line. `Suggested.lean` pins nothing about this sign.

**The report's premise is false at the pin, and was already false in the commit it was reported
in.** The report rests on one claim: that `TauCeti.ComplexProjectiveSpace.torusModelPrincipalBundle`
acts on the right by `x · t = t⁻¹ • x`. Read in the pinned Tau Ceti (`f98bd9c`, which contains the
reporting commit `2c81b89`):

- `TauCeti/Topology/ComplexProjectiveSpace/Hopf/Torus.lean`: `torusModelRightAction` is
  `MulAction.compHom _ opMulEquiv.symm.toMonoidHom`, and `torusModelRightAction_op_smul : op t • x =
  t • x` is proved by `rfl`. The action is by scalars, `x · t = t • x`, the Hopf action in every
  factor. The module docstring states the consequence `u_i = -h_i` and says the opposite action
  `t⁻¹ • x` would give `+h_i`.
- The history of that file: commit `0100d09` (Tau Ceti #13019, "refactor: act on the finite torus
  models by x · t = t • x", 2026-12-07 00:07 UTC) replaced the old action `x · t = t⁻¹ • x` by the
  scalar one, expressly to match this roadmap's sign. The reporting commit `2c81b89` (#13033) is
  dated 01:08 UTC the same day, on top of it. The report text in the pull-request description
  describes the model before that refactor; it was not updated.
- `TauCeti/Topology/ComplexProjectiveSpace/Hopf/Torus/Character.lean`, as merged in `2c81b89`:
  `torusModelHopfFiber_op_smul` proves `(x · t)_i = x_i · χ_i(t)` (not through χ_i⁻¹);
  `characterFirstChernClass_torusModel_torusCoordinate` proves `c₁(ET_n ×_{χ_i} ℂ) = p_i^* c`;
  `characterFirstChernClass_torusModel_prod_zpow` proves the weight-a line has class
  `∑ a_i p_i^* c`, with `c = hopfLineFirstChernClass n` the class of the Hopf line. These are the
  opposite signs to the ones the report says the pull request proves (`-∑ a_i p_i^* c`); the
  description's own summary paragraph is likewise stale against the merged file.

**Sign checked by hand.** The pinned associated bundle
(`TauCeti/Topology/FiberBundle/Associated/Basic.lean`, relation `(p · g, g⁻¹ • v) ~ (p, v)`) gives
`[p · g, v] = [p, g • v]`. For the Hopf bundle with `v · u = u • v`, the map `[v, w] ↦ w v` is well
defined: `[u • v, u⁻¹ w] ↦ u⁻¹ w · u v = w v`. Its image over `[v]` is the line `ℂv`, so the Hopf
line is the tautological line O(−1) and `c = −h`. For the torus model with `x · t = t • x` and
character χ_i, `[x, z] ↦ z x_i` is well defined in the same way (`[t • x, z] ↦ z t_i x_i`,
`[x, t_i z] ↦ t_i z x_i`), so the χ_i-line is `p_i^* O(−1)` and `u_i = p_i^* c = −h_i`. A weight-2
circle line has class `2c = −2h`. This is exactly the README's statement and check.

The identification of the Hopf line with O(−1), which the report notes was not formalized in
#13033, has since been formalized on Tau Ceti main after the pin (commit `d186903`, #13827,
`hopfLineFirstChernClass_eq_tautological`; read as data from the commit message only). The verdict
does not depend on it: the hand computation above suffices.

**From the reporter.** The mathematical implication in the report is correct as a conditional
(action `t⁻¹ • x` ⇒ `u_i = +h_i`), and the report itself says `u_i = −h_i` holds for the scalar
right action. Since the consumed model has the scalar right action, the README is right as
written; nothing in the roadmap needs to change.
