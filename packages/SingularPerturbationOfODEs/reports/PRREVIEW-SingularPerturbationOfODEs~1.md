# Review of SingularPerturbationOfODEs (pull request #3490 at b635b50)

**Verdict:** needs changes

**Summary.** Changes are needed, all three in Layers 1–2 and none in a Lean statement: the proof route of §2.3 gives initial values for the slow layer terms that a two-line example refutes; the route of §2.1 applies §1.3 to a coefficient that is only continuous under the `C¹` hypothesis the README says the route supplies; and two numerical Checks state values that are not the suprema they claim. Every statement of `Suggested.lean` survived the degenerate-case pass and the file elaborates with `sorry` as its only warning. There are two small corrections and two format notes. None of the seven cited books could be read legally, so no locator was checked against its text; that is left to the human reviewers.

## R01 (P2) — The initial values `α n 0 = 0` for `n ≥ 1` in the proof route of §2.3 are false; the slow layer terms are fixed by decay, and it is the outer terms that start at `a n 0 = −α n 0`

An implementer who builds the layer terms from the route (README line 260, "with initial values `α n 0 = 0`, `β n 0 = −b n 0` for `n ≥ 1`") gets terms that cannot satisfy the bound `‖α n τ‖ ≤ K e^{−c τ}` of the headline.

Take `x' = y`, `ε y' = −y`, `ξ = 0`, `η = 1`. Then `h = 0`, `x₀ = 0`, `Y τ = e^{−τ}`, and the exact solution is `y = e^{−t/ε}`, `x = ε (1 − e^{−t/ε})`. For `m = 1` the headline forces `a 1 t + α 1 (t/ε) = 1 − e^{−t/ε} + O(ε)` uniformly on `[0, T]` with `α 1` decaying, hence `a 1 = 1` and `α 1 τ = −e^{−τ}`: so `α 1 0 = −1`, not `0`, and `a 1 0 = 1 = −α 1 0`. With `α 1 0 = 0` the layer equation `α₁' = f (ξ, Y, 0) − f (ξ, h ξ, 0) = e^{−τ}` gives `α 1 τ = 1 − e^{−τ}`, which does not decay.

The headline itself is unaffected (it fixes only `α 0 = 0`, which is right). Replace the clause by: the layer terms `α n` are determined by decay at infinity (`α n τ = −∫_τ^∞ …`), `β n 0 = −b n 0`, and the outer terms take the initial values `a n 0 = −α n 0` for `n ≥ 1`; and re-read the attribution to Verhulst, p. 104, against the book.

## R02 (P2) — The route of §2.1 applies §1.3 to `A t = B (x t)`, which is Lipschitz in `t` only when `∂_y g` is; under the stated `C¹` hypothesis it is merely continuous, so the `C¹` form of Tikhonov's theorem is not supported by the route the README gives for it

The README says (line 209) that "the `C¹` hypothesis come[s] from the proof route", and the sources it cites assume smooth data, so the route is the only support for the statement at this generality.

§1.3 assumes `‖A t − A t'‖ ≤ q |t − t'|` and its threshold is `ε C q ≤ γ²/2`. In §2.1 the coefficient is `B (x t) = ∂_y g (x t, h (x t), 0)`; for `g` of class `C¹` this is continuous in `x`, not Lipschitz, so no `q` exists. (For the same reason the remainder is `o(‖w‖)`, not "a quadratic term", line 216. In §2.2, with `C²` data, both are fine.) I believe the `C¹` statement is true; it is the route that does not reach it.

Any one of these repairs it. (a) In the route of §2.1, replace the appeal to §1.3 by the time-dependent form of §1.2 already mentioned there: `x` is Lipschitz in `t` uniformly in `ε`, so `[ε τ₁, T]` splits into finitely many intervals, their number independent of `ε`, on each of which `B (x t)` stays within `γ/(2C)` of a constant stable map; the factor `C` per interval is absorbed by `e^{−γ ℓ/(2ε)}` for small `ε`. (b) State §1.3 with a modulus of continuity `ω` and the threshold `C ∫₀^∞ e^{−γ v} ω(ε v) dv ≤ 1/2`, of which the Lipschitz case is `ε C q/γ² ≤ 1/2`. (c) Ask for `g` of class `C²` in §2.1 and in `tikhonov`, as §2.2 does.

## R03 (P2) — Two numerical Checks give values that are not the suprema they name

A Check is there to be recomputed; these two do not reproduce.

