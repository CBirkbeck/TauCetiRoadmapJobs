# Review of JacobiOperatorsAndIndeterminateMomentProblems (pull request #3487 at e43e974)

**Verdict:** needs changes

**Summary.** Changes are needed, but only two sentences: the symmetrization formula in the proof route of 3.5 is wrong as written, and the module docstring of `Suggested.lean` says the Nevanlinna series never converge outside the indeterminate case, which the README itself refutes. Every stated theorem, definition and numerical Check survived recomputation, and `Suggested.lean` elaborates with 30 `sorry` warnings and nothing else. There are four small corrections and four format notes, none blocking. None of the four cited books could be read legally, so no page locator was verified and the comparison of wording and arrangement with Schmüdgen 2017 is left to the human reviewers.

## R01 (P2) — The symmetrization formula in the proof route of 3.5 defines the wrong measure

In the Stieltjes step of the proof route of 3.5 (README line 450) the text sets "`σ(B) = (μ(√B) + μ(−√B))/2`, the image of `μ` under `x ↦ ±√x` with equal weights". The formula and the phrase after it disagree, and an implementer who takes the formula gets a measure whose moments are not `σ₂ₙ = sₙ`, `σ₂ₙ₊₁ = 0`.

Take `μ = δ₄`. The image under `x ↦ ±√x` with equal weights is `(δ₂ + δ₋₂)/2`, so `σ{2} = 1/2`. The formula gives `σ{2} = (μ{√2} + μ{−√2})/2 = 0`, and `σ{16} = (μ{4} + μ{−4})/2 = 1/2`: it describes a pushforward under squaring, and is not even symmetric. The image measure assigns to `B` the mass of the preimage, which is a set of squares, not of square roots.

Smallest change: write `σ(B) = (μ({x ≥ 0 : √x ∈ B}) + μ({x ≥ 0 : −√x ∈ B}))/2`, or drop the formula and keep the phrase "the image of `μ` under `x ↦ ±√x` with equal weights", which is correct.

## R02 (P2) — The module docstring says the Nevanlinna series do not converge outside the indeterminate case; they can

The module docstring of `Suggested.lean` (lines 38–40) says "outside the indeterminate case the series do not converge and the functions take junk values". The Conventions of the README (lines 118–121) say the opposite, correctly: the series need not converge, and can.

A witness: the Poisson law of parameter 1 is determinate (it has exponential moments), has infinite support, and has atoms at `0` and `1`. In the determinate case `μ{x} = (∑ pₙ(x)²)⁻¹`, so `p_0` and `p_1` lie in `ℓ²` and the series `∑ pₙ(1)pₙ(0)` of `nevD` at `z = 1` converges absolutely.

Smallest change: replace "do not converge" by "need not converge", as the README has it.

## C01 — The two Tau Ceti determinacy lemmas constrain both measures, so the routes of 3.3 and 3.5 and one Check of Layer 3 need one more step

The routes of 3.3 and 3.5 say a finitely supported measure is determinate "by Tau Ceti compact determinacy", and a Check of Layer 3 says `IsMomentDeterminate` holds for the Gaussian by `ext_of_forall_integral_pow_eq_of_exists_integrable_exp`. At the pin both lemmas assume their hypothesis of `μ` and of `ν`: `TauCeti.Measure.ext_of_forall_integral_pow_eq_of_support` (`TauCeti/Probability/Moments/CompactDeterminacy.lean`, line 154) takes `hμ : μ Kᶜ = 0` and `hν : ν Kᶜ = 0`, and the exponential-moment lemma (`TauCeti/Probability/Moments/Determinacy.lean`, line 246) takes an exponential moment of each. `IsMomentDeterminate μ` quantifies over every `ν` with finite moments, so neither lemma applies as cited.

Both conclusions are true and the missing steps are short. For finite support `{x₁, …, x_k}`: `∫ ∏(x − xᵢ)² dν = ∫ ∏(x − xᵢ)² dμ = 0`, so `ν` is carried by the same finite set. For the Gaussian: the even moments `(2n − 1)!!` of `ν` give `∫ e^{a|x|} dν < ∞` by summing the exponential series. Adding these two clauses to the routes and the Check closes the gap.

## C02 — The supplier contracts for SpecialFunctionsOrthogonalPolynomialsGeneral omit four sections that the *Needs:* lines consume

