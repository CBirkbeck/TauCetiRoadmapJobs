# Review of InfiniteVolumeGibbsPointProcesses (pull request #3441 at e4d49a5)

**Verdict:** needs changes

**Summary.** Changes are needed, but only to two sentences: a Check of 1.2 and a parenthesis in a proof route of 1.3 each assert something false as written (both P2, each repaired by one sentence). Every stated theorem survived the adversarial pass, and the three findings and the correction of the previous review are repaired. There are five small corrections (three about proof routes of 3.4, 5.3 and 6.1, two about wording and a Lean hypothesis) and no format note. The licence of the prior formalisation and the printed sources that could not be read are left to the human reviewers.

## R01 (P2) — "The Bochner integrals of an infinite measure are all `0`" is false, and it is the reason given for the discontinuity of `P ↦ P univ`

In the third Check of 1.2 (README line 257) the sentence reads: "`P ↦ P univ` in `ℝ≥0∞` is not continuous, since the Bochner integrals of an infinite measure are all `0`." A reader takes from it that every infinite measure is indistinguishable from the zero measure for the topology of local convergence, which is not so.

Take `d ≥ 1`, a bounded measurable `Δ`, a point `x ∈ Δ` and `P = δ_{δ_x} + ∞ · δ_∅`. Then `P univ = ∞`, the bounded local function `F = 1{γ(Δ) ≥ 1}` has `∫ |F| dP = 1`, so it is integrable and `∫ F dP = 1 ≠ 0`. The conclusion of the sentence is true, for a narrower reason: against `∞ · δ_∅` a bounded local `F` is integrable only when `F(∅) = 0`, and then its integral is `0`, so every test integral of `∞ · δ_∅` vanishes.

Smallest change: "…is not continuous: every bounded local `F` has Bochner integral `0` against `∞ · δ_∅`, so this measure of total mass `∞` lies in every neighbourhood of the zero measure."

## R02 (P2) — "A stationary law has no atom at the origin almost surely, so `cubeEntropy ζ P 0 = 0`" is false on `E 0`, where the theorem it supports is stated

The route of `isCompact_specificEntropy_le` in 1.3 (README lines 325–326) justifies the bound at `k = 0` by this parenthesis, with no restriction on `d`; the theorem and its Lean statement hold for every `d`, and the README treats `E 0` explicitly everywhere else (the Check of 1.1 on `cube d 0` says "for `d ≥ 1`").

On `E 0` every law is stationary. For `P = δ_{δ_0}`, one point at the origin almost surely, the reference law puts mass `1 − e^{−ζ}` on that configuration, so `cubeEntropy ζ P 0 = −log(1 − e^{−ζ})`, which is `0.4587` at `ζ = 1`, not `0`. The route itself survives: on `E 0` every cube is the whole space, of volume `1`, so `cubeEntropy ζ P k = specificEntropy ζ P ≤ c = c |Λ_k|` for every `k`, including `k = 0`.

Smallest change: "(at `k = 0` and `d ≥ 1` a stationary law has no atom at the origin almost surely, so `cubeEntropy ζ P 0 = 0`; on `E 0` every cube is the whole space and `cubeEntropy ζ P k = specificEntropy ζ P ≤ c`)".

## C01 — The route of the converse in 3.4 does not say why outer configurations of infinite energy have probability zero

The route of `isInfiniteGibbs_iff_gnz` (README lines 659–668) identifies the conditional law on `Δ` "for `c` of finite energy" and stops. The integrated DLR equation of the Conventions gives the value `0 / 0 = 0` on outer configurations of infinite energy when `β > 0`, so it also needs these to be `P`-null, and that has to come from the equation. For the same reason the Papangelou intensity of the equation, read from the ball `B(ξ, R)`, and `gibbsIntensity` of the conditional energy can differ at inner configurations `y` with `H(y ∪ c) = ∞`, where the finite-volume characterisation of FiniteGibbsPointProcesses §5.2 is applied.

The statement is true; the missing step is short. On a large bounded `Δ'` the conditional density is `h(∅) ∏ᵢ λ*(yᵢ, y_{<i} ∪ c')`, in any order for almost every `y`. If `y` contains a finite `x` with `H(x) = ∞` at distance more than `R` from the complement of `Δ'`, list the points of `x` first: the first step to infinite energy has local energy `∞` by `IsFiniteRange`, and its factor is `0`. So almost surely no such `x` exists, and letting `Δ'` grow gives finite energy on every bounded set. One sentence to this effect before "For `c` of finite energy" would close the route.

