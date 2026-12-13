# Review of MellinTransformOnWeightedSpaces (pull request #5745 at b1e548b)

**Verdict:** accepted

**Summary.** Accepted: every stated result survived recomputation (degenerate cases, signs, all numerical Checks), the suppliers resolve and state what is used, and `Suggested.lean` elaborates with `sorry` as its only warning. There are six small corrections (the off-line multiplier advertised in the Summary is stated in Lean only on the line; the Young bound of 4.3 is not part of its statement; two boundary hypotheses of 2.1 are implied; one Check of 8.1 mislabels a coefficient; a docstring reason that does not hold; a holomorphy clause that a roadmap on main already states) and two format notes, none blocking. Five of the six cited books could not be read legally, so their locators are unverified; the human reviewers have that and a licence question on the prior formalizations.

## C01 — The Summary's multiplier `(c − ν − τi)^r` is stated in Lean only for `c = ν`

A reader who takes the Summary's second bullet as the acceptance test will look for the multiplier off the line and find only `mellin_iterate_mellinDeriv`, whose identity is `(−τi)^r` on the line `Re s = c`. The general form is statable with the file's own definitions: in a copy of the file,

```lean
theorem probe {r : ℕ} {ν : ℝ} {g : ℝ → ℂ} (hg : MemMellinSobolev r ν g) (c τ : ℝ) :
    mellin ((mellinDeriv c)^[r] g) (ν + τ * I) =
      ((c : ℂ) - ν - τ * I) ^ r * mellin g (ν + τ * I) := by sorry
```

elaborates with no further hypothesis. Either add this as a second conclusion (it contains the on-line identity at `c = ν`), or let the Summary say "the multiplier `(−τi)^r` on the line, and `(c − ν − τi)^r` off it as a corollary".

## C02 — The norm bound of 4.3 is used by its Check and by a consumer but is not part of the statement

The second Check of 4.3 (line 431) opens "The bound is in the norms of `X²_c` and `X_c`", and the open roadmap FractionalIntegralsAndAbelIntegralEquations derives a norm estimate from "the convolution theorem of §4.3"; but the bold statement and `mellinConv_memLp_and_tendsto` give only membership and the multiplier. The inequality `‖f ⋆ g‖_{X²_c} ≤ ‖f‖_{X²_c} ‖g‖_{X_c}` stands in the Route alone. Adding it to the statement (in Lean, `eLpNorm (mellinConv f g) 2 (mellinL2Measure c) ≤ eLpNorm f 2 (mellinL2Measure c) * mellinWeightedENorm c g`) would give both a provider.

## C03 — In 2.1 the boundary limits follow from the two membership hypotheses

The derivative rule assumes `x^{Re s} f(x) → 0` at `0⁺` and at `∞` besides `f ∈ X_{Re s}` and `x f' ∈ X_{Re s}`. They are implied: `g(x) = x^s f(x)` is locally absolutely continuous with `g' = s x^{s−1} f + x^s f'`, which is integrable on `(0, ∞)` by the two memberships, so `g` has limits at both ends; and `∫ |g| dx/x < ∞` forces both limits to be `0`. The same argument applies to each step of the rule of order `n` (`g = x^{s−k−1} f^{(n−k−1)}`, with the memberships at `k` and `k + 1`). An implementer who drops `h0` and `hinf` proves a stronger theorem; the README could say that the limits are consequences, or drop them. The route of 5.2 for `log(1 + x)` then need not check them.

## C04 — The second Check of 8.1 calls the constant term `A_0`, but in the expansion the logarithmic term comes first

For `f = (1 + log x) e^{−x}` the Check (line 683) attributes the residue `1` to "`A_0 = 1`". With `Asymptotics.HasAsymptoticExpansion` as pinned (the remainder after `N` terms is `O(φ_N)`), the case `N = 0` asks `f = O(φ_0)` at `0⁺`, which fails for `φ_0 = 1` since `f ∼ log x`; the expansion must list `log x` (`k = 0`) before `1` (`k = 1`), so the residue comes from `A_1`. Both coefficients equal `1`, so no value changes. Write "`A_1 = 1`", and one clause in the statement saying that among terms with equal `Re a_k` the order is the one the expansion forces (higher powers of the logarithm first) would spare the reader the same slip.

