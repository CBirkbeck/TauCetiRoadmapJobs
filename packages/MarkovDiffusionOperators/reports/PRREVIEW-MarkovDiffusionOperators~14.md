# Review of MarkovDiffusionOperators (pull request #5420 at 90c5486)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `d2ef351`. Accepted: the new §9.2 (Poincaré and logarithmic Sobolev inequalities with constant `1/ρ` for `h · N(0, ρ⁻¹ I)`, `h` log-concave) was recomputed step by step — the equivalence with a density `e^{−U}`, the Ornstein–Uhlenbeck regularization, the weak limit, the reduction to compactly supported test functions against Tau Ceti's definitions at the pin, and the four Checks — and no false statement was found; the split of Layer 9 into §9.1 and §9.2 removes no item, and `Suggested.lean` is unchanged and elaborates. There is one small correction (three Lean names in code font that no file declares, two of them cited by name from CoulombAndRieszGases) and four format notes; none blocks. [BGL] and [Caffarelli2000] could not be read; that is left to the human reviewers.

## C01 — §9.2 gives three Lean names that `Suggested.lean` does not declare

In §9.2 (README lines 234 and 238) the two inequalities carry the names `logConcave_mul_gaussian_poincare` and `logConcave_mul_gaussian_logSobolev`, and the reduction to compactly supported functions the name `logSobolevInequality_iff_forall_hasCompactSupport`. None of the three occurs in `TauCetiRoadmap/MarkovDiffusionOperators/Suggested.lean` or in the pinned Tau Ceti, whereas the same section cites `gibbs_poincare` and `gibbs_logSobolev`, which are declared; and CoulombAndRieszGases §2.4 and its supplier contracts cite the first two as "MarkovDiffusionOperators §9.2's" declarations. A reader who searches for them finds nothing and cannot tell a proposed name from a statement that elaborates.

Both inequalities are statable at the pins: with `γ_ρ` written as `(stdGaussian E).map (fun x => (√ρ)⁻¹ • x)`, the statements `((γ_ρ).withDensity h).PoincareInequality (1 / ρ)` and `….LogSobolevInequality (1 / ρ)` under `0 < ρ`, `Measurable h`, `TauCeti.LogConcave h` and `IsProbabilityMeasure ((γ_ρ).withDensity h)` elaborate against `TauCeti.Probability.Concentration.Poincare.LogSobolev` and `TauCeti.Analysis.Convex.LogConcave`, and so does the iff for `μ.LogSobolevInequality C` over `ContDiff ℝ ∞` functions with compact support (written with `μ.entropy`). Either declare them (and add §9.2 to the list in the module docstring), or write the names as proposed ones in prose; if they stay undeclared, the two citations by name in CoulombAndRieszGases would say "the inequalities of §9.2".

## N01 — The `*Needs:*` line of §9.2 omits OrnsteinUhlenbeckSemigroup §1.2

"`Q_t h` is … smooth and positive" (line 235) holds for a merely measurable `h` because `Q_t h(x) = ∫ h(z) · mehlerKernel t x z dγ(z)`, the density form of OrnsteinUhlenbeckSemigroup §1.2 (rescaled): the smoothness in `x` is the kernel's, not `h`'s. The line lists §§1.1 and 1.3 only.

## N02 — Tau Ceti already has the Prékopa–Leindler property of the Gaussian measure

The first step of §9.2 takes the marginal against `volume` "after writing `dγ_ρ(y)` with its log-concave density". At the pin `TauCeti.Probability.hasPrekopaLeindler_stdGaussian` (`Probability/Distributions/Gaussian/PrekopaLeindler.lean`) gives the property for `stdGaussian E` directly, so `TauCeti.LogConcave.lintegral_prod_right` applies with `ν` the Gaussian after rescaling. Naming it would save an implementer the detour.

## N03 — The last Check of §9.2 needs `W` smooth

"For `h = e^{−W}` with `W` convex and finite, the constant `1/ρ` is the one of the Gibbs item of §9.1 for `V = W + ρ|x|²/2`" (line 244): the Gibbs item is stated for smooth `V`, so the comparison is for `W` convex and smooth.

## N04 — [Caffarelli2000] is cited without a theorem number

The sentence on Caffarelli's contraction theorem (line 234) and the reference entry give the article only; the number of the theorem in it would let a reader find the statement.

## Previous findings

