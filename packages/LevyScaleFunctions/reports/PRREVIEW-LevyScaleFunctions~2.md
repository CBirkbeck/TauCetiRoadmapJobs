# Review of LevyScaleFunctions (pull request #10357 at d0b4cc3)
**Verdict:** accepted

**Summary.** Accepted: no blocking defect was found in the scale-function construction, exit identities, occupation kernels or critical asymptotics. There is one small correction and two format notes. The targeted build and direct elaboration pass; some source and prior-formalization comparisons remain unverified, as recorded below for human review.

## C01 — The stable signature repeats the README's sanity check

The admitted `stable` declaration in `TauCetiRoadmap/LevyScaleFunctions/Suggested.lean`, line 204, repeats the formula explicitly labelled **Check** in README §3.1, line 319. It is the stable specialization of the transform characterization, whereas the general large-barrier theorem is already stated as `large`. Keep the README Check and omit its duplicate admitted acceptance signature.

## N01 — The README uses TeX outside code spans

In `TauCetiRoadmap/LevyScaleFunctions/README.md`, line 52 and subsequent displays, use Unicode mathematics or code spans/blocks as required by the repository's writing rules; the worked example also contains inline dollar delimiters.

## N02 — Three declarations use `lemma`

In `TauCetiRoadmap/LevyScaleFunctions/Suggested.lean`, lines 39, 79 and 139, spell the declaration command `theorem` for `Driver.probability`, `scaleFn_spec` and `pay_zero`.

## Verified sound

Here `D` denotes lower-exit probability, and Brownian motion has variance coefficient two, so its exponent is `s²`. Values at negative spatial arguments use the zero extension. The table covers every declared object and theorem, the eight sampled sections, and the worked example; a limit value is distinguished from a finite-parameter value.