## C05 — The docstring's reason for not stating the one-sided Hilbert multiplier does not hold

The module docstring of `Suggested.lean` (line 30) says the `L²` operator of 5.1 "is a limit of truncations with no carrier at the pins". The two theorems of 4.2 in the same file state exactly such limits in mean of truncations, on `MemLp · 2 (mellinL2Measure σ)` and `eLpNorm`. The multiplier statement is writable in that style (existence of the limit in `X²_σ` of the truncated integrals, and its transform as `π cot(π(σ + τi))` times that of `f`). Either state it, or give the docstring the actual reason it is left in prose.

## C06 — The holomorphy clause of 1.2 is already stated on main, in Laplace form

Scope and ownership lists "holomorphy with derivatives on a bare strip (1.2)" as owned here, and 1.2 says only that Mathlib's `mellin_differentiableAt_of_isBigO_rpow` does not cover it. ProbabilisticAndMetricNumberTheoryPartII §2.5, on main, states holomorphy of the two-sided Laplace transform on `a < Re s < b` when `t ↦ sup_{σ∈[c,d]} e^{−σt}‖f(t)‖` is integrable for each compact `[c, d] ⊂ (a, b)`, and its Mellin bullet identifies that transform with `mellin (f ∘ log) (−s)`; the supremum is the larger of the two endpoint weights, so the hypothesis is `f ∘ log ∈ X_(−b,−a)`. The first conclusion of `iteratedDeriv_mellin` is therefore that section through its own adapter. What 1.2 adds is the logarithm rule for all derivatives with the memberships `(log x)^r f ∈ X_{Re s}`. Say so in 1.2 and in the Scope ("holomorphy is ProbabilisticAndMetricNumberTheoryPartII §2.5 in Mellin form; owned here: the derivatives"), and list the section in the supplier contracts.

## N01 — The closing block of `Suggested.lean`

The section comment "Catalogue of supplier declarations named in the README" heads only `#check` lines, outside the namespace. The pins are fine; the header would read better as a plain comment, or without the word "catalogue".

## N02 — Process wording in "Prior formalization"

"(read, not built; its lean-DLMF dependency checked at `0347ccb2`)" narrates how the comparison was made; a reader a year on needs only which results those repositories prove and at which commit.

## Questions for the author

