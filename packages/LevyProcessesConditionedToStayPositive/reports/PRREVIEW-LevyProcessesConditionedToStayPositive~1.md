# Review of LevyProcessesConditionedToStayPositive (pull request #10358 at 2099537)
**Verdict:** accepted

**Summary.** Accepted for a human's final approval; no blocking mathematical, supplier or Lean-interface defect was found. There is one small citation correction and one format note, neither blocking. No additional scope or licence decision remains for the human reviewers.

## C01 — The correction explicitly repairs Corollary 1 of [CD].

In the meander argument, `TauCetiRoadmap/LevyProcessesConditionedToStayPositive/README.md`, line 424, the words “as [E] explains for [CD], Corollary 2” obscure which corrected statement supplies the passage through the reciprocal weight. [E], p. 2, explicitly restates **Corollary 1**, concerning bounded path functionals; [CD], Corollary 2, p. 957, is the subsequent endpoint consequence. Write “as [E], pp. 2–3, explains for [CD], Corollary 1; this also supplies the justification for Corollary 2.” The stated meander theorem and its uniform-integrability argument need no change.

## N01 — Use the repository's mathematical notation in the README.

`TauCetiRoadmap/LevyProcessesConditionedToStayPositive/README.md`, beginning at line 3, uses dollar-delimited mathematics and TeX commands throughout. Replace these with Unicode mathematics or code spans, preserving the formulas.

## Verified sound

The headline targets are the positive-start Doob law and exponential-conditioning limit (§§1.2–1.3), the entrance and strong Markov family (§2.3), the ultimate-minimum decomposition (§3.1), both small-start limits (§§3.2–3.3), and the Brownian identifications (§3.4). All have concrete signatures. The path predicates have real bodies; the sequential J1 predicate is the supplier's explicit criterion, with its comparison to native weak convergence stated separately. No headline is replaced by an unspecified predicate.

