# Review of SpatialPointPatternStatistics (pull request #3451 at 7c60c63)

**Verdict:** accepted

**Summary.** Accepted: every statement of the README and of `Suggested.lean` was recomputed on degenerate and two-term instances and none was found false, the local copies agree with their owners, and the supplier order is clean. There are three small corrections (the ergodic case of 4.5 is statable and absent from the Lean file, the normalisation of the mark-weighted estimator is not tied to the process, and the description lists a supplier as open that is on main) and two format notes, none blocking. None of the nine cited sources could be read from a legal place, so no source locator was checked against its text and the wording and arrangement were not compared with any source; this is left for the human reviewers.

## C01 — The ergodic case of 4.5 is the theorem of the literature, it is statable with the declarations already in the file, and the Lean file does not state it

`ae_tendstoUniformlyOn_ratioTranslationK` (`Suggested.lean`, line 686) takes the almost sure limits of counts and pair counts as its hypothesis `herg`, so the acceptance test never asks that any process satisfy them. The module docstring (lines 48–50) calls the ergodic case "a composition" with the tempered pointwise ergodic theorem, but the route in 4.5 (README lines 565–579) builds a tempered Følner sequence from the dilates, a smoothed observable, the refined Campbell identification of the limit and a truncation for infinite values: it is the substantive half of the result cited as GG Theorem 5.7.

The statement needs nothing new: `IsStationary P N`, Mathlib's `ErgodicVAdd (E d) (PointMeasure (E d)) (P.map N)`, `intensityDensity … (unitCube d) = lam` with `0 < lam`, `1 ≤ d`, `[IsProbabilityMeasure P]`, `kFunction P N (fun _ => lam) r₀ < ∞`, and the conclusion of line 701. I checked the route at this generality (nested dilates give `A_n − A_k ⊆ (2D/ε) A_n`, so any monotone `a n → ∞` is tempered). Would you state it, or say in the docstring that it is statable and left to the README on purpose?

## C02 — In `lintegral_markTranslationEstimator` the normalisation `λ² c_w` cancels identically, and `typicalMarkLaw` and `markPairMean` are used by no statement

An implementer reading 5.3 (`Suggested.lean`, lines 739–749) proves `𝔼 estimator = ∫_(b(0,r)) b_w`: the right side is `λ² c_w · (λ² c_w)⁻¹ · ∫ b_w` for free `lam > 0` and `0 < cw < ∞`, which no hypothesis relates to `N`. The two definitions that would relate them, `typicalMarkLaw` (line 715) and `markPairMean` (line 720), occur in no theorem of the file, so they are not needed to state a headline. The README says this honestly ("for every normalisation"), so nothing is false.

The smallest repair is either to state the conclusion as `∫⁻ h in closedBall 0 r, bw h` and drop the two unused definitions from the Lean file (they stay in the README), or to instantiate `cw := markPairMean (typicalMarkLaw P N) w` and `lam` as the ground intensity so that the statement is about `K_w` of the process.

## C03 — The description lists DeterminantalPointProcesses as a supplier in an open pull request; it is on main

The description says "Suppliers, open PRs: … DeterminantalPointProcesses §§2.2 and 7.3 (test cases)". The roadmap is on the main branch now (it was not at the branch point), with §2.2 and §7.3 as cited (`gaussianCovariance ρ α = ρ exp(−(‖x‖/α)²)` at README line 736 there). The right text moves that line under "Suppliers, on main", leaving SpatialCoxAndClusterProcesses as the only open supplier.

## N01 — Several Checks give a Monte Carlo figure where an exact value exists, with no sample size

For example the Check of 1.3 (line 227) reads "Monte Carlo gives α₂^!(B) = 7.262 against … 7.2", which states a value of `α₂^!(B)` that is not its value (it is 7.2); similarly in 3.2, 4.1, 4.4, 5.3 and 6.2. A reader cannot reproduce the figures. The exact value alone would do, or "a simulation estimate of".

