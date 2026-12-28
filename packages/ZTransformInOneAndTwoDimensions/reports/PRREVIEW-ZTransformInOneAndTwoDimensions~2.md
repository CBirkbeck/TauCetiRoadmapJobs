# Review of ZTransformInOneAndTwoDimensions (pull request #9693 at 38a87df)
**Verdict:** needs changes

**Summary.** Changes are needed, but few: all 22 findings of the previous review are repaired, and every Lean statement survived the recomputation. Three findings remain: the complete-Reinhardt target of 5.2 describes its domain by a construction that adds boundary points, the realization theorem of 4.4 uses controllability, observability and a matrix-valued stability notion that nothing defines or cites, and the `*Needs:*` line of 4.5 cites its supplier in a form that is read as this roadmap's own sections 4.1 and 4.2. There are eight small corrections and two format notes, none blocking. No source text could be read legally this round, so the locators are left to the human reviewers.

## R01 (P2) — The delay-series domain of 5.2 is not obtained by adjoining the axis points where the series converges.

The target in 5.2 (README lines 507–511) asks to prove that the interior of the domain of convergence of the delay power series is a complete Reinhardt domain, and says that this interior is "obtained from the image of `interior (zROC2D x)` under `(z₁, z₂) ↦ (z₁⁻¹, z₂⁻¹)` by adjoining the coordinate axes where the delay series converges". An implementer who formalises that description proves a statement about a different set, which is not open.

Take `x(n₁, 0) = 1/(n₁ + 1)²` for `n₁ ≥ 0` and `x = 0` elsewhere (the sequence of the Check in 5.3). The delay series converges exactly on `‖w₁‖ ≤ 1`, so the interior of its domain is `‖w₁‖ < 1`. The image of `interior (zROC2D x)` is `0 < ‖w₁‖ < 1`, `w₂ ≠ 0`; at the axis point `(1, 0)` the series is `∑ 1/(n₁ + 1)² = π²/6`, so the description adjoins `(1, 0)`, a boundary point. For `x(n₁, 0) = n₁!` the description gives the line `w₁ = 0`, while the interior is empty. The smallest change: define the set directly as the interior, in `ℂ²`, of the set where the delay series converges absolutely, and state as a separate fact that its points with both coordinates nonzero are the image of `interior (zROC2D x)`.

## R02 (P2) — The realization theorem of 4.4 rests on notions that are neither defined here nor cited.

The last target of 4.4 (README lines 425–428) reads "for a state-space realization with no unreachable or unobservable modes, BIBO stability is equivalent to complex Schur stability of `A`". Two of its clauses have no provider. "No unreachable or unobservable modes" is controllability of `(A, B)` and observability of `(A, C)`; LinearSystemsAndControl defines these over an arbitrary field in its §1.1 (`IsControllable`) and §2.1 (`IsObservable`), but the `*Needs:*` line of 4.4 cites only its §5.6. And `IsBIBOStable` is defined for a scalar sequence `ℤ → ℂ`, whereas the impulse response of `stateSpaceTransfer A B C D` is the matrix sequence `D, C B, C A B, …`; the README does not say which stability of that sequence is meant.

The smallest change: state the theorem with the hypotheses "`(A, B)` controllable and `(A, C)` observable in the sense of LinearSystemsAndControl §§1.1 and 2.1", say that BIBO stability of the realization means `IsBIBOStable` of every entry of the Markov-parameter sequence of 4.3 (or restrict to one input and one output), and add `LinearSystemsAndControl §§1.1 and 2.1` to the `*Needs:*` line.

## R03 (P2) — The supplier citation on the `*Needs:*` line of 4.5 is read as this roadmap's own sections 4.1 and 4.2.

The line (README line 473) is "*Needs:* RouthHurwitzAndStablePolynomials 4.1, 4.2; …". The repository's tools read an id with no section sign after a roadmap's name as possibly this roadmap's own, and this roadmap has sections 4.1 and 4.2: the edge to the supplier is dropped and 4.5 is scheduled behind this roadmap's partial fractions and difference equations instead, which it does not use. Nothing reports it, because the supplier is not yet in the tree. The cited sections exist and state what is used (table under the verified material), so only the form is wrong.

