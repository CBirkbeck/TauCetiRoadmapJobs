# Review of PlanarLoopSoupIsomorphism (pull request #10655 at f0a15d4)
**Verdict:** needs changes

**Summary.** The disk test-density target is already proved at the pinned Tau Ceti commit and should be consumed rather than scheduled again. Changes are needed for that duplication; the occupation–Wick comparison and its normalization survived the checks below. There are no small corrections and two format notes. No additional scope or licence decision is requested.

## R01 (P2) — The disk density target repeats a theorem already in Tau Ceti.

Section 4.2 schedules an existing library result as new work. In `TauCetiRoadmap/PlanarLoopSoupIsomorphism/README.md`, line 459, “Prove the required density on the disk” introduces the cutoff-and-smoothing proof; `Suggested.lean`, line 368, admits `smooth_dense`. At the pin, `TestFunction.exists_seq_tendsto_eLpNorm_sub` in `TauCeti/Analysis/Distribution/TestFunction/Lp.lean`, line 503, already gives smooth compactly supported approximation in Lᵖ on any open subset of a finite-dimensional real normed space, for regular ambient measure and 1 ≤ p < ∞. Its specialization to ℂ, real-valued functions, area, p = 2 and the unit disk proves precisely this target. Compact support and continuity supply the bounded Borel certificate required by `Test`; I elaborated the complete specialization without an additional admission.

Replace that proof assignment with a citation of this declaration, record it in the supplier contracts, and remove the admitted restatement from the acceptance test. The extension of the Gaussian family on its original probability space remains this roadmap's target.

## N01 — The README uses TeX notation outside code spans.

Throughout `TauCetiRoadmap/PlanarLoopSoupIsomorphism/README.md`, starting at line 5, replace dollar-delimited mathematics and TeX commands with Unicode mathematics or code spans, preserving the formulas.

## N02 — The acceptance test imports another roadmap's prototype.

`TauCetiRoadmap/PlanarLoopSoupIsomorphism/Suggested.lean`, line 5, imports `TauCetiRoadmap.PlanarBrownianLoopSoup.Suggested`. The allowed imports are pinned Mathlib and Tau Ceti modules. Use their carriers where available; name any headline whose carrier is unavailable in the module docstring, as the acceptance-test rule provides.

## Verified sound

Here D is the stated open set, M the extended bridge mass, q its real representative, K = πq, and I = B_D(q²;1,1). Z and Z₁,Z₂ are independent standard normals. Constant-kernel and finite-eigenvalue rows test the Gaussian algebra, not an assertion that a planar Green kernel is constant. Empty-domain rows are supplemented by nonzero kernel and signed-test rows.

