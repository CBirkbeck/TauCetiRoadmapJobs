# Review of SingularPerturbationOfODEs (pull request #3490 at 3df08e0)

**Verdict:** needs changes

**Summary.** Changes are needed. The three findings of the previous review are repaired, but four remain at this head: the Lean statement of the O'Malley–Vasil'eva expansion is false when `T < 0`, because nothing then puts `ξ` in `U`; the cut-off in the route of §3.5 does not produce the global hypotheses it claims; the repelling case of §3.5 reverses time in `g` only; and existence and uniqueness for the boundary value problem (§4.2), which the README calls a result in its own right, is statable at the pins and is not in `Suggested.lean`. There are two small corrections and one format note. None of the seven cited books could be read legally, so no locator was checked against its text; that is left to the human reviewers.

## R01 (P2) — `exists_vasilieva_expansion` is false for `T < 0`: without `0 ≤ T` nothing places `ξ` in `U`, and the layer term `β 0 = Y − h ξ` need not decay exponentially

An implementer cannot prove the statement as it stands in `Suggested.lean` (lines 180–200). For `T < 0` the interval `Icc 0 T` is empty, so the hypotheses `hx₀` and `hx₀U` say nothing and `hx₀0` only names `ξ`; `ξ` need not lie in `U`, and the stability of the fast Jacobian at `ξ` is not available. The conclusion still asks for `β 0 τ = Y τ − h ξ` on `τ ≥ 0` and `‖α n τ‖ + ‖β n τ‖ ≤ K e^{−c τ}` for `n = 0`.

Take `E = F = ℝ`, `T = −1`, `U = ∅`, `f = 0`, `g (x, y, ε) = −y³`, `h = 0`, `x₀ = 0`, `ξ = 0`, `η = 1`, `Y τ = (1 + 2τ)^{−1/2}`. Every hypothesis holds (`Y' = −Y³`, `Y 0 = 1`, `Y → 0 = h ξ`; the hypotheses on `U` are empty). The conclusion would give `(1 + 2τ)^{−1/2} ≤ K e^{−c τ}` for all `τ ≥ 0` with `c > 0`, which fails. `tikhonov` and `norm_sub_composite_le` are true for `T < 0` (their conclusions are then empty or trivial), so only this statement is affected; the README's "on `[0, T]`" presupposes `T ≥ 0`.

Add `(hT : 0 ≤ T)` to `exists_vasilieva_expansion` (then `ξ = x₀ 0 ∈ U` and `Y − h ξ` decays exponentially by §1.2). Adding it to the other two statements of Layer 2 as well would keep the three signatures parallel, and say "`T ≥ 0`" once in §2.1.

## R02 (P2) — In the route of §3.5 the cut-off depends on `x` alone, so the modified system does not satisfy `GlobalSlowFastHyp (r + 2)` as the route asserts

The route (README lines 497–505) sets `f̄ = χ f`, `ḡ = χ g + (1 − χ)(−γ)(y − h̄ x)` with "bump functions `χ ≤ χ₁` of `x` alone" and concludes "Thus `GlobalSlowFastHyp (r + 2)` holds for the modified system". That hypothesis asks for `f̄` bounded, and for the derivatives of `f̄` and `ḡ` up to order `r + 2` bounded, at all `(x, y)` with `ε ∈ [0, 1]`; a cut-off in `x` does nothing in the `y` direction. For `x' = y`, `ε y' = −y` (the roadmap's own example of §2.3) `f̄ (x, y, ε) = χ(x) y` is unbounded, so `bdd_f` fails; for `g = y − y³` (the O'Malley example of the Layer 2 Checks) `∂²_y ḡ = −6 y χ(x)` is unbounded, so `bdd_deriv_g` fails. An implementer who follows the route cannot apply §3.2. The headline is not in doubt.

Cut off in the fast direction too: with `ψ` a bump function of `w = y − h̄ x`, equal to `1` for `‖w‖ ≤ ρ` and supported in `‖w‖ ≤ 2ρ`, take `f̄ = χ ψ f` and `ḡ = χ ψ g + (1 − χ ψ)(−γ)(y − h̄ x)`. The root `ḡ (x, h̄ x, 0) = 0` and the fast Jacobian `χ B x − (1 − χ) γ` are unchanged (`ψ = 1` near `w = 0`), the supports are compact in `(x, w)` for `ε ∈ [0, 1]` so all the bounds hold, and for `K₀ ε < ρ` the graph found lies where `ψ = 1`, so on `K` it satisfies the original invariance equation. The commuting argument for `‖exp (s • (χ B x − (1 − χ) γ))‖ ≤ C e^{−γ s}` is correct as written.

