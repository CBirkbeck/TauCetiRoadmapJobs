# Review of GibbsSpecificationsGeneralSpinAndPseudolikelihood (pull request #3388 at ae4e3eb)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons, both repaired in a line each: one Check of 3.2 states a threshold (`|J| < ½`) that the computation it describes does not give (it gives `|J| < ¼`), and `Suggested.lean` carries a `set_option … in`, which the acceptance file may not contain (an `abbrev` removes the need). Every stated theorem survived the adversarial pass, and all numerical Checks I recomputed agree. There are three small corrections and two format notes, none blocking. None of the four cited texts could be read from a legal place, so no locator was checked against its source; that, and the coincidence of some names with two public formalisations, is left to the human reviewers.

## R01 (P2) — The negative control for `oscENNReal` in 3.2 gives the wrong threshold: a criterion summing `|B| · osc` accepts the potential for `|J| < ¼`, not for every `|J| < ½`

The Check (README, line 402) says that with the real `Potential.osc` "a criterion summing `|B| · osc` would accept the potential of the previous Checks for every `|J| < ½`". Compute it for that potential (`Φ_{{i}} = x²/4`, `Φ_{{i,i+1}} = −J tanh x_i tanh x_{i+1}` on `ℤ`): the self-energy contributes `1 · 0` (the junk value), and each of the two bonds through `i` contributes `|B| · osc = 2 · 2|J|`, so the sum is `8|J|` and the criterion `8|J| < 2` holds exactly for `|J| < ¼`. For `¼ ≤ |J| < ½` the sentence is false. The value `|J| < ½` belongs to the correct factor `|B| − 1` (sum `4|J|`, as the Check two bullets above computes), and with that factor the real and the extended oscillation give the same answer (`0 · 0 = 0 · ∞ = 0`), so it cannot be what this control is about.

The smallest change: replace "for every `|J| < ½`" by "for every `|J| < ¼` (the sum is `8|J|`), although with the extended oscillation the same sum is `1 · ∞ = ∞` for every `J`". That is the contrast the control is after: the junk value `0` hides the unbounded self-energy that the `|B|`-weighted sum should see.

## R02 (P2) — `Suggested.lean` uses `set_option warn.classDefReducibility false in` on `localConvergence`

The acceptance file may contain no `set_option`, including the `… in` form (line 345); a statement that needs an override is restated so that it elaborates under the defaults. Without the line, Lean warns that the definition `localConvergence`, whose type is the class `TopologicalSpace`, is semireducible. I removed the line and changed `def localConvergence` to `abbrev localConvergence` in a scratch copy: the file elaborates with the 32 `sorry` warnings and nothing else, and the six statements that use it through `@IsCompact`, `@closure` and `@nhds` are unchanged. (`@[instance_reducible] def`, which the warning itself suggests, is the other option.) The pull-request description's sentence that the file "compiles with only `sorry` warnings" is then true without qualification.

## C01 — The overview says the layers "follow" two books, which the next sentence and the layers themselves contradict

README lines 54–58: "Layers 1–4 follow Georgii … Chapters 2–4 and 8. Layer 5 follows Gaetan–Guyon … §5.4 and Appendix C". A roadmap does not present itself as following a source, and here it does not: by the README's own locators Layer 1 draws on Chapter 2, Layer 2 on Chapter 4, Layer 3 on Chapter 8 and Layer 4 on Chapter 3, placed last because it needs only the finite-spin case; Layer 5 reorders Gaetan–Guyon (Appendix C between §5.4.3 results) and replaces their Lemma 5.1 by a martingale version. Saying "The results of Layers 1–4 are in Georgii …, Chapters 2–4 and 8; those of Layer 5 in Gaetan–Guyon …" states the same fact without the claim.

## C02 — The module docstring lists the convexity of the Gibbs set as one of this README's own prose targets, but 2.2 takes it from DimerModelsAndLozengeTilings 4.5

`Suggested.lean`, lines 15–20, names six prose targets, among them "the convexity of the Gibbs set (2.2)". README 2.2 (line 274) and the supplier contracts give convexity to DimerModelsAndLozengeTilings 4.5, and the pull-request description counts five prose targets ("§§1.1, 2.1 (two), 5.2, 5.4"), without it. Drop the clause from the docstring, or say there that it is the supplier's.