| Statement | Instances tried | Values computed from the object | Claimed expression | Result; change |
| --- | --- | --- | --- | --- |
| Coordinate space, `history` | Coordinate event at time zero; fixed deterministic path | Evaluation preimages belong to the comap; point-mass events have probability 0 or 1 | Natural filtration includes those preimages; right hull preserves inclusion | Agree; none |
| `Driver`, `Driver.probability` | `X_t=−2t`; zero process; positive Poisson process | Negative drift satisfies all three fields, total mass 1; other two have monotone paths | Drift admitted; zero and Poisson excluded | Agree; none |
| `psi` | `X_t=−2t`; `X_t=√2 B_t` | `log E exp(−sX₁)=2s`; respectively `s²` | `2s`; `s²` | Agree; none |
| `phi` | `ψ=s(s−1)/(s+1)`, q=0 | Nonnegative zeros `{0,1}`; largest root 1 | `sSup {0,1}=1` | Agree; none |
| §1.1, `potential` | `ψ=2s`, q≥0; `ψ=s²`, q=0 | `U=δ₀/2`, transform `1/2`; `U=dy`, transform `1/s` | `s/(2(s+q/2)−q)=1/2`; `s/s²=1/s` | Agree; none |
| §1.1, nonzero largest root | `ψ=s(s−1)/(s+1)`, p=1 | `U=δ₀+e^(−y)dy`; transform `1+1/(s+1)` | `s/ψ(s+1)=(s+2)/(s+1)` | Agree; none |
| §1.1, atom and activity route | `ν(dz)=e^(−z)dz/z`, p=0 | Original intensity ∞; transformed intensity `∫e^(−z)dz=1` | Finite intensity for S, despite infinite activity for X | Agree; none |
| `IsScale` | Drift, q=0; doubled candidate | `W=1/2` on nonnegative axis has transform `1/(2s)`; doubled W has `1/s` | Required transform `1/(2s)` excludes doubled W | Agree; none |
| §1.2, `existsUnique_scale` | Drift; Brownian | Drift `e^(qx/2)/2`; Brownian q=0 gives x | Transforms `1/(2s−q)` and `1/s²` | Agree; none |
| `scaleFn`, `scaleFn_spec` | Drift and Brownian defining predicates | Unique eligible values `e^(qx/2)/2` and x | Choice selects these; fallback unused under Driver and q≥0 | Agree; none |
| `scale_eq_mass` | Drift, x=−1,0,1 | `0, 1/2, e^(q/2)/2` | Empty mass 0; atom `1/2`; tilted atom `e^(q/2)/2` | Agree; none |
| `origin` | Drift; Brownian | `lim s/(2s)=1/2`; `lim s/s²=0` | `W_q(0)=1/2`; `W_q(0)=0` | Agree; none |
| `origin_cases` | Same two models | `ψ(s)/s=2`; `ψ(s)/s=s→∞` | Reciprocal drift `1/2`; unbounded-variation value 0 | Agree; none |
| §1.3, `renewal` | Drift d=2, q=2, r=0, x=1 | `W₂(1)−W₀(1)=(e−1)/2` | `2∫₀¹ e^(1−y)/4 dy=(e−1)/2` | Agree; none |
| Renewal degenerate cases | q=r; x<0; x=0 | Difference 0 in all three cases | Factor zero or empty interval gives 0 | Agree; none |
| `discount_limit` | Drift on [−1,1] | Supremum difference `(e^(q/2)−1)/2→0` | Compact uniform limit is W₀ | Agree; none |
| `discount_mono` | Drift, q=2,r=0,x=1; x<0 | `1/2≤e/2`; `0=0` | Pointwise nondecrease in discount | Agree; none |
| §1.3 Brownian Check | `ψ=s²`, q>0 | Transform of `sinh(√q x)/√q` is `1/(s²−q)` | Required transform `1/(ψ(s)−q)` | Agree; none |
| `up`, `down` | `w(t)=−2t`, x=0,b=2; x=b | `(A,B)=(1,∞)`; at b, `(0,∞)` | Strict passage infima give the same pairs | Agree; none |
| `pay`, `pay_zero` | `(τ,σ)=(1,∞),(∞,1),(∞,∞)`, q=0 | Payments `1,0,0` | Strict-victory indicators `1,0,0` | Agree; none |
| `measurable_passages` | Deterministic drift, rational cut t | `{A<t}` is false for t≤1, true for t>1 | Rational strict-crossing union gives identical event | Agree; none |
| §2.1, `passages` | Drift x=0,b=2; Brownian x=1,b=2 | Drift lifetime 1; Brownian mean lifetime 1/2; no ties | Finite integrable lifetime; distinct passage times | Agree; none |
| `lower_restart` | Drift; Brownian x=0,b=2,C=whole space | Drift E empty: image 0; Brownian B=0: post path w, image Q | `0•Q=0`; `1•Q=Q` | Agree; none |
| §2.1 upper passage transform | Drift x=0,b=2; Brownian x=b | `E exp(−qA)=e^(−q)`; boundary value 1 | `e^(−(q/2)2)=e^(−q)`; `e^0=1` | Agree; none |
| `occ` | Drift x=0,b=2, f=1, q=0 | Integrand `1` for 0<t<1 and 0 for t≥1 | Killed time integral 1 | Agree; none |
| §2.2, `half_line` | Brownian q=0,x=1,b=2, f=1_[0,2] | Kernel 1 on (0,1), then 2−y; integral 3/2 | `(2−y)−(1−y)₊` gives 3/2 | Agree; none |
| Half-line boundary Check | x=b; any admissible q | A=0, occupation 0 | `W_q(b−y)−W_q(b−y)=0` | Agree; none |
| `Z` | Drift d=2, q=2; q=0 | `1+2∫₀ˣ e^y/2 dy=e^x`; q=0 gives 1 | `Z₂=e^x`; `Z₀=1` | Agree; none |
| §2.3, `exits` | Drift d=2, x=0,b=2 | Upper `e^(−q)`; lower 0 | Scale ratio `e^(−q)`; `1−e^(−q)e^q=0` | Agree; none |
| Both discounted Brownian exits | q=1,x=1,b=2 | By symmetry, each payment `1/(2 cosh 1)` | `sinh 1/sinh 2`; `cosh 1−sinh 1 cosh 2/sinh 2` | Both equal `1/(2 cosh 1)`; none |
| Exits with Φ(0)>0 | `ψ=s(s−1)/(s+1)`, x=log2,b=log3 | `W(x)=3`, `W(b)=5` | Upper 3/5, lower 2/5; sum 1 | Agree; none |
| §2.3, `interval` | Brownian q=0,x=1,b=2,f=1 | Kernel y/2 on (0,1), (2−y)/2 on (1,2); integral 1/2 | `x(b−x)/2=1/2` | Agree; none |
| Interval endpoint Checks | Brownian x=0,b; drift x=0,b=2 | Brownian mean 0 at both ends; drift mean 1 | Brownian kernels 0; drift kernel 1/2 on (0,2) | Agree; none |
| `H` | Drift; stable exponent s^α | `H=1/2`; `H=t^(α−1)` | `(tψ(1/t))⁻¹` gives these values | Agree; none |
| §3.1, `large` | α=1 drift; α=2 Brownian; u=1/2 | `W/H=1`, D=0; respectively `W/H=1`, D=1/2 | `1/Γ(1)=1,1−u⁰=0`; `1/Γ(2)=1,1−u=1/2` | Agree; none |
| `stable` | α=3/2, x=1; α=2 | `W(1)=2/√π`; Brownian W(x)=x | `1/Γ(3/2)=2/√π`; `x/Γ(2)=x` | True; C01 concerns placement |
| §3.2, `critical_index` | Uniform mixture; drift negative control | Mixture `ψ(sv)/ψ(s)→v`; drift increments 0 | Index 1; drift fails required increment at v=e, which is 1 | Agree; none |
| §3.2, `critical` | Uniform mixture, L=1, u=1/2 | `W−H→γ`; `H D→log2` | Constants `γ≈0.577216`; `log2≈0.693147` | Agree; none |
| Worked example, finite values | Uniform mixture, t=100 and 10000 | `W−H≈0.540601,0.576395`; `H D≈0.612278,0.652234` | Limits `0.577216` and `0.693147` | Consistent; numerical checks only |
| Worked example, normalization | s=1; t>0 | `∫₁²1^a da=1`; quotient at s=1 is 0 under total division | Integral defines ψ(1)=1; quotient restricted to s≠1 | Agree; none |
| Worked example, derivative and remainder | `R(t)=∫₀∞e^(−tr)/(1+r)dr` | `F′=R>0`; `0<R≤1/t`; `R→0` | `F=log t+γ+R`; correction sign +γ | Agree; none |
| Ladder normalization comparison | `X_t=−dt` | Normalized ascending height potential mass 1; scale measure atom 1/d | At d=2: 1 versus 1/2 | Distinct normalizations; none |