## R03 (P2) — Reversing time changes the sign of `f` as well as of `g`; "with `g` replaced by `−g`" describes a different system

In the prose target on repelling slow manifolds (README lines 492–494): "the same statements hold with `t ↦ −t`, which turns the system into one with `g` replaced by `−g`". Under `t ↦ −t` the system `x' = f`, `ε y' = g` becomes `x' = −f`, `ε y' = −g`. The system `x' = f`, `ε y' = −g` also has stable fast Jacobian `−B`, so the attracting theorem applies to it, but its invariant graphs solve `ε Dk · f = −g` and are not those of the original system; an implementer who takes the sentence literally proves the theorem for the wrong system. Write "with `f` and `g` replaced by `−f` and `−g`".

## R04 (P2) — Existence and uniqueness for the boundary value problem (§4.2) is a headline statable at the pins and is absent from `Suggested.lean`

The Summary lists "existence and uniqueness" among the results of Layer 4, and the README now says (lines 59–61) that it "is a result in its own right, stated in prose because its existence half is a Tau Ceti theorem that is not at the pinned commit"; the module docstring says the same (lines 19–24). That a route uses a declaration that is not at the pin does not make the statement unstatable: every statement in the file carries `sorry`, and this one needs only `bvpOperator`. Nor is it already in Tau Ceti: the theorem named is the general linear boundary value theorem under a disjointness hypothesis, not this statement. So the acceptance test omits one of the roadmap's main results.

The following elaborates at the pins on a copy of the file, with `sorry` as the only warning:

```lean
theorem existsUnique_bvp {ε α B A₀ A₁ : ℝ} {a b f : ℝ → ℝ} (hε : 0 < ε) (hα : 0 < α)
    (ha : Continuous a) (hb : Continuous b) (hf : Continuous f)
    (haα : ∀ x ∈ Icc (0 : ℝ) 1, α ≤ a x) (hbB : ∀ x ∈ Icc (0 : ℝ) 1, |b x| ≤ B)
    (hsmall : ε ≤ α ^ 2 / (2 * (B + 1) ^ 2)) :
    (∃ u : ℝ → ℝ, ContDiff ℝ 2 u ∧ (∀ x ∈ Icc (0 : ℝ) 1, bvpOperator ε a b u x = f x) ∧
        u 0 = A₀ ∧ u 1 = A₁) ∧
      ∀ u₁ u₂ : ℝ → ℝ, ContDiff ℝ 2 u₁ → ContDiff ℝ 2 u₂ →
        (∀ x ∈ Icc (0 : ℝ) 1, bvpOperator ε a b u₁ x = f x) →
        (∀ x ∈ Icc (0 : ℝ) 1, bvpOperator ε a b u₂ x = f x) →
        u₁ 0 = u₂ 0 → u₁ 1 = u₂ 1 → ∀ x ∈ Icc (0 : ℝ) 1, u₁ x = u₂ x := by
  sorry
```

State it (under whatever name the author prefers), give §4.2 its Lean name, and drop "not an exhaustive acceptance test" and the sentence on §4.2 from the README's overview and the module docstring; the remaining six prose targets are corollaries and are rightly left out.

## C01 — The Check that the bounds of `GlobalSlowFastHyp` are needed only for `ε ∈ [0, 1]` uses an example the hypothesis excludes in either form

In the Checks of Layer 3 (README lines 543–544): bounds over all real `ε` "would exclude `ε y' = −y + ε x`, whose derivative `∂ₓ g = ε` is unbounded in `ε`". For `g = −y + ε x` the derivative `∂_ε g = x` is unbounded in `x` at every `ε`, so `bdd_deriv_g` fails with the restriction to `[0, 1]` too, and the example does not separate the two variants. `g = −y + ε sin x` does: `∂ₓ g = ε cos x` is unbounded over all real `ε`, and every derivative is bounded for `ε ∈ [0, 1]`.

