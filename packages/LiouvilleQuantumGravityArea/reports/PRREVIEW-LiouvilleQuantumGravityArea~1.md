# Review of LiouvilleQuantumGravityArea (pull request #10684 at 5ca806a)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every estimate, constant, Check and worked example was recomputed and agrees with the statements, the source locators hold at the cited places, the supplier sections state what is used, and `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections (a Gaussian tilt that Tau Ceti already states in field form, two declarations that ask an implementer for nothing, one unused hypothesis) and four format notes, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The finite Gaussian tilt of 1.1 is already in Tau Ceti as a statement about Gaussian field laws

Section 1.1 presents the tilt of a jointly Gaussian pair `(X, Y)` as something to prove here from the scalar tilt and Cramér–Wold, and `gaussian_tilt` in `Suggested.lean` carries a 45-line proof of it. The pinned Tau Ceti has the same mean shift for a random function on an arbitrary index set: `TauCeti.IsGaussianFieldLaw.map_tilted` in `TauCeti/Probability/RandomField/GaussianField/MeanShift.lean` says that under the tilt by a variable `ψ` jointly Gaussian with the coordinates, the law of `X` is the Gaussian field law with mean `m t + cov(X t, ψ)` and the same covariance. With index set `Fin m` and `ψ = tX` this is the statement of 1.1, up to rewriting "same covariance, shifted mean" as the law of `Y + t Cov(Y, X)`.

An implementer who reads 1.1 would build the lemma a second time. Name `TauCeti.IsGaussianFieldLaw.map_tilted` under "From Tau Ceti" and say in 1.1 that the tilt used in Layers 1 and 4 is its finite-index case; the proved `gaussian_tilt` can then stay as that corollary or go.

## C02 — Two declarations of `Suggested.lean` ask an implementer for nothing

`chartPush_id` (line 112) is closed in the file by `simp [chartPush, weight]`: it holds by unfolding the two definitions. `disk_mean_check` (line 316) evaluates one integral, `∫ (1 − |z|²)^(4/3) d²z = 3π/7` on the unit disk, and is the "Disk mean" worked example of the README restated. Neither is a target. If they are kept as sanity checks of `chartPush` and of `reference`, say so in their docstrings; otherwise the README already carries both (the identity chart in 3.3, the value in the worked examples).

The same would apply, as an offer only, to the three estimates `truncated_step`, `separated_step` and `summable_steps` with their four constant definitions: they are steps of the proof of `area_exists`, not headline theorems, and the README states each of them in full.

## C03 — The upper bound `α < Q` is not used by the truncated increment of 1.2

Section 1.2 opens with "Fix γ<α<Q", and `truncated_step` (line 196) assumes `α < Q γ`. Both bounds hold for every `α > γ`: the first is exponential Markov with parameter `α − γ > 0`, which gives `2 R(z)^(α²/2) r^((α−γ)²/2)`, and the second uses only `A_n 1_G ≤ r^(a−γα)` and the first moment. The condition `α < Q` enters in 1.3 alone, where it makes the exponent `(2 + a − γα)/2` positive. Stating 1.2 for `α > γ` and keeping `α < Q` in 1.3 and in `summable_steps` puts the hypothesis where it is needed.

## N01 — `Suggested.lean` imports another roadmap's module

Line 8 imports `TauCetiRoadmap.PlanarGaussianFreeField.Suggested`, and every headline here is stated on its carriers (`Dist`, `IsGFF`, `IsCircleAverage`, `valid`, `crad`, `coeff`, `IsDirichletBasis`, `IsPullback`). The project's rule is that a roadmap's Lean file imports Mathlib modules and individual `TauCeti.*` modules only, so that it elaborates wherever the two pinned libraries are built; with this import it elaborates only where the other roadmap's object file has been built first. The repair that keeps the statements is to restate the few definitions the headlines need in this file's own namespace, each with a docstring saying it is the definition of PlanarGaussianFreeField at the section it names.

## N02 — The README writes its mathematics in TeX

Inline `$…$` and display `$$…$$` are used throughout (about 450 inline spans and 14 displays, with `\mathbb`, `\operatorname`, `\frac` and the like). The house style is Unicode in running text and a code span or an indented code block for a formula.

## N03 — The module docstring does not say what the file is for

It calls the declarations "illustrative" interfaces. It would say that the file states the roadmap's headline theorems against the pinned libraries, name them, and say that none is left unstated.

## N04 — The reference to Berestycki–Powell is to the author manuscript only

