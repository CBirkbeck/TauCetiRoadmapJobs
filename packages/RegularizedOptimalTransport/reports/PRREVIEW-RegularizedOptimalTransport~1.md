# Review of RegularizedOptimalTransport (pull request #9345 at 49b9a34)
**Verdict:** needs changes

**Summary.** Changes are needed: four findings. Two families of Lean statements are false because of junk values of total functions (a real infimum over `y ∈ ν.support` is `0`, which makes `q_ν` vanish in Layers 8–11; `Metric.diam` of an unbounded cell is `0`, which makes the rate bounds of §§5.6–5.7 false); `Suggested.lean` uses `set_option` six times; and the penalty functional is the `f`-divergence that an older open pull request's roadmap owns. The README's mathematics held up under recomputation: every Check and explicit constant I redid agrees. There are four small corrections and one format note, none blocking, and two points for the human reviewers.

## R01 (P1) — The infimum `q_ν(r) = inf_{y ∈ Ω_ν} ν(B_r(y))` is written as a real `⨅ y ∈ ν.support, …`, which is `0`, so the statements of Layers 8–11 that use it are false or vacuous

An implementer cannot prove `quadratic_potentials_unique_and_ball_constant`, and the constant `γ_ε` of §8.4 is `0` in every statement that carries it.

In `ℝ` the notation `⨅ y ∈ s, F y` is `⨅ y, ⨅ (_ : y ∈ s), F y`, and the inner infimum over an empty index is `sInf ∅ = 0`. For `F ≥ 0` and `s ≠ univ` the value is therefore `0`; `ν.support` is compact in `EuclideanSpace ℝ (Fin d)`, `d ≥ 1`, so it is never `univ`. Checked at the pins:

```lean
example (s : Set ℝ) (f : ℝ → ℝ) (hf : ∀ y, 0 ≤ f y) (y₀ : ℝ) (hy : y₀ ∉ s) :
    (⨅ y ∈ s, f y) = 0 := by
  apply le_antisymm
  · refine ciInf_le_of_le ⟨0, ?_⟩ y₀ ?_
    · rintro _ ⟨y, rfl⟩
      exact Real.iInf_nonneg fun _ => hf y
    · simp [hy]
  · exact Real.iInf_nonneg fun y => Real.iInf_nonneg fun _ => hf y
```

Consequences in `Suggested.lean`: the last conjunct of `quadratic_potentials_unique_and_ball_constant` (line 2089) reads `0 < 0`; in `quadratic_errorBound_and_polyakLojasiewicz` (line 2127) `γ = … / 0 = 0`, so the error bound says `‖f ⊕ g − f* ⊕ g*‖_{L²} ≤ 0` for all bounded `f`, `g`; the `L²` bounds of `quadraticGradientAscent_linear_rate`, `coordinateAscent_linear_rate`, `quadraticCoordinateGradientAscent_linear_rate` (lines 2360, 2387, 2419) and item (i) of `quadratic_potentials_stability` (lines 2736–2738) have right side `0`; the hypotheses `q₀ ≤ ⨅ …` with `q₀ > 0` of the class `𝔇` (lines 2829, 2839) cannot hold, so the corollaries of §§10.2–10.3 are vacuous; and in §11.3 (lines 3226, 3252) `ρ(√r) = 0`, the set defining `δ_ST` is empty, `δ_ST = 0`, and the upper bound says the support lies on the diagonal.

Smallest change: take the infimum over the subtype, `⨅ y : ν.support, (ν (Metric.ball (y : E) r)).toReal` (the support of a probability measure on `E` is nonempty and the family is bounded below, so this is the true infimum), at each of the lines above.

## R02 (P1) — With `Metric.diam`, a cell of positive measure that is unbounded has "diameter" `0`, so the bounds of §5.6 and of §5.7, item 1, are false as stated in Lean

The README pins this form ("`Metric.diam (B j) ≤ δ`", §5.6, line 1223). `Metric.diam s` is `0` when `s` is unbounded (`Metric.diam_eq_zero_of_unbounded`; I checked `Metric.diam (univ : Set ℝ) = 0` at the pins), so the hypothesis admits one unbounded cell with `δ = 0`.

