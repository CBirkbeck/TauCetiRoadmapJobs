# Review of EllipsoidalFiguresOfEquilibrium (pull request #3455 at 9e9377b)

**Verdict:** accepted

**Summary.** Accepted: every statement, Check and worked value was recomputed and no stated result, hypothesis or route step was found wrong; `Suggested.lean` elaborates at the pins and agrees with the README statement by statement. There is one small correction (four decimals written with an ellipsis are rounded, not truncated) and two format notes, none blocking. For the humans: Lamb's *Hydrodynamics* (3rd ed., 1906), which carries most of the locators, could not be read through the sources service, so its article, equation and page numbers and the comparison of the layers with its contents are untested.

## C01 — Four decimals written with a trailing ellipsis are rounded values, so their last digit is not a digit of the number

A reader who compares digits (or who uses these as enclosure hints when proving the Checks) is misled, because the other decimals in the same lists are truncations (`0.9299556854…`, `0.58272…`, `0.55187…`). Recomputing: in the Check of 2.3 (line 279) `10√3π/3 − 18 = 0.137993…`, written `0.1380…`; in the Examples of Layer 3 (lines 439–443) `√(1 − e_b²)/e_b = 0.717048…`, written `0.71705…`; `1/√(1 − e_b²) = 1.716077…`, written `1.7161…`; and the zero of 3.2 for `(a₀, a₁) = (3, 2)` is `c = 1.391868…`, written `1.39187…`.

Smallest change: write the truncations (`0.1379…`, `0.71704…`, `1.7160…`, `1.39186…`), or write `≈` and drop the ellipsis for these four. Lamb's rounded figures `0.0690`, `0.7171` and `1.7161`, quoted as his, are consistent with the recomputed values and need no change.

## N01 — The route of 3.2 names `intermediate_value_Ioo` for a function that is positive on the left and negative on the right

That lemma gives `Ioo (f a) (f b) ⊆ f '' Ioo a b`, the increasing sign pattern; for the pattern here the pinned Mathlib has `intermediate_value_Ioo'`. The route is sound either way (apply the unprimed lemma to the negated integral); naming the primed lemma would spare the implementer the step.

## N02 — The module docstring of `Suggested.lean` does not say that every headline theorem is statable at the pins