Write `RouthHurwitzAndStablePolynomials §§4.1 and 4.2` on that line. The same bare form stands in the Summary (lines 25 and 49), the Conventions (line 88), the text of 4.5 (line 444) and the supplier contracts; changing those too keeps the text uniform.

## C01 — Two Mathlib names in the `*Needs:*` lines do not resolve at the pin.

`Summable.tsum_mul_tsum_of_summable_norm` (2.3, line 264) is `tsum_mul_tsum_of_summable_norm` in `Mathlib/Analysis/Normed/Ring/InfiniteSum.lean`, and `Real.convexOn_exp` (5.2, line 517) is `convexOn_exp` in `Mathlib/Analysis/Convex/SpecificFunctions/Basic.lean`. Both `#check`s fail with the names as written.

## C02 — The last Check of 2.2 does not show that `1 < ‖z‖` is needed.

It offers `(−1)ⁿ u(n)`, whose transform converges only for `‖z‖ > 1`: there the hypothesis `z ∈ zROC` already forces `1 < ‖z‖`, so the example cannot separate the two hypotheses. One that does: `x = δ₀` converges at every `z ≠ 0`, its accumulation is the unit step, and the step diverges at `z = 1/2`.

## C03 — The existence of the convolution is in the README's statement of 2.3 and 6.2 but not in the Lean statements.

README 2.3 concludes that `x ⋆ᵣ₊ y` exists at every point; `hasZTransform_addRingConvolution` and `has2DZTransform_addRingConvolution` conclude only the transform identity, while the module docstring says each theorem carries "every conclusion the README attaches to it". Add the conjunct `DiscreteConvolution.AddConvolutionExists (LinearMap.mul ℂ ℂ) x y`, or soften the docstring's sentence.

## C04 — Three hypotheses are not needed by the statements that carry them.

`unilateralZTransform_recurrence` holds without `ha : a 0 ≠ 0`: the identity is the recurrence multiplied by `z^(−(n+d))` and summed, and the derivation never divides by `a 0`. `huang_criterion` and `strintzis_decarlo_criterion` hold without `hA0`: if `A(0, 0) = 0`, the left side fails at the origin and so does the face test `A(w₁, 0) ≠ 0` (Huang), and the argument-principle proof of the slice test does not use it. They may be kept as the natural setting; a sentence saying so would stop an implementer from looking for their use.

## C05 — The count of row inequalities in 4.5 is wrong for degree one.

