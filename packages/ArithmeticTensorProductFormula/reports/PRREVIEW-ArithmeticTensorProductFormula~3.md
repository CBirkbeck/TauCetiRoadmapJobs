# Review of ArithmeticTensorProductFormula (pull request #7719 at f8019b2)
**Verdict:** accepted

**Summary.** Accepted: a full review of the folder found no statement that is false, unsupported or unowned. The two T1 statements that go beyond the source library, the Gaussian formula 1.2(c) and the hinge determination 11.5(7), were checked step by step and hold as stated, and the density bound 12.1 and the constant of 13.1 were recomputed. There are no small corrections and one format note, not blocking. Two points are left for the human reviewers: the licence of the unpublished source repository, and `Suggested.lean` definitions that follow that repository's declarations.

## N01 — ArithmeticTensorPrices §8.6 is added by two open pull requests

This pull request adds ArithmeticTensorPrices §8.6 (archimedean local prices), which 2.5 cites, and pull request #8262 (ArithmeticTensorProductFormulaPartIX) adds a different section under the same id (Hölder's inequality for soft maxima). The second to merge renumbers its addition and its citations; the description's shared-folder order puts this pull request first, so nothing changes here.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2(c) Gaussian formula (`firstIntrinsicVolume_eq_sqrt_two_pi_mul_integral_sup'`) | d = 1, 2, 3; S = {0}; S = {e}; S = {e, 2e} | c_d = 2√π·Γ((d+1)/2)/Γ(d/2) = 2, π, 4 = √(2π)·chi mean; {0}: 0 = 0; {e}: 0 = 0; {e, 2e}: 1 = √(2π)·E[g + g⁺] | holds | none |
| 1.2(c) far point (`tendsto_firstIntrinsicVolume_insert_smul_sub`) | S = {(0,0),(1,0)}, e = (0,1), J = 10; S = {0} | half perimeter 10.524938, minus J → 1/2 = W(S)/2; {0}: J − J = 0 = 0/2; identity max(Jg, Y) = Jg + (Y − Jg)⁺ checked | holds | none |
| 1.3 laws of w (sampled) | triangle 3-4-5; {x, −x}; S = {0, e} | w = 6, sum bound 7; 2‖x‖ = 2‖x‖; √(2π)·0.398942 = 1 | holds; matches WidthRules and width_triangle | none |
| 1.4 width on Site (sampled) | ball radius R; S = ∅ | √(2π)·2√(2/π) = 4, V₁(ball) = 4R; ∅: 0 ≤ 10R; library has 10, README derives 10 from 4 | holds | none |
| 2.1 c_C = λ/2 | ℂ, e₁ + e₂, Hadamard | law (5): p + c_C·ln 2; laws (3),(4): p + λ·ln √2; equal iff c_C = λ/2 | holds | none |
| 2.3 prices (sampled) | entry size at W = 0; cut price wire; X = ∅ | soft₀ = max on disjoint supports; wire g·ln q = W_A·ln q (equality in law 6); ∅: −∞ | holds; six laws match library `Price` | none |
| 2.4(d) (`isPrice_iff_isLocalPrice`) | A = 3·diag(1,3) at |·|₃; 𝔽₂ with flag on; dim 0 tensor | ‖A‖_op = 1/3; ½ against 0 shows flag needed; both sides ⊥ | holds; restated `IsLocalPrice` equals the supplier's | none |
| 2.5(e) (`isPrice_iff_isArchLocalPrice`) | T = (3,4), ℓ² size | soft_(λ/2)(λ ln 3, λ ln 4) = λ ln 5; width 0 would give λ ln 4 | holds | none |
| 4.4 relocation, convexity, translation (sampled) | cut price wire moved; translation route θ → 0 | cost ln q = W_A·ln q; (1−θ)f + e combination, relocation cost θ‖f(a)‖·ln → 0 | holds; matches score_move, score_convex, score_joint, score_transl | none |
| 4.5 bounds, local matrices, expansions (sampled) | a = 0 in (l); entry size in (i) | 0 = 0·H; charge‖T‖ independent of view | holds; matches score_bound, score_mv, score_expand, score_hom | none |
| 4.6 limit (sampled) | cut price, copies, s = (0,1) | a₁ = 1, a₂ = 2, a₃ = 3.098612, a₁₀/10 = 1.1807, limit ln(1+e) = 1.313262 | holds; Fekete with a₀ = 0 | none |
| 5.1 generators (sampled) | wire_a, collapse | fields and operations compared with library Gen, shift, move, left, rows, prod, restrict, wire | agree | none |
| 5.3 volume per row | identity wire, J = 100, r‖a‖ = 1, two rows | (√10001 − 100)·ln 2 = 0.003466 → 0; (J + c_C) matches library `vol` | holds | none |
| 7.2 labels, faces, comparison (sampled) | one class | bound |R|·10·unit·ln 1 = 0; hypotheses compared with total_split, vol_face, vol_gets, total_gets | agree | none |
| 7.5 tagged sums | two one-row wires, s₀ = {a} | formula (|r|‖a‖/2)·2 ln 2; direct: 2·(|r|‖a‖/2)·ln 2 | equal | none |
| 8.1 fees (sampled) | wire, d rows; J = 0 control | (J + c_C)·ln d; at J = 0 Lean reading gives false 1 ≤ 0, J > 0 required as in fee_concat | holds | none |
| 8.2 fees of partitions (sampled) | one class | φ_J = −(J+c_C)·ln|R|, M = v_P, error 0: reduces to 7.1(a) | holds; matches fee_lower, fee_upper | none |
| 9.1 Bose density (sampled) | r = 1; r → 0; q = 2 | closed form 0.317084 = series; expansion 1/(πr⁴) − 1/(240π); β₂(0⁺) = 15/(240π) = 0.019894 | holds | none |
| 9.5(f) (`integral_hinge_boseMeasure`) | q = 0, a = 1; q ≥ 1 general a; u = 0; q = 1 | projected density Σ n·e^(−n|t|); hinge Σ e^(−na)/n = ln Z₀(a) = 0.458675; capped: ln((1−e^(−qa))/(1−e^(−a))) = ln Z_q(a); 0 = 0; B₁ = 0, ln 1 = 0 | holds | none |
| 9.5(h) (`integral_boseMeasure_of_homogeneous`) | f = ⟨e,x⟩⁺; f = x₁²/‖x‖, q = 2 | 4·ln q/(2√(2/π)) = √(2π)·ln q; (4/3) ln 2 = 0.924196 both sides | holds | none |
| 10.2 matching and routes (sampled) | cover clause on {0,1}² cut to {00,11} | P̂(F) = 0, P̂(G) ≥ ln 2: per-point clause needed; clauses equal library MatchFeatures, Routes (shade = −λ ln|c| = ω) | holds | none |
| 11.1 test profiles (sampled) | [c]·[d] | additivity gives [c + d]; objects equal library run, Bell, bell, eval, cash, via, through, send | agree | none |
| 11.5(6) (`eq_boseMeasure_zero_of_integral_hinge_eq`) | integrability in a | ∫₀^∞ ‖x‖·ln Z₀(a/‖x‖) da = ‖x‖²·π²/6; matches library `unique` | holds | none |
| 11.5(7) (`measure_eq_of_integral_hinge_eq`) | μ + δ₀; ν = e^(−k)/k on the line; ν = k^(−5/2) on (1,∞) | second difference of ψ: e^(iy)(1 − cos z); f(1,1) = 0.148496; 4/3 with ∫f da = ∞; cover of H ∖ {0} by rational multiples checked | holds | none |
| 12.1 (`boseDensity_bound`) | d = 1, p = 0; p₁ < 0 control | cone 0.628760, ideal 0.159155, left side 0.651011; bound 32·e²·7!/(2π) = 189666.0; each of steps 1–6 rederived | holds | none |
| 13.1 (`exists_abs_volumePerRow_switch_sub_le`) | a = b = 0; one row; constants | both (−s)⁺; one row error 0; ∫(1+‖p‖)^(−4) = π, ρ = 16e²·7! = 595853.5, C = 2383470.9 | consistent | none |
| Junk values of `scoredPriceReal`, `soft`, `opNorm` | no real member; unbounded; empty X; w = 0 | real sSup 0 = real value of ⊥; empty family ⊥; 0/0 = 0; maximum | consistent with Conventions | none |