Instance for `regularizedTransportCost_le_add_of_lipschitz` (line 1671): `X = Y = ℝ`, `μ = ν` standard Gaussian, `c(x, y) = |x − y|` (`L = 1`, lower bound `0`), `q` constant into `Fin 1`, `δ = 0`, `h = quadPenalty`, `ε > 0`. The hypothesis holds; the right side is `C₀ + 0 + ε h(1) = 0`; but an optimal coupling exists (§1.3), has finite penalty, is absolutely continuous with respect to `μ ⊗ ν`, gives the diagonal measure `0`, and so has positive cost: `C_ε > 0`. The three rate theorems (lines 1687–1731) inherit this through `hcover`: with `A = δ₀ = 1` and `d ↓ 0` they give `C_ε − C₀ = O(ε)` here, which §5.4 excludes. For `abs_integral_blockProduct_sub_le` (line 1760): `E = ℝ`, one cell `univ`, `σ` the diagonal coupling of the standard Gaussian, `δ = 0`: the left side is `|∫ c d(μ ⊗ μ) − 0| = 1`, the right side `0`. `exists_partition_of_cube` (line 1738) is proved by the constant map for the same reason, so it asks for nothing; the instance of §12.6 (line 3539) repeats the hypothesis.

Smallest change: require the cells of positive measure to be bounded, `Bornology.IsBounded (q ⁻¹' {j}) ∧ Metric.diam (q ⁻¹' {j}) ≤ δ` (or `EMetric.diam (q ⁻¹' {j}) ≤ ENNReal.ofReal δ`), in the six statements and in the parenthesis of §5.6; the prose "diameter at most `δ`" is then what the Lean says.

## R03 (P2) — `Suggested.lean` has `set_option hygiene false in` six times

No `set_option` of any kind is allowed in the acceptance file. The lines are 1751, 2024, 2331, 2696, 2813 and 3129, each before `local notation "E" => EuclideanSpace ℝ (Fin d)`. The option is not needed: at the pins, `variable {d : ℕ}` followed by the bare `local notation "E" => EuclideanSpace ℝ (Fin d)` and a theorem `(x : E)` elaborates to `∀ {d : ℕ} (x : E), …`. Delete the six lines.

## R04 (P2) — The penalty functional is the `f`-divergence that the open roadmap FDivergencesAndStatisticalInformation owns, and §§0.2–0.3 restate six of its targets

Two roadmaps would each have the library prove the same facts about the same object. The pull request that adds FDivergencesAndStatisticalInformation (#9236, opened earlier the same day) says in its Scope that it "owns `f`-divergences of arbitrary finite measures, their general theory", and states: the definition and finiteness and linearity in `f` (its §2.1), `fDiv f μ ν = 0 ↔ μ = ν` and monotonicity in `f` (§2.2), the inequality for images under a measurable map (§2.3), joint convexity (§2.4). This README states the same for `densityPenalty`: additivity and homogeneity in `h`, monotonicity in `h`, `= 0 ↔ π = P` (§0.2, lines 336–343), the inequality for images and joint convexity (§0.3, lines 379–387), with the Lean declarations `densityPenalty_mono_h`, `_add_h`, `_const_mul_h`, `_eq_zero_iff`, `convexOn_densityPenalty`, `densityPenalty_map_le`. The README itself identifies the two quantities (Existing Lean work, the Statlib paragraph) and says "no roadmap of this repository owns one" (line 2625), which that pull request contradicts; the Scope's first sentence claims the object.

Smallest change: one owner. General `f`-divergences are that roadmap's subject, and a pull request that adds a new roadmap folder may be named as a supplier. State in §0.2 the bridge (for probability measures and a penalty function `h` with subgradient `a` at `1`, `densityPenalty h π P` is that roadmap's `fDiv` of the divergence function of `h − a(t − 1)`), cite its §§2.1–2.4 for the six facts, and keep here what it does not state: the reduction for sign-changing `h`, the variational formula, weak lower semicontinuity, the equality case for a density that factors through `T`, strict convexity in `π`, and uniform integrability. Correct the sentence at line 2625 and the Scope sentence accordingly.