"There are `n − 1` such first-versus-last inequalities, counting `|a_0| < a_n`" gives zero for `n = 1`, where the criterion as stated still lists `|a_0| < a_1` (and the table's last row `2n − 3` is `−1`). The criterion itself is true for `n = 1` (`a_0 + a_1 > 0` and `a_1 − a_0 > 0` are `|a_0| < a_1`). Say the count and the description of the table are for `n ≥ 2`.

## C06 — A Check of 3.2 gives the total sum the value `0` on all of `‖z‖ ≤ ‖a‖`.

At `z = 0` the total function is `x 0 = 1` by the README's own convention (Conventions, **Names**). Write `0 < ‖z‖ ≤ ‖a‖` in line 328.

## C07 — The Summary says the roadmap "follows" its sources.

Line 39, "The roadmap follows Oppenheim and Schafer for the one-dimensional theory, …". The layers are not those of Oppenheim–Schafer's chapter (inversion comes after the operational rules here, and 1.3, 3.3 and Layer 4 are arranged by what the stability theorems need), so the sentence undersells the text and reads as a statement about its arrangement. "Locators are to …" says what is meant.

## C08 — The pull request's description is written for the earlier head.

It says the roadmap defers "`Matrix.IsSchurStable` to `LinearSystemsAndControl` §5.1"; the head cites §5.6, `IsSchurStableComplex`. It does not say that this pull request adds that §5.6 to LinearSystemsAndControl (README and `Suggested.lean`), which a reader must know. It lists `TauCeti.rouche_add` and `TauCeti.polydisc` as used directly and a relation with a Mathlib `ProbabilityTheory.zTransform`; the head uses neither Rouché nor a Mathlib generating function (1.4 relates the transform to `TauCeti.Probability.pgf`). It names "Shanks, Huang, and Goodman" where the head proves Shanks, Huang and the Strintzis–DeCarlo slice test, and it calls the Schur–Cohn reduction part of this roadmap, which now belongs to RouthHurwitzAndStablePolynomials §§4.1–4.2.

## N01 — The docstring of the Fourier bridge is attached to the local instance.

In `Suggested.lean`, line 264, `local instance : Fact (0 < 2 * Real.pi)` stands between the docstring "**3.3** The Fourier bridge …" and `eq_fourierCoeff_comp_toCircle`, so the instance carries the docstring and the theorem has none. Move the instance above the docstring.

## N02 — Several sentences describe the state of the work rather than the mathematics.

"(an open roadmap, not yet on `main`)" (line 716), "Mathlib does not currently declare" (line 725), "their full texts were not used here" (lines 621 and 794), "a legal open copy" (line 615), and the bare "§3.9" of the Summary (line 26), which reads as a section of this roadmap. A reader a year from now needs only the locators.

## Questions for the author

- Are the Oppenheim–Schafer locators of 1.2, 1.4, 2.1 and 2.4 those of the third edition? "Table 3.1, p. 104" and "§3.2, pp. 104–112" overlap; I recall §3.4.5 as conjugation and §3.4.6 as time reversal, and §3.4.8 as the summary table (the initial-value theorem being a section of the second edition). I could not open the book to check.
- Does Jury (1964), eq. (3.81), carry the cubic `3 − 2z − (3/2)z² + z³` of the Check in 4.5? The arithmetic is right (`F(−1) = 5/2`); the locator could not be opened.

## Verified sound

Notation: `δ_k` impulse at `k`, `u` unit step, `q(n) = 1/(n+1)²` on `n ≥ 0`.

| statement | instances tried | left side | right side | result |
|---|---|---|---|---|
| 1.1 `hasZTransform_zeroExtend_iff`, total value at 0 | `x = 2ⁿ`, `z = 3`; `δ₀` at `z = 0` | sum 3; total value `1`, predicate false | `3/(3−2) = 3`; README says `x 0`, excluded | agrees |
| 1.2 `interior_zROC_eq`, `zROC_subset_closedAnnulus` | `q`; `1/(\|n\|+1)²`; `2ⁿ`/`3ⁿ` two-sided | `zROC q ∋ 1`, interior `‖z‖>1`; unit circle, interior ∅; `2<‖z‖<3` | radii `(1,⊤)`; `(1,1)`; `(2,3)` | agrees |
| 1.2 `interior_zROC_zeroExtend_eq` | any causal `x` | outer series is the constant `x 0`, radius `⊤` | no outer constraint | agrees |
| 1.3 `hasLaurentSeriesOnAnnulus_bilateralZTransform` | `δ₁`; `1/(\|n\|+1)²` | `z⁻¹`, coefficient `a(−1) = x(1) = 1`; interior empty | `r_lt` needs inner < outer; hypothesis excludes | agrees |
| 1.3 `deriv_bilateralZTransform` | `δ₁`, `z = 2` | `−1/4` | `−1·1·2^(−2) = −1/4` | agrees |
| 1.4 geometric, `n aⁿ`, anticausal | `a=2,z=3`; `a=1,z=2`; `a=2,z=1` | `3`; `∑ n/2ⁿ = 2`; `−∑_{m≥1} 2^(−m) = −1` | `3`; `2/1 = 2`; `1/(1−2) = −1` | agrees |
| 1.4 generating function | `X ≡ 1`, `t = 1/2` | `∫ t^X = 1/2` (`pgf` is `∫ ω, t ^ X ω ∂μ`) | transform of `δ₁` at `2`: `1/2` | agrees |
| 2.1 shift, advance, modulation, reversal | `δ₀,k=1,z=2`; `u,k=1`; `δ₁,a=3,z=2`; `δ₁,z=2` | `1/2`; `z/(z−1)`; `3/2`; `2` | `2⁻¹·1`; `z(z/(z−1) − 1)`; `F(2/3) = 3/2`; `F(1/2) = 2` | agrees |
| 2.2 `hasZTransform_intCast_mul`, accumulation | `u`, `z=2`; `q` at `1`; `δ₀`, `z = 2` and `1/2` | `∑ n/2ⁿ = 2`; divergent; `2`, divergent | `−z X′ = 2`; excluded by interior; `2·1`, excluded by `1<‖z‖` | agrees; C02 |
| 2.3 convolution | `δ₁ ⋆ δ₁`, `z = 2` | `1/4` | `(1/2)(1/2)` | agrees; C03 |
| 2.4 initial and final value | `2ⁿ`; `u`; `(−1)ⁿ`; `n!`, `F = 0` | limit `1`; `x → 1`; no limit; no limit | `x 0 = 1`; `F(1) = 1`; `F` has a pole at `−1`, excluded; empty ROC, excluded | agrees |
| 3.1 `eq_circleLaurentCoeff_neg`, `eq_circleIntegral` | `δ₁`, `n = 1`, `r = 2` | `1` | coefficient of order `−1` is `(2πi)⁻¹∮ z⁰·z⁻¹ = 1` | agrees with `circleLaurentCoeff`'s exponent `−n−1` |
| 3.2 `eq_sum_residue` | `u`, `n = 0`, `F = z/(z−1)`; zero sequence | `x 0 = 1`; `0` | residue of `1/(z−1)` is `1`; `S = ∅`, order `⊤` not `< 0` | agrees; hypotheses match the pinned residue theorem |
| 3.3 Fourier bridge, Parseval | `δ₁`; `δ₁`, `r = 2` | `x 1 = 1`; `1·2^(−2) = 1/4` | coefficient `−1` of `e^(−iθ)` is `1`; mean of `\|z⁻¹\|² = 1/4` | agrees |
| 4.1 rational transforms | `B = X, A = 1`; `1/(z−2)`; `z/(z−a)²` | improper, excluded by degree; `0,1,2,…`; `n a^(n−1)` | bilateral form gives `δ₋₁`; `2^(n−1)u(n−1)`; `C(n,1) a^(n−1)` | agrees |
| 4.2 `unilateralZTransform_recurrence` | Fibonacci; `d=1,a=(1,0),x=0,g=δ₀,z=2` | `(1−z⁻¹−z⁻²)X`; `0` | `z⁻¹`, so `X = z/(z²−z−1)`; `1−1+0 = 0` | agrees; C04 |
| 4.3 `stateSpaceTransfer_eq_tsum` | `A=(1/2)`, `B=C=1`, `D=0`, `z=2`; no states | `1/(2−1/2) = 2/3`; `D` | `∑ 2^(−k−1) 2^(−k) = 2/3`; `D` | agrees |
| 4.4 pole criterion | `B=0,A=X−2,x=0`; `(z−2)/((z−2)(z−1/2))`; `z/(z+1)` | stable; stable; unstable | vacuous; order 1 = order 1 at 2, root `1/2`; root `−1`, `1<1` false | agrees |
| 4.4 realization theorem | `A=(i/2)`, `B=C=(1)` | `h = (i/2)^(n−1)`, summable | spectrum `{i/2}` | true in this case; clauses unprovided, R02 |
| 4.5 Jury rows against Schur–Cohn | general real row `r_0..r_N` | `b_k = r_0 r_k − r_N r_(N−k)` | coefficient `j` of `schurCohnReduce` is `r_N r_(j+1) − r_0 r_(N−1−j) = −b_(N−1−j)` | agrees up to sign and reversal |
| 4.5 quadratic, cubic | `X²−1/4`; `X²−1`; `(X−1/2)³`; `X³+1.21X` | stable; not; stable; roots `±1.1i` | `1/4<1, 0<3/4`; `1<1` false; `0.5625 < 0.984`, both sums positive; `1.21 < 1` false | agrees |
| 4.5 quartic | `(X−1/2)⁴`; `X⁴+1.21X²` | stable; not | `b = (0.996, −1.969, 1.406, −0.375)`, `0.662 < 0.852`; `c₂ = 1.21 > c₀ = 1` | agrees |
| 5.2 log-convexity, Reinhardt | diagonal `1`, `z=(2,1)`, `w=(1,2)`, `t=1/2` | `v=(√2,√2)`, product `2`, sum `2` | endpoints products `2`, `2` | agrees |
| 5.2 complete Reinhardt target | `q` on the axis `n₂ = 0`; `n₁!` on that axis | interior `‖w₁‖<1`; ∅ | described set contains `(1,0)`; contains `w₁ = 0` | R01 |
| 5.3 `existsUnique_laurent2D` | `f = z₁⁻¹ + 2z₂⁻¹`, `r = 0`, `R = ⊤` | `f(2,4) = 1` | `a(−1,0) = 1`, `a(0,−1) = 2`, sum `1` | agrees |
| 6.1–6.3 separable, shift, inversion, Parseval | `u⊗u` at `(2,3)`; `δ₀₀`, `k=(1,0)`; `δ₁₀`, `n=(1,0)`; `δ₀₀` | `3`; `1/2`; `1`; `1` | `2·3/2`; `2⁻¹·1`; integrand `z₁⁻¹z₂⁻¹`; mean `1` | agrees |
| 7.2 Shanks | `A=1−2w₁`; `B=A=1−w₁`; `A=1−w₁/4−w₂/4` | unstable; stable; `∑\|h\| = 2` | zero at `(1/2,0)`; excluded by `hcop`; `\|A\| ≥ 1/2` | agrees; if `h ∈ ℓ¹` then `H·A = B` on the closed bidisc, so a zero of `A` is a common zero |
| 7.2 Goodman's example | `(1−w₁)(1−w₂)/(2−w₁−w₂)` | `h(m,n) = c(m−1,n−1) − c(m,n)`, `c = C(m+n,m)2^(−m−n−1)`; level `k` contributes `~1/k` to `ℓ¹`, `~k^(−5/2)` to `ℓ²` | README: square-summable, not BIBO | agrees |
| 7.2 Huang | `1−2w₁`; `1−2w₁w₂`; `2−w₁−w₂` | all have zeros in the bidisc | face `w₂=0` zero at `1/2`; zero at `\|w₁\|=1, \|w₂\|=1/2`; zero at `(1,1)` | agrees |
| 7.2 Strintzis–DeCarlo | `1−2w₁`; `1−w₁/4−w₂/4` | zero at `(1/2,1)`; none | slice `w₂=1` zero at `1/2`; all three tests hold | agrees |

Earlier findings (previous review of this folder): R01 repaired except the delay-domain clause (now R01 above); R02–R11 repaired (properness added; `− ∑ g(j) z^(−j)` in 4.2; `B ≠ 0 →` in 4.4; `hroc` in 2.4; "no initial-data correction" in 2.1; forward implication only; constant-first rows `r_0 r_k − r_N r_(N−k)`; `F` and negative order in 3.2; complex Schur stability cited from the supplier's new section); R12 repaired in substance, its citation form is R03 above; R13–R22 repaired (`stateSpaceTransfer_eq_tsum` stated; `3ⁿ` on `n < 0`; value `x 0` at `0`; Hilbert space for Parseval; `∃ R` in Shanks; law `p(n)` and `pgf`; the declaration with the faulty docstring is gone; integrand `1`; expansion of `X(z)/z`; `n ≥ 1`). C01–C05 repaired. N01 partly (N02 above). N02 repaired in form, with the docstring now misplaced (N01 above).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | SamplingAndDiscreteFourierAnalysis §4.1 | yes, on main | yes | `summable_norm_iff_bounded_convolution` for `h : ℤ → ℂ`, existence and boundedness for every bounded input. |
| 4.4 | LinearSystemsAndControl §5.6 | yes, added by this pull request | yes | `IsSchurStableComplex` for `Matrix n n ℂ`, with the spectral-radius form; controllability and observability (its §§1.1, 2.1) are used and not cited, R02. |
| 4.5 | RouthHurwitzAndStablePolynomials 4.1, 4.2 | yes, at its open head | yes | `IsSchurStablePoly`, `conjReciprocal`, `schurCohnReduce`, `isSchurStablePoly_iff_schurCohnReduce` for `1 ≤ natDegree`; that roadmap leaves the Jury table outside its scope. Form of the citation: R03. |
| 7.2 | SamplingAndDiscreteFourierAnalysis §4.1 | yes, on main | yes, as the one-dimensional model | The statement on `ℤ × ℤ` is proved here. |

- Source locators checked against the text: 0 of the 15 sampled targets (no legal text; see Not verifiable).
- Library declarations opened at the pin: `TauCeti.circleLaurentCoeff` (`TauCeti/Analysis/Complex/Laurent/Basic.lean`), `TauCeti.HasLaurentSeriesOnAnnulus` and `coeff_unique` (`Laurent/Series.lean`, `Laurent/Expansion.lean`), `TauCeti.Contour.residue` and the circle residue theorem with negative order (`Analysis/Contour/Residue/`), `TauCeti.Probability.pgf` (`Probability/GeneratingFunction.lean`), `DiscreteConvolution.addConvolutionExists_of_memℓp`; 21 Mathlib names of the `*Needs:*` lines by `#check`, 2 failing (C01).
- Cross-roadmap citations resolved: 4 on `*Needs:*` lines (table), plus MinimalRealizationsOfLinearSystems §3.4, SamplingAndDiscreteFourierAnalysis §4.2, AnalyticCombinatoricsSingularityAnalysis and LaplaceTransformConditionalConvergenceAndAbscissae, all on main.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; all 67 elaborated types compared with the README, no section binder lost. One-tactic probe (`rfl`, `simp` with the definitions unfolded, `simpa`) on all 50 theorems: none closes.
- Automatic checks: all passed. Dependency check: `depcheck: 161 roadmaps, 1038 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 6a8afe17b874 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; it does not see the edge of R03 because the supplier is absent from the tree.
- New folder: nothing removed against the base, no fingerprint change to classify, `core = true` with `math.CA` is right. Changes outside the folder are the addition to LinearSystemsAndControl only.
- Headlines: convergence geometry and Laurent expansion, inversion and uniqueness, Parseval, causal rational stability, the transfer series, Jury in degrees 2–4, two-variable Laurent expansion, Shanks, Huang and Strintzis–DeCarlo are stated; the general Jury table is named in the module docstring as prose.
- Filed text: none found.

Downstream use: contour inversion and uniqueness, 3 clauses: a circle inside `zROC x` → 1.1/1.2; the total transform on it → `bilateralZTransform`; the coefficient integral → `TauCeti.circleLaurentCoeff`, Mathlib `circleIntegral`.

Downstream use: stability of a causal rational filter, 5 clauses: causal response → `zeroExtend`; agreement with `B/A` outside the roots → 4.1; uncancelled poles → Mathlib `analyticOrderNatAt` with `B ≠ 0`; bounded convolution → `IsBIBOStable`, SamplingAndDiscreteFourierAnalysis §4.1; state-space form → LinearSystemsAndControl §5.6, with controllability, observability and the matrix-valued notion unprovided (R02).

Downstream use: Shanks' theorem, 6 clauses: delay polynomials → Mathlib `MvPolynomial`; `A(0,0) ≠ 0` → `hA0`; first-quadrant support and rational germ → 7.1, `hsupp`, `hh`; no common zero → `hcop`; stability → `Is2DBIBOStable`; zero-free closed bidisc → conclusion.

Overlap check: read RouthHurwitzAndStablePolynomials (open) and SamplingAndDiscreteFourierAnalysis (main; its two open revisions were read in the previous round and change neither §4.1 nor §4.2); Schur stability of polynomials, the conjugate reciprocal and the Schur–Cohn reduction are owned by RouthHurwitzAndStablePolynomials and cited; BIBO stability on `ℤ` by SamplingAndDiscreteFourierAnalysis §4.1 and cited; nothing else shared.

Source independence: 0 passages compared with 0 sources, since no cited text could be read legally this round; largest shares Oppenheim–Schafer (18 locators, Layers 1–4) and Poularikas (about 20, Layers 5–7) of about 50; contents not compared against either text. By the section numbers the README cites, Oppenheim–Schafer has inversion (§3.3) before the properties (§3.4) and the roadmap after; Layers 5–7 cite Poularikas §§8.1, 8.3, 8.4, 8.5 in increasing order, which the lines 5.1 → 5.2 → 5.3 → 6.3 → 7.2 of the `*Needs:*` chain also force.

Research link: Layer 7 states the stability theorems for two-dimensional recursive filters of Shanks–Treitel–Justice (1972), Huang (1972), Strintzis (1977) and Goodman (1977), as surveyed by Jury (1978); Layers 1–4 are the transform calculus Oppenheim–Schafer (2010) use for discrete-time systems. Rests on the README's references; the texts were not opened.

Scope: mainstream mathematics — Oppenheim–Schafer (Pearson, 2010); Jury (Wiley, 1964; Proceedings of the IEEE 66, 1978); Shanks–Treitel–Justice and Huang (IEEE Trans. Audio Electroacoustics 20, 1972); Goodman (IEEE Trans. Circuits and Systems 24, 1977): venues checked against publisher and Crossref records in the previous round; Poularikas (CRC Press, 1999) not checked.

Scope evidence: the targets are convergence, inversion and zero-location theorems, not models or implementations. The pull request's author states that the cited HOL Light formalizations (Siddique, Mahmoud and Tahar, 2014 and 2018) are their own; both are published and no target rests on them. The lowest rung is one step above the pinned Laurent and residue files.

## Not verifiable

- Oppenheim–Schafer (2010), Chapter 3: no legal copy found; the locators of 1.1–1.4, 2.2, 2.4, 3.1, 3.3, 4.1 and 4.2 were not checked this round.
- Jury (1964), §3.9: no legal copy found; the table (3.77), criterion (3.78) and example (3.81) of 4.5 were checked as mathematics only.
- Poularikas (1999), Chapter 8: no legal copy found; the locators of 5.1–5.3 and 6.1–6.3 were not checked.
- Jury, UCB/ERL M78/7: the Berkeley report archive is a host the sources service does not classify, so the memo was not read; eqs. (12)–(19) and the memo pages of 7.1–7.2, and the statement that the memo is the Proceedings article, were not checked.
- Shanks–Treitel–Justice (1972), Huang (1972), Goodman (1977), Strintzis (1977), DeCarlo–Murray–Saeks (1977): paywalled; cited by the README through Jury's survey.
- 4.3 was in the sample and carries no source locator; it was checked against Mathlib only.

## Source issues

- none

## For the human reviewers

- Not tested: no cited source could be read legally this round (Oppenheim–Schafer and Poularikas carry most of the locators; Layers 5–7 cite Poularikas §§8.1–8.5 in the source's order), so wording, arrangement and every locator of the 15 sampled targets remain unchecked against the texts.
- Licence: README line 615 calls the Berkeley report UCB/ERL M78/7 "a legal open copy" of Jury's 1978 Proceedings article; the host is unclassified and the identity of the two texts was not checked.
- The pull request also rewrites existing lines of LinearSystemsAndControl (Summary, Conventions, scope) beside the new §5.6; that folder has its own review.