In the Checks of Layer 1 (line 187), the best `C` for `A = [[−1, 10], [0, −1]]` at rate `γ = 1/2` is `sup_s e^{−s/2} (√(100 s² + 4) + 10 s)/2 = 7.37603`, attained at `s ≈ 1.99`; the README's `7.3759` is the value at `s = 2` (`7.37594`), and with `C = 7.3759` the hypothesis of §1.2 fails near `s = 1.99`. It should read `7.3761` (rounded up) or `7.37603`.

In the Checks of Layer 2 (line 311), for `x' = x − 2y`, `ε y' = 3x − 4y` from `(1, 0)`, the fast error of §2.2 divided by `ε` has supremum `0.3701` at `ε = 0.01` (attained at `t ≈ 0.020`) and `0.3743` at `ε = 0.001` (at `t ≈ 0.0026`), from the closed-form solution, for every `T ≥ 0.02`; the README has `0.3668` and `0.3738`. The slow values on the line before (`0.3708`, `0.3744`) do reproduce. Give the recomputed values and name the interval `[0, T]` the suprema are over.

## C01 — The README and the module docstring call the seven prose targets headlines "of the same standing" and the Lean file "not an exhaustive acceptance test"; they are corollaries, apart from §4.2

Lines 55–57 of the README and lines 12–16 of `Suggested.lean` leave a reader unsure whether the acceptance test omits main results. Six of the seven follow at once from a stated headline (the initial-layer estimate from §2.2 and §1.2, the invariance of `y = −L x` from `chang_decoupling`, repelling manifolds by time reversal, the dissipative bound by a constant barrier, the derivative bounds from the S-decomposition) or are not a formal statement (the matching principle), so omitting them is right. Saying so ("corollaries, stated in prose") would be accurate. Existence and uniqueness of §4.2 is the one the Summary lists as a result in its own right; it is statable at the pins with `bvpOperator`, and would be a natural addition if it is meant as a headline.

## C02 — The Tau Ceti boundary value theorem that §4.2 needs is not at the pin and is missing from the supplier contracts

`TauCeti.exists_hasDerivAt_and_mem_of_disjoint` is not in the pinned Tau Ceti (2fd255d); it is on Tau Ceti's main branch in `TauCeti/Analysis/ODE/BoundaryValue.lean`, with the hypotheses the route uses (continuous coefficient, disjointness of the transported boundary subspace, complementary dimensions). The README says so in §4.2 and in the scope section, but "From Tau Ceti" opens "All at the pinned commit" and does not list it, although §4.2's *Needs:* line depends on it. Add it there as one line that says it is on Tau Ceti's main branch and not at the pin.

## N01 — "The open roadmap …" is wording tied to the present state

Lines 43, 49 and 748 call TurningPointsAndUniformAiryExpansions and StiffStabilityDAEsAndGeometricIntegration "the open roadmap"; the roadmap's name alone stays true after they merge. Likewise "after the pin" (lines 559, 758) once C02 is settled.

## N02 — A full stop is missing in §4.5

Line 631: "on `[0, 1]`" runs into "This adapts".

## Questions for the author