| Statement | Instances tried | Left/construction computed | Right/required value computed | Result | Change |
|---|---|---|---|---|---|
| §1.1 `arcTime` | Constant g = 2, duration 3; g = 0 | 6; 0 | 2·3 = 6; 0 | Agrees | — |
| §1.1 `chainMass` | Empty list; zero first mark | M(x,y); 0 | No intermediate vertex; zero integral | Agrees, including 0·∞ | — |
| §1.1 `arc_moments` | n = 0,1,2 | M; one ordered integral; two orders | One empty permutation; 1 chain; 2 chains | Correct multiplicity | — |
| §1.1 `loop_moments` | n = 0; n = 1 with identical marks | ∫uM(x,x); ∫A_f² | Same integral; C₂ | No extra factor 2 | — |
| §1.2 `q` | Interior diagonal; D empty | ∞.toReal = 0; 0 | 0; 0 | Totalization explicit | — |
| §1.2 `diskGreen` | (0,1/3); (0,0) | log 3; 0 | Unit-log kernel; chosen diagonal 0 | Agrees | — |
| §1.2 `disk_formula` | x = 0, y = 1/3 | 2π·log(3)/(2π) | log 1 − log(1/3) = log 3 | Sign and factor agree | — |
| §1.2 `mass_diagonal` | Interior point, small durations | ∫₀ᵟ dt/(2πt) = ∞ | Raw ∞; real representative 0 | Agrees | — |
| §1.2 `halfPlane_weight` | x = i, y = 2i, t = 1 | Survival-weighted density | (e^(−1/2) − e^(−9/2))/(2π) > 0 | Reflection has correct sign | — |
| §1.2 `heat_halfPlane` | i,2i | Integrated reflected density = log(9)/(2π) | log 3/π | Agrees | — |
| §1.2 `heat_disk` | 0,1/3 | πq = π·log(3)/π | log 3 | Agrees | — |
| §1.2 `heat_mapped` | Inverse Cayley: i ↦ 0, 2i ↦ 1/3 | πq_H(i,2i) = log 3 | G_disk(0,1/3) = log 3 | Transport agrees | — |
| §1.3 `Test` | f = −2; f(z) = Re z | Range {−2} bounded; range ℝ unbounded | First admitted; second excluded | Correct class | — |
| §1.3 `timeIn` | f = −2, duration 3 | 0 − 6 = −6 | ∫₀³ −2 ds = −6 | Signed occupation agrees | — |
| §1.3 `window` | n = 0,1; duration 3 | {T = 1}; 1/2 ≤ T ≤ 2; excluded | Same intervals and exclusion | No zero denominator | — |
| §1.4 `pairing` | D empty; constant kernel on area-one set, f=1,g=−1 | 0; −1 | 0; −1 | Signs retained | — |
| §1.3 `duration_bound` | D empty; small-time root density | 0; t²/(2πt²) = 1/(2π) | Finite; integrable at 0 | Correct power | — |
| §1.3 `timeIn_bounds` | f=0; finite-duration window | L² norm 0; ∫ₐᵇ t^(−2)dt = 1/a−1/b | 0; finite for a>0 | Agrees | — |
| §1.3 `truncated_ball` | Positive-radius interior ball; small loops | Lower bound c∫₀ᵟ dt/t = ∞ | ∞ | Positive radius essential | — |
| §1.4 `bridge_mass` | Disk x=0; different connected components | ∫_disk q(0,y)²dy = 1/(2π); q=0 across components | Finite radial square integral; symmetry gives 0 | Agrees | — |
| §1.4 `two_times` | f=1,g=−1; tests in different components | −∫T²dΛ = −I; 0 | −I; 0 | Correct sign and separation | — |
| §1.5 `cycleInt` | k=0,1; last Fin index | Two edges; three edges; last+1=0 | Closed 2-cycle; closed 3-cycle | Wraparound correct | — |
| §1.5 `cycle_moment` | m=2,3,4 | C₂; 2C₃; 6C₄ | (m−1)!C_m = C₂,2C₃,6C₄ | Factorials agree | — |
| §2.1 `centered` | Empty cutoff; intensity zero | 0−0=0; 0 almost surely | 0; 0 | Centering after cutoff | — |
| §2.1 `IsOccupationField` | θ=0, X=0; wrong X=1 | Error norm 0; error norm 1 | Limit 0; fails limit 0 | Wrong constant excluded | — |
| §2.1 `raw_diverges` | θ>0; contrast θ=0 | θ·∞=∞; zero soup gives 0 | ∞ under hypothesis; zero excluded | Quantifiers compatible | — |
| §2.1 `occupation_exists` | Empty D; θ=0 | X(f)=0 on original space | All cutoff errors 0 | Agrees | — |
| §2.1 `occupation_exhaustion` | Add disjoint finite-mass B | Difference variance θ∫_B A_f²dΛ | Same Poisson variance; tail →0 | Cutoff independence supported | — |
| §2.1 `occupation_covariance` | θ=0; θ=1/2, f=g=1 | 0; I/2 | 0·I; I/2 | Intensity retained | — |
| §2.2 `occupation_cgf` | t=0; quadratic/cubic coefficients | 0; θC₂/2, θC₃/3 | κ₂=θC₂; κ₃=2θC₃ | Signs and factorials agree | — |
| §3.1 `IsTestField` | Covariance K; rescaled H↦2H | B(K); 4B(K) | B(K); wrong unless B(K)=0 | Scaling determined | — |
| §3.1 `pairing_posSemidef` | Tests f,−f, variance v≥0 | Matrix [[v,−v],[−v,v]] | Eigenvalues 0,2v | Nonnegative; null relation kept | — |
| §3.1 `testField_exists` | D empty; rank-one covariance model | Dirac zero field; H(f)=√π Z∫f | Covariance 0; π∫f∫g | Prescribed covariance realized | — |
| §3.1 `DenseTests` | S={0}, f=1 on disk, ε=1 | Error √π>1 | Required error <1 impossible | Nondense set excluded | — |
| §3.1 `testField_extend_of_dense` | Two approximants f,g; f−g null | Variance B(K;f−g,f−g); 0 | Norm bound ||K||₂||f−g||₂²; 0 | Same-space extension supported | — |
| §3.2 `Cell` | Empty set; disk | Both Borel certificates exist | Area 0; area π | Positivity belongs to Shrinking | — |
| §3.2 `oneOn` | Inside/outside cell; empty cell | 1/0; identically 0 | Indicator values 1/0; 0 | Agrees | — |
| §3.2 `Shrinking` | Empty D, empty partitions; positive D, empty partitions | Uncovered measure 0; positive | First passes; second fails coverage | No vacuous square | — |
| §3.2 `shrinking_exists` | Grid side 1/n intersected with bounded D | Finite cells, diameter ≤√2/n | Diameter →0; omitted zero-area cells total area 0 | No boundary smoothness needed | — |
| §3.2 `cellSquare` | One area-2 cell, f=1, H(1_A)=2Z | (2/4)·4(Z²−1)=2(Z²−1) | Averaged square integrated over cell: 2(Z²−1) | Area denominator correct | — |
| §3.2 `IsWickSquare` | Zero field; wrong W(f)=1 | Partition sums 0; error norm 1 | W=0 passes; W=1 fails | Limit fixes square | — |
| §3.2 `wick_exists` | Constant K on area-one set; any partition | W(1)=K(Z²−1) | Every partition sum K(Z²−1) | Partition-independent model | — |
| §3.2 `wick_covariance` | K=π rank-one model, f=g=1 | Var(π(Z²−1))=2π² | 2B(K²;1,1)=2π² | Wick factor 2 retained | — |
| §3.3 `wick_cgf` | Single eigenvalue λ=1 | −t/2−log(1−t)/2 | t²/4+t³/6+… | Variance 1/2; κ₃=1 | — |
| §4.1 `combination` | m=0; coefficients 1,−1 on f,f | g=0; g=0 | Empty sum 0; f−f=0 | Bounded Borel closure | — |
| §4.1 `projections` | Coefficients 1,−1 on identical tests | X(f)−X(f)=0; W(f)−W(f)=0 | X(0)=0; W(0)=0 almost surely | Coordinate null sets suffice | — |
| §4.1 `one_test` | θ=1/2; t=0 and first two terms | 1; log-MGF t²C₂/4+t³C₃/6+… | 1; identical expansion | Local determinacy applicable | — |
| §4.1 `leJan` | Zero test; finite projection f−f | δ₀; δ₀ | δ₀; δ₀ | Product σ-algebra needs finite cylinders | — |
| §4.2 `smoothTests` | Zero; constant 1 on ℂ | Zero smooth with empty support; support ℂ | Zero admitted; constant 1 excluded | Support restriction meaningful | — |
| §4.2 `smooth_dense` | Arbitrary L² disk function, ε>0 | Library sequence error →0, hence some error <ε | Exactly DenseTests quantifiers | True, already supplied | R01 |
| §4.2 `leJan_disk_all` | Covariance conversion K=G=πq | Soup covariance B(G²)/(2π²) | Square covariance 2B(G²)/(2π)² | Equal; coefficient 1/2 would fail | — |
| §4.2 `leJan_disk` | m=0; duplicate two coordinates | Unit mass on singleton; covariance [[v,v],[v,v]] | Same singleton mass; same covariance matrix | Projections preserve equality | — |
| §1.2 half-plane endpoint sandwich | Endpoint perturbation of height δ→0 | Reflected density at y±δi → same continuous expression | p_t(x,y)−p_t(x,conj y) | Supports pointwise upgrade | — |
| §1.3 stopped-bridge comparison | Unit-time midpoint, centered endpoint | Maximum density √2 per real coordinate | Planar product maximum 2 | Correct large-time comparison | — |
| §2.1 simultaneous ball assertion | Rational subball contained in any interior ball | Infinite occupation of subball | Larger ball occupation ≥∞ | Countable intersection suffices | — |
| §3.1 heat-semigroup positivity | Test f and its negative | ∫₀∞||P_(t/2)f||₂²dt unchanged | B(q;−f,−f)=B(q;f,f)≥0 | Positivity is not pointwise positivity alone | — |
| §3.2 rectangle averaging | Constant kernel; zero-area cells | Average unchanged; excluded denominator 0 | L² error 0; positive cell area required | Non-refinement harmless | — |
| §3.3 signed quadratic form | Eigenvalues 1,−1 | Var=1, κ₃=0 | −log(1−t²)/2 gives κ₂=1, κ₃=0 | Signed tests covered | — |
| §3.3 cycle bound | Constant rank-one kernel; m=2; b=0 | Cycle=b^m; zero | Product L² bound=b^m; zero form | Bound has correct scaling | — |
| §3.3 uniform integrability | |t|b<1/2; zero b | |2tλ|<1; all λ=0 | Finite doubled MGF; deterministic zero | Neighborhood sufficient | — |
| ALS clock conversion | Generator Δ versus Δ/2 | E|B_t|²=4t versus 2t | Same spatial path needs twice the duration | README conversion correct | — |