## C02 — The intensity gap of 5.3 holds for cluster points taken along a common subnet, which the text does not say

"Boundary-condition measures" (README line 920) says that the two stationarised sequences "have cluster points `P̄` and `Q̄`", and "Intensity gap" (line 949) asserts `lawIntensity Q̄ − lawIntensity P̄ ≥ α` for them. The route compares the mean counts under `Qₙ` and `Pₙ` at the same `n`, so it gives the gap only when both limits are taken along the same subnet; for an arbitrary cluster point of each sequence nothing is proved. A common subnet exists, since the pairs lie in a product of two compact sets of `isCompact_setOf_cubeEntropy_le`. Say that `(P̄, Q̄)` is a cluster point of the sequence of pairs. `widomRowlinson_phase_transition` is unaffected, as it only asserts existence.

## C03 — The route of the ergodic limit in 6.1 uses 2.4, which assumes finite intensity; 6.1 and 6.2 do not

The route of `tendsto_takacsFiksel_div_volume` says "the sum is a Palm sum (2.4)" (README line 1001). `tendsto_palmSum_div_volume` assumes `lawIntensity P < ∞`; the hypotheses of 6.1 and 6.2 do not include it, and the integrability hypothesis does not give it for a general `f` (it is empty for `f = 0`). In 6.3 it does follow, from the moment bound with `f₁ = 1` and the GNZ equation.

The statement does not need it: the random measures `∑_ξ f^±(τ_ξ(γ − δ_ξ)) δ_ξ` have intensities `z* E[f^± e^{−β* h}]`, finite by the integrability hypothesis, and the argument of 2.1 applies to them directly. Either say so in the route, or add finite intensity to the hypotheses of 6.1 and 6.2.

## C04 — "Has a unique Gibbs measure" in the Check of 5.2 and in the Summary asserts existence, which the hypotheses of 5.2 do not give

The first Check of 5.2 (README lines 896–897) says that for `d = 1` "a finite-range energy with local energy bounded below has a unique Gibbs measure at every `z` and `β`", and the Summary (line 31) that "the Gibbs measure is unique". The theorem says that two Gibbs measures coincide, and 5.2 notes that translation invariance is not needed. Without it there may be none: for `H(x) = ∑_{ξ ∈ x} arctan(ξ)` on `ℝ`, which is non-degenerate, hereditary, measurable, of every range and has local energy at least `−π/2`, the DLR equations at `z > 0`, `β > 0` force the Poisson process of intensity `z e^{−β arctan ξ} dξ`, which is not stationary, so no infinite-volume Gibbs measure exists. "Has at most one Gibbs measure" in both places would be exact; existence is 3.3, under its own hypotheses.

## C05 — The estimator theorems ask for a minimiser at every configuration, where the proof and the prose use almost every one