## C01 — `Suggested.lean` imports another roadmap's acceptance file

Line 23 is `import TauCetiRoadmap.FirstOrderOptimization.Suggested`, and five statements of §§9.1 and 9.4 (`lipschitzSmoothWith_neg_regularizedDualObjective`, `regularizedDualObjective_gradientDescent_rate`, `tendsto_gradientDescent_plan`, `lipschitzSmoothWith_neg_quadraticDualValue`, `quadraticGradientAscent_eq_gradientDescent`) rest on its `LipschitzSmoothWith` and `gradientDescent`. The file is to state its theorems against the pinned Mathlib and Tau Ceti, and an import of a roadmap module is refused when the roadmap is pushed. Neither name is declared in the pinned Mathlib or Tau Ceti (searched both trees).

Repair: drop the import and the five statements, and say in the module docstring that these bridges are not statable at the pins because `LipschitzSmoothWith` and `gradientDescent` are not in Tau Ceti. The README keeps them as targets of §§9.1 and 9.4.

## C02 — `quadraticDualValue_eq_regularizedDualValue` carries the hypotheses of Layer 6 on a second reference that its statement does not mention

The statement (lines 1961–1970) is about `(μ, ν)` alone, and the README states the identity for bounded `f`, `g`, `c` with no other hypothesis; the `include` line adds mutual absolute continuity with `μ'`, `ν'`, four integrability conditions on densities, `c ∈ L²(μ' ⊗ ν')` and the Polish structure. The identity is the pointwise computation `ε h*((u − ε)/ε) = u₊²/(2ε) − ε/2`, which I recomputed; it uses none of them. State it outside that `include`.

## C03 — Most of the 210 theorems of `Suggested.lean` are API lemmas, value computations and boundary cases, not headline theorems

The file is 3576 lines. Examples of declarations that ask an implementer for nothing a headline needs: `fenchelYoung` (the README calls it "the definition of the supremum"), `densityPenalty_self`, `isCoupling_mixture`, `regularizedTransportCost_zero_cost`, `sum_quadPenalty_blockWeights` and `sum_klFun_blockWeights` (they compute `I_h(w)`), `regularizedObjective_quadPenalty_eq` (an algebraic rewriting), the conjugates of the named penalties. None of the three I tried closes with one `simp`, so they are not trivial, but they are the README's API bullets and Checks restated. The README already carries each as a target or Check; the file would be the acceptance test it is meant to be with the headline theorems of the Summary and the definitions they need.

## C04 — §5.3 misdescribes the sentence of Di Marino–Gerolin's Proposition 3.8 that it calls false

"states the convergence of the values and of the optimal couplings for bounded costs" (§5.3, lines 1113–1116): the sentence after item (b) states only the convergence of the optimal couplings; the value statement is item (a), for the debiased value. In the example of §5.1 the debiased value is `1 − (1 + 1)/2 = 0 = C₀`, so item (a) holds there and only the coupling statement fails (`π_ε = μ ⊗ ν` for every `ε`). Say that the sentence on couplings is false in that generality; the same wording is in the tenth bullet of "Statements that must not enter the library".

## N01 — A sentence of instructions to workers stands in "How to read the build"

"Claims should take one section, or one definition with its API." (line 109) is process, not mathematics; drop it.

## Questions for the author

