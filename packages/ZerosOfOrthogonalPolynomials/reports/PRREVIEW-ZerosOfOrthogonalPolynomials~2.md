# Review of ZerosOfOrthogonalPolynomials (pull request #3243 at 1cd57bb)

**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired, and no statement of this head is false or unsupported. Every formula was recomputed in exact arithmetic (the two differential equations, the two new derivative relations of 2.1, the discriminant, the recurrence coefficients, the moments, all the Checks) and `Suggested.lean` elaborates with `sorry` as its only warning. There are four small corrections and two format notes, none blocking. The human reviewers are asked to settle the owner of the two Jacobi statements of 1.3 against ParabolicAndSpectralGalerkinMethods 6.1, and to note that Szegő's book, the most cited source, was not read.

## C01 — The Jacobi derivative relation of 2.1 is DLMF 18.9.17, not 18.9.16, and the Laguerre relation needs 18.9.23 beside 18.9.14

A reader who opens DLMF at the number given finds another formula. The third bullet of 2.1 (line 195) and the locator of 2.1 (line 223) give 18.9.16 for `(2m+α+β)(X−1)(X+1) P′ₘ = −(m(α−β−(2m+α+β)X) Pₘ + 2(m+α)(m+β) P_{m−1})`. In DLMF §18.9, equation 18.9.16 is the derivative of `(1−x)^α (1+x)^β Pₙ^{(α,β)}`, which lowers both parameters; the relation stated here is 18.9.17. The statement itself is right: it holds exactly for `m ≤ 7` at eleven rational pairs `(α, β)`, including `α = β = -1`.

The Laguerre relation (line 197) is called "DLMF 18.9.14 rearranged". 18.9.14 has no derivative in it (`x L_n^{(α+1)} = −(n+1) L_{n+1}^{(α)} + (n+α+1) L_n^{(α)}`); the relation follows from it together with 18.9.23, `L′ₙ^{(α)} = −L_{n−1}^{(α+1)}`. Write "DLMF 18.9.17" in the two places and "DLMF 18.9.14 with 18.9.23" for the Laguerre relation.

## C02 — Weyl's criterion on the circle is owned by ProbabilisticAndMetricNumberTheory 2.4, not by Equidistribution, and `UnifDistributed` is a name of no roadmap

A reader sent to Equidistribution for the criterion does not find it there. The overview (line 37), 4.3 (line 402) and "Scope and ownership" (lines 565–567) say that Equidistribution owns Weyl's criterion on `AddCircle`, "the definition `UnifDistributed` and the sequence empirical measure". Equidistribution on main says at the head of its Layer 2 that the notion of an equidistributed sequence and Weyl's criterion are ProbabilisticAndMetricNumberTheory 2.1 and 2.4, on `UnitAddCircle`, and that it adds only the circle of arbitrary period; its own scope section repeats this. The string `UnifDistributed` occurs in no roadmap on main or in an open pull request other than this one.

Name ProbabilisticAndMetricNumberTheory 2.1 and 2.4 as the owner of the definition and of the criterion in the three places, and drop the name `UnifDistributed` (or replace it by the words "the definition of an equidistributed sequence"). Nothing in 4.3 changes: its proof does not pass through the circle.

## C03 — "Scope and ownership" lists ParabolicAndSpectralGalerkinMethods among the roadmaps this one "consumes, and cites as the owner", while 1.3 says this roadmap owns the two statements

The list headed "It consumes, and cites as the owner" (line 543) has an entry for ParabolicAndSpectralGalerkinMethods 6.1 (line 559), although 1.3 (lines 156–161) and the list of what the roadmap owns (lines 532–535) say the opposite, and nothing here consumes that roadmap. Move the entry out of that list, for instance as a sentence after the list of what is owned: "ParabolicAndSpectralGalerkinMethods 6.1 states the same two Jacobi statements; the owner is 1.3 here."

At its present head that roadmap still states both (`isOrthogonalityMeasure_jacobiMeasure`, `monic_jacobiMeasure_eq`) and its scope section says that its 6.1 owns the identification; it does not cite this roadmap. That is for its author and the human reviewers, not a change to ask for here.

## C04 — Four passages of the description describe the first head, not this one