The book has since appeared (Cambridge University Press, 2025, DOI 10.1017/9781009405492). The README's locators (Theorems 2.1, 2.4, 2.8, Lemmas 2.2, 2.5–2.7, 2.9, pp. 61–74) are those of the manuscript of 31 January 2025, where each was found. Add the published reference and keep the sentence that the numbering is the manuscript's.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 intensity `approx_intensity` | unit disk, z = 1/2, r = 1/4; z = 0, n = 0 | Var = log(R/r), mean r^a (R/r)^a = R^a; (3/4)^a at z = 1/2; A_0(0) = 0 | holds | none |
| 1.1 tilt `gaussian_tilt` | X centred, Y = X (m = 1) | law of X under tilt N(t Var, Var) = law of X + t Var; elaborates, axioms propext, choice, Quot.sound | holds | C01 |
| 1.2 bad part, `truncated_step` | θ = α − γ | Markov: r^(θ²/2) R^((α²−γ²)/2); times R^a gives R^(α²/2) r^((α−γ)²/2), twice | holds for all α > γ | C03 |
| 1.2 good part | increment X, Var X = log 2 | E(e^(γX)2^(−a) − 1)² = 2^(γ²) − 1; A_n 1_G ≤ r^(a−γα); bound (2^(γ²)−1) R^a r^(a−γα) | holds | none |
| 1.2 `separated_step` | ‖z−w‖ > 2r, radii r, r/2 | all four cross covariances = G(z,w); increments uncorrelated with each other and coarse pair; product mean 0 | holds | none |
| 1.3 `summable_steps` | γ² = 8/3, α = 9γ/8 | γα = 3, 2 + a − γα = 1/3 > 0; untruncated 2 − γ² = −2/3; pair area ≤ 4πr²‖D‖; strips sum ≤ ν_D(D) | holds | none |
| 1.3 exponent positivity | general γ | 2 + a − γα > 0 iff α < 2/γ + γ/2 = Q; γ < Q iff γ < 2 | holds | none |
| 2.1 `area_exists`, `area_intensity` | D = unit disk | E μ_h(D) = 2π ∫ r(1−r²)^a dr = π/(1+a); ν_D(∂D) = 0 since D open | holds | none |
| 2.2 no atoms, `diffuse_full` | signs ε, coefficients d_i | avg_ε ‖Σ ε_i d_i‖ ≥ ‖avg ε_k Σ ε_i d_i‖ = ‖d_k‖; f_ε bounded by 1 on disjoint sets | holds | none |
| 2.2 Check | Dirac at uniform point | mean of mass at fixed z is 0, measure purely atomic | Check true, tests the claim | none |
| 3.1 `projection_condExp` | n = 0; general n | P_0 = ν_D; E[A_n(z)‖F_m] = R^a exp(γ Σ ξ_j c_j − a Σ c_j²), c_j → e_j(z) | holds | none |
| 3.2 `shifted_limit`, `finite_weight` | u = 0; u unbounded at ∂D | weight = identity at u = 0; circle averages of u converge uniformly on compact support | holds | none |
| 3.3 `coordinate_change` | ψ(z) = 2z, unit disk to radius 2 | γQ = 2 + a; multiplier 2^(2+a); mean mass 2^a · 4 · π/(1+a) both sides | holds | none |
| 3.3 `chartPush_id`, `chartPush_comp` | ψ = id | deriv = 1, log 1 = 0, density 1; closes by simp | definitional | C02 |
| 3.4 full support | first m coefficients deleted | factor exp(−γ Σ ξ_j e_j + a Σ e_j²) bounded with bounded inverse; ν_D(V) > 0 | holds | none |
| 4.1 `rooted_increments`, `rooted_brownian` | r < ρ e^(−t); m = 0 | Cov(h_r, W_t) = log(R/(ρe^(−t))) − log(R/ρ) = t; m = 0 gives intensity identity | holds | none |
| 4.2 `typical_thickness`, `area_singular` | t = log(ρ/r) | log(1/r) = t − log ρ; (B_t + γt + h_ρ)/(t − log ρ) → γ; Lebesgue case → 0 | holds | none |
| Worked example, `disk_mean_check` | γ² = 8/3 | a = 4/3, π/(1 + 4/3) = 3π/7; Lebesgue reference gives π | holds | C02 |
| `crad` on the unit disk | f(w) = (w−z)/(1−z̄w) | f′(z) = 1/(1−‖z‖²), so crad = 1 − ‖z‖² | agrees with README | none |

