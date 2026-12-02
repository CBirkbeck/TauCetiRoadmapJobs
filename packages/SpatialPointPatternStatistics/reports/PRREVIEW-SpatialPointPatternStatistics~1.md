# Review of SpatialPointPatternStatistics (pull request #3451 at 7c60c63)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the consistency of the K estimator for ergodic stationary processes, the theorem Layer 4 is built to reach, is statable at the pins but is not in `Suggested.lean`, which states only its reduction to assumed ergodic limits. I recomputed every Lean statement and every Check and found no false mathematics; all supplier citations resolve and the file elaborates with `sorry` as its only warning. There are three small corrections and one format note, none blocking. None of the nine cited sources could be read from a legal place, so no source locator is verified; that, and the edition of the most-cited book, are left to the human reviewers.

## R01 (P2) — The ergodic case of the consistency theorem of 4.5 is statable at the pins and is absent from `Suggested.lean`

The acceptance test would pass without the roadmap ever proving that K̂ is consistent for a single process. `ae_tendstoUniformlyOn_ratioTranslationK` (`Suggested.lean`, lines 686–704) takes the three almost sure spatial limits as its hypothesis `herg`. The statement that discharges them, the "Ergodic processes" bullet of 4.5 (README, line 565), is the form the cited source theorem has (the README cites it "for ergodic processes") and is the part of Layer 4 that no supplier provides: the scope section says of the Palm-sum limits along convex dilates that the other roadmap "does not state" them and "the route of 4.5 derives them".

The module docstring (lines 48–50) calls this case "a composition" of the stated theorem with the tempered pointwise ergodic theorem. The README's own route is not one step: it verifies the tempered Følner conditions for dilates, builds the smoothed observables, applies the refined Campbell theorem, squeezes the window sums, and truncates where `𝒦(b) = ∞`. I checked that the statement elaborates against this file's definitions under the defaults: for `1 ≤ d`, a probability measure `P`, measurable `N`, `ErgodicVAdd (E d) (PointMeasure (E d)) (P.map N)`, `intensityDensity … (unitCube d) = lam` with `0 < lam`, `kFunction P N (fun _ => lam) r₀ < ∞`, and `W₀`, `a` as in the stated theorem, the same conclusion.

The smallest change: add that theorem, with `sorry`, next to the stated reduction, give the bullet its Lean name, and drop the ergodic case from the docstring's list of headlines not stated. The other prose-only headlines are corollaries of stated ones and I do not ask for them; the sentence "It is not an exhaustive acceptance test" (README, line 61) can then stay as it is.

## C01 — The description lists DeterminantalPointProcesses among the suppliers that are open pull requests, but it is on main

Under "Suppliers, open PRs" the description has "DeterminantalPointProcesses §§2.2 and 7.3 (test cases), in the Checks of §2.5". The roadmap is on main, and its §2.2 (pair correlation) and §7.3 (the Gaussian model) are there as cited. Move the line under "Suppliers, on main"; SpatialCoxAndClusterProcesses is then the only open supplier.

## C02 — In `lintegral_markTranslationEstimator` the normalisations `lam` and `cw` are tied to nothing, and `typicalMarkLaw` and `markPairMean` appear in no statement

The conclusion (`Suggested.lean`, lines 747–748) is `λ² c_w · markWeightedK lam cw bw r`, which is `∫_(b(0, r)) b_w` for every `0 < lam` and `0 < cw < ∞`: the two parameters cancel, so the statement says nothing about the ground intensity or the typical mark law, and the definitions at lines 715 and 720 are used by no theorem. The README says as much ("for every normalisation"), so nothing is false.

Would you either state the conclusion as `∫⁻ h in closedBall 0 r, bw h`, or instantiate `cw` as `markPairMean (typicalMarkLaw P N) w` and `lam` by a hypothesis on the ground intensity? The second makes the two definitions earn their place; with the first they belong in the README only.

## C03 — The identifiability Check of 2.5 says two parameter pairs agree "exactly" at r = 0.05; at the printed σ they agree to 1.2 × 10⁻⁷

In the last Check of 2.5 (README, lines 359–361), `thomasK 25 0.05 0.05 − thomasK 30 0.045012 0.05 = 1.2 × 10⁻⁷`. The intended statement is that some σ near 0.045012 gives exact agreement (solve `(1 − e^(−r²/(4σ²)))/30 = (1 − e^(−1/4))/25`). Say "for σ ≈ 0.045012, the solution of that equation" or give the difference. The other two numbers of the Check are right: 3.9 × 10⁻⁶ at r = 0.05 and a maximum difference of 1.65 × 10⁻³ on [0.02, 0.1].

## N01 — The dependency summary of "How to read the build" omits two edges the layers state