Under "From other roadmaps" the entry lists §1.1, §1.2, §3.3, §3.4, §4.3, §7.2 and §8.1. The *Needs:* lines also consume §2.5 (the monic extremal property, in 1.4), §4.1 (Christoffel–Darboux, in 1.3), §7.1 (the functional of a recurrence, in 1.4) and §9.1 (associated polynomials as integrals, in 4.3), and §1.2 is consumed for its Casoratian in 1.2 as well as for `corecursive`. All four sections exist on main with the statements used. A reader of the contracts alone would miss four edges; adding them makes the list agree with the layers and with the summary.

## C03 — Two targets need a later one, and Layers 2 and 4 depend on each other

2.4 needs the Weyl inequality of 4.3, and 4.5 needs 4.7; the Dependencies line of Layer 2 names 4.3 while that of Layer 4 names Layers 1–3. No target-level cycle results, since the Weyl inequality needs only §§1.1 and 1.4 and 4.7 does not use 4.5, and the README says so for the first. But anything that reads dependencies layer by layer sees a cycle. The Weyl inequality would sit naturally in Layer 1 (its *Needs:* are all there), with the von Neumann criterion staying in 4.3; and 4.5 would follow 4.7. If the present numbering is kept, the Dependencies line of Layer 4 would say that 4.3's inequality is independent of Layers 2–3.

## C04 — The description counts 21 owned definitions; the head has 20

The description says "30 Lean-named theorem headlines and 21 owned definitions". `Suggested.lean` declares 30 theorems and 23 definitions, of which three are the local copies (`monicThreeTerm`, `corecursive`, `IsMomentDeterminate`), leaving 20: six in 1.1, `wronskian`, two in 1.4, three in 2.1, `IsSpectralMeasureAt`, `PolynomialsDense`, four in 4.1 and two in 4.4. The text would read "20 owned definitions".

## N01 — Time-bound phrases in the README

"formalized in Tau Ceti main after the pin" (lines 365, 625, 746) and "an open proposal on …" (lines 753, 756) describe the state of other work on a date. The first would be dropped or reduced to the statement consumed; the second would name the roadmap (for finite Jacobi matrices, FiniteJacobiMatricesAndInverseSpectralProblems).

## N02 — `p₀`, `q₀` name both polynomials and sequences

The Conventions fix `p₀ = 1`, `q₀ = 0` as polynomials; the Checks of Layer 2, 3.2 and 4.4 use `p₀`, `q₀` for the sequences `p_z`, `q_z` at `z = 0` ("`p₀, q₀ ∈ ℓ²`", "`T_max q₀ = e₀`"). Writing the sequences as `p_z`, `q_z` at `z = 0` would remove the clash. In 1.2, "the Green sum below" refers to the bullet above.

## N03 — Bessel's inequality is cited without its name

4.3 needs "Mathlib Bessel's inequality in `L²`"; the declaration is `Orthonormal.tsum_inner_products_le` (`Mathlib/Analysis/InnerProductSpace/Orthonormal.lean`, line 456), and it is absent from "From Mathlib".

## N04 — The module docstring lists the unstated targets without saying why each is unstated