The previous review of this folder read another pull request and had no finding. Its one remark on the roadmap's text, a format note on the local Bobkov converse of Layer 10 (the cancellation at `α = 0` comes from `I I'' = −1`), lies in text this change does not touch and stands as written there (line 251); nothing is asked here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §9.2 theorem: `h·γ_ρ` satisfies `PoincareInequality (1/ρ)`, `LogSobolevInequality (1/ρ)` | `d = 0`; `h ≡ 1`; half-line `d = 1`; `h(x₀) = ∞` | `d = 0`: both sides `0`. `h ≡ 1`: Gaussian, constant `1/ρ` sharp. Half-line: `Var = (1 − 2/π)/ρ`. `h(x₀) = ∞` forces `h = ∞` on an open set, excluded by mass 1 | true | none |
| "Equivalently" density `e^{−U}`, `U − ρ|x|²/2` convex | `h = 2·1_{x ≥ 0}`; `h = e^{−W}` | `U = ρx²/2 + c` on `x ≥ 0`, `+∞` else; `{h > 0}` convex with interior, so `h < ∞` everywhere and `U > −∞` | both directions hold | none |
| `Q_t h` log-concave, smooth, positive; `μ_{V_t}` Gibbs with `∇²V_t ≥ ρ` | integrand `h(e^{−t}x + s y)·g_ρ(y)` | log-concave in `(x, y)` (linear substitution, product); marginal by `LogConcave.lintegral_prod_right`; `h ≤ e^{affine}` so `Q_t h < ∞`; `∫ Q_t h dγ_ρ = 1`; `V_t = −log Q_t h + ρ|x|²/2 + c` | true; needs OU §1.2 for smoothness | N01, N02 |
| Weak convergence `μ_{V_t} → μ` | `g` bounded continuous | `∫ g Q_t h dγ = ∫ (Q_t g) h dγ`; `|Q_t g| ≤ ‖g‖_∞`, `Q_t g → g` pointwise, `h ∈ L¹(γ_ρ)`: dominated convergence | true; OU §1.3, third consequence, covers `h ≥ 0` integrable | none |
| Passage to the limit on `C_c^∞` | `f ∈ C_c^∞` | `f²`, `f² log f²` (value `0` at `f = 0`), `‖∇f‖²` bounded continuous; `Var = ∫f² − (∫f)²`, `Ent = ∫f² log f² − (∫f²)log ∫f²` continuous in the integrals | true | none |
| `LogSobolevInequality C` from `C_c^∞`, any probability `μ` | `f` smooth, `f², f² log f² ∈ L¹`, `∇f ∈ L²`; cutoffs `χ_R f` | `‖f∇χ_R‖₂ ≤ ‖f‖₂/R → 0`; `|χ²f² log(χ²f²)| ≤ |f² log f²| + f²/e`, dominated; no density used | true, matches the definition at the pin | C01 (name) |
| Check: half-space | `d = 1`, `f(x) = x` | `E|Z| = √(2/π)`, `E Z² = 1`, `Var = (1 − 2/π)/ρ ≈ 0.363/ρ < 1/ρ`; `0^a·2^b = 0 ≤ h` | true | none |
| Check: convex body `K` | `h = γ_ρ(K)⁻¹1_K` | `1_K(x)^a 1_K(y)^b ≤ 1_K(ax + by)` by convexity; mass 1 | true | none |
| Check: `[−2, −1] ∪ [1, 2]` | `f = ∓1` on the two intervals | mean `0` by symmetry, variance `1`, `∫‖∇f‖² dμ = 0`: `1 ≤ C·0` fails for every `C`; indicator not log-concave (midpoint `0`) | true negative control | none |
| Check: `h = e^{−W}` | `W` convex finite | `V = W + ρ|x|²/2`, `∇²V ≥ ρ` when `W` is `C²`; the Gibbs item needs `V` smooth | true for smooth `W` | N03 |
| Summary sentence and scope bullet on §9.2 | against §9.2 | same hypotheses (`h` log-concave, probability measure) and constant `1/ρ` | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 | OrnsteinUhlenbeckSemigroup §§1.1, 1.3 and 2.1 | on `main`, "1.1 The kernels and the semigroup on functions", "1.3 Reversibility and invariance", "2.1 The generator and the backward equation" | yes: the semigroup law, the Mehler form and the `L^p(γ)` contraction (1.1), reversibility (1.3), the backward equation for `C²` `f` with polynomially growing second derivative, which covers `C_c^∞(ℝᵈ)` (2.1) | untouched *Needs:* line under the new heading |
| §9.1 | PDE §5.1 (E20) | on `main`, "5.1 Interior `H²` and `Hᵏ` estimates (E20)" | yes: interior `H^{k+1}_loc` regularity for `u ∈ H¹_loc`, and `u ∈ C^∞(Ω)` for smooth coefficients and data; `Δ − ∇V·∇` with smooth `V` has smooth coefficients, locally bounded | the `H¹_loc` input is proved in §9.1 itself |
| §9.2 | OrnsteinUhlenbeckSemigroup §1.1 | on `main`, "1.1 The kernels and the semigroup on functions" | yes: the Mehler form of the semigroup | used rescaled to `γ_ρ` |
| §9.2 | OrnsteinUhlenbeckSemigroup §1.3 | on `main`, "1.3 Reversibility and invariance" | yes: symmetry on `L²(γ)` and `(h·γ).bind = (P_t h)·γ` for `h ≥ 0` integrable | none |
| §9.2 | LogConcaveFunctionalInequalities §§2.3–2.4 | at this head, "2.3 The Bakry–Émery logarithmic Sobolev inequality", "2.4 The Poincaré inequality" | yes: `κ`-strongly convex finite `V`, constant `1/κ`; its new scope bullet gives §9.2 the singular case | comparison, not a supplier |
| Downstream consumers | CoulombAndRieszGases (§2.4) | at this head, ordered gases, `ρ = βn^{1−s}κ` | yes: density `h·γ_ρ`, `h` log-concave and vanishing off the chamber | cites the undeclared names (C01) |

