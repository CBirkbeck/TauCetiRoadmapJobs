# Review of ZTransformInOneAndTwoDimensions (pull request #9693 at b0b0b59)
**Verdict:** needs changes

**Summary.** Changes are needed: absolute convergence is confused with its open interior, and several transform, recurrence, inversion and stability statements fail on explicit examples. There are 22 findings, including a duplicated Schur–Cohn construction, a supplier mismatch and a missing statable headline; there are also five small corrections and two format notes. Elaboration succeeds, but it does not establish these admitted statements. Human review remains necessary for the source comparisons that could not be completed legally.

## R01 (P1) — Absolute convergence need not form an open annulus.

The central convergence theorem makes the subsequent holomorphy and differentiation targets false. In `TauCetiRoadmap/ZTransformInOneAndTwoDimensions/Suggested.lean`, lines 91–109, take the causal sequence `x(n)=1/(n+1)²`. At `z=1` its sum is `π²/6`, so `1 ∈ zROC x`, whereas `innerRadius x=1` and the asserted strict inequality is false. The total transform is zero for `0<|z|<1` and nonzero at 1, hence is not even continuous there. Multiplying this sequence by `n` gives a divergent series at 1, contradicting `hasZTransform_intCast_mul` at line 169.

There is a second boundary case: `x(n)=1/(|n|+1)²` has convergence set exactly the unit circle. It is nonempty, but both radii equal 1, contradicting the strict-radius field of `TauCeti.HasLaurentSeriesOnAnnulus` in `TauCeti/Analysis/Complex/Laurent/Series.lean`, line 88. Putting the causal example on the axis `n₂=0` also refutes the two-dimensional holomorphy claim at line 390. Keep the full absolute-convergence set, distinguish its interior, and state holomorphy and termwise differentiation on that interior. Require a nonempty interior for the annulus-expansion theorem. Apply the distinction throughout the Summary, §§1.2–1.3, §2.2 and §§5.2–5.3; a complete Reinhardt domain in delay coordinates also requires adjoining the coordinate axes, which inversion of nonzero coordinates alone does not supply.

## R02 (P1) — An improper rational function need not be a unilateral transform.

`exists_hasZTransform_rational` in `TauCetiRoadmap/ZTransformInOneAndTwoDimensions/Suggested.lean`, line 292, cannot hold for `B=X`, `A=1`. It demands a causal sequence with transform `z` at every nonzero `z`. A causal transform converging somewhere tends to its finite initial value at infinity, as the file itself states at line 189; `z` does not. Add the properness condition `degree B ≤ degree A` to the causal assertion. Preserve the general rational case separately by allowing finitely many negative indices, with the polynomial part represented by shifted impulses. Make the same distinction in README §4.1, line 307.

## R03 (P1) — The recurrence identity omits the initial forcing terms.

The formula in `TauCetiRoadmap/ZTransformInOneAndTwoDimensions/Suggested.lean`, lines 299–306, includes values of `g` that the recurrence never constrains. Set `d=1`, `a(0)=1`, `a(1)=0`, `x=0`, `g=δ₀`, and `z=2`. The recurrence says `0=g(n+1)=0`, and both transforms converge, but the displayed identity becomes `0=1`. Subtract `∑_{j<d} g(j) z^(−j)` from its right-hand side. This also makes README §4.2's second Check consistent with the formula.

## R04 (P1) — The zero numerator is incorrectly treated as having every denominator pole.

The disjunction `B = 0 ∨ …` in `TauCetiRoadmap/ZTransformInOneAndTwoDimensions/Suggested.lean`, line 315, makes the zero system unstable. Take `x=0`, `B=0`, `A=X−2`. Its transform hypothesis holds and every convolution is zero, so the left side is true; the right side requires `2<1`. Use `B ≠ 0` together with the strict multiplicity comparison, or use an order taking the value infinity for the zero polynomial. Mathlib's `analyticOrderNatAt` sends infinite order to zero (`Mathlib/Analysis/Analytic/Order.lean`, line 62), so its zero case cannot supply cancellation automatically. The denominator-only stability sentence in README Conventions, lines 85–87, likewise needs the cancellation/no-common-zero qualification used by the actual theorem.

## R05 (P1) — The final-value theorem allows an empty convergence region.

The hypotheses of `tendsto_finalValue` in `TauCetiRoadmap/ZTransformInOneAndTwoDimensions/Suggested.lean`, lines 196–199, can be vacuous. Take `x(n)=n!` and `F=0`. No nonzero `z` gives a summable transform, so `hXF` holds, and `F` is analytic on the required set; the conclusion nevertheless says `n! → 0`. Require convergence at some point, as the initial-value theorem already does. The same hypothesis is needed for the claimed extension at infinity with value `x(0)` in README §1.3, lines 145–146, and in Conventions: here the total transform is zero away from 0, whereas `x(0)=1`.

## R06 (P1) — Bilateral advance has no initial-data correction.

The bilateral rule in `TauCetiRoadmap/ZTransformInOneAndTwoDimensions/README.md`, lines 183–185, disagrees with its own bilateral shift rule. For `x=δ₋₁`, advance by 1 gives `δ₋₂`; at `z=2` its transform is 4. The stated formula gives `2(2−2)=0`. Replace it by `Z[x(n+k)](z)=z^k X(z)`. The initial-data correction belongs to the unilateral rule, whose Lean signature at line 151 has the appropriate form. Oppenheim–Schafer §3.4.2, p. 125, gives the bilateral shift for every integer shift.

## R07 (P1) — Linearity does not give an equivalence of convergence without additional hypotheses.

README §2.1, line 182, asks for “linearity as an equivalence of convergence.” With `x(n)=1` for `n≥0`, `y=−x`, and both scalar coefficients equal to 1, neither input converges at `z=1`, but their sum is zero and converges. State the forward implication on the intersection of the convergence regions; any converse must specify additional hypotheses, such as convergence of one summand and a nonzero coefficient for the other. Oppenheim–Schafer §3.4.1, pp. 124–125, explicitly allows cancellation to enlarge that intersection.

