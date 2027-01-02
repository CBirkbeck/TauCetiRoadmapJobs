<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/50448#issuecomment-8309851519 -->
Review (claude) of 5e1cdb8

Verdict: needs_changes

**Source independence:** 14 passages compared with 2 sources and a 7-word scan of 18 cached texts, none shared; largest share OAI26AHPI, 23 of 36 locators; contents compared with OAI26AHPI §§6.1–6.6: independent.

**Research link:** 2.8(c) is Theorem 6.4 of OpenAI, *Artin holomorphy and positive interpolation* (2026 preprint), which applies it to zeros of Artin L-functions (its Corollary 6.5) and builds the contour formula on Hermite (1878) and Berenstein–Taylor (1979). Rests on OAI26AHPI §6, which I read, and the README's Summary.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headline 2.8(c) is carried only by the unrefereed OpenAI collection (manuscript Theorem 6.4; `positive_hermite_interpolation` in P1/Padding.lean, both read), which meets the published-mathematics test. Field: complex and harmonic analysis. The sources' author is OpenAI; none is the design's author. It serves the collection's Artin-zero application.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Summary's function `q = E φ_b(· − X)` does not satisfy `q ≥ e^{−b|x|}`; the normalising factor `e^{b(1+σ)}` is missing

   A reader who takes the fourth headline ingredient from the Summary (line 25) gets a false inequality, and it is the inequality the whole positivity argument rests on. Since `φ_b(u) = e^{−b√(1+u²)} ≤ e^{−b}` for every `u`, one has `E φ_b(0 − X) ≤ e^{−b} < 1 = e^{−b·0}` for every random variable `X`: the stated bound fails at `x = 0` always. With no nodes (`X = 0`) the Summary's `q` is `φ_b` itself and `φ_b(0) = e^{−b}`.

   The layers have it right: 2.5(b) proves `E φ_b(x − X) ≥ e^{−b|x|}·e^{−b(1+σ)}` and the route of 2.5(d) puts `q = e^{b(1+σ)}·A`, which at `X = 0`, `x = 0` gives `e^b·e^{−b} = 1`, with equality (the third Check of 2.5). The smallest change is in the Summary only: "gives a function `q`, a positive multiple of `E φ_b(· − X)`, with `q ≥ e^{−b|x|}` …" (or write the factor `e^{b(1+σ)}`, `σ² = Σ d_i²`).