The list at lines 20–30 of `Suggested.lean` mixes corollaries kept in prose (the Wronskian of the two kinds, injectivity of the parametrization, disjoint supports, each a line from a stated theorem) with targets whose carrier is missing at the pin (deficiency indices, the spectral measure of a self-adjoint operator). One clause per item saying which would let a reader tell them apart.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 monic form | `n = 1, 2`; `β 0` | `p₁ = (X − b₀)/a₀`; `a₀a₁p₂ = (X − b₁)P₁ − a₀²`; `β 0` never read | holds | none |
| 1.2 Green sum, Wronskian of two kinds | `n = 0`, step; README vectors | `W₀ = a₀(γ₁β₀ − γ₀β₁)`; step `Wₙ₊₁ − Wₙ`; `2.52 − 0.7i`, `1.3i`, `−1.05`; Casoratian gives `1/aₙ` | holds | none |
| 1.3 `Aₙ, Bₙ, Cₙ, Dₙ` | `z = w`; Cauchy–Binet | `(0, −1, 1, 0)`, `AD − BC = 1`; general `(AD − BC)/aₙ² = aₙ⁻¹ · aₙ⁻¹` | holds | none |
| 1.4 moments, orthonormality | `s₃`; Gaussian; `aₙ = n + 1` | `b₀³ + 2a₀²b₀ + a₀²b₁`; off by `0.49 · 1.3 = 0.637`; `s₄ = 3` against `5` | holds | none |
| 2.1 minimal and maximal operators | `τe₁`; `domRestrict` at the pin | `(a₀, b₁, a₁, 0, …)`; domain is `S ⊓ f.domain`, so the first conjunct has content | holds | none |
| 2.2 adjoint, Green's formula | `⟪τeₙ, v⟫`; `γ = ū` | `aₙ₋₁vₙ₋₁ + bₙvₙ + aₙvₙ₊₁ = (τv)ₙ`; limit `⟪τu, v⟫ − ⟪u, τv⟫`, conjugate-linear first | holds | none |
| 2.4 alternative | (5.53) at `n = 0`; Gaussian `z = i` | `(z − b₀)/a₀ + (x − z)/a₀ = p₁(x)`; ten-term sum `68.57` | holds | C03 |
| 2.5 bounded coefficients | `a ≡ 1/2, b = 0`; `a ≡ b ≡ 1`; `‖Teₙ‖²` | `cos(π/151) = 0.999784 ≤ 1`; `2.99957 ≤ 3`; `aₙ₋₁² + bₙ² + aₙ² ≤ c²` | holds | none |
| 3.1 spectral measures | `A = c·id`; semicircle at `0.3 + 0.5i`; SA-E05 sign | `1/(c − z)`; `2(−z + √(z² − 1)) = −0.32368 + 1.17171i`; `u = −R(z)ξ` matches `(z − s)⁻¹` | holds | none |
| 3.2 determinacy ⇔ essential self-adjointness | Gaussian; lognormal | divergent partial sums; `∑|pₙ(i)|² = 2.4502522746` recomputed | holds | none |
| 3.3 M. Riesz | `μ = 0`; finite support; lognormal | both sides true; both true; both false | holds | C01 |
| 3.4 Carleman for Jacobi matrices | lognormal `aₙ² = e^(4n+2)(1 − e^(−(n+1)))` | `∑ 1/aₙ = 0.5242239504 < ∞`, problem indeterminate | consistent | none |
| 3.5 Carleman for moments | `N = 1`; lognormal `N = 5, 17`; `e^(−|x|)/2`; `μ = 0`; `δ₄` | `s₂^(−1/2) ≤ 2e/a₀`; `0.57806 ≤ 2.84987`; ten-term sum `2.7335`; `⊤`; formula gives `σ{2} = 0`, true value `1/2` | statements hold; route formula false | R01, C01 |
| 4.1 Nevanlinna functions | `z = 0`; lognormal `z = i`; Gaussian; Poisson | `(0, −1, 1, 0)`; `AD − BC = 1`, `|D(i)| = 2.0792572712`; `D ≡ 0`; series for `D(1)` converges | holds; docstring sentence false | R02 |
| 4.2 zeros | closed forms at `w = z̄`; `B = −ζD` | `aₙ(pₙ₊₁(z)pₙ(z̄) − pₙ(z)pₙ₊₁(z̄)) → (z − z̄)‖p_z‖²`; left side `−2i Im ζ |D|²` | holds | none |
| 4.3 Weyl inequality, criterion | lognormal at `0.5 + i`; `μ₀, μ₋₁.₅, μ_∞`; one `z` | `0.5521832794 < 0.6470315977`; equalities `0.2413510531, 0.3556260026, 0.4637129328`; closure stable under `(x − z)⁻¹` | holds | none |
| 4.4 von Neumann solutions | `z → 0`; general base point | `−(0 + t)/(−1) = t`; `μ₀`: both sides `0.1689526856 + 0.2413510531i`; lognormal right side `0.2038333901 + 0.7395898734i` | holds | none |
| 4.5 atoms, maximal masses | zeros of `B`; masses; determinate case | `−0.9016500763, 2.4554138277, 27.3672872828, 228.9981360097`; first four masses sum to `1.0000000000`; removing mass keeps determinacy | holds | none |
| 4.6 Hamburger–Nevanlinna | `s₀ = 0`; kernel identity; pinned expansion `r = n + 1` | `F = 0`, `μ = 0`; `(1 + x²)/(x − z) − x = (1 + xz)/(x − z)`; remainder `O(1/y)` | holds | none |
| 4.7 parametrization | inversion; injectivity; `∞` | `φ = −(A + IB)/(C + ID)`; `(ψ − φ)(AD − BC) = 0`; `−C/D` of the form forces `AD = BC` | holds | none |
| Determinacy lemmas (3.3, 3.5, Check) | signatures at the pin | both lemmas take the hypothesis for `μ` and `ν` | route step missing | C01 |