- "The Hermite differential equation is not a target. Tau Ceti `main` has it as `TauCeti.hermiteHeat_ode` …": the head no longer cites `hermiteHeat`; 2.1 derives the equation from Mathlib's `Polynomial.hermite_succ` and the pinned Tau Ceti's `Polynomial.derivative_hermite`. Say that.
- "Most of them (Jacobi, Laguerre, the three-term recurrence, the Hermite heat polynomials, `Matrix.spectralMeasure`) are on `main` and not at the pin; the README's supplier section lists them by name": the "From Tau Ceti" contract of the head lists only declarations at the pin, and `Matrix.spectralMeasure` is at the pin (`TauCeti/Analysis/Matrix/SpectralMeasure.lean`, line 115).
- The description of Layer 2 leaves out the two derivative relations that 2.1 now states as targets and that "Scope and ownership" lists as owned.
- The list of adjacent open roadmaps leaves out ParabolicAndSpectralGalerkinMethods, whose 6.1 states the two Jacobi statements of 1.3; the sentence "none of which states these theorems" should carry that exception and say that 1.3 here is the owner.

## N01 — Pull-request numbers and sentences about the merge stand in the README

Lines 157, 534 and 559 carry "pull request #3259"; lines 160–161 say what the other roadmap "is expected to cite" and what "whichever of the two merges second must carry"; line 231 says the relations "were checked symbolically … (sympy …)". Cite the roadmap by name and section only, state the ownership as a fact, and give the Check of line 231 as a statement ("both relations hold for `n ≤ 5` with `α`, `β` symbolic").

## N02 — One name of 2.1 in code font is neither declared nor called proposed

`Polynomial.X_sub_one_mul_X_add_one_mul_derivative_jacobi_add_one` (line 194) is not in `Suggested.lean`, and unlike its Laguerre companion two bullets below it is not introduced as "the proposed". Add the word, or declare it: its statement elaborates with the local copy of `jacobi`.

## Questions for the author

- The docstring of `hermite_equilibrium_iff` in `Suggested.lean` (line 148) still cites "Szegő, Theorem 6.7.2". Is that the Hermite theorem, or the Laguerre one, with the Hermite case 6.7.3? I did not read the book (see "Not verifiable").
- Does Szegő §6.7 state the Laguerre and Hermite cases with an external field, as 2.2 does, or as constrained maxima (a bound on the centroid, respectively on the second moment)? If the latter, a clause in the locator of 2.2 saying that the field form is obtained by a Lagrange multiplier would help. Same obstacle.

## Verified sound