## R08 (P2) — The Jury table and the stated quartic rows use incompatible normalizations.

An implementer cannot identify the rows in the general definition with those used in the quartic criterion. In `TauCetiRoadmap/ZTransformInOneAndTwoDimensions/README.md`, lines 373–384, the determinant formula sends the leading-first row of `p=X⁴` to `(-1,0,0,0)`, while the specified quartic third row is `(1,0,0,0)`. At the next step `1/r₀=−1`, contradicting the assertion that this factor is positive. Use a consistent convention: for example, the unnormalized Schur row `b_k=r₀r_k−r_Nr_(N−k)` for `0≤k<N` gives exactly the displayed quartic rows. Describe a division by `r₀` only as a separate normalization, with its nonvanishing and positivity hypotheses.

## R09 (P2) — Residue inversion needs the meromorphic continuation rather than the total sum outside convergence.

`eq_sum_residue` in `TauCetiRoadmap/ZTransformInOneAndTwoDimensions/Suggested.lean`, lines 238–245, does not apply to the unit-step example it is meant to prove. The total sum for the unit step is zero on `0<|z|≤1` and equals `z/(z−1)` on `|z|>1`; it is not meromorphic across the unit circle in the closed disc of radius 2. The rational continuation is meromorphic there and gives residue 1 at 1, as README §3.2 and the worked example require. Introduce a meromorphic function `F` agreeing with the transform on the integration circle or its annulus, and take residues of `F(z) z^(n−1)`. Do not require the total `tsum` function to be that continuation.

## R10 (P2) — The residue support hypothesis includes zeros and the identically zero function.

The condition at `TauCetiRoadmap/ZTransformInOneAndTwoDimensions/Suggested.lean`, line 243, uses `meromorphicOrderAt … ≠ 0`, which is not the condition of being a pole. For the zero sequence the order is infinity at every point, so no finite `S` can satisfy it. A holomorphic factor `z−2` also has nonzero order at 2 despite having no pole. This is stronger than README §3.2's finite-pole hypothesis and needlessly excludes basic examples. Require negative order instead. The pinned `TauCeti/Analysis/Contour/Residue/Theorem.lean`, line 324, already provides the residue theorem with that sharper condition; Mathlib's zero-germ convention is in `Mathlib/Analysis/Meromorphic/Order.lean`, lines 50–67.

## R11 (P2) — The matrix-stability supplier covers real matrices, while this roadmap uses complex matrices.

README §4.4, lines 355–357, cannot apply its cited definition to the complex matrices introduced in §4.3. `TauCetiRoadmap/LinearSystemsAndControl/README.md`, §5.1, lines 469–473, defines Schur stability for `Matrix n n ℝ` using its complexification; its Lean definition likewise has a real matrix argument and is not named `Matrix.IsSchurStable`. A one-state matrix with entry `i/2` is admitted here but is not in that supplier's domain. Add the general complex-matrix definition and the real-complexification comparison as a new section at the end of that supplier's Layer 5, then cite it; retain the complex generality of this roadmap.

## R12 (P2) — Another open roadmap already owns the Schur–Cohn definitions and reduction theorem.

The same construction would be implemented twice. Pull request #4688, `TauCetiRoadmap/RouthHurwitzAndStablePolynomials/README.md`, §§4.1–4.2, lines 367–401, defines Schur-stable polynomials, the conjugate reciprocal and the identical reduction, and states the same equivalence for positive degree. This roadmap declares those objects again in `Suggested.lean`, lines 279–287 and 320, and claims ownership in README §4.5. Use one earlier owner and cite its §§4.1–4.2, arranging the merge order accordingly; keep the Jury-table extension here. The other roadmap explicitly leaves the general Jury table outside its scope, so that extension is not the overlap.

## R13 (P2) — The statable state-space transfer-series headline is absent from the acceptance test.

README §4.3, lines 336–341, and the Summary promise the resolvent transfer function and its Markov-parameter series, but `Suggested.lean` contains no corresponding theorem and names no missing carrier. The following signature elaborates against this file's pinned imports, with only its admitted proof warning:

```lean
theorem transferSeriesProbe {ι μ ν : Type*} [Fintype ι] [DecidableEq ι]
    [Fintype μ] [Fintype ν] (A : Matrix ι ι ℂ) (B : Matrix ι μ ℂ)
    (C : Matrix ν ι ℂ) (D : Matrix ν μ ℂ) (z : ℂ)
    (hz : spectralRadius ℂ A < (‖z‖₊ : ℝ≥0∞)) :
    C * (z • (1 : Matrix ι ι ℂ) - A)⁻¹ * B + D =
      D + ∑' k : ℕ, z ^ (-(k + 1 : ℤ)) • (C * A ^ k * B) := by
  sorry
```

State the headline on these native carriers, with a simple transfer-function definition if useful. The module's statement that prose corollaries are not part of an exhaustive acceptance test does not explain this omission.

## R14 (P2) — The two-sided geometric Check has the wrong negative-index exponent.

The annulus asserted in README §1.2, lines 133–135, does not belong to its sequence. For `n=−m<0`, the specified term `3^(−n) z^(−n)` is `(3z)^m`, so the outer radius is `1/3`, not 3. At `|z|=5/2` the positive tail converges but the negative tail has terms `(15/2)^m`, although the proposed annulus includes that point. For the intended annulus use `3^n` on negative indices; similarly use `2^n` in the second example if its intended radii are 3 and 2.

## R15 (P2) — The total transform at zero is the zeroth coefficient, not always zero.