Supplier citations of the sections (all new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LowRankRandomizedAndTensorApproximation §3.1 | yes, main | yes | unscaled width, 0 at the empty set |
| 1.2, 1.3 | SpectralPointsOfPlacedTensors §8.1 | yes, open head | yes | W = c_d·∫ h_S dσ for d ≥ 1; laws of W |
| 1.2, 1.4, 9.5 | StandardDistributions §10.4 | yes, main | yes | chi mean √2·Γ((k+1)/2)/Γ(k/2) |
| 1.2, 9.2 | StandardDistributions §12.1 | yes, main | yes | direction independent of radius |
| 2.2, 2.4, 2.5 | SpectralPointsOfPlacedTensors §§1.1, 1.3 | yes, open head | yes | grouping, placed tensors |
| 2.3, 2.5, 7.4 | ArithmeticTensorPrices §8.1 | yes, main | yes | soft maxima in bits |
| 2.4 | ArithmeticTensorPrices §§8.3–8.5 | yes, main | yes | flexible, local, geometric prices |
| 2.3, 2.5, 4.3 | ArithmeticTensorPrices §8.4 | yes, main | yes | width functions, cut prices |
| 2.4, 4.3, 4.4 | ArithmeticTensorPrices §9.2 | yes, main | yes | sum bound, labels, moving a leg |
| 4.1 | ArithmeticTensorPrices §9.1 | yes, main | yes | simple tensors |
| 2.5 | ArithmeticTensorPrices §8.6 | yes, this pull request | yes | six laws, any absolute value |
| 7.4 | ArithmeticTensorPrices §8.7 | yes, this pull request | yes | (a), (b) in bits, I nonempty |
| 2.4, 4.4 | ArithmeticTensorPricesPartII §§1.1, 1.2 | yes, open head | yes | 1.2(a) on normed spaces with W = norm on pairs |
| 4.3 | LargeDeviations §6.1 | yes, main | yes | method of types |
| 4.6 | SubadditiveAndMultiplicativeErgodicTheorems §1.1 | yes, main | yes | Fekete; Mathlib's bounded version suffices |
| 7.4, 7.5 | OnlineConvexOptimization §3.2 | yes, main | yes | minimum −ln|ι| at η = 0 |
| 9.1, 9.5 | StandardDistributions §1.3 | yes, main | yes | geometric law, cgf |
| 9.2 | MeanWidthAndCauchyFormulas §3.4 | yes, this pull request | yes | every finite-dimensional space |

- Source locators checked against the text: 14 manuscript locators (Definitions 3.4, 3.55–3.57, 3.60, 3.61, 3.149, 3.151, 3.153, Lemmas 3.150, 3.152, Proposition 3.154, Theorem 3.27, Section 3.10; printed pages agree) and 13 library files (T/Defs, WidthAPI, ScoreAPI, Generator, VolAPI, FeeAPI, Prism/Therm, Kernel, FeatureAPI, Bell, Root/Unique, Wire/Radial, T/Core/Shift), covering all 15 sampled targets.
- Library width uses: in the library's T/Score and T/Core files the only width lemmas used are width_nonneg, width_singleton, width_pair (Joint.lean) and width_isometry (Core/Shift.lean, imported by no Score file), which bears out the Layer 4 statement that the rules use the width through three properties and the pair identity.
- Library declarations opened at the pin: 14 Mathlib (among them `Measure.ext_of_charFun`, `Subadditive.tendsto_lim`, `integral_fun_norm_addHaar`, `riesz_extension`, `RealRMK.rieszMeasure`, `Real.pow_div_factorial_le_exp`, `integrable_one_add_norm`) and 11 Tau Ceti (among them `TauCeti.intrinsicVolume`, which is 0 for index 1 in dimension 0, `Matrix.kroneckerPi`, `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure`); all exist.
- Cross-roadmap citations resolved: 18 rows above, plus RadonTransform §6.1 (open, n = 3 gives 2π·∫ r·f₀(r) dr), AsymptoticExpansions §§5.2 and 5.9, PressureLawsAndTaggedPackets §1.2, and the clause labels by which ArithmeticTensorProductFormulaPartII cites this roadmap (2.2(b), 2.3(c), 2.4(d), 3.1(a), 9.3(b),(c), 9.5(f),(g), 11.5(6)).
- Automatic checks: all passed at this head; dependency check `depcheck: 103 roadmaps, 468 edges, 0 problem(s)`; section check `0 finding(s)`, with SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII read at their open heads. Elaboration: `sorry` the only warning (10 declarations). One-tactic probe (`rfl`, `simp`, `infer_instance`) closes none of the 10 theorems. Elaborated types of all 60 declarations compared with the README; the three flagged `[Field K]` binders are on restated definitions whose types do not need them.
- Downstream use: two-wire estimate, 8 clauses: nonarchimedean tariff → 2.1; price on Site at w → 2.3 with 1.3; switch → 13.1 with 5.1, 5.2; volume per row → 5.3, existence 7.1(a); Gaussian call price → Mathlib `gaussianReal`; constant → 12.1 and 13.1; stated in `Suggested.lean`. Downstream use: hinge determination used by ArithmeticTensorProductFormulaPartII §2.1, 5 clauses: B₀ → 9.1; hinge integrals → 9.5(f),(g); s-finiteness, no mass at 0, integrability in a → 11.5(6),(7); stated in `Suggested.lean`. Downstream use: dictionary 2.4(d) used by ArithmeticTensorProductFormulaPartII §3.2, 4 clauses: price → 2.3; local price → ArithmeticTensorPrices §8.4; dense layouts → 2.2; |·|^λ → 2.1; stated in `Suggested.lean`.
- Overlap check: read ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartIX, ArithmeticTensorPrices; nothing shared: Part II cites 2.2–2.4, 9.1–9.5 and 11.5 and restates `boseDensity`, `boseMeasure` in its own namespace; no other roadmap states the Gaussian formula 1.2(c) or the hinge determination 11.5(7).
- Filed text: none found.

Source independence: 9 passages compared with 2 sources (1.1, 2.3, 3.3, 4.6, 5.3, 11.5, 13.1 against OAI26RHE; 12.1, 2.3 against OAI26lib), none shared; largest share OAI26lib, 49 of 49 locator lines (OAI26RHE on 20); contents compared with OAI26RHE: independent (masks at Definitions 3.55–3.61 precede scores at 3.149 there, the reverse here); the layer order is forced by the Needs lines of 13.1, 11.7, 10.3 and 7.1.

Research link: the README and OAI26RHE Chapter 3: the layers are the tensor-price vocabulary and the two-wire estimate (Proposition 3.154) behind the arithmetic tensor product formula (Theorem 3.5) of OpenAI's 2026 preprint on the Riemann hypothesis for elliptic curves; the Gaussian formula 1.2(c) is the classical Gaussian form of mean width.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets the published-mathematics, personal-mathematics and fit tests for OAI26RHE and OAI26lib (OpenAI, unrefereed; no author matches CBirkbeck); the field is mathematics. 11.5(7) generalises the library's theorem on Site; a maintainer has decided that this pull request is in scope.

## Filed text

Filed text: none found.

## Not verifiable

- The proofs inside the library beneath the T2 routes (Layers 4, 6–8, 9.3–9.5, 10, 11.6, 11.7, 13.1) were read at the level of statements only; the library was not built.
- "OAI26lib has no counterpart" (4.6) and "the manuscript has no counterpart" (12.1): absence was not searched exhaustively.

## Source issues

- none

## For the human reviewers

- Licence: both sources are the unpublished repository openai/math (preprint and Lean library, commit 25d68c0); its licence was not read.
- Licence: `width`, `Tariff`, `IsBox`, `scoredPriceReal`, `hub`, `cloud` and `volumePerRow` in `TauCetiRoadmap/ArithmeticTensorProductFormula/Suggested.lean` follow openai/math `lean/OAI/NumberTheory/HeckeWeil/T/Defs.lean` and `Generator.lean` (`IsBox` has the body of `Box`).
