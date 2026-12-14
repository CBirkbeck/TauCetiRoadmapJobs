# Review of ScoreMatchingAndContrastiveEstimation (pull request #3003 at 7131e42)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed at degenerate parameters and every Check re-evaluated by hand, all eight sampled targets were read against the three sources at their locators, and each supplier citation was resolved on main; nothing false, unsupported or unowned was found. There is one small correction, to the pull request's description, and no format note. Two facts are left for the human reviewers (how the source texts were read, and which statements are wider than their sources).

## C01 — The description calls four suppliers and neighbours open pull requests, but all four are on main

A reader of the description would conclude that the roadmap waits on other pull requests and that two neighbouring roadmaps exist only as drafts. The description says "The author's open roadmaps LogConcaveFunctionalInequalities (#2778, relative Fisher information) and DifferentialEntropyAndEntropyPower (#2735, Fisher information of a density)" and that RestrictedBoltzmannMachines and CurieWeissModel were "read at the current heads of their branches". At main all four folders exist: `TauCetiRoadmap/LogConcaveFunctionalInequalities/README.md` has `### 1.3 Relative Fisher information`, `TauCetiRoadmap/DifferentialEntropyAndEntropyPower/README.md` has `### 2.1 Fisher information of smoothed laws`, `TauCetiRoadmap/RestrictedBoltzmannMachines/README.md` has `### 1.3 The free energy`, and `TauCetiRoadmap/CurieWeissModel/README.md` has `### 1.1 The Curie–Weiss law`, each stating what the README here says of it.

