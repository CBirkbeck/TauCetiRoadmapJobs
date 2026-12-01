# Review of PeriodicPointsOfHyperbolicToralAutomorphisms (pull request #3363 at 59e42ab)

**Verdict:** needs changes

**Summary.** Changes are needed, but only in two sentences: a Check of 2.2 gives a zeta function with the wrong denominator sign, and the Examples of Layer 0 assert a matrix identity that is false. The six stated theorems, their Lean statements and the written routes survived the recomputation (degenerate cases, all four sign cases of 2.2, every numerical Check). There are three small corrections and two format notes, none blocking. Two points are left to the human reviewers: Layer 1 rests on Tau Ceti declarations that are newer than the pinned commit, and the Adler–Palais paper could not be read.

## R01 (P2) — The Check of 2.2 for `!![-3, 1; -1, 0]` gives `(1 + t)²/(1 + 3t + t²)`, but the zeta function is `(1 + t)²/(1 − 3t + t²)`

An implementer who tests the theorem of 2.2 against this Check finds a disagreement and cannot tell which is wrong. In the second Check of 2.2 (line 257) the matrix has `τ = −3`, `δ = 1`, `σ = −1`, so the theorem gives numerator `(1 + t)²` and denominator `1 − |τ|t + δt² = 1 − 3t + t²`. Directly: `A − 1 = !![-4, 1; -1, -1]` has determinant `5`, and `A² = !![8, -3; 3, -1]` gives `N_2 = 7 − 2 = 5`, so `ζ = exp(5t + (5/2)t² + ⋯) = 1 + 5t + 15t² + ⋯`. The series `(1 + t)²/(1 − 3t + t²) = (1 + 2t + t²)(1 + 3t + 8t² + ⋯)` is `1 + 5t + 15t² + ⋯`; the printed one is `1 − t + ⋯`, with a negative coefficient.

Replace the denominator by `1 − 3t + t²`; adding the first coefficients `1 + 5t + 15t² + ⋯` would make the Check self-verifying, as the neighbouring ones are.

## R02 (P2) — The cat matrix `P = !![2, 1; 1, 1]` is not the square of `!![0, 1; 1, 1]`

In the second Example of Layer 0 (line 99) the text says "`P` is the square of the golden map `!![0, 1; 1, 1]`". The square of `!![0, 1; 1, 1]` is `!![1, 1; 1, 2]`; `P` is the square of `!![1, 1; 1, 0]`. The two squares are conjugate by the swap of coordinates, so the conclusion drawn (the counts `1, 5, 16, …` are the even-indexed entries of the table in [BRW, Example 2]) is right, and the table was checked: `a_2, …, a_14 = 1, 5, 16, 45, 121, 320, 841`. But a reader who formalises the sentence as written proves a false equation.

Say instead that `P` is conjugate, by the swap of the two coordinates, to the square of the golden map, so the two have the same fixed-point counts.

## C01 — The matrix `!![2, 0; 0, 3]` in the second Check of 3.1 is called singular, but its determinant is `6`

In line 306 "The singular `A = !![2, 0; 0, 3]`" labels the example with the wrong property; the point of the Check is that `det A ≠ ±1` is allowed in 3.1. The numbers of the Check are right (`|det(A − 1)| = 2`, `|det(A² − 1)| = 24`, `22` points, `11` orbits). Write "the non-invertible endomorphism" or "`det A = 6`"; a genuinely singular instance is already in the third Check of 1.1.

## C02 — [LSV, Example 4.1] describes the homoclinic group of one automorphism of `𝕋²`, not of every hyperbolic automorphism in dimension two

In 4.1 (line 338) the text says the theorem "for `d = 2` … is the description in [LSV, Example 4.1]". That example treats the automorphism attached to `u² − u − 1` only and says its homoclinic group is the intersection of the stable and unstable eigenlines (LSV lines 489–509). Say "for the golden automorphism of `𝕋²`", which is what the source supports.

## C03 — Three of the headline theorems carry no source locator at the generality stated

