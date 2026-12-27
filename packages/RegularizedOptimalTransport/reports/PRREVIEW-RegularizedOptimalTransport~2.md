# Review of RegularizedOptimalTransport (pull request #9345 at 46021f9)

**Verdict:** needs changes

**Summary.** The four findings of the previous review are repaired at this head: the ball infimum is taken over the support as a subtype, the cells of §§5.6–5.7 are bounded, no `set_option` remains, and the general `f`-divergence facts are taken from FDivergencesAndStatisticalInformation. Reading the whole Lean file again turned up two statements of §10.1 that do not say what the README says: item 1 is false when the regularized cost is `+∞`, and the constant of item 5 may be `⊤`, which makes the theorem empty. Both are one-line repairs; nothing else blocks.

**Previous review, remark by remark.**

- R01 (real infimum `⨅ y ∈ ν.support`): repaired. The file now has "`⨅ y : ν.support, (ν (Metric.ball ↑y (ε / (8 * L)))).toReal`" in §§8.1, 8.4, 9.1–9.3, 10.2–10.3 and 11.3; the support of a probability measure on `EuclideanSpace ℝ (Fin d)` is nonempty, so the infimum is the true one.
- R02 (`Metric.diam` of an unbounded cell): repaired. §5.6 and the Lean read "`Bornology.IsBounded (B j) ∧ Metric.diam (B j) ≤ δ`", and the §12.6 instance carries the same pair.
- R03 (`set_option hygiene false`): repaired. No `set_option` in the file; `EuclideanSpace ℝ (Fin d)` is written out.
- R04 (ownership of the `f`-divergence facts): repaired. §0.2 states "`densityPenalty h π P = fDiv (DivFunction.ofReal (fun t ↦ h t − a (t − 1))) π P`" and §§0.2–0.3 cite that roadmap's §§1.1–1.2, 2.1, 2.3; the six duplicate Lean statements are gone. One sentence was left behind (C01).
- C01 (import of another roadmap's file): not repaired; the docstring now explains it. Kept as C02.
- C02 (`include` on `quadraticDualValue_eq_regularizedDualValue`): repaired; the statement carries only its own hypotheses.
- C03 (API lemmas and Checks among the theorems): not repaired. Kept as C03.
- C04 (Di Marino–Gerolin, Proposition 3.8): repaired. §5.3 now says "the sentence after its item (b) … states the convergence of the optimal couplings" and that item (a) holds in the example.
- N01 (instruction sentence): repaired; the sentence is gone.
- Question on the sets `𝒳`, `𝒴` of §§10.2–10.3: answered. The README takes "bounded sets `𝒳, 𝒴 ⊆ E`" and the three Lean statements have `Bornology.IsBounded 𝒳` and `Bornology.IsBounded 𝒴`.

## R01 (P1) — §10.1, item 1: the Lean statement `lintegral_totalVariation_sq_le` is false when the regularized cost is `+∞`, because the README's growth and moment hypotheses are not in it

The README states item 1 under the standing hypotheses of §10.1: marginals "with finite `p`-th moments" and `c` "continuous with growth of order `p`". Under them the objective `F` is finite at the product coupling, so `F(π*) < ∞` and `F(π) − F(π*)` makes sense. The Lean statement keeps only `Continuous c` and a lower bound `lb`, and writes the difference in `EReal`:

```
((planCostBddBelow π hπ lb + (ε : EReal) * (densityPenalty h π (μ.prod ν) : EReal)) -
  (planCostBddBelow πs hπs.toIsCoupling lb + …
```

Take `X = Y = ℝ`, `μ = ν` the standard Cauchy law, `c(x, y) = |x|`, `lb = (0, 0)`, `h = quadPenalty`, `(λ₁, λ₂) = (1, 0)`, `ε = 1`. Every coupling has `∫⁻ |x| dπ = ∫⁻ |x| dμ = ⊤`, so `planCostBddBelow = ⊤` for all of them, `regularizedTransportCost = ⊤`, and every coupling satisfies `IsRegularizedOptimal`. With `π = πs = μ ⊗ ν` and `ρ = 1` the left side is `0`. The right side is `12 * (⊤ − ⊤)`, and in `EReal` `⊤ − ⊤ = ⊤ + ⊥ = ⊥`, so the right side is `⊥`. The statement claims `0 ≤ ⊥`. I checked in Lean at the pins that `(⊤ : EReal) − ⊤ = ⊥`, that `12 * ⊥ = ⊥`, and that no nonnegative number is `≤` it.

This matters because a worker can only close the `sorry` by proving a false statement, and item 5 is proved from item 1. Bayraktar–Eckstein–Zhang assume the growth condition throughout (their §2.2: it "implies that ∫|c| dP < ∞ and thus" the value is finite; arXiv:2212.00367v2 lines 241–243).

The smallest change: add to `lintegral_totalVariation_sq_le` the hypotheses that `abs_regularizedTransportCost_sub_le` already has (`hgrowth` and the four moment bounds), or the single hypothesis `regularizedTransportCost h ε (fun z ↦ (c z : EReal)) μ ν (μ.prod ν) lb ≠ ⊤`. The statement is unchanged since the head the previous review read.

## R02 (P2) — §10.1, item 5: in `wassersteinEDist_optimal_le` the constant `K` takes values in `ℝ≥0∞`, so `K ≡ ⊤` proves the theorem whenever `L Δ > 0`

The README says the bound holds "with `K` depending only on `p`, `q`, `λ₁/ε`, `λ₂/ε` and the `2q`-th moments", a finite constant. The Lean statement is

```
∃ K : ℝ → ℝ → ℝ≥0∞ → ℝ≥0∞ → ℝ≥0∞, ∀ (μ μ' : Measure X) …
```

and concludes `W_q(π*, π̃*) ≤ 2^{1/q − 1/p} Δ + K(…) * (ofReal L * Δ) ^ (1 / (2 q))`. Choose `K` constantly `⊤`. If `ofReal L * Δ ≠ 0`, its positive power is nonzero, `⊤ * _ = ⊤`, and the inequality is `_ ≤ ⊤`. So the statement has content only when `L ≤ 0` or `Δ = 0`, and the stability theorem of Bayraktar–Eckstein–Zhang (Theorem 3.3) is not what the `sorry` asks for.

The smallest change: give `K` the codomain `ℝ≥0` (coerced in the product), keeping its four arguments. The moments passed to it are finite by the hypotheses already present.

## C01 — Pinned conventions still say the roadmap "uses no general `f`-divergence theory"

The paragraph on the penalty functional ends: "For superlinear `h` it is the `f`-divergence of `h`; the roadmap uses no general `f`-divergence theory." Since this head §0.2 identifies `densityPenalty` with `fDiv` and §§0.2–0.3 take monotonicity and linearity in `h`, the zero set, joint convexity and the inequality for images from FDivergencesAndStatisticalInformation. Replace the second clause by a pointer to §0.2.

## C02 — `Suggested.lean` still imports another roadmap's acceptance file

Line 23 is `import TauCetiRoadmap.FirstOrderOptimization.Suggested`, used by five statements of §§9.1 and 9.4 (`LipschitzSmoothWith`, `gradientDescent`). The docstring explains the choice, and the file elaborates because that file is on main. The cost is that this acceptance file breaks whenever FirstOrderOptimization renames or restates those two declarations, with no change here. If the import stays, say in §9.1 and §9.4 which two declarations are taken, so that a rename there is traceable; otherwise state the five results in prose only, as the README already does.

## C03 — Many of the 204 theorems restate Checks and API lemmas

Examples: `mul_log_isPenalty`, `rpow_sub_one_div_isPenalty`, `sum_quadPenalty_blockWeights`, `fenchelYoung`, `densityPenalty_self`. They are true and cheap, but they make the acceptance file long (3633 lines) and hide the headline statements. Mark the headline theorems of each layer in the module docstring, or drop the Check restatements.

## N01 — Indentation in "Existing Lean work"

In the Mathlib bullet the line "identifies `densityPenalty` with its `fDiv`. For a nonnegative `h`," starts in column 0 inside an indented bullet; indent it by two spaces.

## Questions for the author

- §11.3, `selfTransport_support_bounds`: the constants `C_ub`, `C_lb` are chosen before the dimension `d`. Is that what Wiesel–Xu's Theorems 3.1 and 3.4 give? I did not read that paper (outside the sample), so I could not check whether their constants depend on `d`.
- §10.1, item 5: the factor `2^{1/q − 1/p}` is illegible in the text of Theorem 3.3 that I could read (OCR). It is correct for the metrics `WithLp q` and `WithLp p` on `X × Y` (computed below); is it also the source's factor?

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | FDivergencesAndStatisticalInformation §§1.1–1.2, 2.1 | yes, in its open pull request | yes | `DivFunction.ofReal`, `derivAtTop`, `fDiv`, linearity; §§2.2, 2.4 named in the prose also exist |
| 0.3 | FDivergencesAndStatisticalInformation §2.3 | yes, in its open pull request | yes | `fDiv_map_le` for measurable maps |
| 1.1 | OptimalTransport §§0.1, 1.1, 13.1 | yes | yes | couplings; signed interface; entropic value |
| 1.3 | OptimalTransport §§1.3, 1.4 | yes | yes | compactness; lower semicontinuity |
| 1.4 | OptimalTransport §§1.3, 1.4 | yes | yes | |
| 2.1 | OptimalTransport §§2.1, 13.3 | yes | yes | dual value; entropic dual |
| 4.3 | OptimalTransport §13.7 | yes | yes | proportional fitting |
| 5.2 | OptimalTransport §13.5 | yes | yes | zero-temperature limit |
| 5.3 | OptimalTransport §§1.3, 10.6 | yes | yes | Γ-convergence |
| 5.7 | OptimalTransport §§1.5, 2.7 | yes | yes | attainment; cyclical monotonicity |
| 7.1 | OptimalTransport §13.11 | yes | yes | dynamic value equals static value |
| 9.1 | FirstOrderOptimization §§1.1, 2.1 | yes | yes | smoothness; sufficient decrease |
| 9.4 | FirstOrderOptimization §§1.1, 2.2 | yes | yes | rate `‖x₀ − x⋆‖²/(2ηk)` |
| 10.1 | OptimalTransport §§0.3, 1.5, 3.1 | yes | yes | disintegration; attainment; Wasserstein distance |
| 10.2 | OptimalTransport §3.1 | yes | yes | |
| 10.3 | OptimalTransport §3.1 | yes | yes | |
| 11.2 | OptimalTransport §§5.5, 5.6 | yes | yes | Brenier; uniqueness of potentials |

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2 bridge to `fDiv` | `h` sign-changing, `a ∈ ∂h(1)`; monotone and additive in `h` | `∫ (h − a(t−1))(dπ/dP) dP = ∫ h(dπ/dP) dP` as both masses are `1` | agrees | none |
| 2.3 duality, 2.2 bound | normalization; sources Lemma 2.1, 2.3 (pp. 7–8), Thm 3.4, 3.6 | oscillation `≤ 2M`; locators match | agrees | none |
| 2.4 uniqueness | item 1 proof; Yang–Zhang Thm 14, Props 16, 17 | `(φ⊕ψ−c) ≥ ε h'(1) − 2Δ_X > ε h'(0)`; pp. 12, 13, 14 | agrees | none |
| 5.6 rates (repaired) | `δ = ε^{1/(d+1)}`; unbounded cell now excluded | `(L + A/2) ε^{1/(d+1)}`; `d ε log(1/ε) + (L + log A) ε` | agrees; Lean has `IsBounded ∧ diam ≤ δ` | none |
| 5.7 quadratic cost | `m = ⌈2R√d/δ⌉`; `m = ⌈ε^{−1/(d+2)}⌉` | covariance `≤ δ²/4`; `(4dR² + 2^{d−1}) ε^{2/(d+2)}` | agrees | none |
| 8.1 potentials | Lean supremum over `L²` pairs; `q_ν` subtype infimum | `Γ` finite on `L²` (no junk `toReal`); `q_ν > 0` on compact support | agrees | none |
| 8.4 PL inequality (repaired) | source Thm 2.5, (13); Lean `γ` | `γ_ε` formula identical; denominator `q_ν(ε/(8L)) > 0` | agrees | none |
| 9.1, 9.4 smoothness | `(u, v)` second-order bound; `f_i = u_i/√a_i` | `−(1/ε)(‖u‖² + ‖v‖²)`, `L = 2/ε`; `2/(mε)`, `η ≤ mε/2` | agrees | none |
| 9.5 transform | sets with averages `1/4, 5/4, 1/2`; finite rule `G(v_s) < ε ≤ G(v_{s'})` | `T = (S_k + ε)/A_k − ε`; root lies in `(v_s, v_{s'}]`, `T = t(L_s)` | agrees | none |
| 9.6 semi-dual, `klFun` | `(h*)' = exp` | `T_j = −ε log Σ a_i e^{(f_i − C_ij)/ε}`; penalty term `ε(1 − 1) = 0` | agrees | none |
| 10.1 item 1 | Cauchy marginals, `c = |x|`, `π = π* = μ ⊗ ν`, `ρ = 1` | left `0`; right `12 · (⊤ − ⊤) = ⊥` | Lean false | R01 |
| 10.1 item 5 | `K ≡ ⊤`, `L Δ > 0`; factor for `q ≤ p` | right side `⊤`; `(a^q + b^q)^{1/q} ≤ 2^{1/q−1/p}(a^p + b^p)^{1/p}` | Lean empty; factor correct | R02 |
| 10.2–10.3 (repaired) | bounded `𝒳`, `𝒴`; source Thms 3.1, 4.1, 5.1, 6.1, Prop 6.3; `Δ̂` | suprema finite; `γ_ε ≤ γ_𝔇` for `ε ≥ ε₀`; `ζ − ζ' = [(h−c)₊ − (h'−c')₊]/ε + ζ'(ε'−ε)/ε` | agrees | none |
| 11.1 exact sparsity | two-point; `[0,1]`; transport polytope | `η* = 4`; `η* = 2`; `‖π* − a⊗b‖_w ≤ ‖c‖_w/ε` from `η = 2/ε` | agrees | none |
| 11.3 `δ_ST` | `ρ ≤ 1`; `C > 1`; `ε < δ_μ` | `rρ(√r) > ε ⇒ r > ε`; `Crρ(√(Cr)) > Cε`; `δ_ST ≤ (ε/δ_μ)^{2/(d+2)}` | agrees | none |
| 12.4 rates | quadratic; `klFun`; `N` atoms | `Var ρ ≤ 5M/ε`, `320 = 64·5`; `e^{5M/ε} − 1`; `∫ρ² ≤ N` | agrees | none |
| 12.6 tuning and instances | `ε_n = n^{−1/(1+θ)}`; `θ = 1/(d+1)`, `2/(d+2)` | `√128 = 8√2`; exponents `θ/(1+θ) = 1/(d+2)`, `2/(d+4)`; `M = 2R²` | agrees | none |

- Source locators checked against the text this round: 61 in 8 sources (linear programs paper 9, Blondel–Seguy–Rolet 3, PL paper 8, Di Marino–Gerolin 6, Eckstein–Nutz 7, Bayraktar–Eckstein–Zhang 10, Yang–Zhang 5, stability paper 13); all at the stated numbers and pages.
- Automatic checks: dependency check `depcheck: 178 roadmaps, 1064 edges, 0 problem(s)`; section check `sections: 0 finding(s)`; `Suggested.lean` elaborates with 203 `sorry` warnings and no error; `#check` of all 234 declarations succeeds.
- Counts in the description match the head: 29 definitions, 1 structure, 204 theorems, 203 with `sorry`; no file outside the folder is changed.
- Cross-roadmap citations resolved: 17 `*Needs:*` lines, on main for OptimalTransport and FirstOrderOptimization, in its open pull request for FDivergencesAndStatisticalInformation.
- Downstream use: existence and uniqueness (§§1.2–1.3), 6 clauses: Polish spaces → Mathlib; coupling, lower bound, cost → Tau Ceti; penalty → §0.2; lsc of cost → §1.3; lsc of penalty → §0.3; compactness → OptimalTransport §1.3.
- Downstream use: duality for bounded costs (§2.3), 5 clauses: dual value → §2.1; conjugate and `(h*)'` → §0.1; transform → §2.2; Mazur → Tau Ceti; uniqueness of `π*` → §1.2.
- Downstream use: PL inequality (§8.4), 6 clauses: (E) → hypotheses; potentials → §8.1; gradient → §8.2; Poincaré → §8.3; `δ_μ` → §8.1; `q_ν` → subtype infimum, positive by §8.1.
- Filed text: none found.

## Filed text

Filed text: none found.

## Not verifiable

- Bayraktar–Eckstein–Zhang, Yang–Zhang and the stability paper were read by OCR: the displayed inequality of Definition 3.1 and the factor in Theorem 3.3 of the first, the constant in Yang–Zhang's condition (25), and the displayed constants of the stability paper's Corollaries 3.3 and 4.2 and Theorems 4.1 and 5.1 are illegible there; statement numbers, pages and hypotheses were read.
- González-Sanz–Nutz–Stromme (arXiv:2606.25947v1) could not be read: the download did not finish in the time I had. The locators of §§12.2–12.4 into it (Proposition 3.1, Corollary 3.2 and the others) are unchecked; Layer 12 was checked for internal consistency and its constants recomputed.
- Wiesel–Xu was not read (outside the sample); §11.3 was checked for consistency only.

Automatic checks set aside as false positives: the check that every backticked name the README presents as its own is declared in `Suggested.lean` flagged `Matrix.hasGradientAt_entropicTransportValue`, which §3.4 cites as Tau Ceti's declaration and which exists at the pin in `TauCeti/Data/Matrix/EntropicTransport.lean`.

Overlap check: read OptimalTransport, EntropyMethodAndProductConcentration, OnlineConvexOptimization, ConvexAnalysisAndDuality, FirstOrderOptimization, FDivergencesAndStatisticalInformation, and searched the open roadmaps for regularized transport, Sinkhorn iterations and `f`-divergences; shared: the `f`-divergence of a superlinear function, owner FDivergencesAndStatisticalInformation, now cited and not restated; the signed cost of a coupling, owner OptimalTransport, with lemmas about it stated here (see the human reviewers' section).

Source independence: the passages at 61 locators compared with 8 sources, none shared in wording; the README has 127 page locators spread over more than twenty sources, and no single source supplies the organisation (Nutz supplies Layer 6 and parts of §§3.2 and 11.2 only, the reference list is unchanged since the previous review).

Research link: Layers 1–5 state the theory of divergence-regularized transport of Bayraktar–Eckstein–Zhang (2025) and Eckstein–Nutz (2024); Layers 6 and 8–11 that of Nutz (2025) and González-Sanz–Nutz with coauthors (2025–2026); README references and the texts read.

Scope: mainstream mathematics — Eckstein–Nutz (Math. Oper. Res. 49, 2024), Nutz (SIAM J. Math. Anal. 57, 2025), Bayraktar–Eckstein–Zhang (Bernoulli 31, 2025); the PL, stability and sample-complexity layers rest on arXiv preprints beside them; no cited author is the pull request's author; `metadata.toml` has `topic = "math.OC"` and `core = true`, which is right for optimal transport.

## Source issues

- **Error** in Di Marino–Gerolin (arXiv:2007.00976v1) at Theorem 3.4, p. 6: the source says the dual maximizer is unique up to the additive constant for every entropy; it should be claimed only under further conditions, as quadratic regularization of a two-point problem has an interval of maximizers; affects a stated result.
- **Error** in Di Marino–Gerolin (arXiv:2007.00976v1) at Proposition 3.8, the sentence after item (b), p. 7: the source says optimal couplings converge weakly to an optimal plan as the parameter tends to zero, for bounded costs; it should assume continuity or a recovery condition (the cost `1` off the diagonal of `[0,1]²` gives the product for every parameter); affects a stated result.

## For the human reviewers

- §§1.1 and 1.3 state lemmas about OptimalTransport's signed cost of a coupling in this roadmap; OptimalTransport is on main. The description asks whether they should move there.
- The supplier of §§0.2–0.3, FDivergencesAndStatisticalInformation, is an open pull request, not yet on main; the bridge to `fDiv` is therefore prose only, and this roadmap should merge after it.
- Layers 8–10 and 12 rest on 2026 arXiv preprints, read here by OCR where at all. The description lists the roadmap's own formulations without locator; I recomputed their constants (table), and no specialist has reviewed them.