In the table, B means variance-rate-two Brownian motion. A displayed numerical value is a diagnostic evaluation, not a proof of the general assertion. The two Gaussian masses are also obtained exactly by substituting y = 2√T u. For path tests use v(t) = 2 + |t − 1|, with unique minimum 2 at time 1, and z(t) = t. Each row records the computed comparison, including negative controls where useful.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| D | z; function 1 on rational times, 0 otherwise | z is càdlàg; the second has no right limit | Native carrier excludes the second | none |
| X | z, t = 2 | X(2,z) = z(2) = 2 | agrees | none |
| Driver | B; z; −z; constant zero | B: both signs, supremum ∞; z: negative-sign event 0; −z: supremum 0; zero: both-sign event 0 | Degenerate drivers excluded | none |
| start | x = 3, z, t = 2 | start(3,z)(2) = 3 + 2 = 5 | agrees | none |
| stop | z, cut 1, observations 0 and 2 | values 0 and 1; min(0,1)=0, min(2,1)=1 | agrees | none |
| low | v, horizon 2; z, horizon 0 | inf v[0,2] = 2; inf z[0,0] = 0 | includes endpoints | none |
| epoch | v, horizon 2; constant 3 | first final-minimum times 1 and 0 | first-time convention | none |
| low and epoch, left-limit control | w(t)=−t before 1, then 0; horizon 2 | low=−1, epoch=1, w(1)=0, w(1−)=−1 | infimum includes unattained left minimum | none |
| observed | probability Q, rates 1 and 4 | total masses 1,1; clock means 1,1/4 | rate convention | none |
| alive | v, horizon 2, x = −2 and −1 | −2+2=0 excluded; −1+2=1 included | strict threshold | none |
| surv | B, x = 1, q = 1 and 4 | 1−e⁻¹ = .632121; 1−e⁻² = .864665 | matches hitting transform | none |
| h | B, x = 0,1,2 | h values 0,1,2; descending potential values 0,1,2 | normalization fixed | none |
| dual | z, t = 2 | dual(z)(2)=−2; dual(dual(z))(2)=2 | descending sign | none |
| hatK | B, q = 1 and 4 | exp((log q)/2)=1,2; √q=1,2 | agrees | none |
| discounted | B, x = 1, q = 4; x = 0 | (1−e⁻²)/2=.432332; closed-threshold value at zero 0 | strict/closed agree in law | none |
| §1.1 diffuse | B at t=1; deterministic drift control | Gaussian singleton mass 0; drift singleton mass 1 | Driver excludes drift control | none |
| §1.1 h_renewal | B, x = 1; q=.01,1,4 | h_q=.951626,.632121,.432332; q↓0 limit=1=h(1) | correct monotonicity | none |
| §1.1 renewal | B, x=1; x=0; a=b=1 | h−S₁=.367879 ≤ S₁h=.632121; zero gives 0≤0; h(2)=h(1)+h(1)=2 | inequalities hold | none |
| §1.1 positive-drift renewal | X=2t+√2 B_t; x=1 | β=1+√2; h(1)=β(1−e⁻²)/2=1.043743; S₁(x)/h(x)→1 | killed descending ladder covered | none |
| §1.1 subadditivity and mesh normalization | B; mesh δ↓0 | h(a+b)=a+b=h(a)+h(b); (1−e⁻δ)/δ→1 | factors agree | none |
| §1.2 harmonic | B, x=T=1; false candidate h(y)=y² | killed first moment=1=h(1); killed second moment≈2.440282≠1 | excludes wrong harmonic function | none |
| IsUp | B, x=1, t=0; zero candidate law | prefix law δ_const(1), mass 1; zero law mass 0 | probability clause necessary | none |
| §1.2 exists_up | B | BES(3), variance rate two: killed density multiplied by y/x; integrated mass=1 | concrete nonvacuous model | none |
| prefixLaw | x=1, t=0; q=1,4 | conditional mass S_q/S_q=1; prefix δ_const(1) | clock before observation allowed | none |
| §1.3 tendsto_prefix | B, t=0; arbitrary fixed t, q↓0 | distance at t=0 is 0; early-clock mass≤t√q/h_q(x)→0 | both contributions controlled | none |
| pre | v, horizon 2, x=0 | pair (v stopped at 1,1); endpoint 2 | agrees | none |
| post | v, horizon 2 | pair (min(s,1),1); initial value 0 | centering correct | none |
| §2.1 split_paths | B at rate 1; controls z,−z | g,r independent Gamma(1/2,1); Laplace product (1+a)⁻¹ᐟ²(1+b)⁻¹ᐟ²; drift cuts are endpoints | regularity excludes endpoints | none |
| M | B at unit rate | r has Gamma(1/2,1) density; mass Γ(1/2)/√π=1 | probability law | none |
| §2.2 post_rate | B, q=1,4,.01 | tilt integrals 1,1/2,10 = hatK(q)/q; multiplying by K(q) gives mass 1 | reciprocal factor correct | none |
| segment | B, y=1; whole space | restricted mass 1−e⁻¹; divided by S₁(1) gives 1 | kernel normalized | none |
| future | post(v,2), t=1/2 | path min(1/2+s,1), remaining length 1/2 | keeps current level | none |
| §2.2 post_restart | B, A=B=whole space, t=1 | both sides M(r>1)=erfc(1)≈.157299 | restriction and kernel mass agree | none |
| §2.3 mass calculation | B, q↓0, fixed t | bound K(q)eᵗ=√q eᵗ→0; entrance-weight mass→1 | no division by h(0) | none |
| IsEntrance | B, T=1; unweighted M control | prescribed weighted prefix mass 1; unweighted surviving M mass erfc(1)≈.157299 | weight essential | none |
| §2.3 exists_entrance | B | endpoint y²e^(−y²/4)/(2√π), integral 1, initial coordinate 0 | concrete entrance | none |
| IsFamily | B, starts 0 and 1 | start marginals δ₀ and δ₁; negative arguments unconstrained | correct domain | none |
| §2.3 exists_family | B, negative starts extended by R₀ | R(−1)=R(0); every law has mass 1 | measurable extension consistent | none |
| §2.3 measurable_family | B, test event whole space | y↦R_y(D)=1 on [0,∞) | negative extension not asserted universal | none |
| §2.3 continuousAt_ae | B family, t=0 and 1 | probability of continuity 1 at both times | fixed-time statement | none |
| §2.3 restart | τ=0, A=D, B={w:w(0)=x} | left side 1; integral of R_x(B)=1 | uncentered restart correct | none |
| §2.3 positive | entrance at zero; singleton interval [1,1] | X₀=0; inf[1,1]=X₁>0 a.s.; allowing s=0 gives inf=0 | strict positive-age hypothesis needed | none |
| preLaw | B, x=1 | mass E[eᵍ;A]/h(1)=1/1=1 | correct density | none |
| splice | (v stopped at 1,1), z | output 3−t for t<1, 2+(t−1) thereafter; equals v | join and translation correct | none |
| ultEpoch | v; −z; constant 3 | stabilized value 1; nonstabilizing integer epochs n give default 0; constant epochs 0 | junk branch explicit | none |
| cut | v | ((v stopped at 1,1),z); splice returns v | inverse on valid cuts | none |
| §3.1 measurable_cut | v and −z | stabilization tests true from n=1 for v; false for −z; outputs 1,0 | countable equality tests suffice | none |
| §3.1 decomposition | B, x=1 | pre-law mass 1 times entrance mass 1 gives mass 1; minimum in (0,1) a.s. | no cemetery mass | none |
| §3.1 minimum | B, x=2, a=0,1 | uniform-minimum tails 1,1/2; h(2−a)/h(2)=1,1/2 | strict tail matches continuity | none |
| §3.1 minimum with drift | X=2t+√2 B_t, x=1, a=1/2 | tail=(1−e⁻¹)/(1−e⁻²)=.731059; renewal ratio=.731059 | oscillation not assumed | none |
| §3.2 prefix length and height | B, x↓0; y=3,x=1,η=2 | E[e⁻ᵍ]=(1−e⁻ˣ)/x→1; 1−(3−1)/3=1/3≤1/2 | both small-prefix bounds | none |
| Matches | jumps at 1+1/n tending to jump at 1 | time error≤1/n; aligned value error 0; unaligned supremum error 1 | J1, not uniform convergence | none |
| WeakAtZero | R_x=δ_const(x), U=δ_const(0); constant test 1 | bounded continuous tests f(const(x))→f(const(0)); mass test 1→1 | weak-law criterion | none |
| §3.2 weakAtZero_iff | same Dirac laws, supplied J1 topology | both criteria give δ_const(x)→δ_const(0); time-change error 0, spatial error x | equivalence has required topology hypotheses | none |
| §3.2 tendsto_entrance | B, initial-coordinate bounded test tanh | integral tanh(X₀)=tanh(x)→0; entrance integral 0 | entrance start matches | none |
| finiteLaw | B, x=T=1 | survival erf(1/2)≈.520500; normalized mass .520500/.520500=1 | positive denominator | none |
| c | B, T=1/4,1,2 | reciprocal integrals 1.128379,.564190,.398942 = 1/√(πT) | finite and positive | none |
| meander | B, T=1 | entrance density divided by c y gives y e^(−y²/4)/2; mass 1 | correct power of y | none |
| §3.3 tendsto_meander | B, T=1, x↓0 | erf(x/2)/x→1/√π=.564190; limit endpoint mass 1 | survival constant agrees | none |
| §3.3 uniform integrability | B, T=1, s=1/2, δ↓0 | concentration≤δ/√(2π); bound≤δ/((1−e⁻¹ᐟ²)√(2π))→0 | singularity controlled | none |
| §3.4 brownian | T=1/4,1,2; scale √2 | both endpoint integrals 1,1,1; variance at t=1 is 2 | Brownian scaling consistent | none |
| §3.4 killed density | x↓0, y>0, T>0 | density/x→y e^(−y²/(4T))/(2T√(πT)); dividing by c_T gives stated meander | factors of two agree | none |
| C01 source pointer | CD Corollaries 1,2; E p.2 | corrected label 1; roadmap pointer 2 | citation correction only | C01 |

