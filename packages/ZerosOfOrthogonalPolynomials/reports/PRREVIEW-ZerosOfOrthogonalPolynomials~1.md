# Review of ZerosOfOrthogonalPolynomials (pull request #3243 at 6abc347)

**Verdict:** needs changes

**Summary.** Needs changes, for three findings, none of which touches the headline theorems: the identification of the Gram–Schmidt polynomials of the Jacobi measure in 1.3 is stated without `α, β > -1` and is false without it; the same two statements of 1.3 are also owned by the open roadmap ParabolicAndSpectralGalerkinMethods (6.1), with no citation either way; and three inputs of the proof routes of 2.1 and 2.2 (the Hermite equation and two raising relations) are cited as Tau Ceti declarations that the pinned Tau Ceti does not contain and that no roadmap states. Every formula of the roadmap that I could compute (the differential equations, the discriminant, the recurrence coefficients, the moments, all the Checks) is correct. There are four small corrections and three format notes; the human reviewers are asked to note that Szegő's book, the most cited source, could not be read.

## R01 (P2) — The identification of `monic (jacobiMeasure α β) n` in 1.3 lacks the hypothesis `α, β > -1` and is false without it

An implementer who formalises the second bullet of 1.3 as written (line 140) states a false theorem. The bullet before it carries "for `α, β > -1`"; this one, the proposed `Polynomial.monic_jacobiMeasure`, carries no hypothesis. At `α = β = -1`, `n = 1` the right-hand side is `C (0)⁻¹ * 0 = 0`, since `jacobi (-1) (-1) 1 = 0` (the README's own negative control in 2.1), while `monic μ 1` is monic of degree 1 for every measure `μ` (`monic_monic`, SpecialFunctionsOrthogonalPolynomialsGeneral 2.2). 4.5 uses the bullet only for `α, β > -1`.

Add "for `α, β > -1`" to the bullet.

## R02 (P2) — The first two statements of 1.3 are also owned by the open roadmap ParabolicAndSpectralGalerkinMethods

Two open pull requests each plan the same two theorems, so whichever merges second restates the other. ParabolicAndSpectralGalerkinMethods (pull request #3259), section 6.1, lines 479–489 of its README, states `isOrthogonalityMeasure_jacobiMeasure` for `α, β > -1` and the identification `monic (jacobiMeasure α β) n = C (jacobi α β n).leadingCoeff⁻¹ * jacobi α β n` (there `monic_jacobiMeasure_eq`), and its scope section says that 6.1 owns that identification. The first two bullets of 1.3 here (lines 138–141) are the same statements. Neither README names the other, and neither is on main.

Settle one owner. Either this roadmap keeps the two statements, says so in "Scope and ownership" (the list of what it owns does not mention them at present), and the two authors agree that the other roadmap cites 1.3; or this roadmap cites ParabolicAndSpectralGalerkinMethods 6.1 in the *Needs:* line of 1.3 and in the supplier contracts and drops the two bullets. Since 1.3 here also needs the Laguerre and Hermite instances, which the other roadmap does not state, the first option changes less.

## R03 (P2) — The Hermite equation and the two raising relations that the routes of 2.1 and 2.2 consume are not in the pinned Tau Ceti and are stated by no roadmap

An implementer working at the repository's pins finds nothing under three names that the text presents as supplied, and one of them is the reason a statement was left out of the targets. 2.1 says the Hermite equation "is not a target: Tau Ceti has it over every commutative ring as `TauCeti.hermiteHeat_ode`", and 2.2 lists `hermiteHeat_ode` and `hermiteHeat_one_right` under *Needs:*. At the pinned Tau Ceti (`2fd255d`) the directory `TauCeti/RingTheory/Polynomial/Hermite/` holds `Derivative.lean`, `GeneratingFunction.lean` and `Real.lean`; there is no `Heat.lean` and the string `hermiteHeat` occurs nowhere. The same holds for `Polynomial.X_sub_one_mul_X_add_one_mul_derivative_jacobi_add_one` and `Polynomial.X_mul_derivative_laguerre_add_one`, which the route of 2.1 uses: neither is in the pinned library, and LaguerreJacobi 1.2 and 3.3 state the derivative identities and the three-term recurrences but no raising relation. The description of the pull request says that these files are on Tau Ceti's main branch and not at the pin; the README says "Tau Ceti has".

For the Hermite equation the pinned libraries suffice: Mathlib's `Polynomial.hermite_succ` (`Mathlib/RingTheory/Polynomial/Hermite/Basic.lean`, line 54) and the pinned Tau Ceti's `Polynomial.derivative_hermite` (`TauCeti/RingTheory/Polynomial/Hermite/Derivative.lean`, line 64) give `He″ₙ − X He′ₙ + n Heₙ = 0` by differentiating `He_{n+1} = X Heₙ − He′ₙ`; name these two in 2.1 and in the *Needs:* line of 2.2, or state the equation as a bullet of 2.1. For the two raising relations, state each as a bullet of 2.1 with its formula, or remove them from the route and from *Needs:*.

## C01 — The "From Tau Ceti" contract lists further declarations that are not at the pin, one wrong path and one lemma that does not apply over `ℝ`

A reader who looks these up at the pin finds nothing, although each object has an owner. Absent from the pinned Tau Ceti: `Polynomial.monicThreeTerm` with `monicThreeTerm_add_two`, `monic_monicThreeTerm`, `natDegree_monicThreeTerm`; `Polynomial.jacobi`, `jacobiMeasure` and its three lemmas, `jacobi_rodrigues`; `Polynomial.laguerre`, `derivative_laguerre`, `laguerre_succ_succ`, `integral_laguerre_mul_laguerre_laguerreMeasure`; and `Lagrange.sum_eval_div_sub_mul_eval_derivative_nodal` (there is no `TauCeti/LinearAlgebra/Lagrange.lean`), with which 1.1 compares its statement. The first three groups are targets of SpecialFunctionsOrthogonalPolynomialsGeneral 1.1 and of LaguerreJacobi, which the README already cites; listing them only under those two roadmaps would be accurate.

`Matrix.spectralMeasure` is at the pin in `TauCeti/Analysis/Matrix/SpectralMeasure.lean` (line 115), not in `SpectralMeasure/Basic`. Mathlib's `Matrix.trace_eq_sum_roots_charpoly` (`Mathlib/LinearAlgebra/Matrix/Charpoly/Eigs.lean`, line 108) assumes `[IsAlgClosed K]`, so it does not apply to a real matrix; `Matrix.trace_eq_sum_roots_charpoly_of_splits` (line 96) is the form 4.4 can use.

## C02 — Several supplier sections are cited under the wrong number

A reader who follows the numbers lands on another subject. In the contracts for SpecialFunctionsOrthogonalPolynomialsGeneral, `favard` is 7.2, not Layer 3. In the contracts for LaguerreJacobi, `jacobi` is defined in 3.2 and `laguerre` in 1.1 (not 1.2 or 3.3–3.4), `jacobiMeasure` in 4.1, `laguerreMeasure` in 2.1, and `jacobi_neg_half_neg_half_eq_T` and `jacobiMeasure_neg_half_neg_half_eq_measureT` in 6.3 (not 2.3 or 4.3).

## C03 — The negative control of 2.3 at `α = -1` does not test the maximum theorem

The Check (line 275) reads as showing that the theorem fails without `-1 < α`, and it does not. At `α = -1`, `n = 1` the maximum of `(1 + y)^q` on `[-1, 1]` is at `y = 1`, and `jacobi (-1) β 1 = (β + 1)(X − 1)/2` has exactly the root `1`: the equivalence of `isMaxOn_stieltjesEnergy_iff` holds. It also holds at `α = -1`, `β = 0`, `n = 2`: the maximum of `(1 + y₁)^{1/2} (1 + y₂)^{1/2} |y₁ − y₂|` is at `{1, -1/3}`, the roots of `jacobi (-1) 0 2 = (3X² − 2X − 1)/4`. What the instance shows is that a zero reaches the endpoint, which is a control for `roots_jacobi` (1.3) and for the interior hypothesis of 2.2. Move it there, or say that it concerns the location of the zeros.

## C04 — Two sentences of the description do not describe the head

The description says that `Matrix.spectralMeasure` is on Tau Ceti's main branch "and not at the pin"; it is at the pin (`TauCeti/Analysis/Matrix/SpectralMeasure.lean`, line 115), so `rootMeasure_charpoly` of 1.2 has its carrier. It also says "`Suggested.lean` imports Mathlib and `TauCeti.Probability.Distributions.Arcsine.Basic`"; the file imports twelve `Mathlib.*` submodules and no `import Mathlib` line.

## N01 — `Suggested.lean` imports twelve `Mathlib.<submodule>` lines; the house form is the single line `import Mathlib`, followed by the `TauCeti.*` module

## N02 — Eight proposed names are in code font and declared nowhere

`rootMeasure_charpoly`, `isOrthogonalityMeasure_jacobiMeasure`, `monic_jacobiMeasure`, `roots_laguerre`, `roots_hermite`, `X_mul_derivative_derivative_laguerre`, `laguerre_equilibrium_iff` and `christoffelNumber_measureT` are not in `Suggested.lean`, so a reader cannot tell a proposal from a declaration. Say in prose that they are proposed names.

## N03 — 1.1, 4.2 and 4.3 carry no source locator

The node identity and the arcsine law of the Chebyshev zeros are in the books the README already lists; a locator at each would let a reader check the statement.

## Questions for the author

- The docstring of `hermite_equilibrium_iff` cites "Szegő, Theorem 6.7.2". Is that the Hermite theorem, or the Laguerre one (with the Hermite case 6.7.3)? I could not read the book.
- Does Szegő §6.7 state the Laguerre and Hermite cases with an external field, as 2.2 does, or as constrained maxima (a bound on the centroid, respectively on the second moment)? If the latter, the locator supports the statements of 2.2 only after a Lagrange-multiplier step, and a clause saying so would help. Same obstacle.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 second derivative at a node | `(X−a)(X−b)` at `a`; `X³−X` at `1`; repeated node | `2 = 2(a−b)(a−b)⁻¹`; `6 = 2·2·3/2`; `(X−a)²`: lhs 2, rhs 0 | true; injectivity needed | none |
| 1.2 `rootMeasure`, `integral_rootMeasure` | `p = 0`, `C 3`, `X²+1`, `X²−1`, `(X−1)²` | card 0: `⊤ • 0 = 0`, integral `0 = 0/0`; `½δ₋₁+½δ₁`; `δ₁` | true for every `f` | none |
| 1.3 `roots_jacobi` | `n = 0`; `(0,0,2)`; `(0,1,1)`; `(−3,0,1)` | empty, card 0; `±3^{-1/2}`; `1/3`; root `−3` | true; `-1 < α` used | none |
| 1.3 `monic_jacobiMeasure` | `α = β = −1`, `n = 1` | rhs `0`; lhs monic of degree 1 | false as written | R01 |
| 2.1 Jacobi equation | `n ≤ 6`, 8 rational pairs `(α, β)`, exact; `n = 1` symbolic | residual `0` in every case; DLMF Table 18.8.1 row 1 agrees | true | none |
| 2.1 Laguerre equation | `n ≤ 5`, `α ∈ {0, 1/3, −1/2}`, exact | residual `0`; leading coefficient `(−1)ⁿ/n!`; DLMF row 8 agrees | true | none |
| 2.1 `eq_C_mul_jacobi_of_ode` | gap `(n−k)(n+k+α+β+1)`; `α = β = −1`, `n = 1` | positive for `k < n` when `α+β > −2`; at `−2`: `jacobi = 0`, all linear `p` solve | true; hypothesis sharp | none |
| 2.2 `jacobi_equilibrium_iff` | `n = 0`; `n = 1`; `n = 2`, `α = β = 0` | both sides true; `x = (β−α)/(α+β+2)`; `√3/2 − √3/2 = 0` | true; charges `(α+1)/2`, `(β+1)/2` correct | none |
| 2.2 `hermite_equilibrium_iff` | `n = 3`, `x = (−√3, 0, √3)` at `√3` | `1/√3 + 1/(2√3) = √3/2 = x/2` | true | Question |
| 2.2 Laguerre equilibrium (prose) | `n = 1` | `x = α + 1`, root of `α + 1 − X` | true | none |
| 2.3 `isMaxOn_stieltjesEnergy_iff` | `n = 0`; `n = 1`; `α = −1`, `n = 1, 2` | constant `1`; `y = (q−p)/(p+q)`; maxima `1` and `{1, −1/3}` are the roots | true; control tests nothing | C03 |
| 2.3 `discr_jacobi` | `n ≤ 6`, 8 rational pairs, exact resultant against the formula; Mathlib `discr` at degree 0, 1, 2 | equal in all 56 cases; `n = 2`, `(0,0)`: `3 = 3`; `1`, `1`, `b²−4ac` | true | none |
| Layer 3 `integral_eval_rootMeasure_T` | `n = 1`, `P = 1`; `n = 2`, `P = X²`; `P = T₄`, `n = 2` | `1 = 1`; `1/2 = 1/2`; `−1 ≠ 0` | true; degree bound sharp | none |
| 4.1 `integral_pow_measureT` | `k = 0, 1, 2, 4` | `π`, `0`, `π/2`, `3π/8` | true | none |
| 4.1 `measureT_eq_smul_map_arcsineMeasure` | density under `x = 2t − 1` | `½ · 1/(π√(t(1−t))) = 1/(π√(1−x²))` | true | none |
| 4.2 `tendsto_integral_rootMeasure_T` | `f = x²`; equally spaced points | `1/2` for `n ≥ 2`; `1/3` | true | none |
| 4.3 `tendsto_integral_measureT_iff` | `μ n` = roots of `T n`; `δ₀` | mean of `T k` is `0` unless `2n ∣ k`; `T₂(0) = −1` | true both ways | none |
| 4.4 `tendsto_integral_rootMeasure_monicThreeTerm` | `α = 0`, `β = 1/4`; `b = 0`; moments | `2ⁿ pₙ = Uₙ`; limit `f(a)`; `∑ C(k,j) a^{k−j} b^j C(j,j/2)` matches 4.1 | true | none |
| 4.5 `jacobi_eq_C_mul_monicThreeTerm` | `n ≤ 6`, 8 pairs incl. `α+β = 0`, `α+β = −1`, exact; DLMF 18.9.2 | equal in all cases; `c₁ = 1/3` at `(0,0)`, `1/2` at `(−½,−½)`; `c k > 0` | true | none |
| 4.5 `tendsto_integral_rootMeasure_jacobi` | `α = β = 0`, `f = x²`, `n = 2, 3` | `1/3`, `2/5`; `a k → 0`, `c k → 1/4`; limit `1/2`, Gauss limit `1/3` | true | none |

- Source locators checked against the text: 2 (DLMF Table 18.8.1, rows 1 and 8; DLMF 18.9.2), both correct.
- Library declarations opened at the pins: 27 Mathlib (all present; one with a stronger hypothesis, C01) and 28 Tau Ceti (16 absent at `2fd255d`, R03 and C01).
- Cross-roadmap citations resolved on main: 9 roadmaps, 31 sections or names; all exist, 7 under another section number (C02).
- Declarations of `Suggested.lean` compared with the README through their elaborated types: 22, no lost binder, same generality.
- Elaboration of `Suggested.lean` at the pins: no error, 18 `sorry` warnings and nothing else.
- One-tactic probe on five statements (`integral_rootMeasure`, `isProbabilityMeasure_rootMeasure`, the node identity, the quadrature bridge, the moments): none closes.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no upward or cyclic edge.
- The two local copies (`jacobi`, `monicThreeTerm`) agree character for character with the definitions in LaguerreJacobi and SpecialFunctionsOrthogonalPolynomialsGeneral, and no fully qualified name collides.

Overlap check: read SpecialFunctionsOrthogonalPolynomialsGeneral, LaguerreJacobi, PolynomialInterpolationAndBestApproximation, KrylovMethodsAndOrthogonalPolynomials, ChebyshevSeriesAndRationalApproximation, ParabolicAndSpectralGalerkinMethods, RandomWalkFluctuationTheory; shared: the Jacobi measure as an orthogonality measure and the identification of its Gram–Schmidt polynomials, owned by both this roadmap (1.3) and ParabolicAndSpectralGalerkinMethods (6.1) (R02); nothing else shared.

Source independence: 7 passages compared with 1 source (DLMF §18.8 and §18.9), none shared beyond formulas; largest share Szegő 1975, 6 of 12 locators; contents compared with Szegő 1975: not done, the text and its table of contents could not be read.

Research link: Stieltjes' electrostatic theorem (Stieltjes 1885; Szegő 1975, §6.7) and the distribution of zeros for convergent recurrence coefficients (Nevai 1979; Van Assche 1987) are the base cases of the potential theory of zeros and of the Hermite and Laguerre limits named in the README's closing section; rests on the README.

## Not verifiable

- Szegő, *Orthogonal Polynomials* (§6.7, Theorem 6.7.1, (6.71.5), Theorem 12.7.2, §6.3, §6.12): no legal copy reached through the sources service; the discriminant formula and the equilibrium statements were checked by computation instead.
- Stieltjes, Acta Math. 6 (1885): the open archive returned the landing page only.
- Nevai, Mem. AMS 213, §5, Theorem 3, and Van Assche, LNM 1265, Theorem 2.1: paywalled; 4.4 was checked on its moments and its Checks only.

Automatic checks set aside as false positives: three names reported as undeclared names of this roadmap (the Chebyshev case of the Jacobi polynomials, the Rodrigues formula and the Jacobi three-term recurrence) are declarations of LaguerreJacobi and of Tau Ceti that the README cites as suppliers.

## Source issues

- none

## For the human reviewers

- Not tested: Szegő 1975 has the largest share of the locators (6 of 12); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
- Licence: none of the declarations of `Suggested.lean` was found in a public formalisation other than the pinned libraries; the two copied definitions are those of roadmaps on main.