Line 90 says Layers 5 and 6 need Layer 1; 5.2 also lists 2.1 in its *Needs:* line, and only Layer 5 reuses the edge correction of Layer 4 (Layer 6 states no estimator).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `pairSum_indicator_mul` | twelve points, A=[0,5], B=[3,8]; ξ(A)=∞ with ξ(B)=0; ξ=∑δ_k | 9·7−5=58; both sides 0; pair sum ∞ vs ∞−∞=0 | true; finiteness needed | none |
| 1.2 Campbell formula | mixed Poisson Gamma(2, 1.5) | 𝔼Λ² = 4.5+9 = 13.5 both sides | true | none |
| 1.3 `isReweightedStationary_of_isProductDensity` | ρ≡1, g=1+e^(−‖h‖), A=[0,1],[5,7]; g=∞ on a ball | 𝒦_A[−1,1]=3.2642 both; `hloc` forces g<∞ a.e., so g·μ σ-finite | true | none |
| 1.3 `sq_mul_reducedSecondMoment_unitCube` | d=0; λ>0 | cube volume 1 (also d=0); λ²·λ⁻²=1 | true | none |
| 1.3 `isReweightedStationary_of_isStationary` | λ=0; Pareto(3/2) mixed Poisson | weight 0 gives 𝒦=0; 𝔼Λ²=∞ fails σ-finiteness | true; moment hypothesis needed | none |
| 1.4 Thinning (sampled) | p≡1/2; p=0 on D | p(x)p(y) cancels; 𝒦_A=0 for A⊆D | true; p>0 needed; locators unread | none |
| 2.1 Palm interpretation | N=2δ_U; N=2δ_U+δ_(U+0.3), r=0.5 | λK=1=(2δ₀−δ₀)(b); 5.4/2.7=2, punctured 3.4/2.7=34/27 | true without stationarity | none |
| 2.2 `kFunction_eq_of_isotropic` | d=1; d=0; r<0 | 2∫₀^r g; d=0 gives g(0) vs 0; both 0 | true for d≥1 | none |
| 2.3 Poisson (sampled, headline) | d=0; r<0; non-integrable ρ | K=1=vol; ball empty; forces N(K)=∞, excluded; L=(r^d)^(1/d)=r | true | none |
| 2.4 Cox (sampled) | C≡0; bound 0≤1+C≤1+C(0) | g=1; density bounded so σ-finite | true; supplier §2.1 has C(x−y), symmetric | none |
| 2.5 Thomas K (sampled) | κ=25, σ=0.05, r=0.05, 0.1, 0.3; σ=0; r<0 | 0.016702, 0.056701, 0.322738; both sides πr²; K=0<thomasK | true on r≥0 | C03 |
| 2.5 `thomasK_injOn` | (25,0.05) vs (30,0.045) | differ 3.9e−6 at 0.05, 1.65e−3 max on [0.02,0.1] | true | none |
| 3.2 Poisson F, G, J (sampled) | λ=50, r=0.02,0.05,0.08; d=0, λ=1; λ=0; r<0 | 0.0609, 0.3248, 0.6341; F=G=1−e⁻¹; 0/0=0; J=1 | true | none |
| 4.1 mean and variance (sampled) | Gamma(2,1.5), ❘W❘=4; λ=0 | 0.75+4.5=5.25; variance 0 | true | none |
| 4.1 kernel estimator | k=1[−½,½], W=[0,1]; k=1[2,3] | c_W∈[½,1], lost mass 1/8 each end; c_W=0, ρ̂=0 | true; 0<c_W needed | none |
| 4.2 translation estimator (sampled) | W=[0,1]², h=(0.3,0.4); r=1.2 Poisson | overlap 0.42, 𝒦̂=4.762; mean 4.5239−4·0.18007=3.8036 | true; overlap condition needed; μ(A)=0 case follows from σ-finiteness | none |
| 4.4 `lintegral_ripleyEstimator_uniform` (sampled, headline) | n=0,1; n=3, t=0.7 and 1.0 (my simulation, 20000 runs) | 0=0; 1.028 vs 1.0263; 1.966 vs 2.0944 | true below threshold, biased above | none |
| 4.4 `circleFraction_unitSquare` | centre r=0.5, 0.7, 0.707, 0.708; corner r=0.5; x=(1.5,0.5) | 1, 0.0130, 0.000192, 0; 1/4; misses at 0.4 | true; farthest corner ≥√2/2, open segment interior | none |
| 4.4 `lintegral_ripleyPairSum` | hypothesis over all linear isometries vs "rotation-invariant" | SO(2)-invariant measure is uniform on circles, hence O(2)-invariant | equivalent | none |
| 4.5 `ae_tendstoUniformlyOn_ratioTranslationK` | d=0; two points at 0.5 in [0,1]; lattice at r=1 | N=n a.s., K̂=(n−1)/n=K; K̂=1; closed 2, open 0 | true; countably many (a′, r) suffice | R01 |
| 4.5 ergodic case | statement elaborated on a scratch copy | exit 0; tempered bound A_n−A_k⊆(2D/ε)A_n | statable | R01 |
| 5.1 definitions (sampled) | w≡1; w=mn exponential mean 2 | c_w=1; c_w=4, not 8 | consistent | C02 |
| 5.2 independent marks (sampled) | dependent marks on Poisson line, r=½ | c_w=4, K_w=(9+¾)/4=2.4375 vs K=1 | true; independence needed | none |
| 5.3 `lintegral_markTranslationEstimator` (sampled) | marks 1,3 at offset (0.3,0.4) | 6/0.42=14.286; conclusion equals ∫_b b_w for all lam, cw | true | C02 |
| 6.1, 6.2 space–time K (sampled) | Poisson λ=30, r=0.1, v=0.2; two-sided window | πr²v=0.006283; doubles | true; ❘C❘≤C(0) gives integrability | none |
| 7.1 contrast, existence (sampled) | Ŝ≡1, S=θ, c=1; t₀=t₁; non-metrizable Θ | (1−θ)², 0.36 at 0.4; D≡0; curried map continuous into C[t₀,t₁] | true | none |
| 7.2 `tendsto_minimumContrast` (sampled, headline) | S=θ₁θ₂r²; S of both signs with c=2 | curve of minimisers; S and −S indistinguishable | true; identifiability and S≥0 needed | none |
| 7.3 parametric families (sampled) | profile in 1/κ; δ=0 | quadratic: κ̂=A/B, minimum ∫(ĝ−1)²−B²/A; β unidentified | true | none |