## C02 — The Markus–Yamabe ratio `0.442` does not reproduce for equally spaced directions

In the Checks of Layer 1 (lines 188–189) the ratio of `‖z t‖` to `2 C e^{−γ t/ε} ‖z 0‖` is said to stay "below `0.442` for 13 initial directions on `[0, 0.2]`". The directions are not named. For the 13 directions `(cos (πk/13), sin (πk/13))` at the stated threshold the maximum is `0.4433` (at `k = 3`; fourth-order Runge–Kutta with 20 000 and 80 000 steps agree to four digits), and over all directions the supremum is `0.4441`. Name the directions, or write "below `0.445` for every initial direction".

## N01 — Pull-request numbers in the README

Lines 43, 49 and 786 cite TurningPointsAndUniformAiryExpansions and StiffStabilityDAEsAndGeometricIntegration with `(#3471)` and `(#3321)`. A roadmap is cited by name (and section); the numbers mean nothing to a reader once those roadmaps are on main. The names alone suffice.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Earlier R01 (§2.3 route) | `x' = y`, `ε y' = −y` from `(0, 1)` | new text: "`a n 0 = −α n 0` for `n ≥ 1`"; `x = ε(1 − e^{−t/ε})`, `a 1 = 1`, `α 1 = −e^{−τ}` | repaired | none |
| Earlier R02 (§2.1 route) | `C¹` data | new text: "§1.2 is applied piecewise"; `γ/(4C) + γ/(4C) = γ/(2C)` gives rate `−γ/2` in §1.2 | repaired | none |
| Earlier R03 (two Checks) | recomputed | `sup = 7.376029` at `s = 1.98997`; fast `0.37013` at `t = 0.0199`, `0.37430` at `t = 0.00263`; slow `0.37077`, `0.37436` | repaired | none |
| 1.1 `exists_uniform_exp_bound` | `K = ∅`; `F = 0`; route constants | `n > s/s* − 1`, so `2^{−n} M ≤ 2M e^{−(log 2/s*) s}` | sound | none |
| 1.2 `norm_exp_add_le` | `s = 0`; `F = 0`; `A = [[−1,10],[0,−1]]`, `D₂₁ = 0.01`, `0.1` | `C ≥ 0` from `s = 0`; ratio max `0.92242` on `[0, 40]`; `det (A + D) = 0` at `0.1` | sound | none |
| 1.3 `norm_le_of_slowlyVarying` | Markus–Yamabe; `q < 0`; `a = b` | `ε⁻¹∫u e^{−γu/ε} = ε/γ²`; `C = 2.0134045` at `s = 1.99656`; threshold `0.00064671`; failure `2.3561`; ratios `0.4433`, forced `≤ 0.073` | sound; `0.442` off | C02 |
| 2.1 `tikhonov` | `T < 0`, `T = 0`, `d > T`; `y − y³` | `T < 0`: both conjuncts trivial; `(x(1) − e)/ε → e log(2/3) = −1.10217`; blow-up times `0.2603`, `0.04635` | sound | none |
| 2.2 `norm_sub_composite_le` | `T < 0`; linear example | conclusion empty for `T < 0`; suprema as in the row on R03 | sound | none |
| 2.3 `exists_vasilieva_expansion` | `T = −1`, `U = ∅`, `g = −y³` | `β 0 τ = (1 + 2τ)^{−1/2}`, not `≤ K e^{−cτ}` | false for `T < 0` | R01 |
| 2.4 `exists_riccati_solution`, `chang_decoupling` | `A=1, B=−2, C=3, D=−4` | `L₁ = −3/32`, `L₂ = −3/64`, `L(0.01) = −0.75094221552`; rates `−0.501884`, `−398.498116`; `H = −2/(4+ε+4εL)`, `H'(0) = −1/4` | sound | none |
| 3.1 `isInvariantGraph_slowFastField_iff` | `v = 0`; `a = b = 0`; Kuehn graph | `ε Dk f = −2εx²/(1−2ε) = g`; critical graph defect `−2εx²` | sound | none |
| 3.2 `exists_slowManifold`, `contDiff_of_isInvariantGraph` | `E = 0`; `F = 0`; `x' = 1`, `ε y' = −y + sin x` | `k = (sin x − ε cos x)/(1+ε²)`, distance `ε/√(1+ε²) = 0.0995037`; others `+ c e^{−x/ε}` unbounded | sound | none |
| `GlobalSlowFastHyp` | `g = −y + εx`; `g = −y + ε sin x`; Kuehn | `∂_ε g = x` unbounded; `ε cos x`, `sin x` bounded on `[0,1]`; `f = −x` unbounded | Check does not separate | C01 |
| 3.3 correction and expansion | Kuehn; SSM Example 1; sine; linear | `h₁ = 2x²`; `0` (`8x₁` without `∂_ε g`); `−cos x`; `3x/32` | sound | none |
| 3.4 `norm_sub_invariantGraph_le`, `exists_tracking` | `T < 0`; `x' = sin y`, `ε y' = −y` | `x − x̃ = −∫_t^∞ sin(y₀e^{−s/ε}) ds ≈ −ε y₀ e^{−t/ε}`: factor `ε` in the slow error only | sound | none |
| 3.5 `exists_locallyInvariant_slowManifold` | `K = ∅`; route with `f = y`, `g = y − y³`; time reversal | `χ(x) y` unbounded, `∂²_y ḡ = −6yχ`; reversal gives `(−f, −g)`; `c e^{1/(εx)}` invariant | statement sound; route and repelling sentence wrong | R02, R03 |
| 4.1 comparison and stability | `b = επ²`; barrier; `w = e^{−kx}v` | `Lψ ≤ −R`; `εk² − αk + B ≤ −1/2`; ratios `0.41802`, `1.000`; threshold `0.004044` | sound | none |
| 4.2 existence and uniqueness (prose) | statement written against `bvpOperator` | elaborates at the pins; uniqueness from §4.1 with `R = 0` | statable, absent | R04 |
| 4.3 `abs_sub_elementaryComposite_le` | `f = 0`; `f = cos πx` | `L e = −ε f'`, `e(1) = −c e^{−1/ε}`; ratios `0.3879, 0.4784, 0.4828`; wrong end `0.9897` | sound | none |
| 4.4 `outerCoeff_spec`, composite, matched | Holmes; `a = 1 + x`, `b = x`; endpoints | `u₁`, `u₂`, `v₁` rederived; errors `0.8624, 1.2733, 1.3470` and `0.9712, 1.5690, 1.6805`; residual `−x²u = −0.2373`; `a > 0` near `[0,1]` gives two-sided derivatives | sound | none |
| 4.5 Kellogg–Tsan, S-decomposition | Holmes, `α = 1`; rate `3` | ratios `5.3556, 5.4284`; `10.8173, 10.8677`; `ε u'(0) = 5.43384`; wrong rate `27.948`; `u(1/2) = 1.65289008` | sound | none |