Supplier citations of the `*Needs:*` lines, resolved against PlanarGaussianFreeField on main:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PlanarGaussianFreeField §1.3 | yes | yes | conformal radius, bound by the diameter |
| 1.1 | PlanarGaussianFreeField §§4.1–4.2 | yes | yes | centre covariance log(R/max(r,s)); jointly measurable version |
| 1.2 | PlanarGaussianFreeField §§4.1–4.3 | yes | yes | disjoint-disk covariance, joint Gaussianity, independent increments |
| 2.1 | PlanarGaussianFreeField §§2.1–2.2 | yes | yes | unique law; mean-square uniqueness of pairings |
| 2.1 | PlanarGaussianFreeField §4.2 | yes | yes | canonical version and indistinguishability |
| 3.1 | PlanarGaussianFreeField §2.3 | yes | yes | independent standard normal coefficients, reconstruction |
| 3.1 | PlanarGaussianFreeField §4.4 | yes | yes | regression onto the first coefficients; uniform convergence of circle averages of tests |
| 3.3 | PlanarGaussianFreeField §1.3 | yes | yes | change of radius under a conformal bijection |
| 3.3 | PlanarGaussianFreeField §3.2 | yes | yes | pullback, transported basis with equal coefficients |
| 3.3 | PlanarGaussianFreeField §4.2 | yes | yes | circle version for the pulled-back field |
| 3.4 | PlanarGaussianFreeField §2.3 | yes | yes | independence of coefficients, reconstruction |
| 4.1 | PlanarGaussianFreeField §§4.2–4.3 | yes | yes | continuity of the version; covariance in logarithmic radius |
| 4.2 | PlanarGaussianFreeField §4.3 | yes | yes | Brownian motion at a fixed centre |

- Source locators checked against the text: 12 in BP (Theorems 2.1, 2.4, 2.8; Lemmas 2.2, 2.5, 2.6, 2.7, 2.9; §§2.2, 2.5; pp. 61–74; date of the manuscript) and 8 in DS (Propositions 1.1, 1.2, 2.1, 3.1–3.4; §3.3); all hold.
- Library declarations opened at the pin: 20, all present under the names the README gives (Tau Ceti: `Gaussian/Tilted.lean`, `CharacteristicFunction/CramerWold.lean`, `RandomMeasure/Intensity.lean`, `RieszMarkovKakutani/Compact.lean`, `Measure/Measurability.lean`, `Kernel/Finite.lean`, `BrownianMotion/TimeInversion.lean`; Mathlib: `FiniteMeasure.lean`, `ConditionalExpectation/Basic.lean`, `Martingale/Convergence.lean`, `MeasureCompProd.lean`, `BrownianMotion/Basic.lean`).
- Cross-roadmap citations resolved: 13 of 13 (table above); the scope sentences about SpatialPointProcessFoundations and KPZUniversalityClassDictionary agree with those READMEs.
- Elaboration: `Suggested.lean` elaborates, 21 `sorry` warnings and nothing else; `#check` of 14 declarations compared with the README, every included hypothesis present, no change; one-tactic probe of `finite_weight` does not close.
- Dependency check: `depcheck: 165 roadmaps, 1140 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Citation signs: 0 problems.
- Downstream use: existence of the area as an almost sure weak limit, 7 clauses: domain → Mathlib; γ ∈ (0,2) → hypothesis; field → PlanarGaussianFreeField §2.1; circle version → PlanarGaussianFreeField §4.2; approximation → 1.1; weak limit of finite measures → Mathlib; measurable in the field → 2.1.
- Downstream use: coordinate rule, 5 clauses: conformal bijection → Mathlib; pullback → PlanarGaussianFreeField §3.2; area in each chart → 2.1; weighted pushforward → 3.3; almost sure equality → 3.3. Thick points, 3 clauses: area → 2.1; circle version → PlanarGaussianFreeField §4.2; limit through all radii → 4.2.
- Filed text: none found.

Overlap check: read PlanarGaussianFreeField, ChordalSchrammLoewnerEvolution, PlanarBrownianLoopSoup; nothing shared (PlanarGaussianFreeField owns the field and circle process and names Liouville area as a consumer; multiplicative chaos is outside its scope). The open roadmaps listed as closest were searched at their heads for Liouville measure, multiplicative chaos and quantum area: no second owner.

Source independence: 12 passages compared with 2 sources, none shared; largest share BP, 12 of 20 locators; contents compared with BP Chapter 2: independent (the L² phase is absent, the typical point comes last, and the scale-step, strip and sign-average layers have no counterpart section).

Research link: The headline targets are Duplantier–Sheffield (2011) Propositions 1.1, 1.2, 2.1 and 3.4 and Berestycki–Powell (2025) Theorems 2.1, 2.4 and 2.8, the starting point of Liouville quantum gravity (KPZ relation, quantum surfaces, mating of trees); rests on DS and BP as read.

Scope: mainstream mathematics — Duplantier–Sheffield, Inventiones Mathematicae 185 (2011), 333–393, and Berestycki–Powell, Cambridge University Press, 2025, state the headline targets; both venues verified in Crossref metadata; neither author is the pull request's author; the roadmap stands directly on PlanarGaussianFreeField and existing Tau Ceti probability.

## Not verifiable

- The attribution of the repository `leobon12/mating-of-trees-lean` to the person the README names: the repository files read give no author name.
- The numbering of the published Cambridge University Press edition of BP: only the author manuscript was read.

## Source issues

- none

## For the human reviewers

- none
