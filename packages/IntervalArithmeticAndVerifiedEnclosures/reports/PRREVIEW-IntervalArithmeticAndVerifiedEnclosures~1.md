# Review of IntervalArithmeticAndVerifiedEnclosures (pull request #3255 at 3870e11)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the constructive Aubin–Nitsche bounds of 7.2, which the Summary lists among the headline results, can be stated at the pins but `Suggested.lean` does not state them. No stated result was found false: every theorem, Check and worked example was recomputed, and every locator into Rump's survey that could be read agrees with the text. There is one small correction (a page number) and one format note, neither blocking. The human reviewers are asked to look at the relation of `Suggested.lean` to the author's own lean-NASC formalisation and at two sources that could not be read.

## R01 (P2) — The constructive Aubin–Nitsche bounds are a headline of the Summary, are statable at the pins, and are absent from `Suggested.lean`

The Summary's last bullet lists "the constructive Aubin–Nitsche bounds for an orthogonal projection" among the headline results, and Scope and ownership lists them as owned here, but the acceptance file states nothing for them. Its module docstring (lines 39–45) explains the omission by saying the bounds "are the abstract Aubin–Nitsche lemma of GalerkinMethodsAndLagrangeFiniteElements §1.4 for the inner product of `X`". That is a proof route, not a reason the statement cannot be written: an implementer who finishes every `sorry` has then not been asked for the one result of 7.2 that carries the explicit constant `C` and `C²`.

The statement needs only Mathlib. The following elaborates against the pinned Mathlib with `sorry` as its only warning (hypotheses exactly those of the first bullet of 7.2, README lines 603–608):

    theorem norm_map_sub_starProjection_le {X Y : Type*} [NormedAddCommGroup X]
        [InnerProductSpace ℝ X] [NormedAddCommGroup Y] [InnerProductSpace ℝ Y] (J : X →L[ℝ] Y)
        (D : Submodule ℝ X) (A : D →ₗ[ℝ] Y) (hA : Function.Surjective A)
        (hAJ : ∀ (u : D) (v : X), inner ℝ (u : X) v = inner ℝ (A u) (J v))
        (V : Submodule ℝ X) [FiniteDimensional ℝ V] {C : ℝ} (hC : 0 ≤ C)
        (hP : ∀ v : D, ‖(v : X) - V.starProjection v‖ ≤ C * ‖A v‖) :
        (∀ v : X, ‖J (v - V.starProjection v)‖ ≤ C * ‖v - V.starProjection v‖) ∧
          ∀ v : D, ‖J ((v : X) - V.starProjection v)‖ ≤ C ^ 2 * ‖A v‖

The smallest change is to add this statement (under any name) to the Layer 7 section of `Suggested.lean`, give that name to the first bullet of 7.2, and drop the Aubin–Nitsche clause from the "not stated here" paragraph of the docstring. `0 ≤ C` must stay: with `D = 0`, `Y = 0`, `J = 0` and `C = −1` the hypothesis on `P` holds and the first conclusion reads `0 ≤ −‖v − Pv‖`.

## C01 — The inclusion `Mx ∈ CX` of 5.2 is cited to p. 326 of Rump, but the sentence is on p. 327

