# Review of GowersUniformityNorms (pull request #3266 at f1c344a)

**Verdict:** needs changes

**Summary.** Changes are needed, for one sentence: the overview says that Gowers norms on an interval `{0, …, N − 1}` do not depend on the cyclic group the interval is placed in, which is false for small cyclic groups and contradicts the roadmap's own Check in 6.3; the layers state it correctly for `ZMod M` with `M ≥ 2N`. Every finding and correction of the previous review is repaired at this head, and no layer statement, Check or `Suggested.lean` declaration was found false: all were recomputed, and the new Green–Tao locators were read at the text. There are two small corrections (the comparison with Kravitz–Kuca–Leng's normalisation, one sentence of the description) and two format notes, none blocking. Two points are left for the human reviewers.

## R01 (P2) — The overview's claim that Gowers norms on an interval do not depend on the cyclic group is false without `M ≥ 2N`

A reader of the overview takes away that the relative norm of `f` on `{0, …, N − 1}` can be computed in any cyclic group containing a copy of the interval, including `ZMod N`. The Freiman-invariance bullet of the Summary (lines 34–36) ends "so that Gowers norms on an interval `{0, …, N − 1}` do not depend on the cyclic group it is placed in", with no condition on the group. Take `N = 2`, `k = 2`, `f = 1_{0}`. In `ℤ` the set `Q = {0, 1}` has 6 two-dimensional cubes (4 with `a = 0`, 4 with `b = 0`, 2 counted twice, none with `a, b ≠ 0`), one of which lies in `{0}`, so the fourth power of the relative norm is `1/6`. In `ZMod 2` the image of `Q` is the whole group, with 8 cubes, one in `{0}`: the value is `1/8`. The roadmap says so itself: the Check of 6.3 (lines 618–621) records that the reduction to `ZMod M` is a Freiman isomorphism for `M ≥ 2N` and fails for `M = N`, and the worked example (lines 726–727) states the comparison "for every `M ≥ 2N`".

The smallest change: end the bullet with "do not depend on the cyclic group `ZMod M`, `M ≥ 2N`, it is placed in".

## C01 — The box norm of 2.1 is Kravitz–Kuca–Leng's only up to the normalisation in `x`, and 7.1 is a case of their Lemma 6.1 only for finite `G`

Section 2.1 (lines 285–287) says the unfolded norm "is Kravitz–Kuca–Leng's box norm along multisets (their (20), §3.3) with the uniform measures on the multisets replaced by arbitrary directions", and 7.1 is headed "Theorem (Kravitz–Kuca–Leng, Lemma 6.1, with `B = G`)". The source works on a countable abelian group with the counting measure in `x` (KravitzKucaLeng2024 lines 752–755; the hypothesis of Lemma 6.1 is a sum over `x` bounded below by `δ|B|`, line 1903, for `f` supported on a finite set `B`). So its norm is this roadmap's only for finite `G`, after dividing by `|G|`, and `B = G` is available only then; an infinite countable group carries no invariant probability measure, and on a compact group such as the circle 7.1 is the analogue proved by the same argument, not a case of the lemma. Say in 2.1 that the sum over `x` is also replaced by the average against `μ`, and in 7.1 that the statement is Lemma 6.1 with `B = G` when `G` is finite and its analogue for a general measured group.

## C02 — The description credits Mathlib with Fourier analysis on compact abelian groups

The description says "The roadmap consumes AlmostPeriodicityAndBohrSets (#3191) and Mathlib's Fourier analysis on finite and compact abelian groups". At the head, the Mathlib contracts list characters of finite abelian groups only (`AddChar.card_eq`, `AddChar.expect_apply_eq_ite`, `AddChar.wInner_cWeight_eq_boole`, `AddChar.complexBasis`), and the compact Fourier transform, Parseval and the convolution identity of 4.2–4.3 come from AlmostPeriodicityAndBohrSets §5.1. The right text: "… consumes AlmostPeriodicityAndBohrSets (#3191) for Fourier analysis on compact abelian groups, and Mathlib's characters of finite abelian groups."

## N01 — Seven formulas sit in inline code spans that run over a line break

The spans at lines 73–74, 297–299, 412–413, 593–595, 629–631, 666–667 and 699–700 contain `_{…}` or `^{…}` and are broken across lines, so tools that read code spans line by line see TeX subscripts in prose. Re-wrap each span onto one line, or set the longer displays (2.2's inductive formula, 7.2's inequality, the mixture corollary of 7.3) as indented code blocks, as 7.1 and 7.3 already do for their main displays.

## N02 — `IsHaarDirection` is declared in `Suggested.lean` but no statement there uses it

The file keeps definitions that make a headline statable; no theorem of the file mentions `IsHaarDirection` (the Haar-direction formula of 2.3 is README prose only). Either state one result with it, or leave the definition to the README.

## Previous findings