The README itself is right (it cites all four by name and section, with no pull-request number). The smallest change is in the description: "The roadmaps LogConcaveFunctionalInequalities 1.3 and DifferentialEntropyAndEntropyPower 2.1, on main, define …", and "RestrictedBoltzmannMachines 1.3 and CurieWeissModel 1.1, on main, are used in Checks of 3.1"; every supplier is then on main and nothing remains to merge first.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 the two objectives | standard normal `p`; `logq = −M(x−μ)²/2`; `logq = x²/2` | `½E((1−M)X+Mμ)² = ((M−1)²+M²μ²)/2`; `½E(2X)² = 2`; `E(1+X²/2) = 3/2` | Checks true; factor ½ pinned | none |
| 1.2 Hyvärinen's identity | Gaussian model; `x²/2`; quartic; `n = 0`; `p = 0` | `−M+M²(1+μ²)/2+½ = ((M−1)²+M²μ²)/2`; `3/2+½ = 2`; quartic difference `E[Xψ]−E[ψ′] = 0`; `0 = 0+0` twice | holds; all five route steps match the pinned lemmas' hypotheses | none |
| 1.3 identification | `logq = −(x²−7)/2`; `p = 1, logq = 0`; `logq = e^(x²)`; `n = 0` | objective `0`, `c = 7/2+½log 2π`; `0 ↔ c = 0`; integrand `≥ φ·4x²e^(2x²)` not integrable (hypothesis fails); both sides true | iff holds both ways; hypotheses needed | none |
| 2.1 closed form | sample `{0,1,3}`, `F = (x, −x²/2)`; one-point law at 2; `m = 0` | `A = [[1,−4/3],[−4/3,10/3]]`, `det = 14/9`, `θ̂ = (6/7, 9/14)`, minimum `−9/28`; singular `A`, value `−s` along `(2s,s)`; trivial | Checks true; `θ̂` agrees with source (34) | none |
| 3.1 ratio-matching identity | two sites with zeros vs uniform `Q`; `Px = (1,−1)`; `Q = 0`; `ι` empty; RBM `Q = (2,4)`; Curie–Weiss `N = 2` | objective `1/4`, loss `1/2`, `A = 3/2`, `c = 3/4−1 = −1/4`; differences `0` and `−1/2`; `1/4 ≠ 0−1/4`; `0 = 0+0`; `1/3, 2/3`; `1/(1+3) = 1/4` | identity holds with zeros; both hypotheses needed | none |
| 3.2 identification | zero-probability law; `Px = 2Q/ΣQ`; `ι` empty; `Px(x)>0 = Px(xⁱ)` | `1/4 > 0`; objective `0` with `ΣPx = 2`; `1 = 1`, objective `0`; `r = 0 < ρ` | iff holds both ways; normalisation needed | none |
| 3.3 consistency | `T = 0`; one-point `Θ`; `Θ = [0,∞)`, `Q θ = (1, e^(θe^(−θ)))`; supplier 5.1 with `R = 0` | frequencies `0`, loss `0`, hypothesis satisfiable; trivial; `J θ → J 0`, minimum only at `0`; `{ε ≤ dist 0 0} = ∅` | route's inputs match supplier's five hypotheses | none |
| 4.1 nonparametric theorem | `pd = (½,½), pn = (1,0)`; `pd = (1,0), pn = (½,½)`; `ν = 0`; `pd = 1, pn = 2`; `a = 0 < b` | minimum `½log 3+log(3/2)` = optimum at `e^(f₀) = ½`; `½log(1+2e^(f₁)) > 0` vs `0`; all `0`; `log 3+2log(3/2) < 3`, derivative `2(eᵗ−1)/(eᵗ+2)`; `b log(1+eᵗ/b) > 0` | bound, finiteness and both directions of the characterisation hold | none |
| description (C01) | the four roadmaps it calls open | all four folders present on main with the cited sections | description outdated | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | MathematicalStatisticsAsymptotic 1.1 | yes, on main | yes | `TendstoInProbability`; the copy in `Suggested.lean` agrees with the supplier's definition word for word |
| 3.3 | MathematicalStatisticsAsymptotic 5.1 | yes, on main | yes | `tendstoInProbability_of_isWellSeparated`: metric `Θ`, uniform convergence, bounded suprema, separation, remainder; the route supplies each |
| 3.1 (Checks) | RestrictedBoltzmannMachines 1.3 | yes, on main | yes | `freeEnergy`, `visibleLaw_eq_gibbs_freeEnergy`; its Check gives the same masses `2, 4` |
| 3.1 (Checks) | CurieWeissModel 1.1 | yes, on main | yes | `cwEnergy`, `curieWeiss`; weights `exp(βM²/(2N)+hM)`, spin `−1` at `true` |
| Scope | DenoisingDiffusion 3.3 | yes, on main | yes | `dsm_eq_esm_add`, `noisePrediction_minimizer`; its explicit objective has no ½, so "twice" is right |
| Scope | ScoreBasedDiffusion 2.3; MathematicalStatisticsFoundations 4.3; RandomMatrices 2.5; SteinsMethodForNormalApproximation; DiscriminantAnalysisAndLogisticRegression | yes, on main | yes | boundaries only |
| Scope | LogConcaveFunctionalInequalities 1.3; DifferentialEntropyAndEntropyPower 2.1 | yes, on main | yes | `∫⁻ ‖∇h‖²/h dμ` with `h = p/e^logq` is `∫ p‖∇logq−∇log p‖²`, recomputed |

Dependency check output: `depcheck: 28 roadmaps, 121 edges, 0 problem(s)` (no UPWARD or CYCLE line).

Overlap check: read DifferentialEntropyAndEntropyPower, GenerativeAdversarialObjectives, HopfieldModelThermodynamics, MeanFieldAndBeliefPropagation, MathematicalStatisticsSemiparametric, DiffusionReverseStepKLBound, DenoisingDiffusion; nothing shared (GenerativeAdversarialObjectives owns the optimal discriminator between two probability laws and names noise-contrastive estimation as not treated; DenoisingDiffusion owns the denoising form; each boundary is stated on both sides).

Downstream use: Hyvärinen's identity (README summary, first headline), 8 clauses: `p ≥ 0` → hypothesis; `p` differentiable, integrable → hypotheses; `logq`, `fderiv logq` differentiable → hypotheses; three integrabilities → hypotheses; objective → 1.1; law with density `p` → Mathlib `withDensity`; `Δ` → Mathlib Laplacian; stated in `Suggested.lean`.

Downstream use: consistency of ratio matching (3.3), 7 clauses: compact metric `Θ` → Mathlib; positive continuous model → hypotheses; identifiability → hypothesis; `P₀` → hypothesis on singletons; exact minimiser → hypothesis; product laws → `Measure.pi`; convergence → MathematicalStatisticsAsymptotic 1.1 and 5.1; stated in `Suggested.lean`.