2.1 (growth rate equal to the logarithmic Mahler measure) cites no source; 4.1 cites one two-dimensional example (C02); 4.2 names the Adler–Palais paper by its pages, without the theorem. Each has a complete route in the README, so nothing is unsupported, but a reader cannot place the statements in the literature. For 4.1, [LSV, §3] itself refers the general theory of the homoclinic group of an expansive algebraic action to its reference [12] (LSV lines 349–355); a locator there, a standard reference for the growth rate, and the theorem number in Adler–Palais would close this.

## N01 — Several sentences describe the state of the libraries at a moment in time

"after the pinned commit (at c1e702b)" (1.1, 1.2, the Dependencies of Layer 1, the scope section, the supplier contracts), "which gives a second route once it reaches the pin" (2.2), and the commit hashes of the prior-formalization paragraph will read as stale once the pin moves. The statements of 1.1 and 1.2 with the names of the declarations that realise them say the same thing timelessly.

## N02 — `TauCeti.Dynamics.CatMap` in the scope section is a module, not a declaration

The facts quoted there are `TauCeti.det_catMap`, `TauCeti.charpolyRev_catMap` and `TauCeti.det_one_sub_catMap_pow_neg` (`TauCeti/Dynamics/CatMap.lean`, lines 56, 61, 73 at the pin); naming them lets a reader find each.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 toral endomorphism | Lean body against ClassicalErgodicTheory §0.3; `d = 0` | Bodies identical (`fun x i => ∑ j, A i j • x j`); `d = 0` gives the identity of a point | sound | none |
| 0.2 hyperbolic matrices | cat map; shear; rotation; swap; nilpotent | Eigenvalues `(3±√5)/2`; `1,1`; `±i`; `±1`; `0`. Mathlib's `Matrix.IsHyperbolic` on the swap: discriminant `4 > 0` | sound; name resolves to the roadmap's | none |
| 0.3 expansion rate | monic `χ`; `X^d` | `log‖lead‖ = 0`, so `Σ log⁺|λ|`; nilpotent gives `0` | sound | none |
| 0.4 zeta function | `m = 0` coefficient; cat map | `N_0/0 = 0`; `exp(t + 5t²/2 + 16t³/3) = 1 + t + 3t² + 8t³` | sound | none |
| 0.5 homoclinic set | `A = (2)`; shear | `A⁻¹ = 0`, set is `ℤ[1/2]/ℤ`; shear gives `{0}` | sound | none |
| Layer 0 Examples | `P^m`, `m = 1…8`; golden map squared | Counts `L_{2m} − 2 = 1,5,16,45,121,320,841,2205`; square is `!![1,1;1,2] ≠ P` | one false sentence | R02 |
| 1.1 fixed-point count | cat map `m = 1, 2`; `2·1`; singular `3 × 3` | `det = −1, −5`; `9` points; `det(A − 1) = 1`, `det A = 0` | sound | none |
| 1.2 infinite case | `m = 0`; `diag(2,1)` | `det 0 = 0` for `d ≥ 1`; fixed set `{0} × 𝕋` | sound | none |
| 1.3 periodic = rational | `d = 0`; `A = 1`; `A = (2)` | Point is both; irrational points fixed; `1/2 ↦ 0`, order `2`, not periodic | sound, both directions | none |
| 2.1 growth | `d = 0`; nilpotent; `(2)`; `diag(2,−1)` | `0 = 0`; `0 = 0`; `log 2`; odd `m` gives `2(2^m−1)`, even gives `0` | sound | none |
| 2.2 zeta in dimension two | four sign cases; five matrices; `diag(2,3)` | `N_m = σ^m(tr A^m − 1 − δ^m)` in each; series `1,1,3,8,21`; `1,3,9,30`; `1,2,4,10`; `1,5,15` for `τ = −3` | theorem sound; one Check false | R01 |
| 3.1 least period | `d = 0`, `m = 1, 2`; cat map `m ≤ 8`; `diag(2,3)` | `1 = 1`, `0 = −1 + 1`; `1,4,15,40,120,300,840,2160`; `24 − 2 = 22` | sound; label wrong | C01 |
| 4.1 homoclinic group | `d = 0`; cat map eigenlines; `(2)`; shear | Stable slope `−(1+√5)/2`, unstable `(√5−1)/2`; torsion group; `{0}` against rank `2` | sound | C02 |
| 4.2 rigidity | `d = 0`; `A = B = (0)` with `x + sin(2πx)/(4π)`; `A = B = 1`; `h = f_P` | Derivative `1 + cos(2πx)/2 > 0`, both sides `0`; identity commutes with all; `C = P` | sound | none |
| Route of 4.2 | substitution `Ψ = Φ − p` | `Ψ(Ay) = BΨ(y) + w − (1 − B)p = BΨ(y)` | sound | none |

