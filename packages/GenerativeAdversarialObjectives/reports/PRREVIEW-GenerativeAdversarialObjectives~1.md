# Review of GenerativeAdversarialObjectives (pull request #3004 at c32c5c8)

**Verdict:** accepted

**Summary.** Accepted: every statement, Check and route of Layers 1–3 was recomputed (by hand, numerically on 20000 random finite laws, and against the pinned libraries) and nothing false or unsupported was found. There are three small corrections and no format note, none blocking: two sentences that still describe roadmaps now on main as pull requests (one in the README, one in the description), and one sentence of the Conventions that attributes a hypothesis to all of 2.2. The Polyanskiy–Wu locators could not be read from a legal copy, and that source carries the largest share of the citations; this and the scope are left to the human reviewers.

## C01 — The scope section still calls StatisticalLearningTheory a pull request, with its number

In the scope section (README lines 613–615) the entry reads "StatisticalLearningTheory, a roadmap by another contributor … (pull request #2515)", with a link. That roadmap is on main: its 1.3 has `crossEntropy_eq_entropy_add_relEntropy` and its section "Beyond this roadmap" lists generative adversaries under "Deep learning theory", exactly as the entry says. A reader a year from now is sent to a closed pull request instead of the roadmap. Drop the parenthesis and cite the roadmap by name and section, as the same list already does for KernelsAndSpectralMethods 9.2.

## C02 — The Conventions say that 2.2 assumes `f(0) = f(0+)`, but only its supremum formula does

In the f-divergence paragraph of the Conventions (line 75), "here `f(0)` is a real number, and 2.2 assumes `f(0) = f(0+)`" reads as a standing hypothesis of the section. The first item of 2.2 is stated, and holds, without it: `integral_sub_integral_le_internalEnergy` assumes only convexity on `[0, ∞)`, and its route uses Fenchel–Young pointwise and `y ≤ f'(∞)` on `dom f*`, neither of which needs continuity at `0` (for `f(x) = |x − 1|/2` on `x > 0` with `f(0) = 1`, Diracs at two points and `g(b) = −½`, `g(a) = ½`: `½ + ½ = 1 ≤ 3/2`). Only `internalEnergy_eq_iSup` carries the hypothesis, and the third Check of 2.2 shows it is needed there. Would you write "and the supremum formula of 2.2 assumes `f(0) = f(0+)`".

## C03 — The description presents KernelsAndSpectralMethods and StatisticalLearningTheory as open pull requests