- The Bertrand–Bertrand–Ovarlez chapter is cited by the numbering of the 3rd edition (`(12.18)`, Theorem 12.1, `(12.161)–(12.165)`), which I could not read. The authors' open HAL text of the chapter has the inversion formula as (2.23), the inversion theorem as Theorem 2.1.1 (hypothesis `|F(s)| ≤ K|s|^{−2}`) and the series passage as (2.110)–(2.114), which treats `Σ f(n) = (2πi)⁻¹ ∫ F ζ` and not Müntz's formula. Do the 3rd-edition numbers point at the same passages?
- In 7.1 the `*Needs:*` line lists AsymptoticExpansions §8.6, an upper bound for `Γ`. Which step uses it? The first Check needs a two-sided rate for `1/Γ`, which is ZerosOfLFunctions §1.3.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 weighted norm, bound | `e^{−x}` at `c = 1/2`, `0`; `1_(0,1]` at `1/4`; truncations at `ε = 10^{−2}` | `Γ(1/2) = 1.7724539`; `∞`; `4`; `Γ(i) − ε^i/i = −1.149 − 0.605i` vs README `−1.145 − 0.600i` (plus `O(ε)`); `|Γ(1+5i)| = 0.0021759 ≤ 2.7725` | holds | none |
| 1.2 logarithm rule | `e^{−x}`, `r = 1, 2` at `s = 1` | `Γ'(1) = −0.5772157`; `γ² + π²/6 = 1.9781120`; non-complete `E`: both sides `0` | holds | C06 (ownership of the first clause) |
| 1.2 uniform decay, sectorial decay | `e^{−z}`, `α = β = π/2`; `1/(1+z)`, `α = β = π`; `1_(0,1]` | max `|Γ|` on `1 ≤ σ ≤ 2`: `0.0110948, 1.20052e−5, 5.09816e−12` vs `0.0108794, 1.19456e−5, 5.09180e−12`; `π/cosh 5π = 9.46887e−7`; `1/|½+5i| = 0.19901` | holds; ray `arg z = β − ε/2` gives `e^{−(β−ε/2)τ}` | none |
| 2.1 derivative rules, integral rule | `e^{−x}` (`n = 1, 2`); `min(1, 1/x)`; `1_(0,1]`; `n = 0` | `Γ(3+i) = 0.96287 + 1.33910i`; `−Γ(2.5+0.7i) = −1.03376 − 0.57187i`; `−1/(1−s) = −1.33333 − 0.66667i`; `0 ≠ −1`; `−Γ(s+1)/s = 2.00814 + 0.04650i` | holds; iterating `M[f^{(n)}](s) = −(s−1)M[f^{(n−1)}](s−1)` gives the stated product and boundary exponents | C03 |
| 2.2 Mellin derivative | `e^{−x}`, `r = 1, 2`, on and off the line; `r = 0` | `Γ(1+2i) − Γ(2+2i) = 0.03961 − 0.30381i = (−2i)Γ(1+2i)`; `−0.60762 − 0.07922i`; off line `−0.30990 − 0.99603i`, wrong multiplier `0.34307 − 0.65297i` | holds; intermediate memberships by `‖G'‖₁² ≤ C‖G‖₁‖G''‖₁` in `u = log x` | C01 |
| 3.1 inversion a.e., uniqueness | `π/sin πs` at `x = 2`; `e^{−x}` vs `2e^{−2x}`; `1_[1,2]` | `1/3`; equal at `1 + 2πik/log 2`; `∫_{−T}^{T}` = `11.246, 21.177, 30.976` at `T = 10, 100, 1000` | holds | none |
| 3.2 transform-side inversion | `Γ` on `c > 0` and `c = −1/2`; `π/sin πs` | `e^{−x}`; `e^{−2} − 1 = −0.8646647`; bound `x^{−σ}` for each `σ` gives `X_(a,b)` | holds | none |
| 4.1 Plancherel | `e^{−x}`, `c = 1/2, 1`; weight `x^{2c}` | `1/2 = (2π)⁻¹ · π ∫ sech πτ`; `1/4 = (2π)⁻¹ · π/2`; wrong weight `1/4 ≠ 1/2` | holds | none |
| 4.2 limits in mean | `x^{−1/2}/(1+|log x|)`; `G = 1_[−1,1]`, `c = 0` | `‖f‖² = 2`, `‖f‖_{X_{1/2}} = ∞`; `g = sin(log x)/(π log x)`, `∫|g|² dx/x = 1/π`, `2 = 2π/π` | holds | none |
| 4.3 convolution | `e^{−x} ⋆ 1_(0,1]`; `(1+u)^{−3/4}` twice | `E₁`; `Γ(s)/s = 0.481414 − 1.005094i`, wrong pairing `1.421442 + 0.826208i`; `φ*φ ∼ B(¼,¼) u^{−1/2}`, not `L²` | holds | C02 |
| 5.1 product kernels | cosine with `1/(1+t²)`; sine with `e^{−t}` and `t/(1+t²)`; Hilbert with `1/(1+t)`; `y^{s−1}h` not integrable at `0` | `(π/2)Γ(s)` both sides; `π/(2cos(πs/2)) = 1.583124 + 0.505171i`; `−log 3/4 = −0.2746531`; double integrability forces integrability at `0` unless `f = 0` a.e. | holds | none |
| 5.2 three pairs | `s = 0.3+0.2i`; `s = −0.4+0.3i` | `π cot πs = 1.353115 − 2.297011i`; `π/(s sin πs) = 2.775387 + 3.345986i`; `π cot(πs)/s = −2.195734 + 4.400915i`; end terms `((1−ε)^s − (1+ε)^s) log ε/s → 0` | holds | none |
| 6.1 Müntz | `e^{−x}` at `1/2`, `1/2+2i`; `1_(0,1]`; `s = 1` | `ζ(½)Γ(½) = −2.5884110`; `0.0207326 − 0.0546533i`; `2ζ(½) = −2.9207090`; `|xΣf(nx) − ∫f| ≤ x·Var f` cell by cell | holds | none |
| 6.2 continued pairs | `s = −1/2`, `2`, `1`; zeros of `1 − 2^{1−s}` | `Γ(−½)ζ(−½) = 0.7369375`; `π²/12`; `log 2 ≠ 0`; 8.1 at `N = 2` gives `1/(s−1) − 1/(2s)`, matching `∫₁^∞` of the subtracted terms | holds | none |
| 7.1 master theorem | `1/Γ(z+1)`; `1/(z+1)`; `sin πz`; `A ≤ 0` | `Γ(s)`; `2π` at `s = 1/2`; `−π ≠ 0` with `A = π`; residue of `x^{−s}πφ(−s)/sin πs` at `−k` is `φ(k)(−x)^k`; remainder `(xe^P)^{N+1/2} → 0` | holds | none |
| 8.1 continuation with logarithms | `e^{−x} log x`, `N = 1`; `(1+log x)e^{−x}`; mirror with `m = 1`; `N = 0` | `Γ'(−½) = −0.1293536`, wrong sign `7.8706464`; Laurent `−1/s² + 1/s`; `1/(2−s)² = +1/(s−2)²`; `N = 0` gives `mellin f` | holds | C04 |
| 8.2 asymptotics from poles, residue structure | `π/sin πs`, `c = ½`, `β = 5/2`; `Γ²` at `0` | `1/(1+x) − 1/x + 1/x² = 1/(x²(1+x))`, `x^{5/2}·` = `0.28748` at `10`; `−log 3 − 2γ = −2.2530436` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ZerosOfLFunctions §1.3 | yes | yes | Check only; uniform asymptotic of `log|Γ|` |
| 2.1 | SpecialFunctionsAffineHeisenbergGroups §1.1 | yes | yes | `mellin_mul_deriv` for `C¹` with compact support off `0` |
| 3.1 | AnalyticNumberTheoryPartIII §7.3 | yes | yes | bounded variation and Dini forms |
| 3.2 | SpecialFunctionsGamma §3.1 | yes | yes | Check; Cauchy–Saalschütz at `n = 0` |
| 4.2 | SpecialFunctionsAffineHeisenbergGroups §1.1 | yes | yes | unitary extension of `(2π)^{−1/2} mellin f (is)` on `L²(dx/x)` |
| 4.2 | EllipticProblemsOnNonsmoothDomains §5.2 | yes | yes | weighted identity on `C_c^∞`, Hilbert-valued, and closure |
| 4.3 | AnalyticNumberTheoryPartIII §9.1 | yes | yes | `mellinConv` and its transform |
| 4.3 | AsymptoticExpansions §8.1 | yes | yes | Check; pairing with `1 − z` |
| 5.1 | AsymptoticExpansions §8.1 | yes | yes | absolutely convergent form |
| 5.1 | SpecialFunctionsGamma §3.2 | yes | yes | both limits and strips as quoted; boundedness follows from convergence and continuity |
| 5.1 | SpecialFunctionsBessel §11.2 | yes | yes | DLMF 10.22.43 |
| 5.1 | AnalyticNumberTheoryPartIII §7.2 | yes | yes | `|∫_a^b sin(Tv)/v dv| ≤ 2I(π)` |
| 5.2 | SpecialFunctionsGamma §§3.1–3.2 | yes | yes | |
| 5.2 | SpecialFunctionsBessel §§11.2, 11.4 | yes | yes | 10.22.43, 10.43.19 |
| 5.2 | SpecialFunctionsHypergeometric §6.3 | yes | yes | Beta integral of `(1+t)^{−a}` |
| 6.2 | SpecialFunctionsTheta §3.3 | yes | yes | `mellin_jacobiThetaThree_sub_one`, `Re s > 1` |
| 7.1 | AsymptoticExpansions §8.2 | yes | yes | integrable on both lines, uniform decay: both hold for `πφ(−s)/sin πs` |
| 7.1 | AsymptoticExpansions §8.6 | yes | not seen to be used | see the question |
| 8.1 | AsymptoticExpansions §8.3 | yes | yes | no logarithms, strictly increasing exponents |
| 8.2 | AsymptoticExpansions §8.2 | yes | yes | |