- Sources: all 10 sampled sections reviewed; [CD] equations (2.3)–(2.8), Lemma 1, Proposition 1, Theorems 1–2, Corollaries 1–2, pp. 950–957, and [E] both corrections, pp. 2–3, read in the published texts; §3.4 checked by the cited reflection supplier and direct Gaussian calculation.
- Pins: 12 declarations/definitions opened, including `Cadlag`/`ofFun` (`TauCeti/Probability/Process/SkorokhodSpace/Basic.lean`:48,101), `j1EDist` (`J1EDist.lean`:139), Lévy predicates, probability consequence, affine and Brownian constructors (`TauCeti/Probability/LevyProcesses/Basic.lean`:55,68,76,134,177), triplet scaling (`Triplet.lean`:57), optional sampling (`TauCeti/Probability/Martingale/ContinuousStopping.lean`:125), native weak tests (`Mathlib/MeasureTheory/Measure/ProbabilityMeasure.lean`:367), and ENNReal distance (`Mathlib/Topology/EMetricSpace/Weak.lean`:278).
- Near-matches: the two same-name hits were opened; `harmonic` in `Mathlib/NumberTheory/Harmonic/Defs.lean`:26 is a rational harmonic sum, and `segment` in `Mathlib/Analysis/Convex/Segment.lean`:50 is a convex segment; neither duplicates these targets.
- Suppliers: 20 grouped section citations resolved against seven roadmaps on main; table below. No supplier additions, new gaps, removed units, changed fingerprints or changes outside this folder.
- Automatic checks: the targeted build passed; dependency and section checks passed, independently rerun below; no supplier-gap failure was reported. Both actual scanner failures concern TeX notation and are covered by N01; none was set aside.
- Lean: direct elaboration succeeded with 22 `sorry` warnings only; all 54 explicit `#check @name` signatures matched the intended binders; 22 attempts with `rfl`, `simp` and `infer_instance` closed no target; three downstream signature probes elaborated without extra hypotheses.
- Pull request and metadata: title and description describe the new folder and its 22 admitted theorems; all seven suppliers are on main; `topic = "math.PR"` and `core = true` agree with its subject.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LevyProcesses §1.2 | yes, main | yes | Time-scaled triplet; README line 101. |
| 1.1 | InfinitelyDivisibleLawsAndTriangularArrays §§3.2, 3.5 | yes, main | yes | Triplet representation and Doeblin criterion; lines 313,376. |
| 1.1 | LevyItoDecomposition §§5.1, 5.3 | yes, main | yes | Linear drift plus finite activity; lines 473,541. |
| 1.1 | LevyFluctuationTheory §§1.1–1.3, 2.3–2.4, 3.1–3.2 | yes, main | yes | Extrema, factors, killed ladder law, potential and atom criterion; lines 50,86,111,291,347,378,407. |
| 1.2 | LevyFluctuationTheory §§1.3, 3.1 | yes, main | yes | Product and nonzero finite potential limit; lines 111,378. |
| 1.2 | SkorokhodSpace §§1.2, 1.4–1.5 | yes, main | yes | Polishness, coordinate laws and path operations; lines 181,292,361. |
| 2.1 | LevyFluctuationTheory §§1.1–1.2 | yes, main | yes | Unique extremum and exponential pair split; lines 50,86. Whole-path independence is added here. |
| 2.1 | LevyProcesses §5.1 | yes, main | yes | Restart at finite stopping times, with localization; line 507. |
| 2.1 | StableSupremumLadder §§1.1–1.2 | yes, main | yes | Reversal and compensation explicitly cover general real Lévy laws; lines 109,140. |
| 2.1 | SkorokhodSpace §§1.1, 1.4–1.5, 3.1 | yes, main | yes | Compact completed ranges, measurable coordinates, path operations and jumps; lines 149,292,361,844. |
| 2.2 | LevyFluctuationTheory §1.3 | yes, main | yes | Exponential factor and product identity; line 111. |
| 2.2 | SkorokhodSpace §§1.4–1.5 | yes, main | yes | Coordinate determination and shifts/stopping; lines 292,361. |
| 2.3 | LevyProcesses §5.1 | yes, main | yes | Independent restarted increments; line 507. |
| 2.3 | SkorokhodSpace §§1.4–1.5 | yes, main | yes | Measurable stopping/concatenation and coordinate σ-algebra; lines 292,361. |
| 3.1 | SkorokhodSpace §§1.4–1.5 | yes, main | yes | Cutting and splicing reduce to coordinate operations; lines 292,361. |
| 3.2 | SkorokhodSpace §§1.2, 1.4 | yes, main | yes | Exact global time-change criterion and Borel structure; lines 181,292. |
| 3.3 | SkorokhodSpace §§1.5, 2.1 | yes, main | yes | Stopping continuity and almost-everywhere mapping theorem; lines 361,400. |
| 3.4 | LevyProcesses §5.1 | yes, main | yes | Restart at Brownian hitting times; line 507. |
| 3.4 | StochasticCalculus §6.2 | yes, main | yes | Reflection and level-hitting transform with standard Brownian variance; line 2076. |
| 3.4 | LevyFluctuationTheory §1.3 | yes, main | yes | Symmetric time factors and product; line 111. |