- Source sample: all eight sections examined and 16 locators read; KKR v1 Definition 1.1, Theorems 1.2, 2.1, 2.6(iii), 2.7(i)–(ii), Lemmas 2.3, 3.1, 3.6, §2.4, Corollary 4.11 and Example 4.17 opened; VT v1 §4.3.3, (78)–(79), (82) opened. BGT and Kyprianou locators remain unverified.
- Library audit: 14 declarations opened at the pin, including `TauCeti/Probability/LevyProcesses/Basic.lean:55`, `:68`, `:76`; `Process/SkorokhodSpace/Basic.lean:94`; `Process/Filtration/Measurable.lean:31`; `LevyProcesses/Martingale.lean:75`; `Martingale/ContinuousStopping.lean:125`; `Process/Progressive.lean:158`; `InfinitelyDivisible/Existence.lean:149`; `LevyProcesses/LaplaceExponent.lean:35`; `Analysis/CompletelyMonotone/Laplace/Representation.lean:709`; Mathlib `Analysis/SpecialFunctions/Gamma/Basic.lean:405` and `NumberTheory/Harmonic/GammaDeriv.lean:99`. The harmonic-sum near-match at `NumberTheory/Harmonic/EulerMascheroni.lean:156` was also read and does not state the Lévy limit.
- Signatures: all 33 named declarations plus the coordinate-space instance checked with `#check @...`; no required binder disappeared. Direct elaboration and targeted build pass with exactly 18 sorry warnings; no other warnings.
- Padding probes: all 18 admitted declarations tried with `simp`, `rfl` and `infer_instance`; none closed. Read library near-matches provide no single-lemma proof of these targets; C01 independently concerns a mirrored Check.
- Dependencies: 14 grouped supplier citations in Needs clauses resolved against main below; zero supplier gaps or outside-folder changes found. Core metadata is correct; this is a new roadmap, with no base units or fingerprint transitions to preserve.
- Automatic checks: dependency and section checks pass; the worker reports no targeted-build or supplier-gap failure. TeX and `lemma` findings are form only; the choice warning is set aside below. The earlier review checked scope only; this review covers the complete head.
- Pull-request text: title, description, eight section headings and 18 admitted targets agree with this added folder; the former standalone logarithmic-example theorem is now a worked Check, as the description says.
- Filed text: none found.