Previous findings at this head: R01 repaired (line 143, "for `α, β > -1`", with the negative control of lines 174–176); R02 repaired on this side (1.3, lines 156–161, and lines 532–535 state that this roadmap owns the two statements; see C03 and the human reviewers); R03 repaired (lines 208–213 derive the Hermite equation from `Polynomial.hermite_succ`, Mathlib `RingTheory/Polynomial/Hermite/Basic.lean` line 54, and `Polynomial.derivative_hermite`, Tau Ceti `RingTheory/Polynomial/Hermite/Derivative.lean` line 64; the two relations are bullets of 2.1, lines 194–199). C01, C02, C03 repaired; C04 half repaired (the import sentence is now true; see C04 above); N01 and N03 repaired; N02 repaired but for one name (N02 above).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 second derivative at a node | `(X−a)(X−b)` at `a`; `X³−X` at `1`; `(X−a)²` | `2 = 2(a−b)(a−b)⁻¹`; `6 = 2·2·(3/2)`; repeated node: lhs `2`, rhs `0` | true; injectivity needed | none |
| 1.2 `rootMeasure`, `integral_rootMeasure` | `p = 0`, `C 3`, `X²+1`, `X²−1`, `(X−1)²` | card 0: `⊤ • 0 = 0`, integral `0 = 0/0`; `½δ₋₁+½δ₁`; `δ₁` | true for every `f` | none |
| 1.3 `roots_jacobi` | `n = 0`; `(0,0,2)`; `(0,1,1)`; `(−3,0,1)`; `(−1,0,2)` | no root; `±3^{-1/2}`; `1/3`; `−3`; `(3X²−2X−1)/4`, roots `1, −1/3` | true; `-1 < α` sharp | none |
| 1.3 `monic_jacobiMeasure` (prose) | `α = β = −1`, `n = 1` | `jacobi (-1) (-1) 1 = 0`: rhs `0`, lhs monic of degree 1 | true with the hypothesis now stated | none |
| 2.1 Jacobi equation | `n ≤ 6`, 11 rational pairs incl. `(−1,−1)`, `(−3,2)` | residual `0` in 77 cases; leading coefficient `(n+α+β+1)ₙ/(2ⁿn!)`; DLMF Table 18.8.1 row 1 | true, no hypothesis | none |
| 2.1 Laguerre equation | `n ≤ 6`, `α ∈ {0, 1/3, −1/2, −1, −5/2, 4}` | residual `0`; leading coefficient `(−1)ⁿ/n!`; DLMF row 8 | true | none |
| 2.1 Jacobi derivative relation | `m = n+1 ≤ 7`, the same 11 pairs; `m = 1`, `(0,0)` | residual `0` in 77 cases; `2(X²−1) = 2X²−2` | true; it is DLMF 18.9.17 | C01 |
| 2.1 Laguerre relation | `m ≤ 7`, 6 values of `α`; `m = 1` | residual `0`; `−X = (α+1−X) − (α+1)` | true | C01 |
| 2.1 Hermite equation from the pins | `n ≤ 7` | `He″−XHe′+nHe = 0`; `He′ₙ = nHe_{n−1}`; `He₂ = X²−1`, `He₃ = X³−3X` | true | none |
| 2.1 `eq_C_mul_jacobi_of_ode` | `n = 0`; gap `(n−k)(n+k+α+β+1)`; `α = β = −1`, `n = 1` | `p = C c`: both sides `C c`; gap `> 0` for `k < n` when `α+β > −2`; at `−2` every linear `p` solves and `jacobi = 0` | true; hypothesis sharp | none |
| 2.2 `jacobi_equilibrium_iff` | `n = 0`, `1`; `n = 2`, `α = β = 0` | `1 = 1`; `x = (β−α)/(α+β+2)`; `√3/2 − √3/2 = 0`; charges reproduce `β−α−(α+β+2)x` | true | none |
| 2.2 `hermite_equilibrium_iff` | `n = 1`, `2`, `3` | `x = 0`; `x = ±1`, roots of `X²−1`; at `√3`: `1/√3 + 1/(2√3) = √3/2` | true | Question |
| 2.2 Laguerre equilibrium (prose) | `n = 1`; general `n` at a root | `x = α+1`; `x f″ = (x − α − 1) f′` matches the equation | true | none |
| 2.3 `isMaxOn_stieltjesEnergy_iff` | `n = 0`, `1`; `α = −1`, `n = 1` | constant `1`; `y = (q−p)/(p+q)`; maximum at `1`, the root of `jacobi (-1) β 1` | true; the Check now says so | none |
| 2.3 `discr_jacobi` | `n ≤ 6`, 9 pairs with `α, β > −1`, Sylvester resultant; Mathlib `discr` at degree 0, 1, 2 | equal in 63 cases; `(0,0,2)`: `3 = 3`; `1`, `1`, `b² − 4ac` | true | none |
| Layer 3 `integral_eval_rootMeasure_T` | `n = 1`, `P = 1`; `n = 2`, `P = X²`; `P = T₄`, `n = 2` | `1 = 1`; `1/2 = 1/2`; `−1 ≠ 0` | true; degree bound sharp | none |
| Layer 3 Christoffel numbers of `measureT` (prose) | sum over `i` | `n · π/n = π = measureT(ℝ)`, as `Σ wᵢ = μ(ℝ)` in the supplier's 5.3 | consistent | none |
| 4.1 `integral_pow_measureT` | `k = 0, 1, 2, 4` | `π`, `0`, `π/2`, `3π/8` | true | none |
| 4.1 `measureT_eq_smul_map_arcsineMeasure` | moments of the image under `2t−1`, `k ≤ 12`, from `C(2j,j)/4ʲ` | `C(k,k/2)/2ᵏ` for even `k`, `0` for odd `k`, all 13 | true | none |
| 4.2 `tendsto_integral_rootMeasure_T` | `f = x²`; equally spaced points | `1/2` for `n ≥ 2`; `1/3` | true | none |
| 4.3 `tendsto_integral_measureT_iff` | `μ n` = roots of `T n`; `δ₀` | mean of `T k` is `0` unless `2n ∣ k`; `T₂(0) = −1` | true both ways | C02 (owner only) |
| 4.4 `tendsto_integral_rootMeasure_monicThreeTerm` | `α = 0`, `β = 1/4`, `n ≤ 6`; `b = 0`; `a = 3/7`, `b = 5/2`, `k ≤ 8` | `2ⁿpₙ = Uₙ`; limit `f(a)`; central entry of the `k`-th power of the constant matrix = the stated sum = `k`-th moment of `a + 2bx` | true | none |
| 4.5 `jacobi_eq_C_mul_monicThreeTerm` | `n ≤ 7`, 9 pairs incl. `α+β = 0` and `α+β = −1`; DLMF 18.9.2 | equal in 72 cases; `c = 1/3, 4/15, 9/35` at `(0,0)`; `1/2, 1/4, 1/4` at `(−½,−½)`; `c k > 0` | true | none |
| 4.5 `tendsto_integral_rootMeasure_jacobi` | `(0,0)`, `f = x²`, `n = 2, 3, 10, 40`; `(3, −½)`, `n = 10, 40` | `1/3`, `2/5`, `9/19`, `39/79`; `0.433`, `0.479`, mean `−0.156`, `−0.042` | consistent with the limits `1/2` and `0` | none |