- In §10.2 (the uniform estimate) and §10.3 the sets `𝒳`, `𝒴` are arbitrary supersets of the supports, and the norms are real suprema `⨆ z ∈ 𝒳 ×ˢ 𝒴, |c z − c' z|`. For unbounded `𝒳`, `𝒴` and Lipschitz `c`, `c'` such a supremum can be infinite, and then its Lean value is `0`, which shrinks `Δ_*`. Does the source take bounded sets, and should boundedness be a hypothesis here? I did not read the stability paper, so I could not decide this.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | OptimalTransport §§0.1, 1.1, 13.1 | yes | yes | couplings; signed interface; cost-regularized entropic value |
| 1.3 | OptimalTransport §§1.3, 1.4 | yes | yes | compactness; lsc with upper semicontinuous split terms |
| 1.4 | OptimalTransport §§1.3, 1.4 | yes | yes | |
| 2.1 | OptimalTransport §§2.1, 13.3 | yes | yes | dual value; entropic dual |
| 4.3 | OptimalTransport §13.7 | yes | yes | half-steps of proportional fitting |
| 5.2 | OptimalTransport §13.5 | yes | yes | block approximation |
| 5.3 | OptimalTransport §§1.3, 10.6 | yes | yes | Γ-convergence |
| 5.7 | OptimalTransport §§1.5, 2.7 | yes | yes | attainment; measurable cyclically monotone set |
| 7.1 | OptimalTransport §13.11 | yes | yes | |
| 9.1 | FirstOrderOptimization §§1.1, 2.1 | yes | yes | smoothness; sufficient decrease |
| 9.4 | FirstOrderOptimization §§1.1, 2.2 | yes | yes | rate `‖x₀ − x⋆‖²/(2ηk)`, convergence in finite dimension |
| 10.1 | OptimalTransport §§0.3, 1.5, 3.1 | yes | yes | |
| 10.2 | OptimalTransport §3.1 | yes | yes | |
| 10.3 | OptimalTransport §3.1 | yes | yes | |
| 11.2 | OptimalTransport §§5.5, 5.6 | yes | yes | Brenier; uniqueness of potentials on a connected open set |

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.3 variational formula, images | `π ⊀ P` with `g = n 1_A`; source Thm 2.7, Rem 2.8, Cor 2.9, Lemma A.2 | sup `≥ nπ(A) − h*(0) → ∞`; locators at pp. 19, 19, 21, 22 | agrees | none |
| 1.1 Checks | two-point `|x−y|`, `−xy`, `+∞` cost, reference `λ ≤ 1/4` | `s = 1/4 + 1/(8ε)`, value `1/2 − 1/(8ε)`; `−1/(2ε)`; `ε/2`, `ε log 2`; `ε(3/2 − 8λ + 12λ²)` | all agree | none |
| 1.3 existence | truncation bound | `max c (−K) − c ≤ (2a⁻ − K)₊ ⊕ (2b⁻ − K)₊` recomputed | agrees; elaborated type carries `hconv … hsl` | none |
| 2.1 weak duality, bridge | `ε = 0` in the `klFun` bridge | both sides `kantorovichDualValue − 0` | agrees | none |
| 2.4 uniqueness | two-point, `ε = 3/10`, `(α, β) = (0, 1/2)`; `powPenalty 3` | off-diagonal mass `1/12`; threshold `ε > 2` vs full support `ε > 1/2`; `√(1+2t) < t` iff `t > 1 + √2` | agree | none |
| 3.4 cost derivative | envelope bound | `⟨H, π*(C+H)⟩ ≤ ΔV ≤ ⟨H, π*(C)⟩` | agrees | none |
| 5.5 block products | `quadPenalty`, `klFun`, `powPenalty p`; one cell | `(K−1)/2`; `Σ w log(1/w)`; `(Σ w^{2−p} − 1)/(p(p−1))`; `0` | agree | none |
| 5.6 rates | README: `δ = ε^{1/(d+1)}`; Lean: one unbounded cell, `δ = 0`, Gaussian, `|x−y|` | prose constants `L + A/2`, `A^{p−1}/(p(p−1))`, `d ε log(1/ε)` agree; Lean: left `> 0`, right `0` | Lean false | R02 |
| 5.7 quadratic cost | `m = ⌈ε^{−1/(d+2)}⌉`; one cell `univ` in Lean | `4dR²/m² + ε m^d/2 ≤ (4dR² + 2^{d−1}) ε^{2/(d+2)}`; Lean item 1: `1 ≤ 0` | prose agrees; Lean item 1 false | R02 |
| 6.1 duality | `c ≡ 0`, `λ ≤ 1/4`, `ε = 1`; shift identity | masses `1−2λ, λ, λ, 0`; marginal equation `2 − 2λ` both sides; `u₊²/(2ε) − ε/2` | agrees with Nutz Thm 2.2 | C02 |
| 8.3 nonlocal Poincaré | Jacobian of `(x, z) ↦ (x_{k+1}, x_k)`; `diam Ω = 0` | `m^{−d}`; constant `m · m · m^d`; both sides `0` | agrees | none |
| 8.4 PL inequality | `c ≡ 0`, constant sum `s`; Lean `γ` | `γ_ε max(|s−ε|, ε) ≥ ε/4`; Lean `γ = 0` | prose agrees; Lean false | R01 |
| 9.1 gradient ascent | `c ≡ 0`, `f₀ = g₀ = 0` | `s_n = ε(1 − (1 − 2η/ε)^n)`; step gain `η(1 − η/ε)‖DΓ‖²` | agrees with Cor 2.6 | R01 (constant) |
| 9.3 coordinate gradient ascent | source Cor 2.8 | `η < ε/√2`, `q = η(1 − η/(2ε))/(2γ max)` identical | agrees | R01 (constant) |
| 9.6 semi-dual | two-point `ε ≤ 1/2`; `C ≡ 0` | `T f = (ε/2, ε/2)`, value `ε/2`; `ε h'(1) − ε h*(h'(1)) = 0` | agrees | none |
| 11.1 exact sparsity | two-point; `[0,1]`, `c = −1`; `[1,2]`, `c = 1`; last segment | `η* = 4`; `η* = 2`, equality in Lemma 2.2; quotient `−1`; `(η* − η₀)⟨c, d⟩ = 2‖d‖²` | agrees | none |
| 12.2–12.6 | constants | `64 = 8²`; `320 = 64·5`; proxy `2n(2M/n)²/4`; `√128 = 8√2`; exponents `1/(d+2)`, `2/(d+4)` | agree | none |
| penalty functional ownership | open roadmaps searched for `f`-divergence | FDivergencesAndStatisticalInformation §§2.1–2.4 state six of the facts | duplicate owner | R04 |