Supplier evidence (repository-relative supplier README lines below are lines of main, not of a proposed revision):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SpectrallyPositiveLevyProcesses §§1.1–1.3 | yes | yes | Spectral criterion, finite exponential moments, largest-root facts; README lines 99–182. |
| 1.1 | InfinitelyDivisibleLawsAndTriangularArrays §§3.2, 3.5–3.6 | yes | yes | Triplet realization, atom criterion, nonnegative laws; README lines 313, 376, 390. |
| 1.1 | LevyProcesses §§3.1–3.2 | yes | yes | Subordinator criterion and uncompensated exponent; README lines 340, 374. |
| 1.1 | SkorokhodSpace §4.4 | yes | yes | Realization and uniqueness of path law; README line 1238. |
| 1.2 | SpectrallyPositiveLevyProcesses §§1.1–1.2 | yes | yes | Drift/unbounded-variation dichotomy, including pure drift; README lines 99–156. |
| 1.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.4 | yes | yes | Mass-transform identity includes kernel and mass integrability; README line 671. |
| 2.1 | SkorokhodSpace §§1.4–1.5, 3.2 | yes | yes | Coordinate σ-algebra, joint evaluation, stopped paths, strict passages; README lines 292, 361, 873. |
| 2.1 | LevyProcesses §5.1 | yes | yes | Restart under increment-independent filtration at a.s. finite stopping times; README line 507. |
| 2.1 | SpectrallyPositiveLevyProcesses §§1.2–1.3, 2.1–2.2 | yes | yes | Hull independence and distance-zero passage included; README lines 120, 158, 240, 270. |
| 2.2 | SkorokhodSpace §1.4 | yes | yes | Joint evaluation on real càdlàg paths; README line 292. |
| 2.2 | SpectrallyPositiveLevyProcesses §§1.2–1.3, 2.1 | yes | yes | Exponential moments and independence from right-continuous past; README lines 120, 158, 240. |
| 2.3 | LevyProcesses §1.1 | yes | yes | Stationary independent increments for finite-grid duality; README line 77. |
| 3.1 | InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.4 | yes | yes | Positive slowly varying profiles and measure Karamata at index zero included; README lines 630, 671. |
| 3.2 | DeHaanTheory §§3.2–3.3 | yes | yes | Both increment transfer and mass-minus-profile correction with coefficient one; README lines 166, 198. |

The additional comparison citation LevyFluctuationTheory §3.3 resolves to README line 425. Its normalized ladder clocks differ from this roadmap's transform-normalized measure. StableSupremumLadder §1.1 owns general path reversal; §2.3 here uses only finite-grid increment symmetry to prove the interval-specific killed duality.

Headline coverage: §1.2 existence and uniqueness → `existsUnique_scale`; §2.2 half-line occupation → `half_line`; §2.3 both exits and interval occupation → `exits`, `interval`; §3.1 power asymptotics → `large`; §3.2 critical index and correction → `critical_index`, `critical`. All are statable and stated at the pins.

Downstream use: scale construction and discounted exits, 6 clauses: coordinate driver → pinned `Cadlag`/`IsLevyProcess` and Driver; q≥0 → §1.2; canonical W → `scaleFn_spec`; b>0 and 0≤x≤b → §2.3; strict finite-winner payment → §2.1; two ratios → §2.3. A nine-line canonical-scale exit probe elaborates with exactly these hypotheses and the documented coordinate-space instance.

Downstream use: killed occupation measures, 5 clauses: measurable evaluation → SkorokhodSpace §1.4; stopping → §2.1; scale density → §1.2; half-line bounded compact tests → §2.2; bounded interval tests and lifetime finiteness → §§2.1, 2.3. The Lean signatures carry those test hypotheses and time-integrability conclusions.

Downstream use: critical lower-exit asymptotic, 7 clauses: Φ(0)=0 → Layer 3 convention; representing measure with integrable kernels → §1.1; W equals cumulative mass → §1.2; positive measurable slowly varying L → §3.2 hypotheses; logarithmic profile increments → §3.2 hypotheses and DeHaanTheory §3.2; +γ correction → DeHaanTheory §3.3; exit ratio → §2.3. DeHaanTheory's `IsPiVariation` fields and `mass_sub_of_profile` signature were read: coefficient one and the stated L hypotheses match.