README Conventions, lines 54–56, and `Suggested.lean`, lines 18–19, describe the wrong total function. With the actual definition, every nonzero-index term vanishes at zero, but the zeroth term uses `0^0=1`; thus `bilateralZTransform δ₀ 0=1`. This equality was also proved by `simp [bilateralZTransform]` in a separate elaboration. Say that the non-summable value is zero and that the value at zero is `x(0)`, while the convergence predicate excludes zero. The splitting equivalence in README §1.1, lines 105–107, must retain `z≠0`: at zero both restricted families are summable even for `x=δ₀`, but `ZTransformConvergent x 0` is false.

## R16 (P2) — Parseval does not extend verbatim to an arbitrary complex Banach space.

The blanket extension in README Conventions, lines 49–50, includes §3.3's norm-square Parseval identity. In `E=ℂ²` with the maximum norm, let `x(0)=(1,0)`, `x(1)=(0,1)`, and all other coefficients vanish. The coefficient-side squared-norm sum is 2, while `X(e^{it})=(1,e^(−it))` has norm 1 for every `t`, giving normalized integral 1. Require a Hilbert-space structure for this Parseval extension. State the Banach-valued linear and analytic results separately; multiplication and convolution also need an appropriate bilinear operation.

## R17 (P2) — The formal Shanks theorem assumes convergence on the whole exterior bidisc in advance.

The hypothesis `hh` in `Suggested.lean`, lines 462–464, is stronger than README §7.2's hypothesis of being a first-quadrant rational filter. Take `B=1`, `A=1−2w₁`, with impulse response `h(n₁,0)=2^n₁` for `n₁≥0`. The denominator has nonzero constant term, there are no common zeros, and the transform is rational for `|z₁|>2`; it is a legitimate unstable filter covered by the README. At `z=(3/2,2)`, however, the terms `(4/3)^n₁` diverge, so `hh` excludes it. Require first-quadrant support and agreement with the rational function on a sufficiently large exterior bidisc, as §7.1 supplies, rather than convergence for every `|zᵢ|>1`.

## R18 (P2) — The probability comparison uses the wrong character and leaves the distribution unidentified.

The equality claimed in README §1.4, lines 164–168, does not hold for an arbitrary random variable `X` and an unrelated sequence `p`. It also identifies the probability generating function with evaluation at the “identity character.” In the cited Mathlib pull request #43229, `Mathlib/Probability/Moments/PGF.lean`, definition `ProbabilityTheory.pgf`, uses `AddChar.pow t`, namely `n ↦ t^n`. The identity element of the character group is constantly 1; for `X≡1` and `t=1/2` it gives 1 whereas the PGF is `1/2`. Specify that `p(n)=μ(X=n)`, with the probability-measure and measurability hypotheses, and use the exponential character. The identity map `n↦n` is not such an additive-to-multiplicative character either.

## R19 (P2) — The conjugate-reciprocal evaluation formula needs a nonzero argument.

The docstring of `conjReciprocal` in `Suggested.lean`, lines 281–282, states its evaluation identity without excluding zero. For `p=X`, the defined conjugate reciprocal is 1, so its value at zero is 1; the displayed expression evaluates to `0·conj(p(0))=0` under Lean's total division. Add `z≠0` to that identity. The polynomial definition itself can stay.

## R20 (P2) — The two-dimensional negative control computes the wrong integrand.

The Check in README §6.3, lines 477–479, correctly recovers `δ₁₀(1,0)=1`, but its proposed erroneous-exponent calculation is false. Replacing `nᵢ−1` by `nᵢ` gives `z₁⁻¹·z₁¹·z₂⁰=1`, not `z₁⁻²z₂⁻¹`. The double contour integral is still zero, so the negative control remains useful. Replace only the claimed wrong integrand by 1.

## R21 (P2) — The partial-fraction inversion rule changes when the expanded function is divided by z.

README §4.1, lines 309–312, permits expansion of either `B/(zA)` or `B/A` but gives the same coefficient formula for both. For `X(z)=1/(z−2)`, the coefficient of its simple-pole term is 1, yet the causal inverse has `x(0)=0`, `x(1)=1`; the stated contribution `2^n u(n)` instead starts at 1 and has transform `z/(z−2)`. Specify that the displayed binomial formulas apply to partial fractions of `X(z)/z`, including its polynomial part. If expanding `X(z)` directly, use the corresponding one-step-shifted coefficient formula.

## R22 (P2) — The general Jury criterion needs positive polynomial degree.

The criterion in README §4.5, lines 375–377, is stated for `a_n>0` without `n≥1`. For `p=1`, Schur stability is true because there are no roots, and `p(1)>0` and `p(−1)>0` both hold. But its required inequality is `|a₀|<a_n`, namely `1<1`. State the criterion for positive degree and keep nonzero constants as a separate base case.

## C01 — Two admitted declarations only unpack the definitions.

`HasZTransform.bilateralZTransform_eq` at `Suggested.lean`, line 74, closes with `exact h.2.2`. `hasSum_laurent2D` at line 395 closes with `exact hz.choose_spec.2.2.1.hasSum`; in particular it does not state the general holomorphic Laurent-expansion theorem promised by §5.3. Mark these as sanity checks or move them to README Checks. They do not substitute for the expansion and uniqueness headlines.

## C02 — Two state-space library names do not resolve at the pin.

The names in README §4.3 and the supplier list, lines 343 and 594, should be `spectralRadius`, not `spectrum.spectralRadius`, and an actual determinant/characteristic-polynomial identity rather than `Matrix.det_smul_sub`. The pertinent pinned declarations are `spectralRadius` in `Mathlib/Analysis/Normed/Algebra/Spectrum.lean`, line 78, and `Matrix.eval_charpoly` in `Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean`, line 149.

## C03 — The target-to-source pointers need precise internal locators.