- Source locators checked against the text: 90 in 11 sources (Liero–Mielke–Savaré 4, Hernández–Tangpi 4, Nutz 16, Bayraktar–Eckstein–Zhang 9, Lorenz–Mahler 6, Di Marino–Gerolin 9, Yang–Zhang 6, Eckstein–Nutz 11, PL paper 13, Blondel–Seguy–Rolet 3, linear programs paper 9); all at the stated numbers and pages.
- Library declarations opened at the pins: the 112 names and file paths of "From Tau Ceti" and "From Mathlib" resolve; read `TauCeti.entropicDualValue`, `TauCeti.lowerSemicontinuous_planCostBddBelow` (it does assume upper semicontinuous split terms), the signed-cost file's 18 declarations (none of §1.1's lemmas is there).
- Cross-roadmap citations resolved: 22 section ids of OptimalTransport and 5 of FirstOrderOptimization, on main; table above.
- Automatic checks: dependency check `depcheck: 168 roadmaps, 944 edges, 0 problem(s)`, no UPWARD or CYCLE line; section check `sections: 0 finding(s)`; `Suggested.lean` elaborates with 209 `sorry` warnings and no error; `#check` of nine declarations compared with the README (hypotheses present).
- Downstream use: existence and uniqueness (§§1.2–1.3), 6 clauses: Polish spaces → Mathlib; coupling, lower bound, cost → Tau Ceti; penalty → §0.2; lsc of cost → §1.3; lsc of penalty → §0.3; compactness → OptimalTransport §1.3.
- Downstream use: duality for bounded costs (§2.3), 5 clauses: dual value → §2.1; conjugate and `(h*)'` → §0.1; transform → §2.2; Mazur → Tau Ceti; uniqueness of `π*` → §1.2.
- Downstream use: PL inequality (§8.4), 6 clauses: (E) → hypotheses; potentials → §8.1; gradient → §8.2; Poincaré → §8.3; `δ_μ` → §8.1; `q_ν` → written as a real infimum that is `0` (R01).
- Filed text: none found.