- Source locators checked against the text: 11 (BRW Facts 2 and 4, §3.1, Proposition 1 twice, Example 2 twice, Table 1, equations (2), (3), (9); LSV §3, Example 4.1).
- Library declarations opened at the pins: 27 Mathlib (for example `Polynomial.logMahlerMeasure_eq_log_leadingCoeff_add_sum_log_roots`, `Mathlib/Analysis/Polynomial/MahlerMeasure.lean:212`; `Matrix.IsHyperbolic`, `Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/FinTwo.lean:135`) and 2 Tau Ceti (`TauCeti.catMap`, `TauCeti/Dynamics/CatMap.lean:43`; `IsCoveringMap.prodMap`, `TauCeti/Topology/Covering/Prod.lean:40`); all present.
- Declarations cited as newer than the pin: 9, all absent at the pin and all read on Tau Ceti main with the statements the README gives.
- Cross-roadmap citations resolved on main: 9 (ClassicalErgodicTheory §§0.3, 1.4, 5.2, 5.3, 6.4; HyperbolicDynamicsAndThermodynamicFormalism §§1.2, 9.1; TaubesGromov §11.2 twice); all say what is cited.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: the ten elaborated signatures were compared with the README statements, no binder lost; the one-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`) closes none of the six theorems.
- Headlines: all six are stated in `Suggested.lean`; none is unstatable; the four definitions have real bodies.
- Automatic checks: all passed on this head.

Overlap check: read CircleHomeomorphismsAndDenjoy, L1MetricsAndTheCutCone, HyperbolicDynamicsAndThermodynamicFormalism, ClassicalErgodicTheory, ArithmeticDynamics; `toralEndomorphism` is owned by ClassicalErgodicTheory §0.3 and cited; nothing else shared (MorseNovikov Layer 5's dynamical zeta function is of return orbits of a flow, a different object).

Source independence: 9 passages compared with 2 sources, none shared beyond formulas; largest share BRW, 9 of 12 locators; contents compared with BRW: independent (its §2.1 formulas are Layer 3 here, after the zeta function; Layers 2.1 and 4 have no counterpart). Adler–Palais could not be read.

Research link: 2.2 and 3.1 are the global orbit statistics of Baake–Roberts–Weiss (2008); 4.1 is the homoclinic group used by Lind–Schmidt–Verbitskiy (arXiv:1108.4989); 4.2 extends Adler–Palais (1965). Rests on the README's references and the two arXiv texts read.

## Not verifiable

- Adler–Palais, Proc. Amer. Math. Soc. 16 (1965): the publisher's page refused the request and no other legal copy was sought; the attribution in 4.2 and its hypotheses were not compared with the paper.
- The Tau Ceti declarations newer than the pin were read on Tau Ceti main as it is today, not at the commit the README names.

## Source issues

- none

## For the human reviewers

- **Pin.** Layer 1 takes its fixed-point counts from `Matrix.natCard_ker_smulVecHom`, `Matrix.infinite_ker_smulVecHom`, `TauCeti.toralEndomorphism_apply`, `TauCeti.toralEndomorphism_mul`, absent at the pinned Tau Ceti (2fd255d) and present on its main; README 1.1, lines 114–125.
- **Not tested.** The Adler–Palais paper (README 4.2, line 375) could not be read; it is cited by pages only and 4.2 has its own complete route.
