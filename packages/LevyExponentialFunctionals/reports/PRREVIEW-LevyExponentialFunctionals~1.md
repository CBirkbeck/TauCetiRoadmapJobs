# Review of LevyExponentialFunctionals (pull request #9552 at 5ba652a)
**Verdict:** accepted

**Summary.** No blocking mathematical or dependency defect was found. The positive moment criterion, independent factor and continuous-time Cramér constant survive the explicit checks below, and the Lean signatures elaborate with their required hypotheses. There is one small correction and three format notes, none blocking. No question remains for a human scope or licence decision.

## C01 — The determinacy argument can cite the pinned exponential-moment uniqueness theorem.

The proof route in `TauCetiRoadmap/LevyExponentialFunctionals/README.md`, §3.1, lines 213–218, repeats the analytic-continuation argument already supplied by `TauCeti.Measure.ext_of_forall_integral_pow_eq_of_exists_integrable_exp` in `TauCeti/Probability/Moments/Determinacy.lean`, line 263. Keep the additional factorial-bound criterion, but after deriving exponential integrability, cite that declaration for uniqueness and add it to the supplier contract. Its hypotheses require an exponential moment for each measure; the shared factorial bound provides both.

## N01 — The README uses TeX rather than the repository's mathematical notation.

Throughout `TauCetiRoadmap/LevyExponentialFunctionals/README.md`, beginning at line 4, replace dollar delimiters and TeX commands with Unicode mathematics or code spans, preserving the formulas.

## N02 — The Lean header imports another roadmap's prototype.

`TauCetiRoadmap/LevyExponentialFunctionals/Suggested.lean`, line 5, imports `TauCetiRoadmap.PositiveSelfSimilarMarkovProcesses.Suggested`. The permitted imports are pinned Mathlib and individual Tau Ceti modules. Use native definitions where available and the permitted simple definitions where needed; name any headline requiring an unavailable Lamperti carrier in the module docstring.

## N03 — Ten declarations lack mathematical docstrings.

In `TauCetiRoadmap/LevyExponentialFunctionals/Suggested.lean`, add docstrings for `HasMoment`, `moment`, `HasExp`, `negative_fractional`, `mellin_analytic`, `real_step`, `subordinator_moments`, `tail_of_boundary`, `slope` and `cramer_tail` (lines 47–197).

## Verified sound

The headline targets are the exact positive moment range and real/complex recurrences (§§2.1–2.2), the independent subordinator factor (§3.1), inverse moments and Dufresne's identity (§§3.2–3.3), and the explicit Cramér and lifetime tails (§4.2). All have Lean statements; the law and arbitrary-power lifetime comparison are also stated.

In the table, D means X(t)=−2t without killing; E means X=0 killed at rate 2; K means X(t)=−2t killed at rate 3; B means X(t)=2(Brownian(t)−t). These give I=1/2, I∼Exp(2), I=(1−exp(−2T))/2, and (2I)⁻¹∼Exp(1), respectively. Negative controls include zero killing, critical orders, an atom at the tail threshold, and a resonant compound Poisson process.