All four headline groups are stated, so nothing is missing; a sentence saying so ("every headline theorem is statable at the pins") would make the docstring complete.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `∑ Aᵢ = 2`, `∑ aᵢ²Aᵢ = I` | `a = (1,1,1), (3,2,1), (1,2,5), (0.1,7,2)` by quadrature of the integral forms | sums `2.000000` each; `(3,2,1)`: `6.1037354228` both sides; `(1,2,5)`: `7.8705841502` both; sphere `Aᵢ = 0.6667`, `I = 2` | holds | none |
| 1.1 normalisation against DLMF 19.21.8–9 | `(2/3)abc · 3/(abc)`; `(2/3)abc · 3R_F` | `2`; `2abc R_F = I` | holds; argument order `R_D(a²ᵢ₊₁, a²ᵢ₊₂, aᵢ²)` puts `aᵢ²` in the `−3/2` slot | none |
| 1.2 interior potential | `a = (3,2,1)`; `x = 0`, `(1, .5, .3)`, `(3,0,0)`, `(0,0,1)`, a generic surface point; sphere-quadrature of `ρ(θ)²/(8π)` | `1.525935 / 1.525934`; `1.388445 / 1.388445`; `0.822581 / 0.822581`; `1.237663 / 1.237661`; `1.072383 / 1.072382` | holds on the closed ellipsoid | none |
| 1.2 Checks | unit ball at `‖x‖ = 1/2`; outside at `‖x‖ = 2` | `(3 − 1/4)/6 = 11/24`; true `1/6`, formula `−1/6` | Check true; hypothesis needed | none |
| 1.3 homoeoid | `t = 1`; unit ball `t = 2` at `0`; outside point `‖x‖ = 3/2`; scaling `Aᵢ(ta) = t³·t⁻³Aᵢ`, `I(ta) = t³·t⁻¹ I` | `0 = 0`; `3/2 = 3/2`; `19/36 + 7/8 = 101/72 ≠ 3/2` | holds; negative control true | none |
| 2.1 equilibrium conditions | Jacobi ellipsoid `(3, 2, 1.391868)` with `w = 0.350462`; sphere | `(A₀ − w/2)a₀² = (A₁ − w/2)a₁² = A₂a₂² = 1.8802562810`; sphere forces `w = 0` | holds; `ΔU = −(∑Aᵢ)/2 = −1` agrees with Conventions | none |
| 2.2 spheroid symbols | `e = 0.5`, `0.8`, `R = 1`, quadrature vs closed form; `e → 0` | `A₀`: `0.6275987285` both; `A₂`: `0.7448025431` both; `I`: `1.8137993642` both; `e = 0.8`: `0.5241740836`, `0.9516518328`, `1.3909428270`; slopes `−0.1335 → −2/15`, `0.2670 → 4/15` | holds | none |
| 2.3 Maclaurin | `2(A₀ − (1 − e²)A₂)` vs `maclaurinW`; `e = 1/2`; series at `e = 0.05, 0.1` | `10√3π/3 − 18 = 0.1379936423` both; `(W − 8e²/15)/e⁴ = 0.07619 → 8/105` | holds; `0.1380…` is rounded | C01 |
| 2.4 fastest spheroid | `W′ = P·h` and `h′` by central differences at `e = 0.3, 0.7, 0.9, 0.95`; endpoints | `W′`: `0.3281912 / 0.3281912`, `−0.7584946 / −0.7584946`; `h(0.92995) = −9.807e−6`, `h(0.92996) = 7.444e−6`; `W(0.92995) = 0.44933141170`; `\|P\| = 15.139`; `e₀ = 0.92995568546`, `W(e₀) = 0.44933141212` | holds; bounds quoted in the route are true | none |
| 3.1 Jacobi condition | common-denominator identity by hand; `w` value positive for `a₀ ≠ a₁`; `(3, 2, c)` | numerator `u(a₀²a₁² − a₂²(a₀² + a₁² + u))`; `w = 0.3504620 > 0` | holds; positivity independent of the defect | none |
| 3.2 existence, uniqueness | `(a₀, a₁) = (1,1), (3,2), (0.2,5)` at `c/c₀ = 0.05, 0.3, 0.6, 0.9, 1, 1.5, 3`; derivative bracket by hand | `(1,1)`: `1.044, 0.543, 0.178, −0.048, −0.103, −0.291, −0.472`; `(0.2,5)`: `0.359, 0.213, 0.098, 0.019, −0.0014, −0.080, −0.196` | strictly decreasing, negative from `c₀` on | N01 |
| 3.3 bifurcation | closed form vs quadrature at `e = 0.5, 0.8`; intermediate `v`-integral; `R = 2` scaling; `hb′` by differences; endpoints | `−0.2030029617` (three ways), `−0.0159635927`; `2·J(2,2,2s) = J(1,1,s)`; `hb(0.81267) = −4.118e−9`, `hb(0.81268) = 3.877e−6`; `W = 0.3742296656`, `0.3742383681`; `e_b = 0.81267001061` | holds; Lamb's `ζ` form reduces to the same equation | C01 |
| 3.4 branching | zeros of `J(1, b, c)` at `b = 1, 0.9, 0.99, 0.999`; `b = R` case | `0.5827242, 0.5518726, 0.5797942, 0.5824326`; `c_b = √(1 − e_b²) = 0.5827242 < 1/√2` | holds, including `b = R` | none |
| Examples of Layer 2 | prolate `(2,2,5)` | `2(A₀ − (25/4)A₂) = −1.6489503` | true | none |
| Lean signatures against README | all 21 declarations; binders; `![R, R, R·√(1 − e²)]`; `t • a`; literals | every hypothesis of the README is an explicit binder; no section variables in the file | agree | N02 |
| One-tactic probe | each of the 12 theorems with `simp`, `rfl`, `simp` with all definitions unfolded | 12 of 12 fail each | no padding | none |