Downstream use: nonparametric noise-contrastive theorem (4.1), 6 clauses: `μ`, measurable integrable `pd, pn ≥ 0` → hypotheses; `ν > 0` → hypothesis; loss and optimum → the two definitions of 4.1; support hypothesis → almost-everywhere implication; measurable `f` → hypothesis; characterisation → conclusion; stated in `Suggested.lean`.

- Source locators checked against the text: 21 (Hyvärinen 2005: equations (1)–(4), Theorems 1–2, Corollary 3, footnotes 1–2, Section 3.1.1, Appendices A–B, with pages 696–708; Hyvärinen 2007: equations (12)–(14), (16), (18), (29)–(34), Theorems 1–2, Appendices A–B, pages 2502–2510; Gutmann–Hyvärinen 2012: equations (3)–(6), (11), Theorems 1–3, Appendix A.2, Lemma 10, pages 310–344). All agree.
- Library declarations opened at the pin: 25 cited Mathlib names, all present; `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable` (`Mathlib/Analysis/Calculus/LineDeriv/IntegrationByParts.lean`) has exactly the five hypotheses the README lists.
- Cross-roadmap citations resolved on main: 12 roadmaps, table above.
- Duplication by object: no score-matching, ratio-matching or noise-contrastive statement in the pinned Mathlib or Tau Ceti, on main or at the open heads, other than the boundaries the README names.
- One-tactic probe on a copy of the Lean file: none of the 7 theorems closes with `rfl`, `simp`, `infer_instance`, `decide` or `aesop`; no padding.
- Elaborated types compared with the README: the 20 declarations agree; the four reported as having lost a section binder lose nothing they use (`flipAt` and `ratioTransform` need no `Fintype ι`, `empiricalFreq` no `DecidableEq ι`, and `TendstoInProbability` keeps its measurable-space instance).
- Automatic checks: all passed, including the targeted build; the dependency check shows no problem.
- Headlines: the seven headline theorems of the README are all stated in `Suggested.lean`; none is declared not statable.

Source independence: 13 passages compared with 3 sources, none shared beyond the quoted three-word phrase of footnote 1; largest share Hyvärinen 2005 and Hyvärinen 2007, 7 of 17 citations each; contents compared with Hyvärinen 2007 (its Sections 2, 3, 4 against Layer 3, nothing, Layer 2): independent.

Research link: Layers 1–3 state the population theorems of Hyvärinen (2005, 2007) on score and ratio matching, Layer 4 that of Gutmann–Hyvärinen (2012) on noise-contrastive estimation; DenoisingDiffusion 3.3 on main builds the denoising form on the same objective. Rests on the README's sources, read at their locators, and the README's scope section.

## Not verifiable

- none: all three cited texts were read.

## Source issues

- **Gap** in Hyvarinen2005 at Appendix B, p. 708: the source says a vanishing objective makes the two scores equal and hence the log-densities differ by a constant; it should pass from equality almost everywhere to everywhere, which needs an argument such as the one in 1.3; affects the proof.
- **Gap** in Hyvarinen2005 at Corollary 3, p. 698: the source says consistency follows from the law of large numbers for the sample objective; it should assume uniform convergence over the parameter space and a well-separated minimum; affects the proof.
- **Gap** in Hyvarinen2007 at Theorem 2, second part, p. 2503 (proof in Appendix B, p. 2510): the source says the minimiser of the sample objective is consistent by the law of large numbers, with no condition on the parameter space; it should assume compactness and continuity, or uniform convergence and separation; affects a stated result.
- **Gap** in GutmannHyvarinen2012 at Theorem 1, p. 311: the source says the objective attains its maximum at the logarithm of the data density; it should require the data density positive wherever the noise density is, since otherwise no real-valued function attains it; affects a stated result.

## For the human reviewers

- Licence: Hyvärinen 2007 (Elsevier) and both JMLR papers were read from copies on the first author's university page already held in the sources cache; the sources service classifies neither jmlr.org nor that page for a new fetch.
- Scope: 1.2, 1.3, 3.1–3.3 and the attainment clause of 4.1 are stated more widely than Hyvärinen 2005, 2007 and Gutmann–Hyvärinen 2012 state them; the wider forms rest on the routes in the README (recomputed here), not on a refereed text.