In the Inclusion bullet of 5.2 (line 390) the locator is `[R, p. 326]`. Page 326 carries the example (9.7); the statement that `Ax ∈ AX` for all `x ∈ X` is on the following page, just before (9.8) (author's copy of [R], line 1613, file page 41, printed page 327). The Check of the same section already cites both pages correctly. Write `[R, p. 327]` in the bullet.

## N01 — Plum's theorem has a second, openly readable locator in a source the roadmap already cites

Section 7.1 cites only the monograph [NPW], which is behind a paywall. Rump's survey states the same theorem as Theorem 16.1 (printed p. 417; conditions (16.6)–(16.9), (16.14), (16.15)), with the compact case and the contraction case and the same proof route. Adding `[R, Theorem 16.1, p. 417]` to the Sources line of 7.1 would let a reader check the dense-range and compact cases without the monograph.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 products, quotients | `[−1,2]·[−3,1]`; `[−2,−1]·[3,4]`; `[1,2]/[−1,1]` | corners `3,−1,−6,2` → `[−6,3]`; `[−8,−3]` vs wrong rule `[−6,−4]`; corner hull `[−2,2]` vs set `(−∞,−1]∪{0}∪[1,∞)` | true; `0 ∉ Y` needed | none |
| 2.1 expressions | `1/(x−x)` on `[0,1]`; constants; empty index type | enclosure `(−∞,−1]∪{0}∪[1,∞)`, eval `0`; box of empty family is one point, nonempty | definitions fix the object | none |
| 2.2 fundamental theorem | `x²−4x`, `x(x−4)`, `(x−2)²−4` on `[1,4]`; `x−x` | `[−15,12]`, `[−12,0]`, `[−4,0]` = range; `[−w,w]` vs `{0}` | true; nodup form holds without admissibility (junk values agree) | none |
| 3.1 linear overestimation | `x−x` on `[−r,r]`; `x²−4x` on sub-boxes of `[1,4]`; empty index type | width `4r = 2w`; `8w + 4w = 12w`; all enclosures singletons, norm `0` | true | none |
| 3.2 mean-value form | `x²` on `[−r,r]`; `x₁x₂` on `[−1,1]²`; `n = 0`; `L' < 0` | excess `3r² ≤ 16r²`; excess `2 ≤ 16`; both sides `0`; `L' < 0` forces zero widths | true; bound re-derived as `2nL'‖w‖²` | none |
| 4.1 rounding an interval | format `(2,3,−2,2)`; `[1.1,6.9]`; `[0,14]`; `z` real with `RD z = RU z` | 23 positive numbers, 47 in all, `Ω = 7`; `[1,7]`; `RU 14 = ⊤`; equality forces `z ∈ 𝔽` | true | none |
| 4.2 rounded evaluation | `1/3` in `(2,3,−2,2)`; `φ f S = ∅`; non-admissible expression | `[5/16, 3/8] ∋ 1/3`; hypothesis fails; both inclusions hold by induction without admissibility | true | none |
| 4.3 width bounds | `z = 1.1`, `9/8`, `1/32`; `[1,1.1]+[1,1.1]`; binary32 `1+2⁻²⁴` | `1/4 ≤ 0.275`; ratio `8/9`; `1/16 > 1/128`; `1/2 ≤ 0.2+1.05`; ratio `1/(1+2⁻²⁴)` | true; normal range needed | none |
| 5.1 norm and spectral tests | `A = [[4,1],[2,3]]` example; `n = 0`; `E = 0`; shifts on `ℓ²` | norms `0.08, 0.0593, 0.05`; errors `0.07, 0.0539, 0.05`; bounds `0.08, 0.0594, 0.0538`; `RA = I`, `A` not onto | true; finite dimension needed | none |
| 5.2 products, interior inclusion | `A = [[2,−1],[1,2]]`, `X = [2,3]×[1,3]`; `C = [[0,−2],[2,0]]`; `n = 0`; degenerate side | `AX = [1,5]×[4,9]`, `A⁻¹(4,8) = (3.2,2.4)`; `det C = 4`; empty spectrum, radius `0`; interior empty | true | C01 (page) |
| 5.3 verified linear systems | `A = [[3,1],[1,2]]`, `R = 1.001A⁻¹`; Rump's `1×1` example | `[0.1992,0.2007]×[0.3994,0.4009] ∋ (0.2,0.4)`; `−0.6·[−1,2] = [−1.2,0.6] ⊄ int X` | true; fixed point `y` gives `A(x̃+y) = b` | none |
| 6.1 univariate Newton | `x²−2` on `[1,2]`, `x̃ = 1.5`; `X = [a,a]`; `x²−1` on `[−2,2]` | `N = [1.375,1.4375] ∋ √2`; `N ⊆ X` forces `f(a) = 0`; two zeros, `0 ∈ D` | true | none |
| 6.2 mean value, Newton test | `n = 1`; `n = 0`; `f = 0`, `J = {0}` on `[0,1]²` | reduces to 6.1; box a point, `N = {x̃}`; `N = {x̃} ⊆ X` with every point a zero | true; nonsingular `J` needed | none |
| 6.3 Krawczyk | `x²−2`, `x̃ = 1.4142`, `X = ±10⁻³`; `f = 0`, `J = {0}`, `R = 1`; `[0,0]` side | `K = [1.2855, 1.4270]·10⁻⁵ ∋ 1.3562·10⁻⁵`; values fill `X`, not interior; interior empty | true; interior needed | none |
| 7.1 Plum, four forms | `u²−2`, `ω = 1.4`; `g = L't`; `α' = 2.83`; `K ≤ 0` in the dense-range lemma | `α ∈ [0.014359, 2.785641]`, `Kg(α) = 0.0103`; `2bL ≤ 1`; both `±√2` within `2.83`; `X = 0 = Y` | true; uniqueness via concavity of `t/K − G(t)` re-derived | N01 |
| 7.2 constants | `x(1−x)`; `e = x`; `sin πx`, `N = 1,2,4`; `x³`, `N = 1,3`; Aubin–Nitsche `N = 2`; `C = −1` | `1/30 ≤ 0.03377`; `1/3 > 0.1013`; `4.9348 = 4.9348`, `0.9348 ≤ 1.2337`, `0.2485 ≤ 0.3084`; `0.8 ≤ 1.2159`, `0.1086 ≤ 0.1351`; `0.1509 ≤ 0.1768`; fails | true; `0 ≤ C` needed | R01 |

- Source locators checked against the text: 21 into [R] (Theorem 1.1; (4.1)–(4.2); (5.4), (5.5)–(5.9), (5.14)–(5.17); Theorem 6.2 and its iterate; Theorem 8.1; (9.7)–(9.8); Theorem 10.2; Lemma 10.5; Theorem 10.6, (10.14), the `1×1` example; Theorem 10.8; Tables 11.1–11.2, (11.10); (13.1), Theorems 13.1–13.3), 20 agree, 1 page slip (C01). Plum's theorem cross-checked against [R, Theorem 16.1].
- Printed pages of [R] were taken as file page + 286 in the author's copy; first and last pages match 287 and 449.
- Library declarations opened at the pins: `TauCeti.integral_norm_sub_average_sq_le` (Analysis/Fourier/Wirtinger.lean:253), `NormedRing.norm_inverse_one_sub_le` (Analysis/Normed/Ring/Units.lean:54, bound `‖1‖ − 1 + (1 − ‖x‖)⁻¹`, consistent with the `E = 0` remark of 5.1), `TauCeti.brouwerFixedPoint_compactConvex_continuousOn` (AlgebraicTopology/Singular/BrouwerFixedPoint.lean:140), `ContinuousLinearMap.index_one_add_eq_zero`; Mathlib's `Mul (NonemptyInterval α)` (Algebra/Order/Interval/Basic.lean:132) needs `MulLeftMono`, so it gives no product on `NonemptyInterval ℝ`. Schauder's theorem is absent at the pin and present on Tau Ceti's main, as the README says.
- Cross-roadmap citations resolved: 13 (FloatingPointArithmetic §§1.1, 1.2, 2.1, 3.2; GalerkinMethodsAndLagrangeFiniteElements §§1.4, 6.3; NewtonAndQuasiNewtonMethods §2.1; ComputationalNumberTheory §§4.1–4.6; EffectiveDiophantineMethods §0.1; FiniteAffineBoundTightening Layer 1; Isoperimetry Layer 3; NewtonTypeMethodsAndAlgorithmicDifferentiation §§1.1, 2.3; ConditioningAndPerturbation §§1.1–1.2). The twelve copied floating-point definitions agree with the FloatingPointArithmetic head apart from the added "verbatim copy" docstring sentence.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (34). One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 34 closes. `coe_add` and `coe_sub` are proved and marked as checks.
- Signatures: all 68 elaborated types compared with the README statements; `IsCompactMap` drops the two `NormedSpace` binders, which its body does not use; nothing changed.
- Automatic checks: all passed on this head; no change outside the folder.

Overlap check: read FloatingPointArithmetic, NewtonTypeMethodsAndAlgorithmicDifferentiation, ParabolicAndSpectralGalerkinMethods, EigenvalueApproximationAndAdaptiveFiniteElements; formats and roundings are owned by FloatingPointArithmetic (copied here, cited), the abstract Aubin–Nitsche lemma by GalerkinMethodsAndLagrangeFiniteElements §1.4 (cited); nothing else shared. No other roadmap, open or on main, states the interval Newton or Krawczyk tests, Plum's theorem, Wirtinger's inequality with zero end values or the constant `h/π`.

Source independence: 21 passages compared with 1 source ([R]), none shared; largest share [R], 45 of 92 locators; contents compared with [R]: independent (Layer 1 ↔ §5, Layer 2 ↔ §§5, 8, Layer 3 ↔ §11, Layer 4 ↔ §§4–5, Layer 5 ↔ §§1, 9, 10, Layer 6 ↔ §§6, 13, Layer 7 outside [R] §§1–14; neither one to one nor in order). [M] and [NPW] could not be read.

Research link: Layers 5–6 are the verification theorems of Rump's 2010 Acta Numerica survey (Theorems 10.6, 13.2, 13.3); Layer 7 is Plum's existence theorem, used for computer-assisted proofs for elliptic boundary value problems (Nakao, Plum and Watanabe 2019; [R] §16). Rests on the README and on [R] as read.

## Not verifiable

- Every locator into [M] (Muller et al., Handbook, 2nd ed., Chapter 12: Definitions 12.2–12.3, (12.1), Theorem 12.1, §12.3.1, §12.4.1 p. 469): the book resolves only to a paywalled publisher page and no restatement is cached. The statements of 4.3 that rest on it alone were checked by computation only.
- Every locator into [NPW] (Theorem 6.2, Remark 6.3, Theorem 6.4, Definition 12.3, Theorems 12.6–12.7, Lemma 1.1, Theorem 1.5 and the pages): paywalled. The local-uniqueness and remainder forms of 7.1 and all of 7.2 were checked by proof and computation only; the existence forms agree with [R, Theorem 16.1].
- The Check of 2.2 cites [R, §8.1, pp. 320–321]: printed page 320 is a replaced correction page whose text did not extract; the three intervals were recomputed and Theorem 8.1 on p. 321 was read.
- The publisher's pagination of [R] was not seen directly; the replaced correction pages of the author's copy carry running heads that disagree with one another.
- Ownership against open pull requests was checked through the roadmap search over all open heads; only 37 sibling checkouts were available as files, and none of those is near this subject.

## Source issues

- **Gap** in [R] at Theorem 13.2, printed p. 374: the source says the interval Newton test holds for a differentiable map, while its proof integrates the Jacobian and uses continuity of the averaged Jacobian; it should assume continuous differentiability; affects the proof.
- **Gap** in [R] at Theorem 10.2, printed p. 339: the source says the residual bound holds for some matrix norm while applying the same norm symbol to vectors; it should ask for a vector norm compatible with the matrix norm; affects a stated result.

## For the human reviewers

- Licence/reuse: `Suggested.lean` shares names and shapes with the author's own public lean-NASC, `NASC/VerifiedComputation.lean` (Apache-2.0 per the README): `IntervalExpr`, `eval`, `enclosure`, `Admissible`, `LipschitzOnEnclosures`, `exists_enclosure_width_le`, `intervalMatrix`.
- Not read: [M] and [NPW] (47 of 92 locators) are paywalled; wording and arrangement were compared with [R] only (README lines 796–803).