Overlap check: read ContinuousStateBranchingProcesses, PositiveSelfSimilarMarkovProcesses, GrowthFragmentations, SpectrallyPositiveLevyProcesses, StableSupremumLadder, LevyFluctuationTheory, LevyProcessesConditionedToStayPositive and LevyExponentialFunctionals; spectral exponent and one-sided downward passage belong to SpectrallyPositiveLevyProcesses, general reversal to StableSupremumLadder, normalized ladder potentials to LevyFluctuationTheory, Lamperti clocks to PositiveSelfSimilarMarkovProcesses. None also owns the transform-normalized scale functions and two-barrier formulas specified here. Searches of main, indexed open heads, board package READMEs and the pinned probability libraries found no second owner. No dropped supplier ids or conflicting revision was found.

Dependency-check output:

```text
depcheck: 160 roadmaps, 1120 edges, 0 problem(s)
sections: 0 finding(s) against aba4d0dd7523 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Source independence: 13 passages compared with 2 readable sources, no copied prose found; KKR has the largest share, 8 of 19 mathematical locator occurrences, counting subparts and repeated citations separately. KKR's chapter/section headings were compared directly: its motivation/general theory/analytic properties/examples/numerics sequence is not reproduced. The roadmap instead groups construction, killed kernels and asymptotics; §§1.2→2.2→2.3→3.1–3.2 force its main order. KKR Chapters 2–4 feed different layers. Kyprianou and BGT wording could not be compared.

Research link: KKR (2012), §§1.2 and 2.5, places scale functions in boundary crossing, occupation and optimal stopping theory. VT (2010), §4.3.3, supplies the renewal example used to test the critical correction. These connections were read in the sources; the README imports the general Tauberian interface from DeHaanTheory.

Scope: in scope by a maintainers' decision — The explicit decision for this pull request settles the critical-limit application. Probability and library contact are established. Publisher pages verify [Kyprianou, Springer 2014](https://link.springer.com/book/10.1007/978-3-642-37632-0), [KKR, Springer LNM 2061, 2012](https://link.springer.com/chapter/10.1007/978-3-642-31407-0_2), [BGT, Cambridge 1987](https://www.cambridge.org/core/books/regular-variation/A71D6C4A65CFC1806E1DB7109128A358), and [VT, Methodology and Computing in Applied Probability 12, 2010](https://link.springer.com/article/10.1007/s11009-009-9158-y). The author's repository supplies a stable comparison, not a new central notion.

The personal-mathematics check finds no match between igor-kortchemski and the authors of those four mathematical sources. The owner of random-trees-lean does match; the credited stable formula also appears in KKR Example 4.17, p. 61. The other cited repository belongs to google-deepmind. The lowest rung directly uses pinned càdlàg paths, Lévy-process predicates, triplets and Laplace transforms. The prior scope concern is not treated as a mathematical finding.

## Not verifiable

- Kyprianou, second edition, Theorem 8.1, Lemmas 8.3 and 8.6, Theorem 8.7: source service returned a paywalled, uncertified citation; analogous scale-function results were read in KKR v1.
- BGT Theorems 1.7.1 and 3.9.1: the service found no permitted text at the Cambridge landing page; the exact printed hypotheses and numbering were not certified. The cited supplier statements and their applicability were checked directly.
- The formal-papers files `ScaleFunctionExistence.lean` and `ReflectedScaleExit.lean`, and random-trees-lean's `SupremumPotentialBasic.lean`/`SupremumPotentialLaplace.lean`: the service refused the cited GitHub host as unclassified. Their proof-status comparisons and possible literal code reuse were not verified; no alternative host was tried.

Automatic checks set aside as false positives: the objection to `Classical.choose` in `scaleFn`—its real body selects from the explicit IsScale predicate independently of the admitted existence proof; it is neither sorry'd data nor an unspecified construction.

## Source issues

- **Misprint** in KKR v1 at §2.2 opening, printed p. 15: the existence discussion refers to Definition 1.4; it should refer to Definition 1.1, whose transform equation is (1.4); affects nothing.

## For the human reviewers

- BGT Theorems 1.7.1 and 3.9.1 were inaccessible through the source service. Their exact text still needs checking or an explicit waiver; supplier compatibility was checked.
- The external-formalization comparisons in `TauCetiRoadmap/LevyScaleFunctions/README.md`, lines 406–425, could not be checked because the source service rejected GitHub. Attribution, proof status and any code-reuse licence comparison remain open.