The description says "The roadmap KernelsAndSpectralMethods by Bastiaan Braams, in https://github.com/TauCetiProject/TauCetiRoadmap/pull/2516, states in its 9.2 …" and ends that note with "so that pull request is not a dependency"; the note on StatisticalLearningTheory does the same with pull request 2515. Both roadmaps are on main, with the cited statements (`dudleyDist_le` in 9.2, with the remark on separability; the logarithmic-loss item of 1.3). The text that would be right: "KernelsAndSpectralMethods, on main, states in its 9.2 …; no route here uses the bound" and "StatisticalLearningTheory, on main, lists …; nothing of it is cited in a route". The closing sentence of "Builds on" ("no open pull request is a dependency") is true as it stands.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `jsDiv`, copied definitions | `P=(½,½,0)`, `Q=(0,½,½)`; `P=Q`; two Diracs | `0.3465736 = ½ log 2`; `0`; `log 2`; definitions and `variable` line identical to MathematicalStatisticsNonparametric 2.4 on main | holds | none |
| 1.1 open-interval Check | `D = 0`, `P = Q` | `ofReal(−log 0) + ofReal(−log 1) = 0 < log 4` | holds | none |
| 1.2 (a) `ganLoss_add_two_mul_jsDiv` | 20000 random laws on 2–4 points with zero masses, `D ∈ (0.01, 0.99)`; three-point pair with `D = ½` | sides agree to `2e-15`; `2 log 2 + log 2 = log 4 + (½+0+½) log 2`; `binKL(0,b) = −log(1−b)`, `binKL(1,b) = −log b` | holds | none |
| 1.2 (b) `ganLoss_add_two_mul_jsDiv_eq_iff` | `binKL(a,b)` on `a ∈ [0,1]`, `b ∈ (0,1)` | lower integral `0` iff `binKL(D*,D) = 0` a.e. iff `D = D*` a.e.; `log 4` finite | holds both ways | none |
| 1.2 (c) `iInf_ganLoss_add_two_mul_jsDiv` | `P=Q`; `P⟂Q`; clamp `D_ε` | inf `log 4` at `D=½`; inf `0`; gap `≤ 2·(−log(1−ε)) → 0`; `JSD = 0` iff `P = Q` | holds | none |
| 1.2 (d) `exists_ganLoss_add_two_mul_jsDiv_eq_iff` | three-point pair; mutually a.c. pair | `D*(a) = 1`, no discriminator equals `D*` a.e.; `{D* ∈ {0,1}}` null, redefine as `½` | holds both ways | none |
| 1.3 `jsDiv_mem_bounds` | random laws as above; `Ber(⅔),Ber(⅓)`; `Ber(1),Ber(⅔)`; `Ber(1),Ber(½)` | 0 violations; lower/JSD/upper `0.05663/0.05663/0.23105`; `0.05663/0.13230/0.23105`; `JSD = 0.21576 < log 2`, `δ = ½` | holds | none |
| 1.3 Check constants | `Ber(1),Ber(⅔)` | `6·excess = 0.4540267 = log(19683/12500)`; `6·deficit = 0.5924696 = log(3125/1728)`; `(1/3) log(27/16) = 0.1744160` | holds | none |
| 1.3 attainment, `jsDiv_eq_log_two_iff`, convergence | `δ = 0.3` three-point and Bernoulli pairs; `P⟂Q`; filter `⊥` | `0.2079442 = 0.3 log 2`; `0.0457005 = log 2 − h(0.35)`; both bounds `log 2` at `δ = 1`; both sides true | holds | none |
| 1.3 route | `ψ(t) = t log(2t/(1+t))`; symmetry `(p,q) ↦ (1−q,1−p)` | `ψ'' = 1/(t(1+t)²) > 0`; `p − q` preserved, minimum at `p + q = 1`; `∫|p−q| d(P+Q) = tvDist` from Scheffé | holds | none |
| 2.1 `nonnegConjugate` | KL, TV, GAN, `(x−1)²` generators at `y ∈ {−3,…,0.5}`, `t ∈ {−2,−0.5,−0.1}` | `e^y − 1`; `max(y, −½)`; `−log(1−e^t)` (0.14541, 0.93275, 2.35217); `y + y²/4`, `−1` below `−2`; `x<0` term `⊥` | holds | none |
| 2.1 GAN divergence | random laws incl. singular parts | `D_f = 2 JSD − log 4` to `2e-15`; `f(1) = −log 4`, `f(0) = 0`, `f'(∞) = 0` | holds | none |
| 2.2 `integral_sub_integral_le_internalEnergy` | TV generator, Diracs, `g(b)=−½`, `g(a)=0`; `f(0)=1` variant; KL with `r = 0` | `½ < 1 = D_f` with Fenchel–Young at `b`: `½ − ½ = 0`; `1 ≤ 3/2`; equality needs `e^g = r` | holds; `P ≪ Q` needed for the iff | C02 |
| 2.2 `internalEnergy_eq_iSup` | `f = 0`; `f = x`; `f = −x`; `f(0)=1` variant; `f = −(x−1)²`; KL with `P_⊥ ≠ 0` | `0=0`; `1=1`; `−1=−1`; `3/2` against sup `1`; `0` against `⊥`; `n·P_⊥(X) → ∞ = ⊤` | holds; both hypotheses needed | none |
| 3.1 `parallelLine_divergences` | `θ ≠ 0`; `θ = 0`; sup metric against Euclidean | `W₁ = |θ|` (shift; critic `−sign(θ)x₁`); `tvDist = 1+1 = 2`; `JSD = log 2`; `KL = ∞`; same values in both norms | holds; marked a sanity check | none |
| 3.1 measurability Check | `[0,1]`, trivial σ-algebra, `P = Q` | distance not a.e. constant, `eLpNorm = ∞` by Mathlib's definition, `W₁(P,P) = ∞` | holds | none |
| 3.2 `continuous_wassersteinEDist_one_map` | `g z θ = θ/z`, `Pr = δ_0`, unbounded `X`; `R < 0` | `W₁ = |θ|·∫dz/z = ∞` off `0`, `0` at `0`; `X` empty, vacuous | bound needed; holds | none |
| 3.2 `lipschitzOnWith_wassersteinEDist_one_map` | parallel lines, `L = 1`; `dim E = 0`; `U = ∅` | `|θ|` is `1`-Lipschitz, differentiable off `0`; singleton, constant `0`; hypothesis fails | holds | none |
| 3.3 `hasFDerivAt_wassersteinEDist_one_map` | `[−1,1]`, `Pr = δ_0`, clamp, `θ₀ = ⅓`: `f = −x`, `f = x`; `θ₀ = 0`, `f = 0` | `0 + ⅓ = ⅓`, formula `1 = d|θ|/dθ`; `−⅓ ≠ ⅓`; `|θ|` not differentiable | holds; each hypothesis needed | none |
| 3.3 existence remark | truncated-distance lemma at bound `R/2` | cost `min(d, 2·R/2) = d`; `ofReal(x) = W₁ > 0` gives `x = W₁`; `f = 0` when `W₁ = 0` | holds | none |
| 3.4 `gradient_eq_of_isOptimalCoupling` | `δ_1, δ_0`, `f = min(t,1)`; parallel lines in the Euclidean plane; endpoints `t = 0, 1` | derivative `1` on `(0,1)`, `0` beyond; gradient `(−sign θ, 0)` = unit vector from `y` to `x`; one-sided limit `1` | holds | none |
| 3.4 `norm_gradient_eq_one` | `P = Q`, `f = 0` | gradient `0`, coupling on the diagonal | diagonal hypothesis needed; holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | MathematicalStatisticsNonparametric 2.4 | yes, on main | yes | `uniformMixture`, `mutualInfoUniform`: bodies and `variable` line identical |
| 1.3 | MathematicalStatisticsNonparametric 1.4 | yes, on main | yes | `one_sub_tvDist_eq_integral_min`, probability measures, density with respect to `P + Q` |
| 3.1 | KernelsAndSpectralMethods 9.2 | yes, on main | yes | `dudleyDist_le`: `W₁ ≤ D · tvDist / 2` on a separable space, and the remark on separability; cited, no route uses it |
| Scope | OptimalTransport 3.1, 3.4, 3.8, 5.1, 9.5, Layer 1 | yes, on main | yes | realised by the Tau Ceti declarations named, all present at the pin |
| Scope | StatisticalLearningTheory 1.3 | yes, on main | yes | `crossEntropy_eq_entropy_add_relEntropy`; scope note only (C01) |