- Source locators read against the text: 9 (Yoshida2023 lines 71, 212, 219–231, 248–264; BravinerOgilvie2014 lines 356–363, 375–380, 353; DLMF19.21 lines 306–309, 339–342); all support the statements as written.
- Library declarations opened at the pins: 41 by `#check` (11 Carlson declarations, `TauCeti.newtonianKernel_three`, 29 Mathlib), plus `TauCeti.locallyIntegrable_newtonianKernel` read in `Analysis/PDE/FundamentalSolution/Euclidean/Distribution.lean` line 76; all exist with the hypotheses the README states.
- Cross-roadmap citations resolved: EllipticIntegrals Convention 4, Milestone 6, §§6.1–6.4 (on main); NewtonianPotentialAndKelvinTransform's list of what it does not treat (line 516 at its head); SpecialFunctionsLame Layer 6 and its exclusion of boundary-value problems (lines 857, 980); SelfGravitatingSphericalEquilibria's scope.
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` gives 12 `sorry` warnings and nothing else; the automatic checks all passed.
- lean-codes at d8d7311: the two declarations of `Carlson/Elliptic/Applications.lean` and the three of `Carlson/Elliptic/ReductionRelations.lean` named in the README exist; Apache-2.0 header; no solid-ellipsoid potential or rotating figure there.
- Duplication by object: no ellipsoid potential, homoeoid, index symbol or DLMF 19.21.8–9 in the pinned Mathlib or Tau Ceti; EllipticIntegrals does not state 19.21.8–9.

Overlap check: read EllipticIntegrals, SpecialFunctionsLame, NewtonianPotentialAndKelvinTransform, SelfGravitatingSphericalEquilibria, PlanarOrientationDynamics; nothing shared; SpecialFunctionsJacobiElliptic and SpecialFunctionsTheta were searched by object only (no ellipsoid potential, homoeoid or rotating figure in any roadmap on main or open) (the Carlson integrals are EllipticIntegrals', cited; ellipsoidal shells are expressly not treated by NewtonianPotentialAndKelvinTransform).

Source independence: 7 passages compared with 3 sources (Yoshida2023, BravinerOgilvie2014, DLMF19.21), none shared beyond formulas and statements of under a dozen words; largest share Lamb 1906, 15 of 26 locators; contents not compared with Lamb (text unreadable here). By the README's own locators Layers 1, 2, 3 cite Arts. 347, 348, 349 in order; that order is forced (2.1 needs 1.2, 3.1 needs 2.1, 3.3 needs 2.4), and 1.1, 1.3, the unimodality of 2.4, 3.2's monotonicity route and 3.4 are located outside Lamb or proved here.

Research link: Yoshida (2023) starts from the quadratic interior potential, the equilibrium conditions and Jacobi's integral (its (7)–(13)) to study bifurcation with a ring; Braviner and Ogilvie (2014) use the spheroidal index symbols and Maclaurin's formula (their (3)–(4)) for oscillation modes. Rests on the two texts read.

## Not verifiable

- Lamb, *Hydrodynamics*, 3rd ed. (1906), Arts. 347–349, pp. 602–608: the sources service found no copy by citation and refused the Internet Archive scan (its download host is in no licence class); article, equation and page numbers unchecked. The quoted values (`0.2247`, `0.9299`, `0.0690`, `0.1871`, `0.7171`, `1.7161`) agree with the recomputed ones.
- Kellogg1929, Ch. I §9 p. 22 and Ch. VII §6 pp. 192–195: recorded as uncertified; cited by locator only.

## Source issues

- none

## For the human reviewers

- **Not tested.** Lamb's *Hydrodynamics* (3rd ed., 1906) has 15 of the README's 26 source locators and is not in the sources manifest; the service refused the Internet Archive scan, so wording and arrangement were not compared with it.
- **Scope.** The headline theorems are classical (Maclaurin 1742, Jacobi 1834, Meyer 1842); the readable refereed uses are Yoshida2023 and BravinerOgilvie2014. The textbook sources are from 1906 and 1929.
- **Licence.** Kellogg1929 is cited by locator without the text (uncertified, README lines 116 and 176).