Dependency check output:

```text
depcheck: 169 roadmaps, 1164 edges, 0 problem(s)
```

Section check output:

```text
sections: 0 finding(s) against aba4d0dd7523 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: positive-start exponential conditioning (Summary, §§1.2–1.3), 5 clauses: real càdlàg Lévy law → pinned `Cadlag` and `IsLevyProcess`; two-sided regularity/unboundedness → `Driver`; positive start and rate → explicit binders; conditional prefix and Doob law → `prefixLaw`, `IsUp`, §1.2; total-variation limit → `tendsto_prefix`, §1.3. The extracted limit statement elaborates.

Downstream use: entrance and ultimate-minimum decomposition (Summary, §§2.3, 3.1–3.2), 6 clauses: entrance probability → `exists_entrance`; all starts and Borel dependence → `exists_family`, `measurable_family`; raw finite stopping-time restart → `restart` and LevyProcesses §5.1; unique positive minimum → `decomposition`; independent fragments and their laws → `preLaw`, `cut`, `splice`, `decomposition`; whole-path small-start limit → `tendsto_entrance`, `weakAtZero_iff`, SkorokhodSpace §§1.2,1.4. The extracted convergence statement elaborates.

Downstream use: finite-horizon meander (Summary, §3.3), 6 clauses: T>0 → explicit binder; positive survival → §1.2 and `tendsto_meander`; finite reciprocal moment → `c` and §3.3; normalized stopped entrance → `meander`; survival ratio → `tendsto_meander`; weak small-start limit → its final conjunct and SkorokhodSpace §§1.5,2.1. The extracted convergence statement elaborates.

Overlap check: read LevyScaleFunctions (#10357), PositiveSelfSimilarMarkovProcesses (main and #6810), ContinuousStateBranchingProcesses (#9550), GrowthFragmentations (main, #10191 and #6810), LevyFluctuationTheory (main), LevyExponentialFunctionals (main), and additionally RandomWalksConditionedToStayPositive and SpectrallyPositiveLevyProcesses (main). Shared generic paths belong to SkorokhodSpace, Lévy restart to LevyProcesses, and ladder factors/potentials to LevyFluctuationTheory; this roadmap identifies its distinct exponential-minimum definition with that potential. Scale functions, Lamperti clocks, branching, exponential functionals, discrete conditioning and fixed-endpoint excursions remain with those respective owners. No competing owner of the general conditioned law, entrance or meander was found in the open-roadmap search or available board packages.

Source independence: 16 passages compared with 2 sources, with no copied expressive passage found; largest locator share CD, 6 of 9 locator-bearing citation occurrences, counting each bibliography locator group once. CD contents (§§2.1–2.2, 3, 4) compared: independent arrangement. Its decomposition in §2.2 occurs here after the separate exponential-fragment/entrance layer; its excursion-height asymptotics in §4 are absent. Needs §§1.1→1.2→1.3, 2.1→2.2→2.3 and 3.1→3.2→3.3 explain this roadmap's order. The five additional prose comparisons covered the overview, conventions, renewal route, rounded-cut route and Lean module docstring; the scope paragraph was also compared.

Research link: Chaumont–Doney (2005), Introduction and Theorems 1–2, place these laws in Williams-type decompositions and Skorokhod entrance limits; their excursion-measure consequences motivate the reciprocal weighting. Chaumont–Doney (2008), pp. 2–3, supply its corrected limiting argument. This connection is stated by the published papers, not inferred from the roadmap's name.

Scope: mainstream mathematics — Probability and Lévy fluctuation theory. Chaumont–Doney, Electronic Journal of Probability 10 (2005), 948–961, and 13 (2008), 1–4; venues verified on the published title pages. Neither author matches igor-kortchemski. The lowest layer uses pinned càdlàg/Lévy APIs and named fluctuation suppliers.

## Not verifiable

- none. The publisher's download returned an access-error page; the published CD text was instead read legally from Chaumont's author page, and E from HAL. No missing-source request or manifest edit was necessary.

## Source issues

- **Error** in CD at equation (2.4), printed p. 951: the exponential-survival factor omits descending ladder-time drift; it should include ηε in addition to the excursion term; affects nothing; corrected in print at E, equations (1)–(2), p. 2. Here upward regularity forces η = 0.
- **Gap** in CD at Corollary 1 and its omitted justification, printed pp. 957–958: weak convergence is used without controlling the singular reciprocal weight; it should justify uniform integrability or the equivalent survival-mass limit; affects the proof; corrected in print at E, pp. 2–3.

## For the human reviewers

- none.