Dependency check output: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`.

Overlap check: read MellinBarnesIntegralsMeijerGAndFoxH, FractionalIntegralsAndAbelIntegralEquations, AsymptoticExpansions (main and its two open revisions), LaplaceTransformConditionalConvergenceAndAbscissae, SpecialFunctionsGamma, SpecialFunctionsParabolicCylinder, and ProbabilisticAndMetricNumberTheoryPartII §2.5; holomorphy on a bare strip: owner ProbabilisticAndMetricNumberTheoryPartII §2.5 (C06); nothing else shared (the two open companions cite §§1.1, 2.1, 3.2, 4.3, 6.1, 8.2 of this roadmap and restate none).

Downstream use: transform-side inversion as MellinBarnesIntegralsMeijerGAndFoxH consumes it, 5 clauses: `F` holomorphic on the strip → hypothesis of 3.2; integrable on lines → Mathlib `Complex.VerticalIntegrable`; uniform decay on closed substrips → hypothesis of 3.2; independence of `c` → first conclusion; transform `F` with absolute convergence → second conclusion (Mathlib `HasMellin`, `mellinInv`).

Downstream use: convolution on `X²_c` as FractionalIntegralsAndAbelIntegralEquations consumes it, 5 clauses: `f ∈ X²_c` → `mellinL2Measure` (4.1); `g ∈ X_c` → Mathlib `MellinConvergent`; `f ⋆ g` → `TauCeti.mellinConv`; membership and multiplier → 4.3; norm bound → Route of 4.3 only (C02).

Downstream use: asymptotics of an inverse transform from its poles (8.2), 6 clauses: finite pole set → `Finset ℂ` with `MeromorphicAt`; holomorphy off it → hypothesis; uniform decay → hypothesis; integrable near line → `Complex.VerticalIntegrable`; improper far line → uniform limit of truncations; residues → `TauCeti.Contour.residue`. Scratch statement: the off-line multiplier of C01, which elaborated as written.

Source independence: 5 passages compared with 1 source (the open HAL text of Bertrand–Bertrand–Ovarlez: Theorem 2.1.1, Theorem 2.1.2, Theorem 2.1.4, (2.110)–(2.114), the remark after Theorem 2.1.1), none shared; largest share BBMS, about 25 of about 58 locators; its text could not be read, contents compared by chapter titles only (Layers 1–3 draw on parts of Chapters 3 and 6, Layer 4 on the `p = 2` part of Chapter 7, Layers 5–8 on none): independent at that level. Paris–Kaminski, Sneddon, Oberhettinger and Brychkov–Marichev–Savischenko were not read.

Research link: Layers 1–4 are the `X_c`, `X²_c` theory of Bardaro–Butzer–Mantellini–Schmeisser (2025); Layers 6–8 the Mellin asymptotics of Paris–Kaminski (2001), which the open companion roadmap on Mellin–Barnes integrals, Meijer `G` and Fox `H` consumes (§§3.2, 6.1, 8.2). Rests on the README's sources and that companion's text.

- Source locators checked against a text: 3 (Bertrand–Bertrand–Ovarlez, HAL text: line 285 Theorem 2.1.1, lines 270–275 (2.23), lines 850–885 (2.110)–(2.114)); edition numbering differs from the one cited.
- Library declarations opened at the pin: `TauCeti.mellinConv`, `TauCeti.hasMellin_mellinConv`, `TauCeti.mellinConv_comm_of_pos`, `TauCeti.hasMellin_integral_mul_comp_mul` (`TauCeti/Analysis/MellinTransform/Convolution.lean`); `MellinConvergent.of_re_mem_Icc`, `MellinConvergent.exists_norm_mellin_le_on_strip` (`StripBounds.lean`); `TauCeti.mellinConvergent_iff_integrable_exp_smul` (`Basic.lean`); `MellinConvergent.ae_eq_of_mellin_eq_on_verticalLine` (`Uniqueness.lean`); `fourierInv_fourier_ae_eq` (`Fourier/L1Inversion.lean`); `eLpNorm_fourier_two_eq` (`Fourier/LpSpace.lean`); `mellin_mellinInv_eq`, `norm_mellinInv_le`, `continuousOn_mellinInv`, `mellinInv_isLittleO_atTop` (`MellinInversion.lean`); `TauCeti.mellinInv_eq_sum_residue_add` (`LineShift.lean`); `mellin_iteratedDerivWithin_succ` (`NormalizedContinuation.lean`); `hasMellin_tsum`, `HasMellin.tsum_smul_comp_mul_right` (`Series.lean`); `integral_cpow_mul_log_pow_Ioi_one` (`PowerLog.lean`); `integral_cpow_div_exp_sub_one_eq_Gamma_mul_riemannZeta` (`IncompleteZeta.lean`); `Asymptotics.HasAsymptoticExpansion`; `TauCeti.Contour.residue`. Each matches what the README says of it; none proves a target of this roadmap.
- Cross-roadmap citations resolved on main: 20 (table above), all found.
- Elaboration: a copy of `Suggested.lean` elaborated with 28 `sorry` warnings and no error; the elaborated types of all 32 declarations were compared with the README statements, no hypothesis lost (the definition `mellinWeightedENorm` does not need `NormedSpace ℂ E`).
- One-tactic probe: `simp` with the definitions does not close either lemma of 1.1, nor does `exact` with the integral–lintegral bound alone; they are short, as the README says, but not immediate. No other declaration is a candidate.
- Numerical Checks recomputed: all values of 1.1–8.2 quoted in the table agree to the digits the README shows.
- Automatic checks: the build and the dependency check pass; the one form note (a section comment over `#check` lines) is N01. No change outside the folder.