## N02 — Two wording slips

In 1.3 (lines 197–198) "(4.4), The σ-finiteness" has a comma for a full stop. In the cross-type bullet of 5.2 (lines 625–628) `K_ij(B) = |B|` writes the function `K_ij` at a set, and the independence clause is meant for `i ≠ j`; say so.

## Questions for the author

- In 6.2 (lines 692–696) the README says D (12.5) "carries an extra factor λ⁻²" and cites D (12.6) "with the same correction". If Diggle's integrand is the covariance density `λ₂ − λ²`, then `λ⁻²(λ₂ − λ²) = C` and the two formulas agree with no correction; is "correction" meant as a change of notation or as an error in D? I had no legal copy of D to check.
- In the Checks of 4.4 (lines 533–535) the README says GG p. 214 prints `h* = √2` for the unit square. The mathematics on the README's side is right (the threshold is `√2/2`, both conjuncts verified). Is the discrepancy with GG a misprint in GG or a different quantity there? I had no legal copy of GG.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 rectangle formula | twelve-point ξ; ξ(A)=∞ with ξ(B)=0 or >0; ξ=∑δ_k, A=B=ℝ | 9·7−5=58; 0=0; ∞=∞; without hypothesis ∞ vs ∞−∞=0 | true; hypothesis needed |
| 1.1 agreement with ξ⁽²⁾ | atom of mass k | (ξ⊗ξ−diag){(x,x)} = k²−k = ξ{x}(ξ−δₓ){x} | true |
| 1.2 Campbell | Poisson λ on [0,1]; Gamma(2,1.5) mixture; μ not σ-finite | λ²; 4.5+9=13.5; identity is `lintegral_bind` plus `withDensity`, no σ-finiteness used | true |
| 1.3 translation-invariant g | μ=0; g≡∞; g=1+e^(−|h|), A=[0,1],[5,7] | vacuous; ∞·μ not σ-finite, excluded by local integrability; 2+2(1−e⁻¹)=3.2642 both | true |
| 1.3 α₂^! agreement, stationary case | d=0; λ=0; Pareto(3/2, 1/3) mixture | vol(cube)=1, λ²λ⁻²=1; 𝒦=0; mean 1, 𝔼Λ²=∞, ∞·Lebesgue not σ-finite | true |
| 1.4 thinning (sampled) | p≡1/2; p=0 on D; ρ(x)=0 | weight 1/(pρ·pρ) cancels p(x)p(y); 𝒦_A=0≠𝒦(B); both weights 0 | true as stated |
| 2.1 Palm interpretation | N=2δ_U; N=2δ_U+δ_(U+0.3), r=0.5 | λ=2, λK=1=(2δ₀−δ₀)(b); λ=2.7, 5.4/2.7=2 vs punctured 3.4/2.7=34/27 | true |
| 2.2 isotropic K | d=3, g=e^(−t), r=1.3; r<0; d=0 | 4π(2−6.29e^(−1.3))=3.5912; 0=0; left g(0), right 0 | true; d≥1 needed |
| 2.3 Poisson (sampled) | d=0; r<0; empty set forces P(Ω)=1 | ρ⁻²𝔼n(n−1)=1=vol; K=0, L=0; `HasLaw` of constant 0 | true |
| 2.4 Cox (sampled) | bound on 1+C; planar log-Gaussian | 0≤1+C≤1+C(0) so σ-finite; K=2π∫t e^(c(t))dt | true |
| 2.5 Thomas K, identifiability (sampled) | κ=25, σ=0.05, r=0.05, 0.1, 0.3; σ=0; (30, 0.045) | 0.016702, 0.056701, 0.322738; density (ακ)², K=πr²; differ 3.9e−6 at 0.05, 1.65e−3 at 0.1 | true |
| 3.2 Poisson F, G, J (sampled) | r<0; λ=0; d=0, λ=1; λ=50 | F=G=0, J=1; G=0/0=0; both 1−e⁻¹; 0.0609, 0.3248, 0.6341 | true |
| 4.1 intensity, kernel (sampled) | Gamma mixture, \|W\|=4; λ=0; kernel 1[−½,½] on [0,1] | 0.75+4.5=5.25; variance 0=0; c_W∈[½,1], uncorrected loss 2·1/8 | true |
| 4.2 translation estimator (sampled) | μ=0; μ(A)=0 rectangles; unit square r=1, 1.2 | vacuous; ν(A×B)=0 from σ-finite 𝒦; a.e. iff r≤1; mean 3.8036 vs 4.5239 | true |
| 4.4 Ripley (sampled) | n=0, 1; n=3, t=0.7; centre r=0.7, 0.707; corner | ∞·0=0=ofReal(−1/0); 0; 1.0263; 0.01299, 0.000192; 1/4 | true |
| 4.4 threshold √2/2 | x=(0,0.2); centre, r>√2/2; x=(1.5,0.5) | farthest corner (1,1), open segment interior; all points within √2/2; circle 0.4 misses | true |
| 4.5 consistency | d=0; two points at 0.5 in [0,1]; lattice r=1; a_n−r₀/ε<0 early | k=λ a.s., K̂=(λ−1)/λ=K; K̂=1; closed 2, open 0; finitely many n | true |
| 5.1–5.3 marks (sampled) | exponential marks, w=mn; neighbour-count marks, r=½; a.e. overlap | c_w=4, not 8; ∫(10−\|h\|)=9.75, K_w=2.4375≠1; mean ∫_b b_w | true; see C02 |
| 6.1–6.2 space–time K (sampled 6.1) | Poisson r=0.1, v=0.2; v<0; two-sided window | π·0.01·0.2=0.006283; both sides 0; 2πr²v | true |
| 7.1 existence (sampled) | t₀=t₁; Ŝ<0; non-first-countable Θ | D≡0; x^c continuous for c>0; continuity via sup norm on compact Θ×[t₀,t₁] | true |
| 7.2 consistency (sampled) | unbounded Ŝₙ for small n; S(θ)=θ₁θ₂r²; S≥0 dropped | junk integral only finitely often; curve of minimisers; x^c not injective on ℝ | true |
| 7.3 families (sampled) | profile in u=1/κ; δ=0 | û=B/A, min ∫(ĝ−1)²−B²/A; c≡σ²e⁻¹, β lost | true |