In `takacsFiksel_consistent` and `pseudolikelihood_consistent` (`Suggested.lean` lines 899 and 923) the hypothesis `hmin` is quantified over all `n` and all `γ`. The contrast is continuous in `θ` on the compact `D` only for almost every `γ` (where the integrals over `Λ_n` of `|f| (1 + |h|) sup_D e^{−βh}` are finite); on the remaining null set the Bochner integral in the contrast can take its junk value `0` for some `β`, and a minimiser need not exist, so the hypothesis asks for more than the README's "every choice of minimisers … converges almost surely" and more than the proof uses. `∀ n, ∀ᵐ γ ∂P, …` would match both and can always be satisfied.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `localConfig`, `cube`, `lawIntensity`, `measurable_localConfig` | `2δ_a`; `n = 0`; `E 0`; `δ_{δ_x}` | `{a}`; volume `0` (`d ≥ 1`), `1` on `E 0`, `(2n)^0 = 1`; intensity `1` or `0` | holds | none |
| 1.2 `IsLocalBounded`, `lawLocalConvergence` | `F = 1`, `Δ = ∅`; `∞·δ_∅`; `δ_{δ_x} + ∞·δ_∅`; laws `Pₙ` | `(P univ).toReal`; all integrals `0`; `∫ 1{γ(Δ) ≥ 1} = 1`; entropy `≈ 2n log n` | definition matches Dereudre2019 lines 638–649; one Check sentence false | R01 |
| 1.3 `cubeEntropy`, `specificEntropy`, `tendsto_specificEntropy` | Poisson `t = 3`, `ζ = 1`; `δ_∅`; `ζ = 0`; `E 0`; `n = 0` | `1.295837`; `ζ(2n)^d`; ratios `∞` or `0`; constant sequence; `0/0 = 0` | holds: limit equals supremum by superadditivity over cells | none |
| 1.3 `isCompact_setOf_cubeEntropy_le`, `continuousOn_lintegral_count`, `isCompact_specificEntropy_le` | `ζ = 0`; `E 0`, `P = δ_{δ_0}`, `ζ = 1`; laws of `m δ_U` | set `⊆ {δ_∅}`; `cubeEntropy = −log(1 − e^{−1}) = 0.4587`; no cluster point | theorems hold; route sentence false at `d = 0` | R02 |
| 2.1 `tendsto_count_div_volume_cube` | tempering of `[-n, n]^d`; `E 0`; Poisson | `[-n,n] − [-k,k] ⊆ [-2n,2n]`, constant `2^d`; limit is `γ({0})` itself; variance `λ/(2n)^d` | holds; supplier §4.2 read | none |
| 2.2 `tendsto_count_div_volume_of_ergodic` | `E 0` (ergodic forces a Dirac law); `ℤ^d + U` | constant count equals mean; ratio exactly `1`; two copies give `2` | holds | none |
| 2.3 convex windows, both theorems | `W − W ⊆ (2D/ε)W`; `E 0`; negative early `a_n`; segment | constant `(2D/ε)^d`; ratio `γ({0})/1`; finitely many terms; `0/0 = 0` | holds; `E[f \| I^ℤ] = E[f \| I]` by common `L¹` limit | none |
| 2.4 `tendsto_palmSum_div_volume` | `ρ = 0`; `E⁰g = ∞`; `E 0`; Poisson isolated points | Palm measure `∞·0 = 0`, both sides `0`; limit `∞` by truncation; `γ{0} g(γ)` both sides; `λe^{−λ\|B\|}` | holds | none |
| 3.1 `IsFiniteRange`, `dlrWeight_filter_cthickening` | `R < 0`; `β = 0`; first step to `∞`; hard core `x = {R/2, 10R, 10.5R}` | filter empty; `z^{#y}` both; both `0`; local energy `0` against `∞` | holds by induction on points of `y`, both sides finite together | none |
| 3.2 `IsInfiniteGibbs`, `ae_isSimple_of_isInfiniteGibbs` | `z = 0`; `β = 0`; `E 0`, `z = 0.1`; `δ_∅`, `H = 0`; outer energy `∞` | `δ_∅`; Poisson (`d ≥ 1`); `0.14663` against Poisson `0.00468` multiple point; `1 ≠ e^{−z\|Δ\|}`; integrand `0/0 = 0` | matches Dereudre2019 lines 813–830; holds | none |
| 3.3 `klDiv_gibbsLaw_le` | `H = 0.4n + 0.15n(n−1)`, `z = 3`, `β = 0.7`, `\|Λ\| = 2`; `ζ = 0.01`; `E 0` grid of 5760 parameter sets | `0.486563 ≤ 4.534702`; `10.511766 > 0.02`; largest KL minus bound `0.0` (equality at `p = 0`) | holds; `H(∅) ≥ 0` under stability | none |
| 3.3 tightness, cluster points are Gibbs, existence | `z = 0`; `E 0`; `n = 0`; non-stationarity | `δ_∅` for `n ≥ 1`; constant sequence, limit is the Gibbs law; zero measure; cube at `(2n+1)e₁` empty | holds; Dereudre2019 lines 679–743, 837–912 | none |
| 3.4 `gnz_of_isInfiniteGibbs` | `β = 0`; `z = 0`; local energy at infinite-energy ball | Mecke equation; both sides `0`; such balls are null for `β > 0` | holds; Dereudre2019 lines 931–961 | none |
| 3.4 `isInfiniteGibbs_iff_gnz` | `z = 0`; hard core with close pair deep in `Δ'`; conditional energy `H(y ∪ c) − A#c` | `P = δ_∅`; density factor `0`; `≥ A#y` | holds with stability; route omits infinite-energy outer configurations | C01 |
| 3.4 intensity bound, `hardCore_intensity` | hard rods `z = 2, R = 1`; `z = 10, R = 0.5`; `β = 0`; `E 0` | `a = W(2) = 0.8526`, `ρ = 0.46022 = z·0.23011`; `1.140423 ≥ 0.909091`; `ρ = z ≠ ze^{−z\|B\|}`; `0.1466 > 0.1` | holds | none |
| 3.5 `jFunction_gibbs`, `jFunction_gibbs_of_range_le` | hard rods `r = 1, 1.5, 3`; `r < 0`; `H = ∞·1{0 ∈ x}`; `β = 0`, `H{0} = ⊤` | `0.46022, 0.19619, 0.015200`; `z/ρ = 4.3457`; `0 ≠ ρ`; `ze^{−z\|B\|} ≠ 0`; ratio `1/1` equals `boltzmann 0 ⊤` | holds | none |
| 4.1 `Percolates`, thresholds, zero-one law, scaling | `E 0`; `r = 0`; `r = −1/2`; `d = 2, r = 1`; `z = 0` | `sInf ∅ = ∞`; `∞`; `∞ ≠ z₂`; `1.4363/4 = 0.3591`; `z₂ = 1.1281/(π/4) = 1.4363`, `z₃ = 0.6530` | holds; Dereudre2019 lines 1185–1190, Calka2019 lines 1396–1403 | none |
| 4.2 bounds | `d = 2, 3, 4`; adjacent midpoints `(1/4,0)`, `(1/2,1/4)`; `p > 2/3` | `1/π = 0.3183`, `16 log 3 = 17.578`, `70.311`; `0.8536, 0.9330, 1`; half-open cubes disjoint; `zs^d > log 3` | holds; supplier §6.3 proves `θ(p) > 0` for `p > 2/3` | none |
| 5.1 `exists_coupling_subset_poisson` | `H = 0`; `z = 0`; `\|Δ\| = 0`; `β = 0`; `E 0`, `z = 0.1` | diagonal; `δ_∅` both; `δ_∅` both; Poisson `z`; `0.1466 > 0.0952` | holds for `d ≥ 1`; normalisation in `(0, ∞)` since weight `≤ (ze^{−βC})^{#y}` | none |
| 5.2 `isInfiniteGibbs_unique` | threshold algebra; `E 0`; `d = 1`; `H = ∑ arctan ξ` | `ze^{−Cβ} < z_d/R^d`; `∞·ofReal(e^{Cβ}) = ∞`, law determined; `z₁ = ∞`; no stationary solution | holds as "at most one"; Dereudre2019 lines 1191–1278 | C04 |
| 5.3 `widomRowlinson_properties` | `z = 0`; `z = 2, #x = 3, A = 1.7`; distance `1.5R`, `2.5R` | `0^{#x}` both; `0.266986` both; local energy below and equal to `\|B(0,R)\|` | holds | none |
| 5.3 representations, intensity gap, phase transition | `d = 1, R = 1, n = 3, z = 0.7, x = {3}`; five discs at one disc; disc touching the boundary; `c = 2, 4` | `0.4933` against `0.3476`; `ΔN = 1 − 5 = −4`; at most `3` inside components lost; `0.2707 > 0.25`, `0.0366 ≤ 0.0625` | marginals now agree with Dereudre2019 lines 1313–1360; gap needs a common subnet | C02 |
| 6.1 `integral_takacsFiksel`, ergodic limit | Poisson, `f = 1`; `f = 1{ξ₁ > 0}`; `zs = 0`; `f = 0` | `z* − z`; `(z* − z)/2` or `z* − z`; `−θ₁ e^{−θ₂h(0,∅)} f(0)` both; hypothesis empty, no bound on `ρ` | holds; Dereudre2019 lines 1627–1730 | C03 |
| 6.2 `takacsFiksel_consistent` | Poisson `K = 1, f = 1`; `D = {θ*}`; `D` not convex | zero set `z = z*`, all `β`; trivial; `e^{−βh}` monotone in `β` bounds the gap | holds; Dereudre2019 lines 1641–1808 | C05 |
| 6.3 `pseudolikelihood_consistent`, critical points | `H = 0`; hard core; void probability; derivatives of log pseudolikelihood | second contrast `≡ 0`; `h = ∞` excluded; positive; `∂/∂log z = C(1)`, `∂/∂(−β) = C(h)` | holds; estimator defined as in Dereudre2019 lines 1838–1886 | C05 |