Dependency check output: `depcheck: 28 roadmaps, 121 edges, 0 problem(s)`.

- Downstream use: value of the original game (1.2 (c), from the Summary), 5 clauses: probability measures → Mathlib; discriminator → 1.1 `IsDiscriminator`; loss → 1.1 `ganLoss`; `JSD` → 1.1 `jsDiv` on MathematicalStatisticsNonparametric 2.4; `P = Q` criterion → Mathlib `klDiv_eq_zero_iff`.
- Downstream use: variational representation of f-divergences (2.2, from the Summary), 5 clauses: `D_f` with singular part → Tau Ceti `internalEnergy`, `recessionConstant`; conjugate over `[0, ∞)` → 2.1 `nonnegConjugate` on Tau Ceti `fenchelConjugate`; convexity, continuity at `0` → hypotheses of the statement; finitely valued `g` in `dom f*` → statement; equality case under `P ≪ Q` → 2.2 first item.
- Downstream use: gradient of the Wasserstein loss (3.3, from the Summary), 6 clauses: `W₁` → Tau Ceti `wassersteinEDist 1`; model law → `Measure.map`; bounded separable `X` → instance and hypothesis of the statement; Lipschitz generator with integrable constant → hypotheses; optimal critic → hypothesis, existence by Tau Ceti's attained duality on a Polish space; a.e. differentiability of the loss → 3.2.
- Source locators checked against the text: 21 (Goodfellow2014 lines 208–254; ACB2017 lines 109–116, 136–139, 154–173, 190–198, 220–234, 265–273, 710–750, 803–813, 897–910, 913–949; Gulrajani2017 lines 111–121, 156–161, 561–600; Nowozin2016 lines 102–108, 126–133, 136–158, 180–187, 537–543; NWJ2008 lines 143–178). Printed page numbers agree with the README's.
- Library declarations at the pins: all 60 cited names resolve with `#check` (32 Mathlib, 28 Tau Ceti); definitions read: `tvDist` (`Mathlib/MeasureTheory/Measure/TotalVariation/Defs.lean`), `eLpNorm` (`Mathlib/MeasureTheory/Function/LpSeminorm/Defs.lean`), `wassersteinEDist`, `HasFiniteMoment` (`Wasserstein/Basic.lean`), `internalEnergy`, `recessionConstant`, `fenchelConjugate`, `IsOptimalCoupling`, `IsCoupling`; the 23 cited library file paths exist.
- Duplication by object: no Jensen–Shannon divergence, no general f-divergence, no `uniformMixture` and no parameter-regularity statement for `W₁` in the pinned Mathlib or Tau Ceti; no other roadmap, open or on main, states the GAN value, the Jensen–Shannon bounds or the f-divergence variational formula.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings, nothing else. `#check @name` on all 23 declarations compared with the README: no lost binder (`PolishSpace` in 3.2, `SecondCountableTopology` in 3.3, `[IsProbabilityMeasure]` throughout).
- One-tactic probe (`rfl`, `simp`, `simp` with the eight definitions unfolded, `infer_instance`) on all 15 theorems: none closes.
- Automatic checks: all passed on this head; no change outside the folder.
- Headline theorems: 14 (1.2 (a)–(d), three of 1.3, two of 2.2, two of 3.2, 3.3, two of 3.4), all stated in `Suggested.lean`; the module docstring says so; `parallelLine_divergences` is marked a sanity check in the README and in its docstring.