- Source locators checked against the text: 0 of the 15 sampled targets (no cited text is legally readable; see below).
- Library declarations opened at the pins: `IsIntegralCurveOn` (`Mathlib/Analysis/ODE/Basic.lean:44`), `ODE_solution_unique_of_mem_Icc` (`ExistUnique.lean:252`), `dist_le_of_approx_trajectories_ODE` (`Gronwall.lean:188`), `exp_add_of_commute` (`Exponential.lean:521`), `hasDerivAt_exp_smul_const` (`SpecialFunctions/Exponential.lean:382`), `exists_contDiff_tsupport_subset` (`FiniteDimension.lean:49`), `IsLocalMin.deriv_eq_zero` (`LocalExtr/Basic.lean:241`); Tau Ceti `le_mul_exp_of_le_add_mul_integral` (`Gronwall.lean:59`), `dysonSeriesLeft` (`DysonSeries.lean:165`), `globalSolution` (`GlobalSolution.lean:207`), `lyapunovPerronSolution` (`LyapunovPerron/Basic.lean:529`), `norm_le_of_isIntegralCurveOn_of_bounded` (`:867`); all 18 `#check` lines elaborate.
- Cross-roadmap citations resolved: LinearSystemsAndControl §5.1 (`isHurwitz_iff_tendsto_exp`, README line 475 on main), AsymptoticExpansions Layer 11, LyapunovStabilityOfODEs 5.2, PeriodicAveragingForODEs; the two open roadmaps named exist under those names; none missing.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`: 30 `sorry` warnings, exit 0, no error and no other warning. `#check @name` on nine declarations: theorems keep `FiniteDimensional`; no needed binder is lost.
- One-tactic probe on a scratch copy (`rfl`, `simp` with the definitions unfolded, `simp_all`) on the five Lean Checks and two headlines: none closes. The five Checks are marked as Checks in the file.
- Duplication by object: Tau Ceti `Analysis/ODE/` at the pin (`ExponentialDichotomy.lean:114` bounds one operator, not a compact family) and Mathlib `Analysis/ODE/`: nothing restated. No change outside the folder, no `set_option`, no sorried data. Pull-request text read against the head: no sentence contradicted (25 Lean-named headlines, 5 Checks, 30 `sorry`).
- Overlap check: read LyapunovStabilityOfODEs, PeriodicAveragingForODEs, ExponentialIntegrators (main), PlanarOrientationDynamics, EvolutionaryGameTheory, TurningPointsAndUniformAiryExpansions (open) and searched every open head and main for Tikhonov, slow manifolds, Fenichel, boundary layers, Kellogg–Tsan, Riccati and the seven definition names; nothing shared.