| Statement | Instance | Computed left side | Computed right side or required condition | Result / change |
|---|---|---|---|---|
| Conventions: ψ and Mellin indexing | D; p=1 | ψ(1)=−2; M(1)=1 | log(exp(−2))=−2; E I⁰=1 | Consistent; none |
| §1.1 `FiniteRegime` | D; X=0,k=0 | D: true; zero driver: false | I=1/2 versus I=∞ | Excludes infinite integral; none |
| §1.1 `law` | E; zero driver,k=0 | Exp(2); outside regime δ₀ | T∼Exp(2); ∞.toReal=0 | Finiteness guard necessary; none |
| §1.1 `past` | D; t=log(2)/2 | Bₜ=(1−1/2)/2=1/4 | Integral from 0 to t =1/4 | Equal; none |
| §1.1 `multiplier` | D; also T=t | Aₜ=1/2; at death Aₜ=0 | exp(−2t)=1/2; survival indicator=0 | Strict survival correct; none |
| §1.1 `multiplyPath` | D; a=3; control a=0 | Paths −6t and 0 | aX(t)=−6t and 0 | Positive a required for equivalence; none |
| `HasMoment` | E; r=−1/2,−1 | True; false | E I⁻¹ᐟ²=√(2π); E I⁻¹=∞ | Endpoint excluded; none |
| `moment` | E; r=0,−1 | Real integral: 1,0 | Mass=1; nonintegrable Bochner integral=0 | Used with integrability guards; none |
| `HasExp` | D; r=−1,0,1 | exp(2),1,exp(−2), all finite | Integrals of constants with those values | Correct; none |
| §1.1 `finite_positive` | D; E | I=1/2; T>0 finite a.s. | Probability mass=1; positive support | Correct; none |
| §1.1 `split_law` | D; t=log(2)/2 | (B,A,I−B)=(1/4,1/2,1/4) | (B,A,AI′)=(1/4,1/2,1/4) | Equal joint laws; none |
| §1.1 `scaled_driver` | D; a=3 | I₃=∫exp(−6t)dt=1/6 | I₁(3X)=1/6; both drift to −∞ | Equal; none |
| §1.1 `lifetime_law` | D; a=3,x=2 | Lifetime=2³∫exp(−6t)dt=4/3 | xᵃ I(aX)=8/6=4/3 | Correct power; none |
| §1.2 `small_ball` | E; x=1/2,C=2 | P(I≤x)=1−exp(−1)≈0.632121 | Cx=1 | Bound holds; none |
| §1.2 small-time argument | K; h<1/2 | P(inf X<−1)=0 | 2P(X(h)<−1/2) is 0 or 2 | Bound holds; cutoff gives O(h); none |
| §1.2 `negative_fractional` | E; r=−1/2,0 | √(2π),1 | Both finite; order −1 diverges | Range correct; none |
| §2.1 `finite_of_exp` | K; p=1 | ψ(1)=−5; E exp(X₁)=exp(−2) | k=3>0, hence finite regime | Correct; none |
| §2.1 `moment_iff` | X(t)=2t,k=4; p=1,2 | E I=1/2; E I²=∞ | ψ(1)=−2<0; ψ(2)=0 | Both directions and strict endpoint; none |
| §2.2 `mellin` | D; s=1,2,1+i | 1,1/2,exp(−i log 2) | E I^(s−1) has same values | Correct shift and branch; none |
| §2.2 `transform` | D; t=0,log(2)/2; z=1 | 1,1/2 | exp(−2tz)=1,1/2 | Normalization correct; none |
| §2.2 `potential` | D; t=0,log(2)/2; z=1 | 0,1/4 | (1−exp(−2tz))/(2z)=0,1/4 | Correct measure and horizon; none |
| §2.2 `transform_analytic` | D; t=1 | m(z)=exp(−2z); V(z)=(1−exp(−2z))/(2z) | V(0)=1 removes singularity; both entire | Correct interior; none |
| §2.2 `mellin_analytic` | E; p=1 | M(s)=2^(1−s)Γ(s) | Holomorphic for Re(s)>0; requested 0<Re(s)<2 | Claimed strip valid; none |
| §2.2 `mellin_step` | D; z=1+i,t=log(2)/2 | M(z+1)=2^(−1−i) | zVₜ(z)M(z)/(1−mₜ(z))=2^(−1−i); norm m=1/2 | Equal; denominator nonzero; none |
| §2.1 `real_step` | K; p=2 | E I²=2/35 | 2(1/5)/7=2/35 | Sign and factor correct; none |
| §3.1 `unique_of_factorial_bound` | Exp(2),μ=ν,C=1/2; control δ₁ | Moments n=0,1,2: 1,1/2,1/2 | n!Cⁿ=1,1/2,1/2; δ₁ first moment 1 | Criterion distinguishes control; C01 |
| §3.1 `factorMoments` | K; n=0,1,2,3 | 1,5,35,315 | Empty product; 5; 5·7; 5·7·9 | Indexing correct; none |
| §3.1 `subordinator_moments` | K; n=0,1,2,3 | 1,1/5,2/35,2/105 | n!/dₙ=1,1/5,2/35,2/105 | Equal; none |
| §3.1 auxiliary Gⱼ | K; j=1,n=0,1,2 | 1,5/7,5/9 | φ(1)/φ(1+n)=1,5/7,5/9 | Normalized; none |
| §3.1 finite-product approximation | K; N=2,n=1,2 | 35/9; 1715/99 | dₙ∏φ(2)/φ(2+j)=35/9;1715/99 | Equal; none |
| §3.1 concavity bounds | K; N=2,j=1; n=2 | φ(2)/φ(3)=7/9; d₂=35 | 2/3≤7/9≤1; 25≤35≤50 | Bounds correct; none |
| §3.1 `bertoin_yor_factor` | D; E | D: H=2Exp(1); E: H=2 | IH∼Exp(1); H moments 2ⁿn! or 2ⁿ | Killing and deterministic cases correct; none |
| §3.2 `inverse_moments` | B; r=1 | E I⁻¹=2; E I⁻²=8 | −E X₁=2; ψ(−1)·2=4·2=8 | Correct sign; none |
| §3.2 real-order inverse recurrence | B; r=1/2 | E I⁻³ᐟ²=3√(2π)/2 | ψ(−1/2)=3/2; (3/2)√(π/2)/(1/2) | Equal; none |
| §3.3 `dufresne` | B; a=1; also a=2 | E[(2I)⁻¹]=1,2; second moments=2,6 | Gamma(a,1): a and a(a+1) | Variance 4 and rate 1 correct; none |
| §3.3 gamma factorial bound | a=1/2; n=0,1,2 | 1,1/2,3/4 | n!max(1,a)ⁿ=1,1,2 | Bound holds; none |
| §4.1 `Boundary` | Pareto tail x⁻² on x≥1; b=2,c=1 | M(z+1)=2/(2−z) | Corrected transform g=0 | Residue bc=2 correct; none |
| §4.1 `tail_of_boundary` | Same Pareto; x=1,2,10 | x²P(I>x)=1,1,1 | c=1 | Correct; none |
| §4.1 discretization and partial integrals | Same Pareto | aₙ=2 for n≥1; U(y)=2(y−1) | Partial sums ∼2y; bc=2 | Weight x^(b+1) correct; none |
| §4.1 integration by parts | Same Pareto; y=2 | Strict tail=1/4 | −1/4+3(1/4−1/12)=1/4 | Sign and constant correct; none |
| §4.1 threshold atom | μ=δ₂,b=2,y=2; identity only | μ((2,∞))=0; U(2)=8 | −8/8+3·8/(3·8)=0 | Atom cancels; strict tail correct; none |
| §4.2 `Cramer` | X(t)=2t,k=1,b=1/2 | mₜ(b+iu)=exp(2itu) | t=π/(2 abs(u)) gives −1≠1 | Allows killed deterministic drift; none |
| §4.2 nonresonance control | X=Nₜ,rate 1;k=exp(b)−1 | mₜ(b+2πi)=1 for every t | Required unequal value unavailable | Excludes arithmetic process; none |
| §4.2 `slope` | X(t)=2t,k=1,b=1/2; B,b=1 | 2exp(1−1)=2; Brownian slope=2 | Derivatives of m₁ at roots: 2,2 | Finite and positive; none |
| §4.2 `cramer_tail` | Positive drift 2,k=1,b=1/2 | Tail=(1+2x)⁻¹ᐟ²; limit=1/√2 | E I⁻¹ᐟ²=√2; slope=2; ratio=1/√2 | Subunit critical order correct; none |
| §4.2 `cramer_tail` | B; b=1 | Tail=1−exp(−1/(2x)); limit=1/2 | E I⁰/slope=1/2 | Brownian normalization correct; none |
| §4.2 `lifetime_tail` | Positive drift 2,k=1,b=1/2; x=4 | Lifetime=4I; tail constant=√2 | xᵇ c=2/√2=√2 | Scaling correct; none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PositiveSelfSimilarMarkovProcesses §§4.1–4.3 | Yes, main | Yes | Independent killing, finite perpetual integral and pathwise lifetime; README lines 306–408. |
| 1.1 | SkorokhodSpace §§1.4–1.5 | Yes, main | Yes | Joint evaluation, coordinate/Borel comparison and measurable shifts; lines 292–383. |
| 1.1 | LevyProcesses §1.1 | Yes, main | Yes | Independent stationary increments and stochastic continuity; lines 77–99. |
| 1.2 | LevyProcesses §§1.1–1.2 | Yes, main | Yes | Process laws and time-one triplet; lines 77–130. |
| 1.2 | LevyProcesses §2.1 | Yes, main | Yes | Small-time limit away from zero; lines 239–280. |
| 2.1 | PositiveSelfSimilarMarkovProcesses §6.2 | Yes, main | Yes | Killed real transform at every time on its integrability domain; lines 516–545. |
| 3.1 | LevyProcesses §§3.1–3.2 | Yes, main | Yes | Subordinator criterion and Laplace transform; lines 340–413. |
| 3.2 | PositiveSelfSimilarMarkovProcesses §6.2 | Yes, main | Yes | Same transform, evaluated at negative orders. |
| 4.2 | PositiveSelfSimilarMarkovProcesses §6.2 | Yes, main | Yes | Same transform and exponent, including killing. |