## Filed text

Filed text: none found.

## Not verifiable

- Lorenz–Mahler: the text layer is glyph names; theorem numbers and pages were read, hypotheses of Theorems 3.1 and 3.4 only in part.
- Bayraktar–Eckstein–Zhang and Yang–Zhang were read by OCR; the constant in Yang–Zhang's condition (25) is illegible there.
- The journal data given for the PL paper (SIAM J. Optim. 36(4), pp. 2587–2616): I found it cited only as forthcoming; the arXiv text (27 May 2026) is what I read.
- The stability paper, González-Sanz–Nutz–Stromme and Wiesel–Xu were not read (outside the sample; the download was stopped), so §§10.2–10.3, 11.3 and Layer 12 were checked for internal consistency and constants only.

Automatic checks set aside as false positives: the check that every backticked name the README presents as its own is declared in `Suggested.lean` flagged `Matrix.hasGradientAt_entropicTransportValue`, which §3.4 cites as Tau Ceti's declaration and which exists at the pin in `TauCeti/Data/Matrix/EntropicTransport.lean`.

Overlap check: read OptimalTransport, EntropyMethodAndProductConcentration, OnlineConvexOptimization, ConvexAnalysisAndDuality, FirstOrderOptimization, FDivergencesAndStatisticalInformation; shared: the `f`-divergence of a superlinear function with its elementary properties, owner FDivergencesAndStatisticalInformation (R04); the signed cost of a coupling, owner OptimalTransport, with lemmas about it stated here (see the human reviewers' section).

Source independence: 21 passages compared with 11 sources, none shared; largest share Nutz (existence and multiplicity of potentials), about 20 of 122 page locators; contents compared with its Sections 2–5: independent (it supplies Layer 6 and parts of §§3.2 and 11.2 only).

Research link: Layers 1–5 state the theory of divergence-regularized transport of Bayraktar–Eckstein–Zhang (2025) and Eckstein–Nutz (2024); Layers 6 and 8–11 that of Nutz (2025) and González-Sanz–Nutz with coauthors (2025–2026); README references and the texts read.

Scope: mainstream mathematics — Eckstein–Nutz (Math. Oper. Res. 49, 2024), Nutz (SIAM J. Math. Anal. 57, 2025), Bayraktar–Eckstein–Zhang (Bernoulli 31, 2025), verified on publisher and index pages; the PL, stability and sample-complexity layers rest on arXiv preprints beside them; no cited author is the pull request's author.

## Source issues

- **Error** in Di Marino–Gerolin (arXiv:2007.00976v1) at Theorem 3.4, p. 6: the source says the dual maximizer is unique up to the additive constant for every entropy; it should be claimed only under further conditions, as quadratic regularization of a two-point problem has an interval of maximizers; affects a stated result.
- **Error** in Di Marino–Gerolin (arXiv:2007.00976v1) at Proposition 3.8, last sentence, p. 7: the source says optimal couplings converge weakly to an optimal plan as the parameter tends to zero, for bounded costs; it should assume continuity or a recovery condition (the cost `1` off the diagonal of `[0,1]²` gives the product for every parameter); affects a stated result.

## For the human reviewers

- §§1.1 and 1.3 state lemmas about OptimalTransport's signed cost of a coupling (affine in the coupling; lower semicontinuity without upper semicontinuous split terms) in this roadmap; OptimalTransport is on main. The description asks whether they should move there.
- The description lists the statements that are this roadmap's own formulations, with no locator (among them §§5.5–5.7 constants, 9.4–9.6, 11.1 for general weights, 12.4–12.6). I recomputed their constants (table); their proofs were read, and no specialist has reviewed them.
