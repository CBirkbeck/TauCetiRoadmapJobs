# Review of DeepLinearNetworks (pull request #6348 at f7fff18)

**Verdict:** accepted

**Summary.** Accepted: no finding. All nine targets were recomputed (routes, degenerate depths and widths, every Check) and their source locators read in the four arXiv texts; the Lean file elaborates with `sorry` as the only warning and agrees with the README statement by statement. There are two small corrections (the gradient-flow predicate is two-sided at the endpoints of the interval, and the scope does not say how it relates to Tau Ceti's metric gradient flows) and one format note, none blocking. Two points are left to the human reviewers (the venue of the sources, and licences of the prior formalisations named).

## C01 — The flow of 4.2 is differentiable from both sides at every point of `I`, so a flow on `[t₀, ∞)` balanced at its initial time is not an instance

In the Conventions ("Balance and flows") and in `IsGradientFlowOn` of `TauCetiRoadmap/DeepLinearNetworks/Suggested.lean`, each layer has a two-sided derivative (`HasDerivAt`) at every `t ∈ I`, and 4.2 asks for balance at some `t₀ ∈ I`. Arora–Cohen–Hazan's Theorem 1 is the initial-value form: balance at `t₀`, the equation for `t ≥ t₀`. With `I = [t₀, ∞)` the hypothesis of 4.2 demands that the curve extend differentiably to the left of `t₀` with the right derivative there, which a solution of the initial-value problem does not provide; with `I = (t₀, ∞)` the time `t₀` is no longer in `I`. So a user holding such a solution cannot apply 4.2 without re-proving the conservation law.

The statement as written is true; the one with derivatives within `I` is also true and contains it. The route goes through unchanged: the derivative of `Wᵢ₊₁ᵀWᵢ₊₁ − WᵢWᵢᵀ` within the convex set `I` vanishes, which is exactly the hypothesis of `Convex.is_const_of_fderivWithin_eq_zero`, and the product rule holds within `I`. The smallest change: "has derivative within `I`" in the convention and in the conclusion of 4.2 (`HasDerivWithinAt … I t` in both places of the Lean file). For open `I` nothing changes.

## C02 — The scope does not say how the roadmap's gradient flow relates to the gradient flows Tau Ceti already has

The roadmap introduces a gradient flow of a tuple (each layer has derivative minus its partial gradient). The pinned Tau Ceti has a gradient-flow library, `TauCeti/Analysis/GradientFlow/`, with `IsEVISolution` (`EVI/Basic.lean`) and `IsCurveOfMaximalSlope` (`MaximalSlope/Basic.lean`), and FirstOrderOptimization on main (its scope section) sends continuous-time gradient flows to OptimalTransport and to that library. A reader who meets `IsGradientFlowOn` cannot tell from "Scope and ownership" whether it is a second definition of an owned object. It is not: those are metric notions for extended-real functionals, and none of them is the pointwise equation `Ẇⱼ = −∇ⱼF` for a nonconvex differentiable `F` on a product with the supremum norm. One clause in the scope saying so (and that no comparison with the metric notions is claimed) would settle it.

## N01 — In 3.1 the exponent `2ℓ − 2` is negative at `ℓ = 0`

The prose bound `4ℓ(1 − τ)^(2ℓ−2) μ tr(EΣEᵀ)` reads `0 · 0^(−2)` at `ℓ = 0`, `τ = 1`, while the Lean statement uses the truncated natural exponent (value `0`, so the power is `1`). Both sides are `0` either way, as the route says; a clause "the exponent read as `0` when `ℓ = 0`" would make the two agree literally.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 local minima are critical (LvB Thm 3) | route with `d₀ ≤ d_L`; `d₀ = 0`; `L = 0`; bottleneck `d = (2,1,2)`, `c = [[1,4],[4,2]]`; `L = 3` zero tuple | `F(e₁e₁ᵀ) = 2`, least value over rank ≤ 1 is `1.000` (random descent); `F − 2 ≥ 2·10⁻⁵ > 0` on the 0.2-box; `∇f` entry `(2,2) = −4`; `F(t,t,t) = −t³`; `L = 0`: `∇f(1) = 1` | true; all three Checks true | none |
| 1.2 nondifferentiable counterexample (LvB Thm 2) | `f = |x| + (1−y)₊ − 1`, `w = (0,(1,0)ᵀ)`, box `1/4` | `F(w) = 0`, `f(0,1) = −1`; on the box `|x| ≥ 3|W₁|/4`, `|y| ≤ |W₁|/4`, `f = |x| − y ≥ 2|x|/3` | true; Lipschitz constant `√2 ≤ 2` | none |
| 2.1 full-rank critical points are global | `L = 0`; `d_L ≤ d₀` and `d₀ ≤ d_L` branches; `d = (1,1,1)`, `X = Y = 1` | expansion `L₀(Q) − L₀(W) = ⟨M, Q−W⟩ + ½‖(Q−W)X‖²`; `(0,0)`: rank `0`, value `½`; `ab = 1`: value `0` | true without data hypotheses | none |
| 2.2 no local maximum | `WX ≠ 0` (scaling); `WX = 0` (minimal `S`); `L = 0`, zero width, `X = 0`; `(t, −t)` | leading coefficient `½‖WX‖² > 0`; difference `½ε^(2|S|)‖C_S‖² − σε^|S|⟨C_S,Y⟩ > 0`; `½(t²+1)² > ½` | true; each hypothesis needed | none |
| 2.3 deficient rank is not a local minimum | `L = 0` (hypothesis empty); `d = (2,1,2)`, `X = Y = I`; `d = (1,1,1)`, `Y = 0` | `rank YXᵀ = rank WXXᵀ ≤ rank W`; `½‖e₁e₁ᵀ − I‖² = ½`; `F = ½(ab)²` | true; the summary's "saddle otherwise" follows (deficiency forces `L ≥ 1`, widths `≥ 1`, `X ≠ 0`) | none |
| 3.1 gradient domination (HM Thm 2.2, (2.3)) | `ℓ = 0`; `ℓ = 1`, `τ = 1`; `n = 0`; the three numerical Checks | `81/16`, gradients `27/4`, `729/8 ≥ 81/8`; `τ = 2`: gradients `0`, bound `8`; `τ = −½`: `1/8 < 9/8`; `ℓ = 1, τ = 1`: `4‖EΣ‖² ≥ 4μ tr(EΣEᵀ)` | true; `S` symmetric is forced by `PosSemidef` | N01 |
| 3.2 residual factorisation (HM App. A.1) | `ℓ = 0` (`γ = 0`, `R = I`); `n = 0`; `R = diag(4,1)`, `ℓ = 2`; `R = e³`, `ℓ = 1` | `|eˣ − 1| ≤ (e−1)|x|` on `[−1,1]`; `1 ≤ 3 log 4/2 = 2.08`; `e³ − 1 = 19.09 > 9` | true with `γ ≤ ℓ` | none |
| 4.1 Gram identities (ACH (23)–(24)) | `L = 0`; `i = 0`, `i = L`; `d = (1,2,1)`; unbalanced `(1,0)ᵀ,(2,0)`; `diag(1,0)` twice | induction `Pᵢᵀ(WᵢWᵢᵀ)ᵏPᵢ = Cⁱ⁺ᵏ`; `(c⁴)^(1/2) = c²`; `1 ≠ 2`; `P₀ᵀP₀ = I ≠ diag(1,0)`; `(0^L)^(0/L) = 1` | true for rectangular layers; exponents never negative | none |
| 4.2 end-to-end dynamics (ACH Thm 1) | `L = 0`; depth 2 with `diag(1,0)`, `G = [[0,1],[1,0]]`; depth 3 scalar | flow `−G`, formula `−([[0,1],[0,0]] + [[0,0],[1,0]]) = −G`, support projection gives `0`; `−3a⁴g` both sides | true; index shift `i ↦ i+1` between README and Lean correct | C01 |
| Definitions (`residualProduct`, `suffixProduct`, `IsLayerBalanced`, `partialGradient`) | order of factors; `S_L`; adjacent indices | list `[1+A_{ℓ−1},…,1+A₀]`; `suffixProduct` at last `= 1`, step `M * w i`; wrong order excluded by Check 4.2 depth 2 | intended objects | none |
| Scope: LinearAutoencodersAndPCA §2.3 | `L = 2`, `d = (n,p,n)`, `Y = X` | its loss `‖X − BAX‖²` is twice `squareLoss`; its hypotheses `p ≥ 1`, `X ≠ 0` give all widths `≥ 1` | stated as a special case, not restated | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | LinearAutoencodersAndPCA §2.3 | yes, on main | yes: no local maximum for `p ≥ 1`, `X ≠ 0`; local minima global | boundary citation, no `*Needs:*` edge |
| Scope and ownership | Neuromanifolds (scope) | yes, on main | yes: "optimisation" listed outside its scope | realised by `MLPSpec.linear`, `weightProduct` at the pin |
| Scope and ownership | UniversalApproximation, ReLUNetworkExpressivity | yes, on main | named as out-of-scope neighbours only | no statement used |

- Downstream use: 1.1 (taken from the Summary), 7 clauses: network → Tau Ceti `MLPSpec.linear`; end-to-end matrix → `endToEnd` over `MLPSpec.weightProduct`; loss → `networkLoss`; no bottleneck → hypothesis `hd`; local minimum → Mathlib `IsLocalMin` on the product topology; gradient → Mathlib `gradient` with Tau Ceti `Matrix.frobeniusInnerProductSpace`; differentiability → `DifferentiableAt`.
- Downstream use: 4.2 (taken from the Summary), 6 clauses: flow → `IsGradientFlowOn` (own, see C01); balance → `IsLayerBalanced`; interval → `Set.OrdConnected`; fractional powers → Mathlib `cfc` with the Hermitian-matrix instance; gradient → as above; derivative → `HasDerivAt`.
- Source locators checked against the text: 17 in 4 sources (LB17 lines 80–89, 161–172, 203, 303, 347, 460–503; YSJ17 lines 101, 126–129, 240–271, 622–680; HM16 lines 182–184, 209–219, 230–232, 255–258, 563–586; ACH18 lines 340–362, 1178, 1252–1260, 548), and LK17 line 102 for the scope sentence.
- Library declarations opened at the pin: 24 (Mathlib: `IsLocalMin`, `IsLocalMax`, `IsMinOn`, `IsLocalMin.hasFDerivAt_eq_zero`, `gradient`, `HasFDerivAt`, `HasDerivAt`, `Matrix.rank`, `rank_mul_le_left`, `rank_mul_le_right`, `ConvexOn`, `LipschitzWith`, `PosSemidef`, `PosDef`, `cfc`, `cfc_id`, `cfc_pow`, `cfc_comp`, `Matrix.IsHermitian.cfc_eq`, `Convex.is_const_of_fderivWithin_eq_zero`, `Set.OrdConnected.convex`, `frobeniusNormedAddCommGroup`; Tau Ceti: `MLPSpec.linear`, `weightProduct` with `_zero`, `_succ`, `Matrix.frobeniusInnerProductSpace`, `frobenius_real_inner_eq_sum_mul`), each in the file the README names.
- Cross-roadmap citations resolved: 4 (table above); no `*Needs:*` line cites another roadmap.
- Dependency check: `depcheck: 28 roadmaps, 113 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, 9 `sorry` warnings and nothing else; every binder is explicit in each signature (the only section variable is `L`), and the 18 elaborated types match the README statements.
- Padding probe: each of the 9 theorems tried with `first | simp | rfl | exact?`; none closes. All 9 README targets are stated in Lean; none is declared not statable.
- Duplication: no deep-linear, balance or layerwise-flow declaration in the pinned Tau Ceti (`TauCeti/Geometry/Neuromanifold/`, `TauCeti/Analysis/GradientFlow/`) or in another roadmap's `Suggested.lean`; no declaration name shared with another roadmap.
- The worker's automatic checks all passed on this head.

Overlap check: read EchoStatesAndRandomFeatures, NormalizationLayersAndScaleInvariance, UniversalApproximation, ParametricApproximationAndModelReduction (open), LinearAutoencodersAndPCA, ReLUNetworkExpressivity, RobustnessCertificates (main), and also FirstOrderOptimization and OptimalTransport; nothing shared (the two-layer autoencoder landscape stays with LinearAutoencodersAndPCA §2.3; metric gradient flows stay with OptimalTransport, see C02).

Source independence: 11 passages compared with 4 sources, none shared beyond formulas and the counterexample function of 1.2; largest share HM16, 6 of 17 locators; contents compared with HM16 (its §2 holds both results of Layer 3, in the opposite order; §§3–4 unused): independent.

Research link: the targets are the main theorems of Laurent–von Brecht (ICML 2018), Yun–Sra–Jadbabaie (ICLR 2018), Hardt–Ma (ICLR 2017) and Arora–Cohen–Hazan (ICML 2018) on the optimisation landscape and gradient dynamics of deep linear networks; rests on the README's references and the four texts read.

## Not verifiable

- The prior formalisations named in the scope: only `DeepLinearImbalance.lean` of formal-papers-2026 was opened (declaration names differ from this roadmap's); the other three repositories and all repository licences were not read.
- Published (proceedings) numbering of the four papers: only the arXiv versions the README cites were read.

## Source issues

- **Misprint** in HM16 at Appendix A.1, the displayed computation for positive semidefinite `R`: the source says the `ℓ`-th power of the conjugated diagonal matrix ends with the factor `U`; it should be the transpose of `U` as the last factor; affects nothing.

## For the human reviewers

- Scope: the four main sources are machine-learning conference papers (ICML 2018 twice, ICLR 2017, ICLR 2018), read as arXiv versions; `metadata.toml` gives the topic `math.OC`.
- Licence: the README calls three google-deepmind repositories Apache-2.0 and gives none for open-theory-org/open-theory; the one file opened carries a CC BY 4.0 notice for its paper. Nothing in `Suggested.lean` matches its declarations.