The references give Oppenheim–Schafer's whole Chapter 3 and otherwise mostly entire books or articles; the sampled sections have no theorem, equation or printed-page pointers of their own. Add those locators at the relevant targets. Verified examples are Oppenheim–Schafer §3.3.1, Eq. (3.36), p. 116, for circle inversion; §3.4.2, p. 125, for bilateral shifts; §3.4.7, p. 130, for convolution; and §3.6, Eqs. (3.75)–(3.78), pp. 136–137, for unilateral initial terms and recurrences. This does not certify the unavailable stability sources.

## C04 — The stated Goodman example does not witness the necessity of the common-zero hypothesis.

README §7.2, lines 504–506, proposes an impulse response that is not absolutely summable and whose denominator vanishes on the torus. Both sides of the proposed stability equivalence are then false, so that example does not refute the equivalence without the hypothesis. A direct necessity check is `B=A=1−w₁`: its response is `δ₀₀` and is stable, while `A(1,w₂)=0`. Keep the Goodman example for the distinction between square summability and absolute summability, and use the cancellation example for this logical role.

## C05 — The downstream description attributes a discrete-time Fourier transform to a roadmap that excludes it.

README lines 536–537 refer to SamplingAndDiscreteFourierAnalysis's discrete-time Fourier transform. That roadmap's scope, `TauCetiRoadmap/SamplingAndDiscreteFourierAnalysis/README.md`, lines 656–660, excludes the infinite-sequence DTFT and Z-transform. Say that the Fourier bridge connects to its convolution theory on `ℤ` instead.

## N01 — Replace pull-request process wording with a timeless bibliographic pointer.

README lines 57–61, 168 and 571–572 can identify the probability-generating-function development and retain its link without a pull-request number or conditional merge narrative.

## N02 — Move the local instance out of the Fourier theorem's conclusion.

At `Suggested.lean`, line 251, give the positive-period fact as an instance binder or named instance rather than a `haveI` inside the displayed equality.

## Questions for the author

- In §7.1, which hypotheses on forcing and boundary data make every claimed quarter-plane recursion solution rational? The recursion has not been defined precisely enough to distinguish arbitrary forcing from rational or finitely supported forcing, and the cited multidimensional texts were unavailable for verification.

## Verified sound

Here `δ_k` denotes the impulse at index `k`, `u` the causal unit step, `q(n)=(n+1)^(−2)` on `ℕ`, and `F` the transform where it converges. The table records computations, including failures; a passing instance is not a proof of the universal target. All 68 Lean declarations have a row, with additional rows for prose-only claims and Checks.