- Source locators checked against the text: 0 of the four cited books (none legally readable). Six statements compared with two open texts: SchmudgenTenLectures lines 546 and 664 (Carleman, both forms), Simon1998 lines 491, 1273, 1999 and 533 (alternative, Weyl inequality, density criterion, maximal masses).
- Library declarations opened at the pin: `resolventTransform` (`Mathlib/MeasureTheory/Measure/ResolventTransform.lean:108`), `LinearPMap.domRestrict` (`Mathlib/LinearAlgebra/LinearPMap.lean:766`), `LinearPMap.instStar` and `IsSelfAdjoint.dense_domain` (`Mathlib/Analysis/InnerProductSpace/LinearPMap.lean:229, 241`), `Orthonormal.tsum_inner_products_le`, `LinearPMap.isSelfAdjoint_of_surjective_addSub` (`TauCeti/Analysis/InnerProductSpace/LinearPMap/SelfAdjoint.lean:393`), `exists_isFiniteMeasure_eq_nevanlinnaKernel_add` (`TauCeti/Analysis/Complex/Pick/Nevanlinna.lean:436`), `tendsto_mul_I_pow_mul_resolventTransform_add_sum` (`…/ResolventTransform/Expansion.lean:186`), `tendsto_mul_im_resolventTransform` (`…/Atoms.lean:78`), `ext_of_resolventTransform` (`…/Inversion.lean:173`), the two determinacy lemmas of C01. `IsMomentDeterminate`, `monicThreeTerm` and Carleman's theorem are absent from both pins.
- Cross-roadmap citations resolved on main: SpecialFunctionsOrthogonalPolynomialsGeneral §§1.1, 1.2, 2.5, 3.3, 3.4, 4.1, 4.3, 7.1, 7.2, 8.1, 9.1 and its *Beyond*; UnboundedOperators UO-A01, UO-D01, UO-D02; SelfAdjointSpectralTheory SA-E01, SA-E05, SA-E44; the scope of HankelFormsAndRealMomentProblems (lines 484–485). All exist with the statements used.
- Dependency check output: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the roadmap folder is changed.
- Elaboration: no error, 30 `sorry` warnings, no other warning. One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`) on a copy: none of the 30 theorems closes. The file has no `variable` line, so every declaration carries its binders; the signatures were read against the README and agree.
- Numerical Checks recomputed with 150-digit arithmetic from the closed-form lognormal coefficients: every value of the Checks of Layers 2–4 that was recomputed agrees to the digits printed.
- Overlap check: read FiniteJacobiMatricesAndInverseSpectralProblems, ChebyshevSeriesAndRationalApproximation, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, HankelFormsAndRealMomentProblems, SpecialFunctionsOrthogonalPolynomialsGeneral, UnboundedOperators; nothing shared (QuantumHarmonicOscillator was not read; RandomMatrices §3.2 consumes a Carleman condition and owns none).
- Source independence: 6 passages compared with 2 open texts, none shared; largest share Schmudgen2017, 73 of 89 locator mentions; contents not compared with Schmudgen2017 (text and table of contents not readable): by the section numbers the README cites, Layer 1 draws on §§5.2–5.5, Layers 2–3 on §§6.1–6.4 and §4.2, Layer 4 on §5.4, §6.5 and §§7.1–7.5, not one to one.
- Research link: Layers 2–4 are the operator-theoretic treatment of the Hamburger problem (Carleman's criterion, M. Riesz's density theorem, Nevanlinna's parametrization) as in Simon (1998) and Schmüdgen (2017, Chs 6–7); rests on Simon1998, which was read, and the README's citations.

## Not verifiable

- Every locator into Schmüdgen 2017 (all fifteen sampled sections): the book is behind a paywall and no legal copy was found.
- The locators into Schmüdgen 2012 (2.1, 2.2, 2.3, 3.2, 4.4, 4.7), Ismail 2005 (Conventions, 1.3, 4.1, 4.7) and Koosis 1988 (3.5, *Beyond*): no legal copy found.
- The statements that Tau Ceti's main branch after the pin has `IsMomentDeterminate`, the recurrence polynomials, the spectral measure of a self-adjoint partial linear map and the finite-measure Herglotz representation: only the pin was read, and it has none of them.
- The Check that all four Gaussian junk values are `(0, −1, 1, 0)` at every `z`: non-summability was argued from Hermite asymptotics for `nevD` only.

Automatic checks set aside as false positives: the section comment that introduces the `#check` lines at the end of `Suggested.lean` was reported as a heading with no declaration under it; the lines under it pin library declarations, which is what such lines are for.

## Source issues

- none

## For the human reviewers

- **Not tested.** Schmüdgen 2017 carries 73 of 89 locator mentions and could not be read: wording and arrangement were not compared with it. By the README's own section citations the layers regroup its Chapters 4–7.
- **Licence.** The README's *Prior formalization* names lean-CKMA (the author's project, Apache 2.0, commit f2c08ab) as a starting point for 3.5; `Suggested.lean` was not compared with that repository.