Overlap check: read RefinedMinimaxLowerBounds, EntropyMethodAndProductConcentration, OptimalTransport, PACBayesBounds; nothing shared (the internal energy, the convex conjugate and Kantorovich–Rubinstein duality are OptimalTransport's and are cited; the Donsker–Varadhan formula the other two use is Tau Ceti's and is cited in the scope section).

Source independence: 13 passages compared with 5 sources, none shared (the route of 3.4 uses the same argument as Gulrajani2017 Appendix A, in the roadmap's own words and orientation); largest share Polyanskiy–Wu, 11 of 29 citations, whose text and table of contents could not be read; contents compared with ACB2017 (second, 9 of 29): independent (its §2 is spread over 1.3, 3.1 and 3.2, its §3 gives 3.3 only).

Research link: Layer 1 is Theorem 1 of Goodfellow et al. (2014) in measure form; Layer 2 the variational representation of Nguyen–Wainwright–Jordan (2010) used by Nowozin–Cseke–Tomioka (2016); Layer 3 Theorems 1 and 3 of Arjovsky–Chintala–Bottou (2017) and Proposition 1 of Gulrajani et al. (2017). Rests on the README's sources, read in the text.

## Not verifiable

- Polyanskiy–Wu, *Information Theory: From Coding to Learning*: Definition 7.1 and (7.2), (7.8), (7.39), Theorem 7.6, Theorem 7.26 (a) with (7.104) and (7.106), Examples 7.3–7.5, and the pages given for them. The sources service refused the draft on the first author's institutional page (the address names no author), and the roadmap's manifest has no entry for the book. The statements cited from it (both bounds of 1.3, the representation of 2.2, the conjugates of the Examples) were recomputed independently and hold.
- The README's remark that Example 7.5 of that book prints the constant `log 2` for `log 4` (third Check of 1.2): the mathematics of the remark is right (at `P = Q` the supremum is `−log 4`), what the book prints could not be read.

## Source issues

- **Error** in ACB2017 at Example 1, p. 4: the source says the Jensen–Shannon divergence of the two parallel lines is `log 2` for `θ ≠ 0`; it should be `2 log 2` with the definition of its §2, which has no factor `½`; affects a stated result.
- **Gap** in ACB2017 at the proof of Theorem 1 (2), Appendix C, p. 20: the source takes the expectation over `z` of a Lipschitz bound valid on a neighbourhood of one pair `(θ, z)`; it should use a neighbourhood of `θ` common to all `z`, as Assumption 1 does not provide; affects the proof.
- **Error** in Nowozin2016 at the caption of Table 1, p. 3: the source says every generator of the table has `f(1) = 0`; it should except the GAN row, where `f(1) = −log 4`; affects nothing; corrected in print at Appendix B, p. 11.
- **Gap** in Gulrajani2017 at Corollary 1, p. 3: the source says the optimal critic has gradient norm 1 almost everywhere under both laws; it should carry the hypothesis `π(x = y) = 0` of Proposition 1 (equal laws admit the critic `0`); affects a stated result.
- **Misprint** in Gulrajani2017 at Proposition 1, p. 3, and Appendix A, p. 12: the source says `x_t = t x + (1 − t) y` in the statement and uses `x_t = x + t(y − x)` in the proof; it should use one parametrisation, the proof's, for which the stated quotient is defined for `t < 1`; affects nothing.

## For the human reviewers

- Scope: the headline theorems restate results of machine-learning conference papers (Goodfellow2014, Nowozin2016, ACB2017, Gulrajani2017, cited in arXiv versions), one journal article (NWJ2008) and one textbook; `metadata.toml` gives the topic `math.ST`.
- Licence: Polyanskiy–Wu is cited from an authors' draft on the first author's institutional page (README References); the sources service could not classify that address, and the manifest has no entry for the book.
- Not tested: Polyanskiy–Wu has the largest share of the citations (11 of 29); wording and arrangement were not compared with it, since no legal copy could be read.