| statement | instances tried | computed left side | computed right side | result/change |
|---|---|---|---|---|
| zeroExtend | x(n)=n+1; n=−1,0 | 0,1 | zero extension: 0,1 | agrees |
| HasZTransform | δ₁; z=2,0; w=1/2 | true,false | sum=1/2; nonzero condition fails at 0 | agrees |
| bilateralZTransform | δ₀ at 0; δ₁ at 2 | 1;1/2 | claimed zero at 0; expected 1/2 | R15 |
| unilateralZTransform | x(n)=2^n; z=3 | ∑(2/3)^n=3 | 3/(3−2)=3 | agrees |
| ZTransformConvergent | u at z=2,1 | true,false | ∑2^(−n)=2; ∑1 diverges | agrees |
| zROC | q; z=1,1/2 | 1 included; 1/2 excluded | π²/6; terms 2^n/(n+1)² unbounded | boundary retained |
| innerRadius | q; x(n)=2^n | 1;2 | inverse scalar-series radii: 1;2 | agrees |
| outerRadius | x(n)=(1/2)^abs(n) | 2 | negative tail ∑(z/2)^m | agrees |
| HasZTransform.bilateralZTransform_eq | δ₁,z=2,w=1/2 | 1/2 | h.2.2 gives 1/2 | C01: one tactic |
| hasZTransform_zeroExtend_iff | x(n)=2^n,z=3 | true; sum=3 | true; natural-index sum=3 | agrees |
| zTransformConvergent_iff_norm | u; z=2,−2 | true; value 2 | true; value 2/3 | convergence, not value, agrees |
| mem_zROC_iff | q;z=1 | true; sum π²/6 | false: 1<1 | R01 |
| mem_zROC_zeroExtend_iff | q;z=1 | true | false: radius 1<1 | R01 |
| analyticOnNhd_bilateralZTransform | q;z approaches 1 from inside | value at 1: π²/6 | values inside: 0 | R01: discontinuity |
| hasLaurentSeriesOnAnnulus_bilateralZTransform | x(n)=1/(abs(n)+1)² | ROC=unit circle; nonempty | required radii inequality: 1<1 | R01 |
| deriv_bilateralZTransform | δ₁;z=2 | derivative of z⁻¹: −1/4 | single summand: −1/4 | interior agrees; R01 restricts domain |
| bilateralZTransform_delta | δ₀;z=2 | sum=1 | proposed value=1 | agrees |
| hasZTransform_geometric | a=2,z=3 | ∑(2/3)^n=3 | 3/(3−2)=3 | agrees |
| hasZTransform_unitStep | z=2 | ∑2^(−n)=2 | 2/(2−1)=2 | agrees |
| hasZTransform_natCast_mul_geometric | a=1,z=2 | ∑n/2^n=2 | 2/(2−1)²=2 | agrees |
| hasZTransform_anticausal_geometric | a=2,z=1 | −∑_{m≥1}2^(−m)=−1 | 1/(1−2)=−1 | agrees |
| hasZTransform_shift | δ₀;k=1;z=2 | transform δ₁=1/2 | 2^(−1)·1=1/2 | agrees |
| hasZTransform_advance | x(n)=n;k=1;z=2 | ∑(n+1)/2^n=4 | 2(2−0)=4 | agrees |
| hasZTransform_modulation | δ₁;a=3;z=2 | 3/2 | F(2/3)=3/2 | agrees |
| hasZTransform_reversal | δ₁;z=2 | transform δ₋₁=2 | F(1/2)=2 | agrees |
| hasZTransform_intCast_mul | q;z=1 | ∑n/(n+1)² diverges | HasZTransform requires summability | R01 |
| hasZTransform_accumulation | δ₀;z=2 | transform u=2 | 2/(2−1)·1=2 | agrees |
| hasZTransform_addRingConvolution | δ₁ and δ₁;z=2 | transform δ₂=1/4 | (1/2)(1/2)=1/4 | agrees; convolution exists |
| tendsto_unilateralZTransform_cocompact | x(n)=2^n | limit z/(z−2)=1 | x(0)=1 | agrees |
| tendsto_finalValue | x(n)=n!;F=0 | no finite limit | predicted limit F(1)=0 | R05; compatibility vacuous |
| eq_circleLaurentCoeff_neg | δ₁;n=1;r=2 | x(1)=1 | Laurent coefficient at −1:1 | agrees |
| eq_circleIntegral | δ₁;n=1;r=2 | 1 | (2πi)⁻¹∮z⁻¹=1 | agrees |
| eq_of_bilateralZTransform_eqOn | δ₀ versus δ₁;r=2 | sequences unequal | at z=2, values 1 and 1/2 | hypothesis excludes unequal pair |
| eq_of_unilateralZTransform_eqOn | δ₀ versus δ₁;r=2 | sequences unequal | at z=2, values 1 and 1/2 | hypothesis excludes unequal pair |
| eq_sum_residue | u;n=0;r=2; continuation z/(z−1) | x(0)=1 | residue of 1/(z−1):1 | R09: total-sum hypothesis fails |
| eq_sum_residue: pole support | x=0; any positive r | zero integrand; residue sum=0 | order=infinity everywhere; finite support impossible | R10 |
| eq_fourierCoeff_comp_toCircle | δ₁;unit circle | x(1)=1 | coefficient −1 of exp(−it):1 | agrees; coefficient +1 is 0 |
| hasSum_parseval | δ₁;r=2 | weighted square sum=1/4 | average norm-square=1/4 | agrees |
| SatisfiesRecurrence | d=1;a=(1,−2);g=0;x(n)=2^n | at n=0:2−2=0 | g(1)=0 | agrees |
| IsBIBOStable | h=δ₀; then h=u;input=1 | δ₀ outputs 1; u convolution diverges | stable true; stable false | nonexample excluded |
| IsSchurStablePoly | p=1,0,X−1/2,X−2 | true,false,true,false | no roots; root 2; root 1/2; root 2 | agrees |
| conjReciprocal | p=X;z=0 | p*=1; value 1 | docstring evaluation expression:0 | R19 |
| schurCohnReduce | p=X−1/2; p=X | 3/4;1 | numerators (3/4)X;X, divided by X | agrees; R12 ownership |
| exists_hasZTransform_rational | B=X;A=1 | required F(z)=z, unbounded at infinity | causal convergent F has finite limit x(0) | R02 |
| unilateralZTransform_recurrence | d=1;a=(1,0);x=0;g=δ₀;z=2 | 0 | 1+0=1 | R03 |
| isBIBOStable_iff_poles_in_unitDisc | x=0;B=0;A=X−2 | stable:true | root condition:2<1,false | R04 |
| isSchurStablePoly_iff_schurCohnReduce | p=X−1/2; then X−2 | true;false | 1/2<1 and stable 3/4; 2<1 false | agrees; R12 ownership |
| isSchurStablePoly_quadratic_iff | b=0;c=−1/4; then c=1 | roots ±1/2 stable; ±i unstable | 1/4<1 and 0<3/4; 1<1 false | agrees |
| isSchurStablePoly_cubic_iff | a=b=c=0 | X³ roots 0; stable | 0<1;1>0;1>0;0<1 | agrees |
| isSchurStablePoly_quartic_iff | a=b=c=d=0 | X⁴ roots 0; stable | b₀=1,b₁=b₂=b₃=0; all inequalities true | agrees; R08 concerns general rows |
| Has2DZTransform | δ₀₀;z=(2,3),(0,3) | true at (2,3); false at (0,3) | sum1; coordinate nonzero fails | agrees |
| bilateral2DZTransform | δ₁₀;z=(2,3) | 1/2 | 2⁻¹·3⁰=1/2 | agrees |
| zROC2D | first-quadrant constant1 | (2,3) included; (1,3) excluded | sum3; first-coordinate ∑1 diverges | agrees |
| zeroExtend2D | first-quadrant impulse | values at (0,0),(-1,0):1,0 | required extension:1,0 | agrees |
| mem_zROC2D_iff_norm | product u⊗u;z=(2,3),(-2,3) | true; transform3 | true; transform1 | convergence invariant |
| logConvex_zROC2D | diagonal1;z=(2,1),w=(1,2);t=1/2 | product moduli at endpoints:2,2 | v=(√2,√2), product2; sum2 | agrees |
| analyticOnNhd_bilateral2DZTransform | q on axis n₂=0;z=(1,2) | value π²/6 | nearby \|z₁\|<1 values0 | R01 |
| hasSum_laurent2D | δ₀₀;z=(2,3) | sum1 | defined transform1 | C01: one tactic |
| bilateral2DZTransform_separable | u⊗u;z=(2,3) | double sum3 | 2·(3/2)=3 | agrees |
| has2DZTransform_shift | δ₀₀;k=(1,0);z=(2,3) | transform δ₁₀=1/2 | 2⁻¹·3⁰·1=1/2 | agrees |
| has2DZTransform_addRingConvolution | δ₁₀ and δ₀₁;z=(2,3) | transform δ₁₁=1/6 | (1/2)(1/3)=1/6 | agrees; convolution exists |
| eq_contourIntegral2D | δ₁₀;n=(1,0);r=(2,3) | x(1,0)=1 | integrand z₁⁻¹z₂⁻¹; normalized integral1 | agrees |
| hasSum_parseval2D | δ₀₀;unit torus | square sum1 | average norm-square1 | agrees |
| Is2DBIBOStable | δ₀₀; then first-quadrant1;input1 | output1; then divergent convolution | stable true;stable false | nonexample excluded |
| summable_norm_iff_is2DBIBOStable | δ₀₀; then first-quadrant1 | norm sum1; norm sum divergent | stable true;stable false | both directions witnessed |
| delayEval | A=1−w₁−w₂;z=(2,4) | 1/4 | 1−1/2−1/4=1/4 | agrees |
| is2DBIBOStable_iff_shanks | B=1;A=1−2w₁;h(n,0)=2^n | unstable; denominator zero at (1/2,0) | hh fails: at (3/2,2), terms (4/3)^n | R17: advertised case excluded |
| huang_criterion | A=1−w₁/4−w₂/4; then 1−w₁w₂ | nonzero: modulus≥1/2; zero at (1,1) | both tests true; boundary test false | agrees in positive/negative cases |
| goodman_criterion | A=1−2w₁ | closed-bidisc zero at (1/2,1) | torus nonzero; slice w₂=1 has zero | both sides false; slice essential |
| 1.1 splitting at zero | δ₀;z=0 | convergence predicate:false | both tails summable; sums1 and0 | R15: retain z≠0 |
| 1.2 geometric two-sided Check | positive2^n; negative3^(−n);r=5/2 | negative tail terms (15/2)^m diverge | claimed 2<5/2<3 true | R14 |
| 1.3 extension at infinity | x(n)=n! | total transform away from0:0 | required extension value x(0)=1 | R05 |
| 1.4 trigonometric pairs | r=1/2;ω=π/2;z=2 | cosine sum16/17; sine sum4/17 | even geometric1/(1+1/16); quarter thereof | agrees |
| 1.4 probability comparison | X≡1;p=δ₁;t=1/2 | PGF=1/2 | identity character expectation1 | R18 |
| 2.1 linearity equivalence | u and −u;z=1 | sum sequence0 converges | each input divergent | R07 |
| 2.1 bilateral advance | δ₋₁;k=1;z=2 | transform δ₋₂=4 | 2(2−2)=0 | R06 |
| 2.1 conjugation/argument scaling | x=iδ₁;z=2;a=3 | conjugated transform −i/2; modulation3i/2 | conj(F(2))=−i/2;F(2/3)=3i/2 | agrees |
| 2.2 finite difference | x=δ₀;z=2 | F(δ₀−δ₁)=1/2 | (1−1/2)F(x)=1/2 | agrees |
| 2.2 alternating accumulation | x(n)=(−1)^n;z=2 | partial sums1,0,1,0; transform4/3 | 2·F(x)=2·(2/3)=4/3 | agrees |
| 3.2 repeated-pole residue | F=z/(z−1/2)²;n=1 | x(1)=1 | residue of z/(z−1/2)²:1 | agrees for continuation |
| 3.3 Banach-space extension | ℂ² maximum norm;x₀=(1,0),x₁=(0,1) | sum squared norms2 | unit-circle norm identically1; average1 | R16 |
| 4.1 worked rational inverse | F=z/((z−1)(z−2));n=0,1,2 | coefficients0,1,3 | 2^n−1:0,1,3 | agrees |
| 4.1 simple-pole inversion | F=1/(z−2) | actual coefficients x₀=0,x₁=1 | stated contribution 2^n:x₀=1,x₁=2 | R21 |
| 4.2 Fibonacci | x₀=0,x₁=1;z=2 | sum0+1/2+1/4+2/8+…=2 | 2/(4−2−1)=2 | agrees |
| 4.3 transfer series | A=1/2;B=C=1;D=0;z=2 | resolvent1/(2−1/2)=2/3 | ∑_{k≥1}(1/2)^(k−1)2^(−k)=2/3 | R13: signature missing |
| 4.3 zero-state system | state index empty | H=D | all Markov parameters0; series D | agrees |
| 4.4 minimal realization supplier | one-state A=i/2 | complex spectrum {i/2}; modulus1/2 | supplier argument must be real matrix | R11: carrier mismatch |
| 4.4 cancelled pole | B=z−2;A=(z−2)(z−1/2) | only pole1/2; stable | multiplicity at2 cancels; norm1/2<1 | agrees for nonzero B |
| 4.5 general Jury row | p=X⁴;leading row(1,0,0,0,0) | formula third row(−1,0,0,0) | claimed quartic row(1,0,0,0) | R08 |
| 4.5 Jury degree zero | p=1;n=0 | Schur stable:true | required 1<1:false | R22 |
| 5.2 complete delay domain | x=δ₀₀ | inverted zROC excludes both axes | complete domain must include (0,0) | R01: adjoin axes |
| 5.2 non-log-convex example | moduli(1/2,4),(4,1/2) | each has a coordinate<1 | midpoint moduli(√2,√2):neither<1 | agrees |
| 5.3 general Laurent expansion | f=z₁⁻¹+2z₂⁻¹;z=(2,4) | f=1 | coefficients a₋₁,₀=1,a₀,₋₁=2; sum1 | simple case agrees; source unverified |
| 6.1 two-dimensional modulation/reversal | δ₁₀;a=(3,1);z=(2,3) | modulation3/2; first reversal2 | F(2/3,3)=3/2;F(1/2,3)=2 | agrees |
| 6.3 general-torus Parseval | δ₁₀;r=(2,3) | weighted norm-square1/4 | average norm-square1/4 | agrees |
| 6.3 erroneous-exponent Check | δ₁₀;n=(1,0) | wrong-exponent integrand1; integral0 | claimed integrand z₁⁻²z₂⁻¹; integral0 | R20: integrand differs |
| 7.1 quarter-plane coefficients | A=1−w₁−w₂;B=1 | h₀₀=1,h₁₀=h₀₁=1,h₁₁=2 | binomial coefficients1,1,1,2 | agrees; at z=(4,4), sum2 |
| 7.1 common nonremovable zero | F=(1−w₁)/(2−w₁−w₂);near(1,1) | along w₂=1:value1 | along w₁=1:value0 | nonremovable; summability not certified |
| 7.2 stable example | B=1;A=1−w₁/4−w₂/4 | impulse norm sum ∑(1/2)^k=2 | denominator modulus≥1/2 on bidisc | agrees |
| 7.2 unstable example | B=1;A=1−w₁/2−w₂/2 | each diagonal coefficient sum1; total divergent | denominator zero at (1,1) | agrees |
| 7.2 common-zero necessity | B=A=1−w₁ | h=δ₀₀; norm sum1; stable | A(1,w₂)=0 | C04: actual counterexample |
| 7.2 separable stability | B=1;A=(1−aw₁)(1−bw₂);a=b=1/2 | norm sum4 | both root moduli2>1 in delay coordinates | agrees |