- R01 of the previous review (uniqueness of the invariant probability measure re-planned): repaired. Layer 0.2 now reads "this is Mathlib's `MeasureTheory.measure_eq_sub_vadd` with `s = Set.univ`", the declaration `eq_of_isAddLeftInvariant` is gone from `Suggested.lean`, the owned list no longer has uniqueness, and the Mathlib contracts list the lemma.
- C01 (two consumers that do not consume): repaired. The overview names GowersInverseTheorem alone, and the downstream section says the other two "state nothing about Gowers norms".
- C02 (7.3 called a case of Proposition 6.2): repaired. Lines 690–694 now say it "is derived from Lemma 6.1 by the iteration scheme of the proof" and "is not a case of that proposition".
- C03 (three library pointers): repaired. `norm_inner_le_norm`, `MeasureTheory.integral_map` with `MeasurePreserving.map_eq`; the sentence on a Tau Ceti file not at the pin is removed.
- C04 (no locators outside Layers 2 and 7): repaired for the results it named; Green–Tao 2008 and 2010 locators were added and each was read at the text (table below).
- C05 (description's Layer 3 and 4 lines): repaired.
- C06 (three non-headline declarations): repaired. Two are removed; `boxNorm_tensor` is marked as a sanity check in its docstring and in the module docstring.
- N01 (names): repaired. Each section names in parentheses the theorem of `Suggested.lean` that states its result.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 0.2 measured groups, cube maps | `ZMod N`, `k = 2`; `ν = (δ₀+δ₁)/2` on `ZMod 3` | fibres `N²`; difference law `(1/2, 1/4, 1/4)`; `measure_eq_sub_vadd` elaborates at the pin | holds |
| 1.1 box inner product | `k = 0, 1`; source Definition B.1 | `∫F`; `‖∫F‖²`; source: finite sets, same vertex convention | holds |
| 1.2 inductive formula | `k = 0, 1`; finite `k = 2` | split gives `F(a,y) conj F(a',y)`; `𝔼_{y,y'} ‖𝔼_x F(x,y) conj F(x,y')‖²` | holds; (B.2) agrees |
| 1.3 Gowers–Cauchy–Schwarz (box) | `k = 0` (excluded), `k = 1` | `k = 0`: `‖∫F‖ ≤ Re∫F` fails, `1 ≤ k` present; `k = 1`: `‖∫F₀‖‖∫F₁‖` both sides | holds; Lemma B.2 |
| 1.4 cut norm, definiteness, Checks | vertex `e_j`; `F = (1,−1)`; `(−1)^{x+y}`; tensor | `conj(conj u_j) = u_j`; norm `0`; norm `1`, mean `0`; `∏(∫‖f_i‖^{2^{k−1}})^{2/2^k}` | holds; (B.7) equivalent |
| 2.1 directional norm | `k = 1`, `ν = μ`, `ν = δ₀` | `‖∫f‖²`; `‖f‖₂²`; source vertex rule `(1−ε)·h + ε·h'` matches | holds; C01 |
| 2.2 Gowers–Cauchy–Schwarz, inductive formula | last coordinate split; `k = 0` | `∏_{ω'} C^{‖ω'‖}[f(·+h) conj f(·+h')]`; Hölder weights `2^k · 2^{−k} = 1` | holds; Lemma 3.5(i), (ii) |
| 2.3 difference laws | `ZMod 6`, `{0,3}`, `{0,2,4}`; change of variables | sum `G`; `x + Σy⁰ + ω·(y¹−y⁰)`; `ν.neg = ν`, `ν∗ν = ν` | holds |
| 2.4 smoothing | `k = 1` in Fourier terms | multiplier `‖λ̂‖² ≤ 1` on each `‖ν̂‖²‖f̂‖²` | holds |
| 3.1 derivatives | two derivatives, `k = 2` | both orders `f(x) conj f(x+h) conj f(x+h') f(x+h+h')` | holds |
| 3.2 Gowers norm and its laws | `1_{0}`; character; `e(x²/N)`, `N` odd; `k = 0` | `N^{−(k+1)/2^k}`; `0` and `1`; `N^{−1/4}`, `1`; pullback at `k = 0`: `Re∫g` both sides | holds; (1.1), (1.2), (B.11), (B.12) |
| 3.3 dual function | definition unfolded | `conj(Df) = ∏_{ω≠0} C^{‖ω‖} f(x+ω·h)` | holds |
| 3.4 popularity, correlation identity | `X ∈ [0,1]`, `c = η^{2^{k+1}}/2` | `2c ≤ ∫X ≤ μS + c`; `Δ_h(f ū) = Δ_h f · conj Δ_h u` | holds |
| 3.5 Gowers ≤ directional | `λ_i = μ` | `ν_i ∗ μ = μ` | holds |
| 4.1 Fourier identity, inverse | `f = ψ₀`; `f = 1_A` | `1 = 1`; `E(A)/N³`; `Σ‖f̂‖⁴ ≤ max‖f̂‖² ‖f‖₂²` | holds; (2.4), Prop. 2.2 |
| 4.2 compact Fourier identity | supplier §5.1 at its head | `cft f ψ = ∫ f conj ψ`, Parseval and convolution identity present | holds |
| 4.3 definiteness | `k = 1` control; `f = 0` a.e. | `U¹` of a nontrivial character is `0`; `0^{2^{−k}} = 0` | holds for `k ≥ 2` |
| 4.4 coset bound | `ZMod 4 → ZMod 2`, `f = (−1)^x`, `k = 1` | coefficients sum to `1`; `0` before, `1/2` after | holds for `k ≥ 2` |
| Layer 5 von Neumann | `k = 2`; source hypothesis | `‖∫f₀‖‖∫f₁‖ ≤ ‖∫f₁‖`; source: `(N, (k−1)!) = 1`, functions into the disc | holds; Prop. 1.7 |
| 6.1–6.2 cubes, relative norms | `k = 0, 1`; `Q = {0,1,3}`; `Q = ∅` | `#Q`, `#Q²`; `9 + 9 − 3 = 15`; `0/0 = 0` both sides; factor `#cubes/card^{k+1}` | holds; (B.14) equivalent |
| 6.3 Freiman invariance, intervals | `k = 0, 1, 2`; `N = 2`, `f = 1_{0}` in `ℤ` and `ZMod 2` | faces determine `h_i = p_{e_i} − p_0`; `1/6` against `1/8` | layer holds; overview false, R01 |
| 7.1 one step | `s = 0` in Fourier terms | `(Σ c_ξ‖f̂‖²)² ≤ Σ c_ξ²‖f̂‖²`, `c_ξ = Σ_i w_i‖Ĥ_i(ξ)‖²`; dimension `2s + 1` | holds; C01 |
| 7.3 concatenation | `k = 1`; `k = 2` | `N = 2`, `C = 1`; directions `H_i, H_j, μ`, then two uses of `k = 1`, degree `3`, power `8` | holds |

- Source locators checked against the text: 22 (KravitzKucaLeng2024 lines 728–777, 1890–1973; Green–Tao 2010, arXiv v2, its text lines 2414–2463, 2537–2543, 2626–2701; Green–Tao 2008, arXiv v4, its text lines 184–227, 370–386, 732–765).
- Library declarations opened at the pin: 42 elaborated with `#check`, none missing; no Parseval identity for finite abelian groups in `Mathlib/Analysis/Fourier`, as 4.1 says; no Gowers or box norm in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: AlmostPeriodicityAndBohrSets §5.1 (open head); FourierAnalyticAdditiveCombinatorics 1.1–1.3 (open head); GowersInverseTheorem's citations of 3.2, 4.1, 5, 6.1–6.3 resolve here; ClassicalErgodicTheory, Regularity, BooleanFunctionAnalysis (main).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration of `TauCetiRoadmap/GowersUniformityNorms/Suggested.lean`: 26 `sorry` warnings and nothing else; no `set_option`, no sorried data, single `import Mathlib`.
- One-tactic probes: none of the 26 theorems closes by `simp` or by `rfl`.
- Elaborated types of the 44 declarations compared with the README: every theorem keeps its probability, invariance and integrability hypotheses; the binders missing from 12 definitions are measurability instances a definition does not need.
- No change outside the roadmap folder.

Overlap check: read GowersInverseTheorem, AlmostPeriodicityAndBohrSets, NilsequenceEquidistribution, NilmanifoldsAndNilsequences, PolynomialOrbitsAndCubeGroups, BooleanFunctionAnalysis; the compact Fourier transform and Parseval are owned by AlmostPeriodicityAndBohrSets §5.1 and cited; nothing else shared.

Source independence: 16 passages compared with 3 sources, none shared; largest share Green–Tao 2010, 9 of 22 locators; contents compared with its Appendix B: independent (Layers 1, 3 and 6 meet it in the order the dependency lines of 2.2, 3.2 and 6.3 force; Layers 0, 2, 4, 5 and 7 are not in it).

Research link: Layer 7 adapts Lemma 6.1 of Kravitz–Kuca–Leng (2024); Layers 3, 4 and 6 are the Gowers-norm prerequisites of the quasi-polynomial inverse theorem of Leng–Sah–Sawhney (2024), and Layers 1, 3, 5 state Appendix B of Green–Tao (2010) and Proposition 1.7 of Green–Tao (2008) in measure-theoretic form. Rests on the README's references and the three texts read.

## Not verifiable

- The displayed formulas of (20), (21), Lemma 3.5(i) and Lemma 6.1 in KravitzKucaLeng2024: the text was recognised by OCR and the displays are partly illegible; hypotheses, exponents and index sets were read from the surrounding lines.
- Gowers 2001 and 2007, Tao–Vu, Tao 2012, Kuca 2024, Tao–Ziegler 2016, Host–Kra 2005: the README gives no locator into them, so none was opened.
- The openai/math repository named under Provenance was not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** The Provenance section (README lines 843–861) says the roadmap was extracted from a Lean development partly derived from openai/math at `adc7f124` (Apache-2.0). That repository was not opened; `Suggested.lean` was not compared with it.
- **Scope.** Theorem 7.3 in its stated form (degree `2^k − 1`, bad-pair mass) appears in no cited text; it is derived here from Lemma 6.1 of arXiv:2407.08636v3, a preprint. The derivation was rechecked for `k = 1, 2`.