- In step 2 of the route of §3.2, the deviation `w = y − k* x` is said to solve a slowly varying fast system. Under `GlobalSlowFastHyp 2` the constructed graph is only Lipschitz (smoothness of order `r` needs order `r + 2`), so `w` cannot be differentiated by the chain rule. Is the estimate meant for the difference of two solutions in the variable `y − h x`, or is another argument intended? I did not work the alternative through, so this is a question and not a finding.
- In the route of §3.5, the modified field uses a constant map `B̄` far from `K`. A convex combination of two stable maps need not be stable; is `B̄` meant to be a negative multiple of the identity, for which it is? The route does not say.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `exists_uniform_exp_bound` | `K = ∅`; `F = 0`; route constants | `s = n sᵢ + σ`, `n ≥ s/s* − 1` gives `2^{−n} M ≤ 2M e^{−(log 2/s*) s}` | sound | none |
| 1.2 `norm_exp_add_le` | `s = 0`; `F = 0`; `A = [[−1,10],[0,−1]]`, `D₂₁ = 0.01` and `0.1` | Grönwall: `φ ≤ C e^{C‖D‖s}`; ratio max `0.9224` on `[0,40]`; `det(A+D) = 0` at `0.1` | sound; constant `7.3759` wrong | R03 |
| 1.3 `norm_le_of_slowlyVarying` | Markus–Yamabe family; `q < 0`; `a > b` | `ε⁻¹∫u e^{−γu/ε} = ε/γ²`; eigenvalues `(−1 ± i√7)/4`; `C = 2.01340` at `s = 1.997`; threshold `0.000647`; failure factor `2.356` | sound | none |
| 2.1 `tikhonov` | `T < 0`; `d > T`; `C¹` data; `y − y³` example | `h` is `C¹` by the implicit function theorem; `(x(1) − e)/ε = −1.0801, −1.0999, −1.1019`; limit `e log(2/3) = −1.10217` | statement sound; route needs Lipschitz `B` | R02 |
| 2.2 `norm_sub_composite_le` | linear example, `ε = 0.01, 0.001` | slow `0.3708, 0.3744`; fast `0.3701, 0.3743` (README `0.3668, 0.3738`) | sound; Check values off | R03 |
| 2.3 `exists_vasilieva_expansion` | `x' = y`, `ε y' = −y`, `m = 1`; Verhulst Ex. 8.6 blow-up | `a₁ = 1`, `α₁ = −e^{−τ}`, `α₁(0) = −1`; blow-up `0.2603`, `0.04635` | statement sound; route false | R01 |
| 2.4 `exists_riccati_solution`, `chang_decoupling` | `A=1, B=−2, C=3, D=−4`; `F = 0` | `L₀ = −3/4`, `L'(0) = −3/32`, `L(0.01) = −0.7509422155`; rates `−0.50188, −398.498`; `H'(0) = −1/4`; defect `0.0775x − 0.1020y` | sound | none |
| 3.1 `isInvariantGraph_slowFastField_iff` | `v = 0`; interval `[0,0]`; Kuehn graph | `ε Dk f = −2εx²/(1−2ε) = g`; critical graph defect `−2εx²` | sound | none |
| 3.2 `exists_slowManifold`, `contDiff_of_isInvariantGraph` | `E = 0`; `F = 0`; `x' = 1`, `ε y' = −y + sin x` | `k = (sin x − ε cos x)/(1+ε²)`; distance `ε/√(1+ε²) = 0.0995037`; other graphs `+c e^{−x/ε}` unbounded | sound | question on step 2 |
| 3.3 `norm_sub_slowManifoldCorrection_le`, expansion | Kuehn; SSM Example 1; sine; linear | `h₁ = 2x²`; `0` (and `8x₁` without `∂_ε g`); `−cos x`; `3x/32 = −L'(0) x` | sound | none |
| 3.4 `norm_sub_invariantGraph_le`, `exists_tracking` | linear example via Chang variables | `x − u = −ε H v`, `y + L u = (1 − ε L H) v`: factor `ε` in the slow error only | sound | none |
| 3.5 `exists_locallyInvariant_slowManifold` | `K = ∅`; `r = 0` excluded; Verhulst Ex. 8.7 | `c e^{1/(εx)}` invariant; with `c = ε e^{−1/ε}` at most `ε` on `[1,2]` | sound | question on `B̄` |
| 4.1 comparison and stability | `b = επ²`, `u = −sin πx`; `ε u'' + u' = 1`; threshold example | barrier image `≤ −R`; `ε k² − αk + B ≤ −1/2`; ratios `0.418`, `1.000`; threshold `0.004044` | sound | none |
| 4.2 existence and uniqueness (prose) | Tau Ceti theorem on main | statement read: `Disjoint (F₀.map Φ(d)) F₁`, finrank sum, continuous `M`, `f` | sound; not at pin | C02 |
| 4.3 `abs_sub_elementaryComposite_le` | `f = 0`; `f = cos πx` | `L e = −ε f'`, `e(1) = −(A₀−u₀0)e^{−1/ε}`; ratios `0.388, 0.478, 0.483`; wrong-end error `0.990` | sound | none |
| 4.4 `outerCoeff_spec`, composite, matched | Holmes problem; `a = 1 + x` residual | `u₁ = (1−x)e^{1−x}/2`, `u₂ = (x²−6x+5)e^{1−x}/8`, `v₁` as stated; errors `0.862, 1.273, 1.347` and `0.971, 1.569, 1.680`; `u(1/2) = 1.65289008` | sound | none |
| 4.5 Kellogg–Tsan, S-decomposition | Holmes, `α = 1`; rate `3 > a` | ratios `5.356, 5.428`; `10.817, 10.868`; `ε u'(0) = 5.4338`; wrong rate `27.9`, `286.8` | sound | none |