- Source sample: all 15 requested targets examined; readable source passages for seven (1.3, 2.1, 2.2, 2.3, 3.1, 4.1, 4.2), with the remaining eight listed below; no unavailable text was treated as verified.
- Oppenheim–Schafer locators opened: §3.1, Eqs. (3.2), (3.6)–(3.8), pp. 99–102; Examples 3.1–3.2, pp. 103–104; §3.3.1, Eq. (3.36), p. 116; §3.3.2, pp. 116–122; §§3.4.1–3.4.7, pp. 124–130; §3.6, pp. 135–137. These support individual clauses, not every generalization in those seven targets.
- Pinned inputs opened include Mathlib `FormalMultilinearSeries.ofScalars` (Analysis/Analytic/OfScalars.lean:42), its radius (Analysis/Analytic/ConvergenceRadius.lean:109), `analyticOrderNatAt` (Analysis/Analytic/Order.lean:62), `meromorphicOrderAt` (Analysis/Meromorphic/Order.lean:50), Fourier Parseval (Analysis/Fourier/AddCircle.lean:444), recurrence construction (Algebra/LinearRecurrence.lean:73), partial fractions (Algebra/Polynomial/PartialFractions.lean:263,339), and `Matrix.eval_charpoly` (LinearAlgebra/Matrix/Charpoly/Basic.lean:149).
- Pinned Tau Ceti inputs opened include Laurent coefficients (Analysis/Complex/Laurent/Basic.lean:48), annulus structure (Analysis/Complex/Laurent/Series.lean:88), the sharp residue theorem (Analysis/Contour/Residue/Theorem.lean:324), polydisc Cauchy/analyticity results (Analysis/Complex/CauchyIntegralPolydisc.lean:168,308,345), convolution existence (Analysis/Normed/Lp/DiscreteConvolution.lean:79), Rouché (Analysis/Complex/Conformal/Rouche.lean:278), and PGF (Probability/GeneratingFunction.lean:124); paths are relative to their named libraries.
- All 68 elaborated declaration types were compared with the prose; no section binder disappeared. All 49 admitted theorems received a one-tactic probe; the two definitional successes are C01, with the second confirmed in a separate direct probe. The transfer-series signature and the total value at zero also elaborated.
- The targeted build passed; direct `lake env lean` elaboration passed with only `sorry` warnings. Dependency, section and supplier-gap checks had no reported failures. Both reported textual issues are real form issues, recorded as N01–N02; no failed check was set aside.
- New folder: no removed base sections or fingerprint changes, no outside-folder diff, correct `core = true`, and unchanged review worktree. The title and description describe this head's added scope; no independent description correction was found.
- Filed text: none found.