## C03 — "Downstream consumers" names a roadmap, InfiniteVolumeGibbsPointProcesses, that exists neither on main nor among the open roadmap pull requests

README line 721 says the Gibbs point processes of the family "(FiniteGibbsPointProcesses, InfiniteVolumeGibbsPointProcesses) are built without it". FiniteGibbsPointProcesses is an open roadmap; I found no roadmap of the second name on main or at any open head, so a reader cannot check the sentence. Name only the roadmap that exists, or drop the second name until it does.

## N01 — `homogeneousPotential` picks its site with `Exists.choose`

The site is unique in both branches, so the definition is determined, but a choice-free body is as short: for nonempty `B` let `i := B.min' h`, then test `B = {i}` and `B = {i, i + 1}`. Offered, not required.

## N02 — The closing `#check` block pins `Bool` and pins `Measure.pi` twice

`#check Bool` (line 899) pins nothing a proof route uses, and lines 873 and 879 check the same declaration under two spellings.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `isAdmissible_of_isAbsSummable` | Lebesgue on ℝ, Φ = 0; E = ℕ, `ρ{n} = 2^{−n−1}`, `Φ_i = −ω_i²`; uncountable `I` | `Z_Λ = ∞` (finiteness needed); `Z = ∑ 2^{−n−1}e^{n²} = ∞` (boundedness needed); tail of summable family has finite ε-support | holds | none |
| 1.1 `exists_specification_gibbsKernelWith` | Λ = ∅; ρ = 0; non-probability μ | `H_∅ = 0`, `Z_∅ = 1`, kernel = Dirac at ω; `[NeZero ρ]` gives `Z > 0`; `bind` = integrated form since exterior ≤ product σ-algebra | holds | none |
| 1.1 `gibbsKernelWith_count_eq_gibbsKernel` | E empty with Λ ≠ ∅; non-summable H; `E = Bool`, `h = 1` | no ω exists; `tsum` junk 0 on both sides; both give mass `e/(e+e⁻¹) = 0.8808` to `+1` | holds | none |
| 1.2 `isUniformlyQuasilocal_iff_isQuasilocal` | `f = limsup ω_n` on `{0,1}^ℕ`; uncountable `I`; E empty | values 0 and 1 on configurations agreeing on any finite Δ; Tychonoff + discrete uniformity basis = agreement on finite sets; kernel values ≤ 1 so `toReal` loses nothing | holds | none |
| 1.2 `isUniformlyQuasilocal_of_isAdmissible` | ω, η agreeing on Δ ⊇ base of C | `juxt Λ ω ζ`, `juxt Λ η ζ` agree on Δ; weights within `e^{±ε}`, ratio within `e^{±2ε}` | holds | none |
| 1.3 `map_gibbsKernelWith_singleton`, locality | `E = [−1,1]`, `Φ_i = −h ω_i`, `h = 1`; pair `−J x_0 x_2` on path graph | density `1.15652` at `y = 1`, `0.15652` at `y = −1`; `{0,2}` not a clique and density at 0 depends on `x_2` | holds | none |
| 2.1 `localConvergence_eq_of_countable` | `δ_{1/n} → δ_0` on ℝ; countable discrete E | cylinder `{x_0 = 0}`: mass 0, limit 1 (not local); cylinders clopen and a countable π-system base, so both topologies agree | holds | none |
| 2.2 `isGibbs_of_tendsto_bind`, `gibbsSet_nonempty_isCompact`, (b), `mem_gibbsSet_of_tendsto` | `I` empty; Φ = 0; index set of (b) empty; `Φ_n → Φ₀` | one-point shift, Dirac is Gibbs; Gibbs set = `{(ρ/ρ(E))^{⊗I}}`; closure of ∅ compact; `‖H^n_Λ − H_Λ‖ ≤ ∑_{i∈Λ}‖Φ_n − Φ₀‖_i → 0` | holds | none |
| 3.1 Dobrushin, both forms | `j = i`; E empty, I nonempty; zero potential | `c_ii = 0` (kernel is exterior-measurable); no probability measure exists, `[Nonempty E]` present in the existence form; all `c_ij = 0` | holds | none |
| 3.2 `dobrushinCoeff_gibbsKernelWith_le`, criterion, high temperature | continuous spins `J = 0.3, 0.45`; Ising `d = 2`; `x²/4` self-energy; `β = 0` | exact `c = 0.148885, 0.221278` (at neighbour sums ±1) ≤ `J`; `tanh(2β)/2 ≤ β`, thresholds `0.25`, `0.25541`, `0.27465`; `0·∞ = 0`, `√(2/3) = 0.816497`; `ofReal 0 · sup = 0` | holds | none |
| 3.2 negative control for `oscENNReal` | `|B| · osc` on the Gaussian example | sum `= 2·(2·2|J|) = 8|J|`, accepted iff `|J| < ¼`; README says `|J| < ½` | false sentence | R01 |
| 4.1 `existsUnique_isStationaryMarkovChain` | 3×3 example, uniform α | stationary vector `(9, 12, 7)/28` satisfies `αP = α`; uniform α gives `(αP)(1) = 0.4 ≠ 1/3` | holds | none |
| 4.2 Theorem (3.5) statements, `transitionOfDetermining_eq` | Ising `(0.7, 0.3)`, `(−1.2, 0.5)`, both `a`; 3×3; `r` rescaled | `P = [[0.939239, 0.060761], [0.484535, 0.515465]]` = transfer-matrix chain, stationary `0.888572`; second `P` as in README; `Q/q` row sums `1.878478, 0.546811` and `1.5, 1.02, 0.72`; formula invariant under `r ↦ cr`; algebra `Q r(y)/(q r(x)) = P(x,y)` | holds | none |
| 4.3 `exists_isPositiveHomogeneousMarkov_iff` | E empty; `B = {i, i+1} = {j, j+1}` | both sides vacuously true; `i = j`, so the chosen site is unique | holds | N01 |
| 5.1 coding lemma | Λ = ∅; zero potential on `Bool`; even sites of ℤ in `{0,1,2,3}` | Dirac both sides; `pseudoLogLik = −4 log 2`, `codingLogLik = −2 log 2`; `H_Λ = ∑_{i∈Λ} H_{{i}}` exactly on an independent set | holds | none |
| 5.2 weak law, frequency lemma, CLT | `m = 0`; `ρ^m(A) = ∞`; `R ↦ OR` | `c ≤ 1` forced, event `{1 ≤ c − ε}` empty; block hypothesis fails so vacuous; `(OR)ᵀ(OR) = V`, limit `N(0, I)` invariant; Chebyshev `M²/(ε²N)` | holds | none |
| 5.3 minimum contrast, coding, pseudolikelihood | `U_n(α) = α − 2·1(|α − a_n| ≤ 1/n)`; `η_k ≤ 0`; `K(θ₀) > 0`; `C₁ = ∅` | minimiser `1/2 + 1/n → 1/2 ≠ 0`; modulus event is everything, hypothesis fails; separation at `α = θ₀` fails; contradicts strictly increasing windows; contrast `κ₁ c K(α)` | holds | none |
| 5.4 normality, likelihood-ratio test | Ising chain `(h, J) = (0.3, 0.4)`; averaged information; `q = p`; `q = 0` | `1 − tanh² 1.1 = 0.359201`, `1 − tanh² 0.3 = 0.915137`; covariance `I/N → 0`; statistic 0, `chiSquaredMeasure 0 = δ_0` at the pin; `χ²_p`; `R I⁻¹ = R⁻ᵀ`; KL `0.308824`, `0.511641` | holds | none |
| `localConvergence` (definition) | `def` without the option; `abbrev` | class-reducibility warning; 32 `sorry` warnings only | override not needed | R02 |