Downstream use: exact positive moments, 5 clauses: canonical Lévy law → LevyProcesses §1.1 and native `IsLevyProcess`; finite regime and killed functional → §1.1 and PositiveSelfSimilarMarkovProcesses §§4.1–4.2; positive order → §2.1; integrability equivalence → `moment_iff`; recurrence → `real_step` and `mellin_step`. Consumer statement elaborated without additional hypotheses.

Downstream use: Dufresne's identity, 4 clauses: Lévy law → native `IsLevyProcess`; Gaussian time-one mean −2a and variance 4 with a>0 → §3.3 and `gaussianReal`; positive finite functional → §3.2; inverse scaling and Gamma(a,1) law → `dufresne` and `gammaMeasure`. Consumer statement elaborated.

Downstream use: Cramér tail and lifetime tail, 6 clauses: higher exponential moment and positive root → `Cramer`; frequency-dependent nonresonance → `Cramer` and §2.2; finite tilted derivative → `cramer_tail`; finite positive moment of order b−1 → §§1.2,2.1; boundary-to-tail implication → §4.1 and pinned Wiener–Ikehara; lifetime factor xᵇ → §1.1 and `lifetime_tail`. The functional-tail consumer elaborated directly from `cramer_tail` with no extra instance or moment hypothesis.