- Source checks: all 12 seeded sections; LJ v3 Lemma 25, Theorem 26 and Corollary 27, printed pp. 37–39; ALS v1 Proposition 3.7 and its setup, printed pp. 12–15; the linked finite-state `greenMatrix_def` was opened.
- Pinned library audit: Brownian bridge, restart, Poisson, Gaussian, Green-kernel, moment-determinacy and approximation declarations opened; 12 principal declaration locations are recorded below, including the density duplication.
- Cross-roadmap audit: 8 Needs-citation groups resolved below, plus 4 supplier/ownership/comparison groups; all 8 closest roadmap scopes read at main or the specified open head.
- Automatic checks: targeted build has no reported failure; dependency and section reruns pass; no new supplier gap; TeX and prototype-import findings are form notes; the external-identifier warning is set aside below.
- Elaboration: direct module check exits 0 with 29 `sorry` warnings only; all 52 elaborated signatures inspected, with no lost required binder; `simp`, `rfl`, and `infer_instance` close none of the 29 admissions.
- Density specialization: targeted build of `TauCeti.Analysis.Distribution.TestFunction.Lp` and the complete adapter proof both exit 0; the adapter introduces no new admission and needs no hypothesis absent from §4.2.
- Change audit: new folder, no removed base items or changed fingerprints, no changes outside the folder, and `core = true`; title and description match the submitted targets and 29 admissions.
- Filed text: none found.