2. **F02** (P2) The section planned for ProbabilisticAndMetricNumberTheoryPartII restates, in Laplace coordinates, the inversion theorem of MellinTransformOnWeightedSpaces §3.2

   Two roadmaps would state one theorem. MellinTransformOnWeightedSpaces §3.2, on main, states for `F` holomorphic on `a < Re s < b`, decaying uniformly on closed substrips and integrable on vertical lines: `mellinInv c F x` does not depend on `c`, `|mellinInv c F x| ≤ (2π)⁻¹ x^{−σ} ∫|F(σ + τi)| dτ` for every `σ` in the strip, and the Mellin transform of `mellinInv c F` converges absolutely to `F(s)` on the strip. ProbabilisticAndMetricNumberTheoryPartII §2.5 (its Mellin bullet, `u = e^t`) turns each of these into a statement about the two-sided transform. The planned section (the entry under "From TauCetiRoadmap.ProbabilisticAndMetricNumberTheoryPartII", lines 932–955, and the plan's `gaps` entry) concludes, among other things, `g(x) = mellinInv σ F (e^x)` for every `|σ| < b`, the bound at `l = 0`, and `∫ e^{zx} g(x) dx = F(z)` with absolute convergence: these three are §3.2 with `(a, b) = (−b, b)` read through that bullet. I checked it on `F = e^{z²}`: §3.2 gives `mellinInv σ F (e^x) = e^{−x²/4}/(2√π)` for every `σ` and Mellin transform `e^{s²}`, which are the two Checks the planned section lists. The README says as much ("also the instance in t = e^x of MellinTransformOnWeightedSpaces §3.2, a comparison only inside that section"), and 1.4 already carries MellinTransformOnWeightedSpaces §3.2 on its `*Needs:*` line, although neither route written in 1.4 uses it.

   What no roadmap states is the rest: that `g` is `C^k`, the formula for `g^{(l)}`, and `sup e^{b|x|}|g^{(l)}(x)| ≤ A_k/(2π)` for `l ≤ k` (I found no inverse-side derivative statement in MellinTransformOnWeightedSpaces Layers 1–3 or 8, nor in the pinned `TauCeti/Analysis/MellinInversion.lean`). The smallest change a design can make: narrow the `gaps` entry and the README's entry to that derivative statement, and let 1.4(b) take line independence and the transform identity from MellinTransformOnWeightedSpaces §3.2 through ProbabilisticAndMetricNumberTheoryPartII §2.5, as its `*Needs:*` line already says. Two homes are possible and the choice is the author's: the end of MellinTransformOnWeightedSpaces Layer 3, where the new section can cite §3.2 directly (that roadmap already consumes ProbabilisticAndMetricNumberTheoryPartII §2.5, so no cycle arises, and the statement reads as `(x d/dx)^l mellinInv c F = mellinInv c ((−s)^l F)` with its bound); or the filed home, Layer 2 of ProbabilisticAndMetricNumberTheoryPartII, with conclusions limited to the regularity and the weighted bounds, the line shift being a step of its route through the pinned `TauCeti.mellinInv_eq_mellinInv_add_sum_residue_of_norm_le`. Either way the instance `F = e^{z²}` is then served by §3.2 for the identity and by the new section for `‖F^∨‖_{b,k}`.

3. **F03** (P2) The planned section is stated on a symmetric strip with this roadmap's kernel, not in the generality of the supplier's own sections

   An addition must read as part of its supplier. ProbabilisticAndMetricNumberTheoryPartII §2.5 treats `f : ℝ → V` (`V` a complex Banach space), the kernel `e^{−st}` (`HasLaplace f s z volume`; its first Check is `e^{−sc}/s` for `1_{[c,∞)}`) and an arbitrary strip `a < Re s < b`. The planned section takes scalar `F`, the strip `|Re z| < b`, the base line `Re z = 0`, and writes its conclusion `∫ e^{zx} g(x) dx = F(z)`, which in the supplier's notation is the transform at `−z`. These are the special case this roadmap needs. An instance the planned section does not cover although both §2.5 and MellinTransformOnWeightedSpaces §3.2 do: `F(s) = e^{s²}/s` on `0 < Re s < 1`, which is holomorphic there, integrable on every vertical line and uniformly decaying, but has a pole at `0`, so no strip `|Re z| < b` lies in its domain. An instance it covers poorly: `F(s) = e^{s²}/(s + 2)` on `Re s > −2`, where the symmetric statement gives the weight `e^{2|x|}` on both sides and loses the faster decay on one side.

   The smallest change: plan the statement for a strip `a < Re s < b` and a base line `c ∈ (a, b)`, in the sign convention of the supplier, with the conclusion for every `σ ∈ (a, b)` (`e^{∓σt}‖g^{(l)}(t)‖ ≤ (2π)⁻¹ ∫ max(1, |σ + iy|)^k ‖F(σ + iy)‖ dy` in the supplier's sign), for values in a complex Banach space where the cited lemmas allow it (`TauCeti.norm_mellinInv_le` and `TauCeti.mellin_mellinInv_eq` are stated for a normed space `E`; the line-shift lemma is scalar). Then 1.4(b) is the case `(a, b) = (−b, b)`, `c = 0`, `s = −z`, and the bound `A_k ≤ 2·e^{kb + (k+1)²/2}·W(t)^k·N` of the route of 1.4 is unchanged.

**Summary.** The design needs changes: three findings, all P2. The mathematics of the eight sections survived recomputation (the table below), the filed text is carried without departure, and every cited library name exists at the pins. The findings are one false sentence in the Summary (the positive majorant is stated without its normalising factor) and two defects of the section planned for ProbabilisticAndMetricNumberTheoryPartII: it restates what MellinTransformOnWeightedSpaces §3.2 already states on main, and it is planned on a symmetric strip in this roadmap's sign convention rather than in the supplier's generality. There are three small corrections and three format notes, none blocking.

## C01 — Section 1.4 gives two routes, and its `*Needs:*` line carries the inputs of both and one item neither uses

The route of 1.4 (lines 362–376) first derives (b) from the planned supplier section and then says "the same conclusions also follow directly", by differentiation under the integral, a line shift, Fourier inversion and the identity theorem. The `*Needs:*` line lists the inputs of both (`hasDerivAt_integral_of_dominated_loc_of_deriv_le` and `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq` belong to the second only) and MellinTransformOnWeightedSpaces §3.2, which neither written route invokes. An implementer cannot tell which items block the section. Keep one route on the `*Needs:*` line (after R02, the one through MellinTransformOnWeightedSpaces §3.2 and the new section) and leave the direct argument as a remark outside it.

## C02 — The explicit constants of 1.2 and 2.5(d) stand in front of a manuscript locator that does not contain them

In 1.2 (lines 209–211) the sentence "every natural `M > max(2c_h, 2c_w·κ·D)` works" ends with "(OAI26AHPI, Lemma 6.8 and Definition 6.9, p. 25)", and in 2.5(d) (lines 474–475) the formulas for `H` and `C_k` end with "(OAI26AHPI, Lemma 6.7, p. 24)". Lemma 6.8 says only that `M` and the implied constant depend on `a, b, D` (OAI26AHPI line 1341), and Lemma 6.7 only that `H` depends on `b, D` (line 1286). The explicit values are in the formal library: the proof of `choose_boxes` in P1/Interpolation/Contours.lean and of `exists_majorant` in P1/Interpolation/Majorant.lean, which I read and which agree with the README (`max (C*2) (wallCost a b * (kernelC * D) * 2)`; `H = b*c + 9*x*T`, `C k = 1 + ‖φ_b‖·2·exp(b(1+c) + 9x²T)`). Put the manuscript locator after the existence statement and name the library proof for the constants, as the Locators line of 1.2 already does.

## C03 — Hermite's letter to Borchardt is named in 1.3 but has no entry under References or in the manifest

Line 290 attributes the error formula to "Hermite's letter to Borchardt" through the manuscript. The manuscript's reference is C. Hermite, *Sur la formule d'interpolation de Lagrange*, J. Reine Angew. Math. 84 (1878), 70–79, cited at pp. 70–71 (OAI26AHPI lines 1365 and 1803). A reader cannot find the work from the README. Add it to References and to the manifest as cited through the manuscript (as was done for Berenstein and Taylor), or name only the manuscript.

## N01 — The title lower-cases proper names

"positive hermite interpolation" and "the blaschke product" in the title; the base writes "positive Hermite interpolation".

## N02 — "The family" and "added clauses" describe how the text was made

In Conventions, "The family cites this roadmap's sections as §1–§8", "Added clauses take the next free letter" and "the status the family gives it" refer to a process a reader does not know; "the family" is not defined. Say what the numbering is (sections 1.1–1.4 and 2.5–2.8, numbered continuously) and what the statuses mean.

## N03 — The `*Needs:*` line of 1.3 carries a remark and a comparison-only declaration

"`Polynomial.ordinaryHermiteJet_bijective` (the polynomial instance after (e))" is used by the illustration of the polynomial case only, not by a statement or route of 1.3; it would sit with the other comparisons in the paragraph after the line.

## Verified sound

**Principles.** No route-specific shortcut, no re-planned roadmap (the base's scope leaves Theorem 6.4 and everything it needs to this part; this part states none of the base's sections), no algorithm, no Lean file at this stage. Supply runs one way: the dependency check reports no UPWARD or CYCLE line.

**Sources (step 2): all eight sampled targets checked against OAI26AHPI at the cited places.** The printed page numbers are the running heads of the text.

- 1.1: the product (6.5) is at the foot of p. 24 and the paragraph after it on p. 25 (lines 1324–1337): `R = 4(b + 1)`, pairing of opposite nodes giving `(z² + γ²)/((z + R)² + γ²)`, `|U| ≤ 1`, Cauchy's estimate. Supports (a)–(c); the normalising constants `ε_y` are the library's, as the README says.
- 1.2: Lemma 6.8 and Definition 6.9, p. 25 (lines 1338–1357): heights in `[n, n + 1/2]`, `|U|⁻¹ ≪ r_n^M` on the boundary, `M` depending on `a, b, D`; clusters. Supported (for the explicit `M` see C02).
- 1.3: Lemma 6.10 and the function `V_n`, pp. 25–26 (lines 1361–1379); Hermite and Berenstein–Taylor are cited there as the README reports (`[6, p. 132, (44)]`). Supported.
- 1.4: proof of Lemma 6.10, p. 26 (lines 1380–1388): the Gaussian bound, the shift to `Re z = ±b`, Fourier inversion and analyticity. Supported.
- 2.5: Lemma 6.7 and its proof, p. 24 (lines 1284–1319): the series with steps `π/(2γ)`, `σ² ≪ D(1 + δ⁻²)`, Fatou, the factor `cosh(πz/(2γ))^{m_γ}`, `φ_b`, Jensen, scaling by `e^{b(1+σ)}`. Supported.
- 2.6: Definition 6.9 with (6.6), Lemma 6.10 with (6.7), and `p_n`, pp. 25–26 (lines 1358–1394). Supported.
- 2.7: Lemma 6.11, p. 26, its proof pp. 26–27 (`b = B + 4 + 8aC`, `L_n = A + (M + 5) log r_n`, `k = ⌈M + 2 + (a + B)C(M + 5)⌉`, lines 1403–1472), Remark 6.12, p. 28 (exponent `(1 + (a + B)C)H/δ`, line 1503). Supported.
- 2.8: Theorem 6.4 with (6.3), (6.4), p. 23 (lines 1223–1236: `0 < a < B`, closed `E`, `C ≥ 1` from Definition 6.3, finite nonempty `J` from §6.1); proof pp. 27–28. Supported; the differences are the ones the Comparison section lists.
- Formal library: every declaration name on the eight Locators lines (113 names in 11 files) was found in the named file by script. I read `positive_hermite_interpolation` (P1/Padding.lean): `0 < a`, `a < B`, `1 ≤ C`, `0 < D`, constants before the data, even `m`, `LogSparse`, `ZeroGap`, `Room E T C`, arbitrary label type; it is 2.8(c) clause for clause.

**Adversarial table** (values computed by me, by hand unless a script is named).

| statement | instance | computed | result |
| --- | --- | --- | --- |
| Conventions, transform sign | `f = 1_{[0,∞)}e^{−x}`; `τ_1 f` | `∫₀^∞ e^{(z−1)x}dx = 1/(1 − z)`; `∫₁^∞ e^{zx}e^{−(x−1)}dx = e^z/(1 − z)` | holds |
| Conventions, inverse sign | `F = e^{z²+z}` | `F^∨(x) = e^{−(x−1)²/4}/(2√π)`: `0.28209` at `1`, `0.10378` at `−1` | holds |
| 1.1(a) `ε_y ε_{−y} = 1` | `y = 2`, `R = 4`; `y = 0` | `ε_2 = −(2−2i)²/8 = i`, `ε_{−2} = −i`, product `1`; `ε_0² = 1` | holds |
| 1.1(a) half-plane form | `ζ = i(z + R/2)`, `λ_y = −y + iR/2` | `ζ − λ_y = i(z − iy)`, `ζ − conj λ_y = i(z − iy + R)`; `λ_y = i` needs `R = 2 < 4` | holds; library's exceptional case never occurs |
| 1.1(b) first bullet | `b = 0`, `Re z = −2` | `Re(z − iy + R) = 2`; `2·max(2, t) ≥ 2 + t` | holds, sharp at `b = 0` |
| 1.1(b) `|β_y| ≤ 1` | `R + 2Re z` on `|Re z| ≤ b + 2` | between `2b ≥ 0` and `6b + 8 ≤ 2R = 8b + 8` | holds |
| 1.1(b) last bullet | identity `β_y − 1` | numerator·`(R/2 + iy)` `= −R(z − iy) − R(R/2 + iy) = −R(z + R/2)` | holds |
| 1.1(c), single node | `m = 1` at `0`, `b = 0` | `B = z/(z+4)`, `|B(1)| = 1/5`, `B′(0) = 1/4`, `ΔB = 4/((z+4)(w+4))`, `≤ 4/9` | holds |
| 1.1 Check, divergence | nodes at `n ≥ 1`, `z = 0` | factor `(n² − inR)/(R² + n²)`, argument `−arctan(R/n)`, sum `∼ −R log N` | holds |
| 1.2 step 1 | `|x| ≥ 1`; `0 < |x| < 1` | `2R²/x² ≤ 18R²/W(x)²`; `log(1 + 2R²) ≤ 2R² ≤ 18R²/9` | holds |
| 1.2 horizontal sides | `d = 1/2` | `(36R² + 64·I_0)κD·log W(j)`, `log W(n+1) ≤ 2 log W(n)`: exponent `2c_h` | holds |
| 1.2 vertical sides | `W(t)/max(a/2, |t|)` | `≤ 1 + 4/a` in both cases; `W(n + 3/2) ≤ W(n)²` since `W² − W − 3/2 ≥ 1/2` | holds, exponent `2c_wκD` |
| 1.2 Check | `a = b = D = 1` | `36·64 + 128 = 2432`; `c_w = 2·64·25 = 3200`; `6400κ ≈ 174 265.6 > 4864κ` | holds |
| 1.3(b) | `c_cl` | `|Re(w − z)| ≤ a/2 + b ≤ 2(b+1)`; `(Im z − n)² ≤ 2(Im z − Im w)² + 8`; perimeter `≤ 2a + 3 ≤ 2b + 4` | holds |
| 1.3(c), (d) | `B = 1`; `B = w²`, `F = e^w` | `ΔB = 0`, `H = 0`, `r = F`; `H = 1 + z`, `r = −(1 + z)/z²`, `−Br = 1 + z` | holds |
| 1.3(e) | `z` outside `V` | `cauchyIntegralFormula_nullHomologous` needs only `z ∉ trace C`; gives `2πi·0·F(z)` | holds |
| 1.4(b) | `F = e^{z²}`; bound | `‖F^∨‖_{b,0} = e^{b²}/(2√π)` at `|x| = 2b`; `|z| ≤ W(t)e^{b+s}`, `(k+1)s − s²/2 ≤ (k+1)²/2` | holds |
| Layer 1 Example | `a = b = 1`, node at `0`, `h_0 = 1/4` | `|B| ≥ (1/4)/(33/4) = 1/33 ≥ 2⁻⁶`; double node `1/1089 ≥ 2⁻¹¹`; node in `Q_{−1}` | holds |
| 2.5(a) | `I = ∅`; `d = (1, 1)` | `X = 0`, product `1`; `E|X| = 1 ≤ √2`, `E e^X = cosh²1 = 2.3811 ≤ e` | holds |
| 2.5(b) Young, convolution | `ν = 0`; `ν = δ_c` | `A = 0`; `A = τ_c φ`, `p_{w,k}(A) ≤ w(c)p_{w,k}(φ)`, `Â = e^{cz}φ̂` | holds |
| 2.5(b) lower bound | Summary's form at `x = 0` | `E φ_b(−X) ≤ e^{−b} < 1` | Summary false: R01 |
| 2.5(d) constants | `y ≥ δ`; `b = D = 1` | `(π/2)(1 + 2/y) ≤ (3π/2)(1 + 1/δ)`; `W(y)² log cosh(x/y) ≤ 9(|x|/δ + x²)`; `Θ = 18.874`, `c = 20.47`, `H = 287.3` | holds |
| 2.5(d) step | `m(±1) = 1` | `cos(π/2) = 0`; step `π/y` gives `cos π = −1` | holds |
| 2.6(a) peak bound | `b′ = a/2` | `2/(a − a/2) = 4/a`; `W(n) ≤ |Im z| + 7/2 ≤ 2W(Im z)`; `1/cosh(ax)`: `√2π/a ≈ 4.443/a ≤ 8/a` | holds |
| 2.6(c) | `N_n` | `‖v_n‖_{b,0} ≤ e^{1/2}c_cl W(n)^M e^{a|u_n|}peak_n(f) = N_n` | holds |
| 2.7(b) exponents | `l = j + k`; `l = max(0, j−1)` | `(a+B)C(M+5) + M − k ≤ −2`; `−L_n + (M+1)log W = −A − 4 log W` | holds (second with room) |
| 2.7(b) choice of `b` | `a = B = C = 1` | `b = 13`: `2 − 3 = −1`; `b = 5`: `2 − 1 = 1` | holds |
| 2.7(c) | `S_0 e^{−1−2S_0}` | maximum `e^{−2}/2 = 0.0677` at `S_0 = 1/2` | holds |
| 2.8(a) | `S ≡ 1/2`; `S_0 = 1/2, S_j = 1` | `e_j = 2`; `e_1 = 3`, `e_2 = 4`; induction `u_{j+1,0} + S_{j+1}e_j u_{j,0} ≤ e_{j+1}u_{j+1,0}` | holds |
| 2.8(c) offsets | `m(0) = 1`, `f = −φ` | `c_0 = ∫P + ∫φ > 0` | holds |
| 2.8 Check, gap | nodes `±δ`, `B = 1` | `(1/2)e^{π/(2δ)}`: `2.405`, `11.57`, `3.3·10⁶` | holds |
| 2.8(d) | `m* = max(m, m(−·))` | `W(−u−1) ≤ 3 + |u| ≤ (3/2)W(u)`, `log(3/2) < log 2 ≤ log W(u)`: constant `3D` | holds |
| planned supplier section | `F = e^{z²}`; `F = e^{s²}/s` on `0 < Re s < 1` | §3.2 already gives both Checks; no symmetric strip exists | R02, R03 |

**Library at the pins.** All 56 names in the Mathlib and Tau Ceti supplier contracts were found in the named files (script), and I read the statements the routes lean on: `TauCeti.upperHalfPlaneBlaschkeFactor` (constant `‖l² + 1‖/(l² + 1)`, or `1` at `l = i`) and the four product theorems with their standing hypotheses `0 < Im a_i` and `Summable (Im a_i/(1 + ‖a_i‖²))`, in `TauCeti/Analysis/Complex/UpperHalfPlane/BlaschkeProduct.lean`; `TauCeti.Contour.rectangle_boundary_integral_eq_residues` (four-edge, counterclockwise, continuity on the closed rectangle minus `P`); `TauCeti.Contour.Cycle.cauchyIntegralFormula_nullHomologous`, `differentiableOn_integral_div_sub` (any `f : ℂ → ℂ`), `IsNullHomologous`; `TauCeti.mellinInv_eq_mellinInv_add_sum_residue_of_norm_le` (scalar `f`, `σ₀ ≤ σ₁`, which is why the README's `min(0, σ)`, `max(0, σ)` is right) and `TauCeti.mellin_mellinInv_eq`.

**Duplication audit.** By object, on main and at the open heads: no roadmap states a Blaschke product of imaginary nodes on a strip with lower bounds on rectangles, the corkscrew condition (owned by the base), Hermite's formula with a divided difference of a holomorphic `B` (RungePhenomenonAndLebesgueConstants §3.1 has the polynomial Cauchy-kernel case, SplinesAndMultiresolution the Hermite–Genocchi integral), the Rademacher series theorem with the `cosh` product over a countable set (SeriesOfIndependentRandomVariables §3.4 is the almost sure criterion over ℕ; AlmostPeriodicityAndBohrSets has a finite Riesz-product bound), or the weighted Young inequality for a function and a measure. The one overlap is R02. The overlap report lists nothing dropped, nothing defined only by an open revision, no second copy.

Overlap check: read MellinTransformOnWeightedSpaces, MellinBarnesIntegralsMeijerGAndFoxH, AnalyticNumberTheoryPartIII, NevanlinnaPickInterpolation (the third list is empty); shared: transform-side inversion on a strip, owner MellinTransformOnWeightedSpaces §3.2 (R02); nothing else shared.

**Supplier order.** Dependency check:

```
candidate: PositiveHermiteInterpolationPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 158 roadmaps, 1112 edges, 0 problem(s)
```

Section check: 17 lines, all of one form, and nothing else:

```
UNRESOLVED: TauCetiRoadmap/PositiveHermiteInterpolationPartII/README.md:<163, 231, 378, 519, 604, 662, 737>: PositiveHermiteInterpolation §1.<1–4>: no roadmap has that name
sections: 17 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The base is a board package whose design is submitted and not yet accepted. I read that design and resolved every cited clause in it: §1.1(a) spaces and seminorms, (b) `p_{w,k}`, the translation bound `e^{|a||t|}`, monotonicity in `a` and the support rule used for the tails, (c) the plateau with independent widths, (d) the bound `(2 + |z|)^k|f̂_j(z)| ≤ (2/(a − b))3^k‖f‖_{a,k}`, the translation, conjugation and linearity rules and Fourier inversion on the imaginary axis, (e) normal summability; §1.2(a), (b) with `κ = 16 Σ log W(n)/W(n)²`; §1.3(a), (b); §1.4(a)–(d), with (d) stated for even `m` and families normally summable in `𝓔_b`, as 2.6(b)(4) uses it. Its list of consumers names this roadmap and its scope leaves Theorem 6.4 here. The other citations resolve on main: ProbabilisticAndMetricNumberTheoryPartII §2.5 and its "Layer 2: Transfer operators and convergent transforms" (last section 2.5); MellinTransformOnWeightedSpaces §3.2; DiracScatteringAndNonlinearFourierTransform §7.1 (the factor `b_λ` and the constants `|ζ² + 1|/(ζ² + 1)`); SeriesOfIndependentRandomVariables §3.4; and the comparisons ConformalMappingPartII §§3.1–3.2, RungePhenomenonAndLebesgueConstants §3.1, ArithmeticInterpolationDeterminants §1.1.

The planned addition: its supplier is on main, the plan's `section` is a layer that supplier has, the README lists it under that supplier as a section the package adds, and 1.4 cites it by layer and description. It fails two points of the rule for such entries (R02, R03).

**Completeness.** Every section has hypotheses, a route, a `*Needs:*` line, locators and Checks; the 28 Checks were each recomputed or read against the statements and none is vacuous (each names the wrong variant it excludes: the unnormalised product, clockwise orientation, the kernel `e^{+iyx}`, the step `π/y`, integer heights, a smaller `b`). The layers are the roadmap's own: the manuscript treats the majorant (its §6.3) before the clusters (§6.4), the roadmap after; within each layer the order is forced by the needs lines (1.2 needs 1.1; 1.3 needs 1.1 and 1.2; 2.6 needs 1.1–1.4 and 2.5; 2.7 needs 2.6; 2.8 needs 2.7).

Downstream use: 2.8(c) (the statement the filed text and the base's Summary name), 9 clauses: parameters and order of constants → Conventions; even multiplicity function → Conventions; logarithmic sparsity and gap → PositiveHermiteInterpolation §1.2(a); corkscrew condition at `T` → PositiveHermiteInterpolation §1.3(a); `f` bounded in `𝓔_a` and the seminorms → PositiveHermiteInterpolation §1.1(a); `P` bounded in `𝓔_B`, nonnegative, zero off `E` → 2.7(a); derivatives of transforms at `iγ` → PositiveHermiteInterpolation §1.1(a), (d) and Mathlib `iteratedDeriv`; offsets `c_l` → PositiveHermiteInterpolation §1.4(c); the bound (5) → 2.8(b) with the translates of PositiveHermiteInterpolation §1.1(a).
Downstream use: 2.8(d), the same clauses with `0 < a ≤ B`, `C > 0` and no evenness → 2.8(b) and the route of (d).
There is no Lean file at the design stage, so no statement was elaborated.

**Copyright.** Compared the eight sampled statements and six route passages (1.1 holomorphy, 1.2 steps 2–4, 2.5(d), 2.7(b), 2.8(a), the gap Check) with the manuscript, and ran a 7-word comparison of the whole README against the manuscript and the 17 cached files of the formal library. The longest shared run outside formulas and the title of a cited paper is 8 words (the Summary's clause on the transform of `q` against Lemma 6.7, OAI26AHPI line 1285), a statement the mathematics fixes.

Source independence: 14 passages compared with 2 sources and a 7-word scan of 18 cached texts, none shared; largest share OAI26AHPI, 23 of 36 locators; contents compared with OAI26AHPI §§6.1–6.6: independent.

Research link: 2.8(c) is Theorem 6.4 of OpenAI, *Artin holomorphy and positive interpolation* (2026 preprint), which applies it to zeros of Artin L-functions (its Corollary 6.5) and builds the contour formula on Hermite (1878) and Berenstein–Taylor (1979). Rests on OAI26AHPI §6, which I read, and the README's Summary.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headline 2.8(c) is carried only by the unrefereed OpenAI collection (manuscript Theorem 6.4; `positive_hermite_interpolation` in P1/Padding.lean, both read), which meets the published-mathematics test. Field: complex and harmonic analysis. The sources' author is OpenAI; none is the design's author. It serves the collection's Artin-zero application.

Filed text: 9 numbered sections and the 5 opening paragraphs compared, with the fields on motivation and sources; departures: none. The filed addition is carried as filed (as a new section at the end of Layer 2 of the filed supplier); R02 and R03 are raised on it under the rules for planned additions, not as departures. What the design adds (1.3(e), 2.8(d), the Checks, the sign witnesses) is in the table above.

## Not verifiable

- Berenstein and Taylor, p. 132, (44): paywalled and recorded as uncertified; I checked only that the manuscript cites that place (OAI26AHPI line 1368). Whether it states the formula of 1.3(d) in this generality is unread; the README calls 1.3(d) a known result and writes its route, which I checked.
- The end-goal roadmap named in the Summary, LeadingTermsOfLFunctionsOfAbelianVarieties, is on neither main, an open pull request nor the board, so the chain to it could not be read; the Summary takes the name from the filed text.
- The base's design is a submission under review: the clauses above were read at its present head and may move.
- Automatic checks set aside as false positives: none. The 17 UNRESOLVED lines are true of main today and are not something this design can change; they are reported to the human reviewers.

## Source issues

- none

## For the human reviewers

- Order. All 17 citations of PositiveHermiteInterpolation resolve only in that roadmap's submitted, not yet accepted, board design; this design can enter the merge order only after it.
- Scope. The headline theorem's only sources are the OpenAI collection's manuscript and Lean library (machine-written, unrefereed); in scope by the maintainers' decision 1, as the `Scope:` line says.
- Licence. The filed text records both sources as Apache-2.0 with the copyright placeholder unfilled; `sources.toml` classes them as author pages.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5e1cdb8e20cf97843874f884097858c758334bac", "job": "REV-DESIGN-PositiveHermiteInterpolationPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