- Source locators checked against the text: 0 of 49 (37 Georgii, 9 Gaetan–Guyon, 3 Besag and van Lieshout); no cited text is readable from a legal place.
- Library declarations opened at the pin: `TauCeti.Probability.chiSquaredMeasure` and `isProbabilityMeasure_chiSquaredMeasure` (`ChiSquared/Basic.lean` 209, 229), `TauCeti.covMatrix` (`Moments/Covariance.lean` 72), `Matrix.exists_mulVec_eq_smul_of_pos` and `Matrix.exists_eq_smul_of_mulVec_eq_smul` (`PerronFrobenius/Positive.lean` 232, 159), `TauCeti.Measure.exists_isProjectiveLimit_of_countable` (`ProjectiveLimit/Countable.lean` 165), Mathlib `TendstoInDistribution` (`ConvergenceInDistribution.lean` 64); no Gibbs specification, Dobrushin coefficient or local-convergence topology in pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: GibbsMeasuresAndTheIsingModel Conventions, 1.3, 2.1, 2.2, 3.1, 3.2, 5.2; DimerModelsAndLozengeTilings 4.4–4.5; MathematicalStatisticsAsymptotic 1.1–1.3, 5.1; MathematicalStatisticsFoundations 8.1; MarkovChainsAndRenewal 3.2; MarkovRandomFieldsAndAutoModels 1.2, 2.1, 5.1, Layer 3 (open head). The 21 local copies in `Suggested.lean` agree textually with GibbsMeasuresAndTheIsingModel's on main.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 32 `sorry` warnings and no other message. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) on all 32 theorems: none closes. `#check @name` pass: the 17 binders reported as dropped are `[TopologicalSpace E]`, `[MeasurableSpace E]` or `[Fintype E]` on definitions that do not use them; no statement loses a hypothesis it needs.
- Numerical Checks recomputed (pure Python): 1.3, 3.2, 4.3 and 5.4 values listed above; all agree except the threshold of R01.