Overlap check: read ContinuousStateBranchingProcesses (#9550), PositiveSelfSimilarMarkovProcesses (main and #6810), LevyFluctuationTheory (#9549), GrowthFragmentations (main, #5447 and #6810), and SelfSimilarFragmentations (main); no entries in the results/headings list. PositiveSelfSimilarMarkovProcesses owns killing, the integral and Lamperti lifetime identity, cited here. GrowthFragmentations §6.2 owns sufficient cell-lifetime bounds; this roadmap adds the converse, exact moments and complex recurrence. SelfSimilarFragmentations §5.3 owns tagged-fragment lifetime moments; the general subordinator factor is distinct. The other scopes own branching or fluctuation constructions, not these laws. Native exponential-moment determinacy is the supplier in C01.

- Sources: all 9 seeded sections read; 4 numbered README literature locators checked: BY Theorems 2 (p.194), 3 (p.197), equation (16) (p.200), and Méjane Theorem 1.1 (p.2). The other seeded targets give derivations, checked against their stated inputs rather than attributed to an absent theorem number.
- Additional source checks: BY §4.3, equation (17), p.201; Patie–Savov, arXiv:1604.05960v4, Theorem 2.4(1), Remark 2.8 and Theorem 2.11(2), pp.9–12; 2 cited PaperLib files at commit a83cc06f548cf3e81555fba2de928e8d66fbe8e5. Sign reversal, killing and the narrower scope of Méjane's theorem were checked.
- Pinned declarations opened include `IsLevyProcess` (TauCeti/Probability/LevyProcesses/Basic.lean:65), `wienerIkehara` (TauCeti/NumberTheory/LSeries/WienerIkehara/SharpCutoff.lean:163), determinacy (TauCeti/Probability/Moments/Determinacy.lean:263), right-derivative FTC (Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean:1118), and complex-MGF analyticity (Mathlib/Probability/Moments/ComplexMGF.lean:184); natural moments, Mellin integrals, Gaussian variance and exponential/gamma conventions also compared.
- Supplier audit: 9 citation groups resolved on main, covering 11 distinct supplier sections; no upward or cyclic supply, no new supplier gap, and no dropped cited id at the inspected open heads.
- Automatic checks: targeted build, dependency, section and supplier-gap checks reported no substantive failure. The two TeX failures and the prototype-import failure are real form issues, covered by N01–N02; none was set aside.
- Lean: original file and 35 explicit `#check @...` signatures elaborated; all needed hypotheses remain. All 20 targets resisted individual `rfl`, closing `simp` and `infer_instance` probes; opened library near-matches were not exact targets. Three consumer probes elaborated. Successful runs had only the expected 20 `sorry` warnings.
- Change audit: new folder, 3 files, 637 added lines; no changes outside it, no pre-existing fingerprints changed, `core = true`, and title/description agree with the head.
- Filed text: none found.

Dependency-check output:

```text
depcheck: 180 roadmaps, 1073 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against 3fe6229f85dd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Source independence: 14 passages compared across Bertoin–Yor, Méjane, Patie–Savov and PaperLib, with no copied prose or adapted Lean declaration found. BY has the largest share: 3 of 6 distinct source pointers (numbered results or linked files). Its contents were compared: the roadmap does not reproduce its section sequence or scope. The dependencies force splitting before moments and moments before distributional identification; the separate discrete Tauberian bridge is not BY's arrangement.

Research link: Bertoin–Yor (2005), §5, connects exponential functionals to self-similar Markov processes; Patie–Savov (2018), Theorems 2.4 and 2.11, develops their Mellin transforms and explicit tails. These texts support the roadmap's lifetime and tail applications, not merely its title.

Scope: mainstream mathematics — probability; [Bertoin–Yor, Probability Surveys 2 (2005)](https://doi.org/10.1214/154957805100000122), and [Patie–Savov, Electronic Journal of Probability 23 (2018), Paper 75](https://doi.org/10.1214/18-EJP202), verified from journal front matter and publication metadata. Méjane's preprint has refereed background in these sources.

The cited authors are Bertoin, Yor and Méjane; the additional research comparison is Patie–Savov. The cited formalisation belongs to google-deepmind/formal-papers and credits PaperLib contributors. None matches the PR author igor-kortchemski. The lowest rung uses existing càdlàg paths, Lévy-process laws and integration, with Lamperti constructions explicitly supplied by an existing roadmap; these are probability theorems rather than a model from another field.

## Not verifiable

- None of the requested checks was left blocked by inaccessible text or unavailable elaboration. The supplied proof routes, rather than nonexistent source locators, were used for the six seeded sections without a numbered source locator for the full target.

## Source issues

- **Misprint** in Méjane, arXiv:math/0211409v1, at §2.1, printed p.3: the displayed Brownian exponent has the positive cumulant sign, despite Theorem 1.1 defining its negative; it should be −λ(σ²λ/2+ν); affects nothing.
- **Error** in Patie–Savov, arXiv:1604.05960v4, at §2.2, printed p.9, before equation (2.22): every finite exponential functional is said to have a density; it should exclude unkilled positive deterministic drift, whose functional is constant, as Theorem 2.4(2) itself records; affects nothing.

## For the human reviewers

- none