- Source locators checked against the text: 0 of the 15 sampled targets (no cited text is legally readable; see below).
- Library declarations opened at the pins: `IsIntegralCurveOn` (`Mathlib/Analysis/ODE/Basic.lean:44`), `ODE_solution_unique_of_mem_Icc` (`ExistUnique.lean:252`), `dist_le_of_approx_trajectories_ODE` (`Gronwall.lean:188`), `TauCeti.le_mul_exp_of_le_add_mul_integral` (`Gronwall.lean:59`), `TauCeti.dysonSeriesLeft` (`DysonSeries.lean:165`), `hasDerivAt_dysonSeriesLeft_apply` (`:335`), `ODE.globalSolution` (`GlobalSolution.lean:207`), `lyapunovPerronSolution` (`LyapunovPerron/Basic.lean:529`), `norm_le_of_isIntegralCurveOn_of_bounded` (`:867`); all 18 `#check` lines elaborate.
- Cross-roadmap citations resolved: LinearSystemsAndControl §5.1 (`isHurwitz_iff_tendsto_exp`, README line 475 on main), AsymptoticExpansions Layer 11, LyapunovStabilityOfODEs 5.2, PeriodicAveragingForODEs; none missing.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`: 30 `sorry` warnings, no error, no other warning. Signatures printed with `#check @name` for a sample of six: no lost binder (`FiniteDimensional` instances are kept on the theorems).
- One-tactic probe (`rfl`, `simp` with the definitions unfolded, `infer_instance`, `simp_all`) on a scratch copy: none of the 30 statements closes.
- No change outside the roadmap folder; no `set_option`; no sorried data; duplication by object against the pinned Tau Ceti `Analysis/ODE/` and Mathlib `Analysis/ODE/`: nothing found.
- Overlap check: read LyapunovStabilityOfODEs, PeriodicAveragingForODEs, LinearSystemsAndControl (main) and searched all open heads for Tikhonov, slow manifolds, Fenichel, boundary layers, Kellogg–Tsan; nothing shared. PlanarOrientationDynamics and EvolutionaryGameTheory share vocabulary only.

Source independence: 0 passages compared with 0 sources (none of the seven cited books is legally readable here); largest share O'Malley 1991, about 20 of 81 citations; contents not compared (table of contents unread); the four layers draw on five different books, so no single table of contents can be followed.

Research link: Layer 3 is the attracting case of Fenichel's theorem as used in geometric singular perturbation theory (Kuehn 2015); §4.5 gives the Kellogg–Tsan bounds and S-decomposition used for layer-adapted meshes (Roos–Stynes–Tobiska 2008). Rests on the README's source list and Downstream consumers; the books were not read.

## Not verifiable

- Verhulst 2005 (Theorems 8.1, 8.2, Examples 8.6, 8.7): Springer, paywalled; not in the sources cache; locators for 1.1, 2.1, 2.2, 2.3, 3.5 unchecked.
- O'Malley 1991 (§§2B, 2D, 2E, 3A): Springer, paywalled; locators for 2.1, 2.2, 2.4, 4.4 unchecked.
- Shchepakina–Sobolev–Mortell 2014 (§§2.1, 2.2, 9.2, 9.3): Springer, paywalled; locators for 1.1, 1.3, 3.1–3.5 unchecked.
- Kuehn 2015 (Theorem 3.1.4, Example 3.1.6): Springer, paywalled; locator for 3.5 unchecked.
- Roos–Stynes–Tobiska 2008 (Lemmas 1.1, 1.8, 1.9, Theorem 1.4, (1.7), Remark 1.6): Springer, paywalled; locators for 4.1, 4.3, 4.4, 4.5 unchecked.
- Holmes 2013 and Lagerstrom 1988: Springer, paywalled; locators for the matching principle of 4.4 unchecked.
- Two numerical Checks not recomputed: the Markus–Yamabe ratios `0.442` and `0.090` (Layer 1), and the 30-digit quadrature for `a = 1 + x`, `b = x` (Layer 4).

Automatic checks set aside as false positives: the section comment "Route tools from Tau Ceti and Mathlib" at the end of `Suggested.lean` was reported as having no declaration under it; it holds 18 `#check` lines that pin library declarations, which is the permitted use.

## Source issues

- none

## For the human reviewers

- **Not tested.** All seven sources are Springer books with no legal open copy found (DOIs resolve only to paywalled pages). No locator, wording or table of contents was compared with a text; O'Malley 1991 has the largest share of citations.
- **Licence.** The README's "Prior formalization" section names the author's own repository lean-CKMA (Apache 2.0, commit f2c08ab) as provenance and says none of the material is formalized there; the repository was not opened.