## Not verifiable

- Bardaro–Butzer–Mantellini–Schmeisser (all locators of 1.1–4.3, the remark on Theorem 6.15 in 2.2, Remark 6.7 in 1.1): the publisher's pages are paywalled; only the chapter titles were read.
- Paris–Kaminski (locators of 1.1–8.2, the remarks on its hypotheses in 6.1 and 7.1): the publisher's page offers no open text.
- Sneddon §4-3, (4-7-6), (4-7-12); Oberhettinger, Introduction; Brychkov–Marichev–Savischenko, Appendix I, including the misprint the README reports in relation 8, p. 558: no legal copy found. (The identity `Γ(s)Γ(1−s)/(Γ(s+½)Γ(½−s)) = cot πs` that the README uses against it is correct.)
- Bertrand–Bertrand–Ovarlez, 3rd-edition numbering `(12.18)`, Theorem 12.1, `(12.161)–(12.165)`, p. 12-3 and p. 12-16: only the authors' HAL text, with section-wise numbering, was read.
- The statement in the pull request's description about a Tau Ceti declaration added after the pin, and the three prior formalizations: not at the pins, not read.

## Source issues

- none

## For the human reviewers

- Not tested: BBMS has the largest share of the locators (about 25 of 58) and its text was not readable; wording and section-level arrangement were not compared with it, only its chapter titles.
- Licence: the README's "Prior formalization" names lean-SFIT `33d8c89`, lean-DLMF `0347ccb2` and lean-codes `d8d7311` as proving many of these statements; whether `Suggested.lean` is adapted from them, and under which licence, was not checked.
- Licence: no `sources.toml` accompanies the folder; five of the six references are cited by locator without a readable text.