- Source locators checked against the text: 0. The change adds no locator into [BGL] (56 citations of it, all in untouched text) and one unnumbered citation, [Caffarelli2000], unread. Of the seeded sample only 9.1 and 9.2 lie in changed text; 9.1 is a new heading over unchanged items.
- Library declarations opened at the pin: `MeasureTheory.Measure.PoincareInequality`, `LogSobolevInequality` (`Probability/Concentration/Poincare/LogSobolev.lean`), `poincareInequality_iff_forall_hasCompactSupport` (`Probability/Concentration/Poincare/CompactSupport.lean`, finite measure, finite dimension), `TauCeti.LogConcave` (`Analysis/Convex/LogConcave.lean`), `TauCeti.LogConcave.lintegral_prod_right`, `TauCeti.hasPrekopaLeindler_volume` (`MeasureTheory/Integral/PrekopaLeindler/Basic.lean`), `TauCeti.Probability.hasPrekopaLeindler_stdGaussian`.
- Cross-roadmap citations resolved: 6 (table above).
- Record: the 11 layers of the merge base keep their ids and titles; no item removed; the five models stand unchanged under the new heading 9.1; no heading anchor renamed.
- Automatic checks: one flagged (an undeclared name, part of C01); the two names listed as found nowhere in the libraries (`Bobkov.logSobolevInequality`, `DiffusionTriple.fundamentalIdentity`) are this file's own declarations. Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration of `TauCetiRoadmap/MarkovDiffusionOperators/Suggested.lean`: eleven `sorry` warnings, nothing else; no `set_option`, no sorried data; the file is unchanged, so the one-tactic probe was not repeated. Probe of the three §9.2 statements in scratch: they elaborate (three `sorry` warnings).
- Description against the head: its line on this roadmap (Layer 9 split into §9.1 and a new §9.2, consumed by CoulombAndRieszGases §2.4) agrees. Nothing changed outside the folders the pull request owns.
- The other open pull request that changes this roadmap merges cleanly with this head; no order is needed.

Overlap check: read LogConcaveFunctionalInequalities, OrnsteinUhlenbeckSemigroup, GaussianIsoperimetryAndClusters; shared with LogConcaveFunctionalInequalities are the Poincaré and logarithmic Sobolev inequalities of strongly log-concave laws: it owns finite strongly convex potentials (§§2.3–2.4), this roadmap owns the singular case (§9.2), and both texts say so; Caffarelli's contraction theorem is outside both; the Ornstein–Uhlenbeck kernel semigroup stays with OrnsteinUhlenbeckSemigroup.

Source independence: changed passages only; 8 changed passages read, 0 compared with a source, since the only source they cite, [Caffarelli2000], could not be read and is cited for a remark, not for wording; largest share BGL (56 citations, none in the change), unread; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §9.2 gives the Bakry–Émery Poincaré and logarithmic Sobolev inequalities (Bakry, Gentil and Ledoux, 2014) for log-concave perturbations of Gaussian measures, the setting of Caffarelli's contraction theorem (2000); CoulombAndRieszGases uses it for one-dimensional ordered gases. Rests on the README and the CoulombAndRieszGases README, no source read.

## Not verifiable

- [Caffarelli2000] (that the Brenier map from `γ_ρ` to `μ` is 1-Lipschitz, and that this gives another proof): the DOI belongs to a paywalled publisher and the arXiv search failed; unread. It is a remark, not on the route.
- [BGL]: recorded as uncertified; none of its locators lies in changed text.

## Source issues

- none

## For the human reviewers

- **Not tested.** [BGL] carries most of the README's citations (56) and remains unread; the change adds none, so wording and arrangement were not compared with it.
- **Not tested.** README §9.2 (line 234) attributes a 1-Lipschitz Brenier map to [Caffarelli2000] for log-concave `h` that may vanish or be singular; the article was not read, and the citation has no theorem number.