The 12 principal pinned declarations are: `planarGreenKernel_def` (`TauCeti/Analysis/PDE/GreenFunction/Planar.lean:62`); `planarNewtonianKernel_def` (`TauCeti/Analysis/PDE/FundamentalSolution/Planar/Basic.lean:70`); `TauCeti.exists_isGaussianProcess_coord` (`TauCeti/Probability/RandomField/GaussianField/Basic.lean:69`); `TauCeti.IsBrownianBridge.map_stopAt_eq_withDensity` (`TauCeti/Probability/BrownianMotion/Bridge/Stopped.lean:291`); `TauCeti.IsBrownianBridge.comp_symm` (`TauCeti/Probability/BrownianMotion/Bridge/Standard.lean:368`); `IsPoissonRandomMeasure.ae_lintegral_eq_top` (`TauCeti/Probability/PointProcess/Poisson/Dichotomy.lean:152`); `IsPoissonRandomMeasure.covariance_integral` (`TauCeti/Probability/PointProcess/Poisson/Covariance.lean:354`); `IsPoissonRandomMeasure.mgf_integral` (`TauCeti/Probability/PointProcess/Poisson/ComplexMGF.lean:212`); `HasGaussianLaw.covariance_sub_sq_sub_sq` (`TauCeti/Probability/Distributions/Gaussian/MixedMoments.lean:309`); `TauCeti.Measure.ext_of_mgf` (`TauCeti/Probability/Moments/Determinacy.lean:168`); `TestFunction.exists_seq_tendsto_eLpNorm_sub` (`TauCeti/Analysis/Distribution/TestFunction/Lp.lean:503`); native `TestFunction` (`Mathlib/Analysis/Distribution/TestFunction.lean:67`). The last definition bundles smoothness, compact support and support containment; continuity supplies bounded range, rather than boundedness being a field of that structure.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PlanarBrownianLoopSoup §§1.1, 2.1, 2.3 | yes, main | yes | README lines 55,153,251: physical clock, all-endpoint bridge splitting, marked root. |
| 1.2 | PlanarBrownianLoopSoup §§2.1, 3.2 | yes, main | yes | README lines 153,309: weighted bridges and all-pairs transport; reflection is derived here. |
| 1.2 | StochasticCalculus §§1.3–1.4, 6.1 | yes, main | yes | README lines 732,759,1964: filtered laws, disintegration and restart; §6.2's marginal alone is not used as a kernel. |
| 1.3 | PlanarBrownianLoopSoup §§1.1, 2.1–2.2 | yes, main | yes | README lines 55,153,209: duration, weighted bridge and rooted measure. |
| 1.3 | StochasticCalculus §§1.3–1.4 | yes, main | yes | README lines 732,759; stopped-bridge density supplied separately by pinned Tau Ceti. |
| 1.4 | PlanarBrownianLoopSoup §§2.1, 3.1 | yes, main | yes | README lines 153,281: reversal-compatible bridge and two marked times. |
| 2.1 | PlanarBrownianLoopSoup §4.1 | yes, main | yes | README line 425: PRM, intensity and finite-mass exhaustion; multiplier one supplies Λ-exhaustion. |
| 3.1 | PlanarBrownianLoopSoup §2.1 | yes, main | yes | README line 153: fixed-time splitting supplies killed-kernel semigroup identity. |
| Exact supplier contracts | PlanarBrownianLoopSoup §§1.1, 2.1–2.3, 3.1–3.2, 4.1 | yes, main | yes | Same owner and clock as the individual Needs lines; no additional promise. |
| Exact supplier contracts | ShotNoiseAndCampbellTheorem §§1.4–1.7 | yes, main | yes | README lines 98,126,184,220; bounded finite-window MGF and L¹∩L² covariance uses match pinned declarations. |
| Scope/comparison | PlanarGaussianFreeField §§1.2, 2.1 | yes, main | yes | README lines 95,208: `green_disk` and `test_cov`; distribution-valued realization is not rebuilt here. |
| Scope/comparison | WienerChaosAndMalliavinCalculus §1.2 | yes, main | yes | Scalar Hermite/Wick covariance, distinct from this roadmap's integrated planar square. |