- Earlier findings: R01 repaired ("`Qₙ` the law with density proportional to `z^{#x} e^{−z|Λ̃_n ∩ L_R(x)|}`", with a Check at `0.4933` against `0.3476`); R02 repaired ("if moreover `H` is stable", `hst` in `isInfiniteGibbs_iff_gnz`, forward direction now `gnz_of_isInfiniteGibbs` without stability); R03 repaired ("for `d ≥ 1` at `β = 0` the only infinite-volume Gibbs measure…" in the Conventions and the Checks of 1.1, 3.1, 3.2, 3.4); C01 repaired ("the half-open cube `m + [−s/2, s/2)^d`").
- Source locators checked against the text: 40 in Dereudre (arXiv v2; theorem, definition and equation numbers agree with the printed ones after the prefix `5.`), 1 in Calka (HAL version).
- Library declarations opened at the pin: `TauCeti.klDiv_eq_klDiv_fst_add_lintegral_condKernel` (`TauCeti/InformationTheory/KullbackLeibler/ChainRule.lean` line 175), the two variational lemmas (`Variational.lean` lines 202, 378), `InformationTheory.klDiv_map_le` (Mathlib `InformationTheory/KullbackLeibler/DataProcessing.lean` line 159), `ErgodicVAdd` (Mathlib `Dynamics/Ergodic/Action/Basic.lean` line 31), `Measure.bind_apply` (Mathlib `MeasureTheory/Measure/GiryMonad.lean` line 242); the pinned Tau Ceti has no point-measure, Gibbs, percolation or specific-entropy object.
- Cross-roadmap citations resolved: SpatialPointProcessFoundations §§1.1–1.3, 2.1, 5.1–5.3, 6.1, 7.1, 7.2, 7.4, 8.1–8.3; GeometryOfNumbersAndQuadraticArithmetic §4.2 (`TemperedFolnerSequence`, `tempered_action_pointwise`); ClassicalErgodicTheory §2.5; BernoulliPercolation §6.3; StochasticOrders §2.2 (all on main); FiniteGibbsPointProcesses §§1.1–1.2, 4.1, 4.3, 5.1–5.3, 6.3 (open head).
- Local copies: 15 declarations compared with SpatialPointProcessFoundations' on main and 15 with FiniteGibbsPointProcesses' at its head, all identical; the binders the copies drop are the suppliers' own.
- Elaboration: `Suggested.lean` elaborates with 35 `sorry` warnings and no other warning or error; the 35 theorems carry every hypothesis in their own signatures (the only section variable is `d`), and each was compared with its README statement, nothing changed. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 35 closes.
- Headline theorems: the 35 named headlines are all stated; the 10 unnamed ones are listed in the module docstring; no stand-in. No change outside the roadmap folder; no `set_option`, no sorry'd data.
- Dependency check output: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`.

Overlap check: read FiniteGibbsPointProcesses, SpatialCoxAndClusterProcesses, PointProcesses, PointProcessLikelihood, GibbsSpecificationsGeneralSpinAndPseudolikelihood, RandomClosedSetsAndBooleanModels, SpatialPointProcessFoundations, GibbsMeasuresAndTheIsingModel, MarkovRandomFieldsAndAutoModels; nothing shared (finite-volume Gibbs measures and the window pseudolikelihood are FiniteGibbsPointProcesses'; RandomClosedSetsAndBooleanModels, PointProcessLikelihood and PointProcesses each leave continuum percolation, Takacs–Fiksel estimation and infinite-volume Gibbs processes out; the lattice topology `localConvergence` is GibbsSpecificationsGeneralSpinAndPseudolikelihood's, a different object).

Source independence: 14 passages compared with 2 sources (Dereudre, Calka), none shared beyond formulas; largest share Dereudre, 42 of 59 locators; contents compared with Dereudre §§2.1–2.8 and 3.1–3.5: independent (Layers 2 and 4 have no counterpart section, 3.1–3.4 reorder §§2.2–2.5, §§2.6, 3.1, 3.4 and 3.5 are left out; the order inside Layers 5 and 6 is forced by 5.1 → 5.2 → 5.3 and 6.1 → 6.2 → 6.3). Daley and Vere-Jones, Georgii, Chiu–Stoyan–Kendall–Mecke and Møller–Waagepetersen could not be read.

Research link: The headline targets are the existence, uniqueness, phase-transition and estimator-consistency theorems of Dereudre (2019), with compactness from Georgii (2011) and Georgii–Zessin (1993); the README's boundary list names the continuations (Dereudre–Drouilhet–Georgii; Coeurjolly–Dereudre–Drouilhet–Lavancier). Rests on the README and on Dereudre's text.

## Not verifiable

- Daley and Vere-Jones (2008), Theorem 12.2.IV, Proposition 12.2.II, Corollary 12.2.V, Proposition 13.4.I: the citation resolves only to the publisher's paywalled page; the routes through the two ergodic suppliers were checked instead.
- Georgii (2011), (4.2), (4.6), (4.9), (15.8), (15.12)–(15.14): no legal copy found (publisher's landing page only); compactness and the limit were checked by the argument, not against the text.
- Chiu, Stoyan, Kendall and Mecke (2013), §3.3.4 and (3.110): no legal copy found; the derived values `1.4363` and `0.6530` were recomputed from the quoted constants.
- Møller and Waagepetersen (2004), Proposition 6.3, (6.33)–(6.35): no legal copy found; the two identities were derived from the GNZ equation and the refined Campbell theorem.
- Georgii–Küneth (1997), Georgii–Zessin (1993), Guyon (1995): cited through Dereudre, not read.
- Printed page numbers of Dereudre and of Calka: the arXiv and HAL versions were read, whose pagination differs.

Automatic checks set aside as false positives: two hits for a name the project does not cite as a supplier, both inside the file path `MSSS/PointProcesses/Palm.lean` of the prior formalisation, which is a directory of another repository and not a roadmap citation.

## Source issues

- **Misprint** in Dereudre2019 at proof of Lemma 5.3 (arXiv Lemma 3), second case of the construction: the source says the dominating Poisson process on the remaining cells has intensity `z e^{Cβ}`; it should be `z e^{−Cβ}`, as in the statement; affects nothing.
- **Misprint** in Dereudre2019 at proof of Proposition 5.10 (arXiv Proposition 10), last display: the source says the mean count in the ball is `v_d R^r` times the intensity; it should be `v_d R^d`; affects nothing.
- **Error** in Dereudre2019 at proof of Theorem 5.5 (arXiv Theorem 5), after the bound on the local energy of the random-cluster process: the source says that process dominates a Poisson process of intensity `2z e^{−c_d}`; it should be `z 2^{−c_d}`, the bound at inverse temperature `log 2`; affects the proof.
- **Gap** in Dereudre2019 at Theorem 5.2 (arXiv Theorem 2): the source says the equivalence holds for any probability measure, while its Definition 5.8 requires stationarity, which the equation does not express; it should be stated for stationary measures or for the DLR equations alone; affects a stated result.
- **Gap** in Dereudre2019 at proof of Theorem 5.5 (arXiv Theorem 5), the comparison of the intensities of the two accumulation points: the source says the difference of the limits is the limit of the differences; it should take both limits along one common subsequence; affects the proof.

## For the human reviewers

- Licence: the README (Prior formalization) says the targets of Layers 3–6 are stated in the author's repository lean-MSSS; that repository and its licence were not opened, and `Suggested.lean` was not compared with its files.
- Not tested: Dereudre's chapter, the source with the largest share of locators (42 of 59), was read in its arXiv version (1701.08105v2); wording and arrangement were compared with that text, not with the printed chapter.
- Licence: four printed sources (Daley and Vere-Jones; Georgii; Chiu, Stoyan, Kendall and Mecke; Møller and Waagepetersen) could not be read legally, so the wording of Layers 1 and 2 and of 3.5 was not compared with them.