Overlap check: read GibbsMeasuresAndTheIsingModel, DimerModelsAndLozengeTilings, MathematicalStatisticsAsymptotic, MarkovRandomFieldsAndAutoModels, ConstructiveFieldTheoryPhi4, FiniteGibbsPointProcesses; nothing shared. Finite-spin kernels, potentials and Dobrushin's coefficient stay with GibbsMeasuresAndTheIsingModel (copied, not restated); finite-volume coding identity and pseudolikelihood stay with MarkovRandomFieldsAndAutoModels 5.1; consistency under uniform convergence stays with MathematicalStatisticsAsymptotic 5.1 (the one-sided contrast theorem of 5.3 is a different statement).

Source independence: 0 passages compared with 0 sources (Georgii, Gaetan–Guyon, Besag and van Lieshout unreadable); largest share Georgii, 37 of 49 locators; contents compared with Georgii by the chapter numbers the README's own locators give (Layers 1, 2, 3, 4 ↔ Chapters 2, 4, 8, 3: not in the source's order, not a run): independent on that evidence, table of contents itself not read.

Research link: Layers 1–3 are the existence and Dobrushin uniqueness theory of Georgii (2011), Layer 5 the coding and pseudolikelihood asymptotics of Besag (1974) and Gaetan–Guyon (2010, Theorems 5.4, 5.6), a prerequisite of the Comets–Janzura normality the README lists as beyond; rests on the README.

## Not verifiable

- Every locator into Georgii, *Gibbs Measures and Phase Transitions* (2nd ed., 2011): the publisher's page is in no licence class and no legal copy was found; includes the claims about Example (2.27), the remark after (8.8) and Comment (3.8)(2).
- Every locator into Gaetan–Guyon (2010): paywalled; includes the README's statements that their proof of Lemma 5.1 conditions on the variables in question and that their `I_n^C` on p. 199 is an average.
- Besag (1974), §6.1, pp. 211–212: the journal page refused access.
- van Lieshout (2019), p. 64: not readable.
- The contents of the two public formalisations named under *Prior formalization* were not opened.

Automatic checks set aside as false positives: the section comment before the closing `#check` lines was reported as having no declaration under it; the `#check` pins of library declarations are what stands under it, and they are allowed.

## Source issues

- none

## For the human reviewers

- **Not tested.** Georgii (2011) carries 37 of the README's 49 locators and could not be read: neither the wording nor the table of contents was compared with it. Gaetan–Guyon, Besag and van Lieshout were unreadable too.
- **Licence.** README lines 906–949 say that `IsQuasilocalFun`, `IsNearestNeighbour` and `IsPositiveHomogeneousMarkov` are also names in or4nge19/GibbsMeasure (Apache-2.0 per the README), and that lean-MSSS (the author's, Apache-2.0) proves variants; I did not open either repository to compare statements.
- **Source claims.** The README asserts two defects in Gaetan–Guyon (proof of Lemma 5.1, p. 194; the normalisation of `I_n^C`, p. 199) and adapts both statements; someone with the book should confirm them before they enter the errata register.