- Source locators read in the text: 5 (DLMF Table 18.8.1 rows 1 and 8; DLMF 18.9.2, 18.9.14, 18.9.16/18.9.17); 4 correct, 1 wrong number (C01).
- Library declarations opened at the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`): 28 Mathlib and 15 Tau Ceti, every one present where the contracts say; `hermiteHeat`, `monicThreeTerm`, `jacobiMeasure`, `laguerre` and `rootMeasure` are absent from the pinned Tau Ceti, as the README says.
- Cross-roadmap citations resolved on main: 9 roadmaps, 34 sections or names; all exist under the numbers given, except the owner of Weyl's criterion (C02).
- Elaboration of `Suggested.lean` at the pins: no error, 18 `sorry` warnings and nothing else; the 22 elaborated types were compared with the README, no lost binder, same generality.
- One-tactic probe on all 18 theorems (`simp` with the roadmap's definitions, `rfl`, `infer_instance`, `exact?`): none closes.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no upward or cyclic edge. The pull request changes nothing outside the folder.
- Ownership by object, searched in every roadmap on main and at every open head: root-counting measure, Stieltjes' equilibrium for the classical families, the Jacobi and Laguerre equations and relations, the Jacobi discriminant, the moments of `measureT`, the arcsine limit of zeros: no other owner. SpecialFunctionsLame states Stieltjes' equations for the Lamé case only.

Overlap check: read SpecialFunctionsOrthogonalPolynomialsGeneral, LaguerreJacobi, KrylovMethodsAndOrthogonalPolynomials, ParabolicAndSpectralGalerkinMethods, ChebyshevSeriesAndRationalApproximation, GaussQuadratureErrorsAndExtrapolation, RandomWalkFluctuationTheory; shared: the Jacobi measure as an orthogonality measure and the identification of its Gram–Schmidt polynomials, stated by this roadmap (1.3), which declares itself the owner, and by ParabolicAndSpectralGalerkinMethods (6.1), which does not yet cite it; nothing else shared.

Source independence: 7 passages compared with 1 source (DLMF §18.8 and §18.9: the four bullets of 2.1, the recurrence of 4.5, two docstrings), none shared beyond formulas; largest share Szegő 1975, 8 of 17 locators; contents compared with Szegő 1975: not done, the text and its table of contents were not read; by the README's own locators it draws on §4.2, §6.7, §6.71 and §12.7 only, and Layers 1, 3 and 4.1, 4.3, 4.4 have no counterpart there.

Research link: Stieltjes' electrostatic theorem (Stieltjes 1885; Szegő 1975, §6.7) and the zero distribution for convergent recurrence coefficients (Nevai 1979; Van Assche 1987) are the base cases of the potential theory of zeros and of the rescaled Hermite and Laguerre limits named in the README's closing section; rests on the README.

## Not verifiable

- Szegő, *Orthogonal Polynomials* (§6.7, Theorem 6.7.1, (6.71.5), Theorem 12.7.2, §6.3, §6.12): no copy on the publisher's or an author's page; the only copy found is on a third party's page and was not read. The equilibrium statements and the discriminant were checked by computation instead.
- Stieltjes, Acta Math. 6 (1885) and 9 (1887): not reached through the sources service.
- Nevai, Mem. AMS 213, §5, Theorem 3, and Van Assche, LNM 1265, Theorem 2.1: paywalled (Kuijlaars–Van Assche 1999, which restates the theorem, is paywalled too); 4.4 was checked on its moments and its Checks.
- Kuipers–Niederreiter, Chapter 1, Theorem 2.1: no copy on the publisher's or an author's page.

Automatic checks set aside as false positives: four names reported as undeclared names of this roadmap: three (the Chebyshev case of the Jacobi polynomials, the Rodrigues formula and the Jacobi three-term recurrence) are declarations of LaguerreJacobi that the README cites as a supplier, and the fourth (the bridge from the root-counting measure of a characteristic polynomial to the spectral measure) is introduced in 1.2 as a proposed name.

## Source issues

- none

## For the human reviewers

- Ownership: ParabolicAndSpectralGalerkinMethods 6.1 (open) and 1.3 here both state orthogonality of `jacobiMeasure α β` and the identification of `monic (jacobiMeasure α β) n`; each README claims ownership, and only this one names the other. Whichever merges second needs the citation.
- Not tested: Szegő 1975 has the largest share of the locators (8 of 17); its text and table of contents were not read, so wording and arrangement were not compared with it.
- Licence: the sources cache holds a scan of Szegő 1975 fetched from a personal page at people.math.osu.edu (not the author's or the publisher's) and Kuipers–Niederreiter from a page at web.maths.unsw.edu.au; I read neither.