The section-level supplier citations resolve as follows. The last two rows additionally cover the explicit ownership/consumer citations outside Needs paragraphs.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | SamplingAndDiscreteFourierAnalysis §4.1 | yes, main README:322–346 | yes | Complex sequences on ℤ; existence and boundedness for every bounded input iff absolute summability. |
| 4.4 | LinearSystemsAndControl §5.1 | yes, main README:469–505 | no, not for complex matrices | R11; supplied carrier is a real matrix and its complexification. |
| 7.2 | SamplingAndDiscreteFourierAnalysis §4.1 | yes, main README:322–346 | yes, as the stated one-dimensional model | The product-index extension is owned here, not falsely attributed to the supplier. |
| Scope / downstream | SamplingAndDiscreteFourierAnalysis §4.2 | yes, main README:348 onward | yes | Norm/gain of the ℤ convolution operator; C05 concerns the different DTFT attribution. |
| Scope / 4.3 | MinimalRealizationsOfLinearSystems §3.4 | yes, main README:469 onward | yes, for formal rational generating series | Analytic resolvent and pole statements are explicitly outside that supplier's scope. |

Dependency-check output:

```text
depcheck: 179 roadmaps, 1066 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against 6a8afe17b874 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The headline inventory from the Summary is: convergence geometry and analytic Laurent representation; operational/convolution and initial/final-value theorems; circle/residue inversion, uniqueness and Fourier Parseval; rational inversion, recurrence solutions, state-space transfer functions and causal pole stability; Schur–Cohn/Jury criteria; two-dimensional convergence, inversion and Parseval; quarter-plane rationality and Shanks–Huang–Goodman stability. Native signatures cover most named transform headlines; R13 records the independently probed omission, and C01 distinguishes a definitional sum from the general Laurent-expansion target.

Downstream use: causal rational BIBO criterion, 5 clauses: causal response → zeroExtend/§1.1; rational agreement outside the poles → §4.1/Lean line 310 hypothesis; cancellation → §4.4, defective zero case R04; bounded convolution → IsBIBOStable/§4.4 and SamplingAndDiscreteFourierAnalysis §4.1; open-unit-disc condition → §4.4 conclusion. For B=0,A=X−2 these providers give true on the system side and false on the encoded pole side.

Downstream use: state-space Markov-parameter expansion, 4 clauses: finite complex matrix carriers → Mathlib Matrix; inverse resolvent → Matrix inverse/README §4.3; spectral-radius domain → Mathlib spectralRadius/§4.3; equality with the Markov-parameter series → §4.3, absent in Suggested.lean (R13). The seven-line native signature above elaborates; the scalar example computes 2/3 on both sides.

Downstream use: first-quadrant rational-filter stability, 6 clauses: polynomial delay carrier → MvPolynomial/§7.1; nonzero constant denominator → §7.1/hA0; causal response and rational germ → §7.1, replaced by the stronger hh in Lean (R17); no common zeros → §7.2/hcop; bounded-input stability → §7.2/Is2DBIBOStable; zero-free closed bidisc → §7.2 conclusion. The unstable response 2^n on the first axis witnesses the mismatch in the third clause.

Overlap check: read RouthHurwitzAndStablePolynomials (#4688), SamplingAndDiscreteFourierAnalysis on main and at both open revisions (#9158 and #6810), the complete closest-roadmap lists; Schur stability/conjugate reciprocal/reduction belong to RouthHurwitzAndStablePolynomials §§4.1–4.2 (R12), and the one-dimensional BIBO criterion belongs to SamplingAndDiscreteFourierAnalysis §4.1. Also inspected MinimalRealizationsOfLinearSystems, LinearSystemsAndControl, GlobalHolomorphicFunctions and SeveralComplexVariablesDictionary for the named objects. Formal rational generating series remain with MinimalRealizationsOfLinearSystems; the analytic transform bridge is distinct. Searches by object in main, the available open heads, board packages and pinned libraries found no second whole Z-transform roadmap. No dropped cited id, conflicting revision of this folder or second copy was identified.

Source independence: 12 passages compared with 1 readable source, Oppenheim–Schafer; no copied prose found beyond formulas and standard terminology. It has the largest share of explicit internal bibliography locators, 1 of 1 (Chapter 3; whole-work references and article page spans are not internal target locators). Its contents were compared: its inversion-before-properties order differs from this roadmap, and §§2.1→2.3 and §§1.3→3.1 explain this roadmap's principal build dependencies. No one-to-one contents mapping was established. Wording and arrangement against Jury and Dudgeon–Mersereau remain unverified.

Research link: Oppenheim–Schafer (2010), §§3.5–3.6, uses Z-transforms for linear difference equations and discrete-time systems. The README's multidimensional endpoint is the rational stability theory of Shanks–Treitel–Justice (1972), Huang (1972) and Goodman (1977); those publications and venues were verified, but their full proofs were unavailable here.

Scope: mainstream mathematics — Complex analysis and mathematical systems theory: Oppenheim–Schafer (Pearson, 2010); Jury (Wiley, 1964/1974; Proceedings IEEE 66, 1978); Dudgeon–Mersereau (Prentice-Hall, 1984); Shanks–Treitel–Justice/Huang (IEEE Audio Electroacoustics 20, 1972); Goodman (IEEE Circuits Systems 24, 1977). Venues checked against publisher records, Crossref metadata and the readable text.

Scope evidence: the targets are transform identities, convergence, inversion and polynomial stability, not physical models or numerical implementations. The central notions and headlines are carried by the published works above. The author's stated prior work matches Umair Siddique's cited formalizations, but these are published in Springer LNCS 8558 (ITP 2014), pp. 483–498, and Journal of Applied Logics 5(4) (2018), pp. 875–906; no target was found resting solely on an unpublished personal manuscript. The lowest rung uses already formalized complex sums, scalar power-series radii, circle integrals and Laurent expansions. No maintainers' scope exception is needed.

## Not verifiable

- Sampled §§3.2, 4.3, 4.5, 5.1, 5.2, 6.1, 6.3 and 7.2: the requested source-level locator/hypothesis verification could not be completed from the available legal texts; mathematical and pinned-library checks are recorded above instead.
- Jury, Theory and Application of the z-Transform Method (1964): no legal full text returned by the source service; the bibliographic lookup reached a JSTOR book-review record, not the book.
- Jury, Inners and Stability of Dynamic Systems (1974): no legal full text returned; the lookup reached an inaccessible ASME review record.
- Shanks–Treitel–Justice (1972), DOI 10.1109/TAU.1972.1162358; Huang (1972), DOI 10.1109/TAU.1972.1162364; Goodman (1977), DOI 10.1109/TCS.1977.1084322: IEEE venue metadata verified, but the source service did not provide the article texts.
- Dudgeon–Mersereau (1984): no legal text returned by title lookup; neither the two-dimensional source statements nor its contents arrangement was certified.
- Jury (1978): the cited Berkeley institutional copy was refused as an unclassified host by the source service; its full text was not used.
- Siddique–Mahmoud–Tahar (2014): Springer DOI 10.1007/978-3-319-08970-6_31 is uncertified/paywalled; venue verified, detailed formalization claims not certified.
- Siddique–Mahmoud–Tahar (2018): official College Publications journal/issue metadata was available, but the source service refused that host; the claimed detailed theorem inventory was not certified.

## Source issues

- **Error** in oppenheim2010 at §3.1, p. 102, and §3.4.4, pp. 127–128: the source says absolute convergence on the unit circle ensures smooth Fourier derivatives, and multiplication by n preserves the ROC; it should restrict differentiation to the interior, with boundary convergence checked separately, as x(n)=1/(n+1)² demonstrates; affects a stated result.

## For the human reviewers

- Source wording and arrangement could be compared only against Oppenheim–Schafer. Jury and Dudgeon–Mersereau, which README lines 34–35 names as organizing references, remain unavailable; their source-independence checks need a legal copy.
- The two-dimensional headline at README §7.2 has verified IEEE publication metadata but unverified source hypotheses and locators. Shanks (1972), Huang (1972) and Goodman (1977) need source-text verification before final approval.