- Source locators checked against the text: 0 of the 15 sampled targets (no source readable).
- Library declarations opened at the pin: 6 pinned by `#check` in the file, all elaborate; `IsIntegerValued` and `IsPoissonRandomMeasure` confirmed absent from the pinned Tau Ceti and Mathlib.
- Cross-roadmap citations resolved: SpatialPointProcessFoundations §§1.1–1.2, 2.1, 4.1–4.2, 5.1–5.4, 6.2–6.3, 7.1–7.4, 8.1–8.2; SecondOrderRandomFields §§1.1, 1.3; MathematicalStatisticsAsymptotic §5.1; GeometryOfNumbersAndQuadraticArithmetic §4.2; DeterminantalPointProcesses §§2.2, 7.3 (all on main); SpatialCoxAndClusterProcesses §§1.1, 1.2, 2.1, 3.2, 5.3 (open head).
- Local copies compared with their owners' `Suggested.lean`: 18 from SpatialPointProcessFoundations, 3 from SecondOrderRandomFields, `IsCoxOnWindows` from SpatialCoxAndClusterProcesses; all identical.
- Dependency check output: `depcheck: 1 roadmaps, 1 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 23 `declaration uses sorry` warnings, no other message. `#check @name` of all 24 theorems on a scratch copy; signatures agree with the README; nothing changed.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on all 23 sorried theorems: none closes.
- Description counts confirmed: 41 bold headlines in the layers, 23 with a Lean name, 23 `sorry`; pins Mathlib 1b1ccf4, Tau Ceti 2fd255d.

Overlap check: read SpatialCoxAndClusterProcesses, InfiniteVolumeGibbsPointProcesses, SpatialPointProcessFoundations, and the scope lines of FiniteGibbsPointProcesses, PointProcessLikelihood and RandomClosedSetsAndBooleanModels; nothing shared. Each places K, L, g, F, G, J, their estimators and minimum contrast for point patterns outside itself; the general minimum contrast theorem of GibbsSpecificationsGeneralSpinAndPseudolikelihood §5.3 is a different statement (contrast processes, convergence in probability).

Source independence: 0 passages compared with 0 sources (none of the nine could be read); largest share MW (Møller–Waagepetersen 2004), about 32 of 86 locators; contents of MW not read, so the arrangement was not compared.

Research link: Layers 1–4 formalise Ripley's (1977) K-function and estimator, the second-order intensity-reweighted stationarity of Møller–Waagepetersen (2004, 2007) and Heinrich's consistency theorem as given by Gaetan–Guyon (2010); Layer 7 is minimum contrast estimation for Cox and cluster models (Møller–Waagepetersen 2007 §8.2). Rests on the README's citations only.

## Not verifiable

- All 15 sampled locators (1.4, 2.3, 2.4, 2.5, 3.2, 4.1, 4.2, 4.4, 5.1, 5.2, 5.3, 6.1, 7.1, 7.2, 7.3): they point into MW, MW07, R77, CSKM, IPSS, GG, vL, vL00 and D; the sources service found no legal copy of any (publisher pages refused or paywalled, arXiv search unavailable).
- The README's three statements about its sources: that GG p. 214 gives h* = √2 for the unit square, that D (12.5) carries a factor λ⁻², and that MW leaves σ-finiteness implicit in Definition 4.5. The mathematics beside each was checked; the readings of the sources were not.
- The Monte Carlo figures of the Checks other than those of 4.4, which I re-simulated; their closed-form comparands were all recomputed.

## Source issues

- none

## For the human reviewers

- **Not tested.** MW (Møller–Waagepetersen 2004) has the largest share of locators (about 32 of 86); neither its text nor its contents page could be read, so wording and arrangement were compared with no source.
- **Licence.** The README (Conventions, line 141) says the edition of MW used "has no printed page numbers" and cites it by item number only; which copy that is was not determined.
- **Licence.** The README names a prior formalisation by the pull request's author (lean-MSSS, `MSSS/GibbsPointProcesses/SummaryStatistics.lean`); `Suggested.lean` was not compared with it.