Source independence: 0 passages compared with 0 sources (none of the seven cited books is legally readable here); largest share O'Malley 1991, 19 of 71 mentions with a locator in the layers and the closing sections; contents not compared (table of contents unread); the four layers draw on five different books.

Research link: Layer 3 is the attracting case of Fenichel's theorem as used in geometric singular perturbation theory (Kuehn 2015); §4.5 gives the Kellogg–Tsan bounds and S-decomposition behind layer-adapted meshes (Roos–Stynes–Tobiska 2008). Rests on the README's source list and Downstream consumers; the books were not read.

## Not verifiable

- Verhulst 2005 (Theorems 8.1, 8.2, Examples 8.6, 8.7; the normalization of the layer terms on p. 104 that §2.3 now attributes to it): Springer, paywalled; locators for 1.1, 2.1, 2.2, 2.3, 3.5 unchecked.
- O'Malley 1991 (§§2B, 2D, 2E, 3A; the initial values of pp. 49–51 that §2.3 now cites): Springer, paywalled; locators for 2.1, 2.2, 2.3, 2.4, 4.4 unchecked.
- Shchepakina–Sobolev–Mortell 2014 (§§2.1, 2.2, 9.2, 9.3): Springer, paywalled; locators for 1.1, 1.3, 3.1–3.5 unchecked.
- Kuehn 2015 (Theorem 3.1.4, Definition 3.1.3, Example 3.1.6): Springer, paywalled; locator for 3.5 unchecked.
- Roos–Stynes–Tobiska 2008 (Lemmas 1.1, 1.8, 1.9, Theorem 1.4, (1.7), Remark 1.6): Springer, paywalled; locators for 4.1, 4.3, 4.4, 4.5 unchecked.
- Holmes 2013 and Lagerstrom 1988: Springer, paywalled; locators for the matching principle of 4.4 unchecked.
- `TauCeti.exists_hasDerivAt_and_mem_of_disjoint`: not at the pinned Tau Ceti, as the README says; its statement on Tau Ceti's main branch was not read in this round.
- Two numerical Checks not recomputed: the 30-digit quadrature for `a = 1 + x`, `b = x` (only the negative control `−0.2373` was), and the Kellogg–Tsan ratio `286.8` at `ε = 10⁻⁶`.

Automatic checks set aside as false positives: the section comment "Route tools from Tau Ceti and Mathlib" at the end of `Suggested.lean` was reported as having no declaration under it; it holds 18 `#check` lines that pin library declarations, which is the permitted use.

## Source issues

- none

## For the human reviewers

- **Not tested.** All seven sources are Springer books; each DOI resolves only to a paywalled page. No locator, wording or table of contents was compared with a text; O'Malley 1991 has the largest share of citations.
- **Licence.** The README's "Prior formalization" section names the author's own repository lean-CKMA (Apache 2.0, commit f2c08ab) as provenance and says none of the material is formalized there; the repository was not opened.
- **Source claim.** §2.3 (README lines 277–280) now says that the normalization printed in Verhulst 2005, p. 104, gives slow layer terms that do not decay; this statement about the book could not be checked against it.