The main-branch README locations in this table are in `TauCetiRoadmap/<cited roadmap>/README.md`.

Dependency output:
```text
depcheck: 163 roadmaps, 1130 edges, 0 problem(s)
```
Section output:
```text
sections: 0 finding(s) against 4c65d8f2458d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Headline coverage: the README's compensated field with covariance and exponential moments (§§2.1–2.2), partition-independent Wick square (§§3.1–3.3), and full Le Jan law with disk specialization (§§4.1–4.2) all have signatures. Their statements use the actual soup, clock and Gaussian family; the prototype-import restriction is N02. There is no substituted finite-state theorem, free unexplained predicate, sorry-defined data, or option override.

Downstream use: compensated occupation on the given soup space, 6 clauses: bounded open D → conventions and §1.3; arbitrary θ≥0 and PRM → PlanarBrownianLoopSoup §4.1; bounded Borel tests → `Test`; L² existence and arbitrary exhaustion → §2.1; covariance → §1.4 and §2.1; local exponential expansion → §§1.5,2.2.

Downstream use: square of a prescribed Gaussian test family, 6 clauses: covariance πq and existence → §3.1; same probability space → `wick_exists`; all positive-area shrinking partitions → `Shrinking` and §3.2; L² limit independent of partition → §3.2; covariance → mixed Gaussian moments and §3.2; local exponential moments → §3.3. Finite cell area follows from bounded D, and positivity is explicit.

Downstream use: Le Jan's full and disk laws, 7 clauses: half intensity → §4.1; arbitrary given occupation/Gaussian realizations → §§2.1,3.1–3.2; all bounded Borel coordinates → `Test`; equal scalar laws → §§2.2,3.3 and pinned MGF determinacy; all finite projections and evaluation σ-algebra → §4.1; unit-log kernel and 1/(2π) → §§1.2,4.2; extension from smooth tests on the original space → §3.1 and the pinned density theorem identified in R01. The submitted signatures elaborate for these clauses without an additional regularity, connectivity or boundary assumption.

Source support: LJ v3 §9 supplies the compensated transform and half-intensity identity, with Lemma 25 supplying the cycle coefficient. ALS v1 Proposition 3.7 supplies the continuum planar comparison with its different clock. Neither source is being credited with the arbitrary-partition construction: §§3.1–3.3 give that route explicitly. The enlargement from the smoother tests/domains in the references to bounded Borel tests on arbitrary bounded opens is supported here by duration control, L² kernel estimates, averaging convergence and exponential uniform integrability. The source slips listed below are not carried into the roadmap.

Overlap check: read PositiveSelfSimilarMarkovProcesses, CriticalBranchingRandomWalks, GrowthFragmentations and BranchingRandomWalkStoppingLines at #6810; SelbergClassZeros at #7253; PlanarBrownianLoopSoup, PlanarGaussianFreeField and BrownianSnakeExcursions on main. PlanarBrownianLoopSoup owns loops, clock, rooted measure, transport and PRMs; PlanarGaussianFreeField owns distribution-valued GFF and its analytic disk covariance; generic Poisson and Gaussian tools belong to their named suppliers and the pins. The other six closest scopes share no integrated planar occupation/Wick-square target. This roadmap owns that comparison; smooth-test density instead belongs to pinned Tau Ceti (R01). No conflicting head, dropped cited id or second copy was found.

Source independence: 18 passages/declaration comparisons across 3 sources, including all sampled sections and five additional prose/docstring passages; no copied expression or reused code found. LJ has the largest share: 4 of 6 explicit numbered-result/declaration locator occurrences in the README. Its §§1–10 were compared with the four layers: independent organization, largely developing consequences of its §9. The Needs edges §1.4→§2.1, §3.1→§3.2→§3.3 and §§2.2,3.3→§4.1 force the relevant order; there is no chapter-for-layer correspondence.

Research link: Le Jan (2010) connects Markov-loop occupation to Gaussian squares and renormalized fields. Aru–Lupu–Sepúlveda (2020) use continuum loop-soup/GFF isomorphisms in their study of first-passage sets and loop clusters; their Proposition 3.7 is the planar comparison. This rests on the cited articles, not a conjectured consumer. See [Le Jan](https://projecteuclid.org/journals/annals-of-probability/volume-38/issue-3/Markov-loops-and-renormalization/10.1214/09-AOP509) and [Aru–Lupu–Sepúlveda](https://link.springer.com/article/10.1007/s00220-020-03718-z).

Scope: mainstream mathematics — probability; Le Jan, Annals of Probability 38(3) (2010), and Aru–Lupu–Sepúlveda, Communications in Mathematical Physics 375 (2020), verified through journal metadata and bibliography. Source authors differ from igor-kortchemski. Brownian, Gaussian and Poisson APIs supply the first layer; the refereed first-passage-set literature uses the comparison.

Scope evidence: the headline is a theorem of probability, not a physical model. The two refereed works carry its loop measure, renormalization and Gaussian-square notions. Their authors are Yves Le Jan and Juhan Aru, Titus Lupu, Avelio Sepúlveda; the comparison-only finite-state repository belongs to google-deepmind. None matches the PR author. The research use is first-passage sets and continuum loop clusters, as the Springer article's abstract and Proposition 3.7 state. The existing Brownian bridge/strong-Markov, Gaussian-field and Poisson-integral APIs, together with PlanarBrownianLoopSoup's carriers, meet the roadmap at its first layer. No maintainer exception is needed.

## Not verifiable

- No sampled source remained unread. Published-version numbering was not substituted for the explicitly cited arXiv versions. The source fetcher could not archive the comparison-only GitHub file, but its named declaration was inspected on the official public repository.

Automatic checks set aside as false positives: the identifier warning for `test_cov` treats it as this roadmap's own declaration; README lines 486–488 cite PlanarGaussianFreeField, whose §2.1 and Suggested.lean line 194 declare it.

## Source issues

- **Error** in LJ, arXiv:0802.2478v3, at §9, printed p. 36, Wick-power covariance: the source says the covariance of nth Wick powers is the integral against G^(2n), and gives that exponent in the integrability discussion; it should be n! times the integral against G^n, with G^n locally integrable; affects a stated result.
- **Misprint** in LJ, arXiv:0802.2478v3, at §9, printed p. 38, variance immediately before Theorem 26: the source says the variance of the centered occupation at intensity α is Tr((M√f G M√f)²); it should be α times that trace; affects a stated result.
- **Misprint** in LJ, arXiv:0802.2478v3, at §9, printed p. 38, exponential identity immediately before Theorem 26: the source says the compensated Laplace transform has exponent −αμ(e^(−A_f)+A_f−1); it should be +αμ(e^(−A_f)+A_f−1); affects the proof.
- **Misprint** in ALS, arXiv:1805.09204v1, at §3.4, footnote 2, printed p. 13: the source says switching between its Brownian clock and the standard clock uses a factor √2 in time; it should be a factor 2 in time, with standard-clock durations twice the generator-Δ durations; affects nothing.

## For the human reviewers

- none