- Source locators checked against the text: 0 of about 85 (MW about 25, IPSS 17, CSKM 10, R77 8); no source was readable from a legal place.
- Library declarations opened at the pin: `Mathlib/MeasureTheory/Constructions/HaarToSphere.lean:143`, `Mathlib/MeasureTheory/Measure/Lebesgue/VolumeOfBalls.lean:325`, `Mathlib/Topology/Order/Compact.lean:255`, `Mathlib/Probability/Moments/Variance.lean:64`, `Mathlib/Dynamics/Ergodic/Action/Basic.lean:31`, `Mathlib/Analysis/SpecialFunctions/Pow/Continuity.lean:213`; `integral_fun_norm_addHaar` by its elaborated type (it needs `Nontrivial E`, hence d ≥ 1).
- Cross-roadmap citations resolved: 27 (SpatialPointProcessFoundations 16 sections, SpatialCoxAndClusterProcesses 5 at its open head, SecondOrderRandomFields 2, DeterminantalPointProcesses 2, GeometryOfNumbersAndQuadraticArithmetic §4.2, MathematicalStatisticsAsymptotic §5.1); all found with the cited content.
- Local copies: 22 declarations compared token for token with `SpatialPointProcessFoundations/Suggested.lean`, `SecondOrderRandomFields/Suggested.lean` and `SpatialCoxAndClusterProcesses/Suggested.lean`; all identical. The pinned Tau Ceti and Mathlib have no point-process, K-function or contrast declarations.
- Elaboration: `Suggested.lean` elaborates with 23 `sorry` warnings and nothing else. `#check @name` for all 71 declarations on a copy of the file: every theorem keeps its binders; the definitions `reducedSecondMoment` and `IsReweightedStationary` keep only the instances their types mention, which no statement depends on.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on all 23 sorried theorems: none closes.
- Dependency check: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`; no change outside the folder.
- Headline theorems (README overview): Poisson K and L (stated, line 466), Ripley's conditional mean (line 653), consistency of minimum contrast estimates (line 811); also stated: K̂ consistency under ergodic limits, Thomas identifiability, existence. Not stated and named in the docstring: 18 corollaries; see C01 for the one that is not a short composition.

Overlap check: read SpatialCoxAndClusterProcesses, InfiniteVolumeGibbsPointProcesses, PointProcessLikelihood, RandomClosedSetsAndBooleanModels, PointProcesses, SpatialPointProcessFoundations, DeterminantalPointProcesses, FiniteGibbsPointProcesses; nothing shared. Each of the first four states the same boundary from its side (K, L, F, G, J, their estimators and minimum contrast are this roadmap's; pair correlations of Cox models are SpatialCoxAndClusterProcesses'; window averages over cubes are InfiniteVolumeGibbsPointProcesses', over convex dilates are derived here in 4.5).

Source independence: 0 passages compared with 0 sources, because none of the nine cited texts could be read from a legal place; largest share MW, about 25 of about 85 locators; contents of MW not read, so the arrangement was not compared.

Research link: Ripley's K-function (Ripley 1977) and second-order intensity-reweighted stationarity (Møller–Waagepetersen 2004, 2007) are the statements of Layers 1–4; 4.5 and Layer 7 are the consistency results (Gaetan–Guyon 2010, after Heinrich) behind minimum contrast inference for Cox and cluster models (Møller–Waagepetersen 2007, §8.2). Rests on the README's citations only.

## Not verifiable

- MW (Møller–Waagepetersen 2004), all locators including the sampled 1.4, 2.3, 2.5, 3.2, 4.1, 4.2, 5.2, 7.1, 7.3: no open copy; the publisher's page is not open.
- MW07 (Scand. J. Statist. 2007), sampled 1.4 and 7.2: the DOI resolves to a page that refused access.
- R77 (Ripley 1977), sampled 2.3 and 4.4: the DOI resolves to a page that refused access.
- vL (van Lieshout 2019), sampled 2.4, 4.1, 7.1, 7.3; vL00 (van Lieshout 2000), sampled 3.2: publisher pages only.
- GG (Gaetan–Guyon 2010), sampled 4.2, 7.1, 7.2, and the remark on `h* = √2`: paywalled publisher.
- IPSS (Illian et al. 2008), sampled 4.1, 4.2, 5.1, 5.2, 5.3; CSKM (Chiu et al. 2013), sampled 2.3, 4.2, 4.4: no open copy.
- D (Diggle 2014), sampled 6.1, and the remark on the factor λ⁻² in D (12.5): publisher page only.
- For each sampled target the statement itself was verified by computation (table above); only the theorem number, the page and the source's hypotheses remain unchecked.

## Source issues

- none

## For the human reviewers

- **Not tested.** MW has the largest share of locators (about 25 of about 85) and could not be read. Layers 1–4 cite MW Chapter 4 items in increasing order (Definitions 4.5–4.7, (4.3)–(4.17)); the arrangement and wording were not compared.
- **Not tested.** None of the nine sources was readable from a legal place: no locator, page or hypothesis of a source was checked.
- **Licence.** README Conventions (lines 141–142) says the edition of MW used "has no printed page numbers"; the status of that copy could not be settled.
- **Licence.** README "Prior formalization" (line 928) names lean-MSSS, a repository of the pull request's author, on another carrier; the Lean file was not compared with it.
- **Not tested.** README line 533 and lines 692–696 report discrepancies with GG p. 214 and D (12.5); neither could be confirmed, so no erratum is recorded.
