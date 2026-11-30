# Review of GowersUniformityNorms (pull request #3266 at a9b1e5d)

**Verdict:** needs changes

**Summary.** Changes are needed, for one missing hypothesis: the new statement `dirBoxNorm_pow_of_isHaarDirection` (the Haar-direction formula of 2.3) is false at `k = 0`, where its left side is the real part of `∫ f` and its right side is `∫ f`; it needs `1 ≤ k`, as the neighbouring theorems have. The previous finding (the overview's claim about cyclic groups) and both previous small corrections are repaired, and the other changed passages were recomputed and hold. There are no small corrections and two format notes, neither blocking. The two points left for the human reviewers stand.

## R01 (P2) — The Haar-direction formula of 2.3 is false for `k = 0`: it needs `k ≥ 1`

An implementer cannot prove `dirBoxNorm_pow_of_isHaarDirection` as stated, and anyone who uses it at `k = 0` derives a contradiction. The statement (`Suggested.lean`, lines 153–160) quantifies over every `k : ℕ`, and the bullet of 2.3 that it formalises (README lines 321–323, "if every `ν_i` is a Haar direction, then `dirBoxNorm μ ν f ^ 2^k = ∫_x ∫_h ∏_ω conjPow ω (f (x + ω·h)) …`") sits under "Fix … `k : ℕ`" with no lower bound, unlike 2.2, which opens "For `k ≥ 1`".

At `k = 0` the cube has one vertex, of weight `0`, the hypotheses on `ν` are vacuous and `Measure.pi ν` is a point mass, so `dirBoxInner μ ν (fun _ ↦ f) = ∫ f dμ` and `dirBoxNorm μ ν f = (∫ f dμ).re ^ 1`. The left side is `Re ∫ f`, the right side is `∫ f`. For `G` the trivial group, `μ` its point mass and `f = i`: left `0`, right `i`. This was confirmed in Lean on a copy of the file: instantiating the theorem at `G = Unit`, `k = 0`, `μ = Measure.dirac ()`, `f = fun _ ↦ Complex.I`, then unfolding the definitions with `simp` and taking imaginary parts, proves `False`. For `k ≥ 1` the statement holds: the inner product of a constant family is real and non-negative (1.2), a Haar direction satisfies `ν.neg = ν`, and after the shift `x ↦ x − Σ h_i` the vertex is `x + ω·(h' − h)` with `h'_i − h_i` of law `ν_i ∗ (ν_i).neg = ν_i`; for `k = 1` both sides are `‖f‖₂²` at `ν = δ₀` and `‖∫ f‖²` at `ν = μ`.

The smallest change: add `(hk : 1 ≤ k)` to the theorem, as `norm_dirBoxInner_le` and `dirBoxNorm_conv_le` have, and begin the bullet of 2.3 "for `k ≥ 1`, if every `ν_i` is a Haar direction, then …". (Stating the formula for `dirBoxInner μ ν fun _ ↦ f`, without the root and the power, would also be true for every `k`.)

## N01 — Two inline code spans still run over a line break

In Conventions (lines 74–75, the span of `h : Fin k → G`) and in the opening of Layer 7 (lines 632–633, the span of `K : Fin s → Measure G`) a code span is broken across two lines, so a reader of the source, and any tool that reads spans line by line, sees the subscripted formula that follows as prose. Re-wrap so that each span is on one line. The other five spans of the earlier note are repaired.

## N02 — The module docstring's list of headline theorems does not mention the new Layer 2 statement

The docstring of `Suggested.lean` lists for Layer 2 "Gowers–Cauchy–Schwarz and the smoothing inequality"; the file now also states the Haar-direction formula. Add it to that line, or mark it as `boxNorm_tensor` is marked.

## Previous findings

- R01 — repaired: "do not depend on the cyclic group `ZMod M`, `M ≥ 2N`, it is placed in" (overview, lines 36–37); sums of two points of the interval are at most `2N − 2 < M`, in agreement with the Check of 6.3.
- C01 — repaired: 2.1 now adds "their sum over `x` replaced by the average against `μ`; for finite `G` the two agree after dividing by `card G`", and 7.1 is headed "after Kravitz–Kuca–Leng, Lemma 6.1" with the finite case named as the lemma with `B = G`.
- C02 — repaired: the description now reads "consumes AlmostPeriodicityAndBohrSets (#3191) for Fourier analysis on compact abelian groups, and Mathlib's characters of finite abelian groups".
- N01 — partly repaired: five of the seven spans are on one line; two remain (N01 above).
- N02 — repaired, with a new problem: `IsHaarDirection` is now used by `dirBoxNorm_pow_of_isHaarDirection`, which lacks `1 ≤ k` (R01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.3 Haar-direction formula, `dirBoxNorm_pow_of_isHaarDirection` | `k = 0`, trivial group, `f = i`; `k = 1`, `ν = δ₀`, `ν = μ`; change of variables | `k = 0`: left `0`, right `i`, `False` derived in Lean; `k = 1`: `‖f‖₂²` both sides, `‖∫f‖²` both sides; law of `h' − h` is `ν` | false at `k = 0`: R01 |
| 2.3 Haar directions are symmetric | `ν ∗ ν.neg = ν` | `ν.neg = ν.neg ∗ ν = ν ∗ ν.neg = ν`, hence `ν ∗ ν = ν` | holds |
| Overview, intervals in `ZMod M` | `N = 2`: `M = 2`, `M = 4`; general `M ≥ 2N` | `M = 2`: `1 + 1 = 0 + 0`, value `1/8` against `1/6`; `M = 4`: sums `0, 1, 2` distinct; sums `≤ 2N − 2 < M` | holds with `M ≥ 2N` |
| 2.1 comparison of normalisations | finite `G`, counting measure in `x` | `Σ_x = card G · 𝔼_x` | holds |
| 7.1 one step, as restated | `s = 0`, single index, `H = μ`; `H = δ₀` | `‖∫f‖⁴ ≤ ‖∫f‖²` for `δ = ‖∫f‖²`; `‖f‖₂⁴ ≤ ‖f‖₂²` for `δ = ‖f‖₂²`, both by 1-boundedness | holds |

The rows for the untouched statements stand as in the previous review, of `f1c344a`.

- Source locators checked against the text: none opened again; the changed sentences of 2.1 and 7.1 were read against the previous review's record of KravitzKucaLeng2024 lines 752–755 and 1903.
- Library declarations: no `IsHaarDirection` or directional box norm in the pinned Mathlib or Tau Ceti; no other roadmap, open or on main, states a Haar direction.
- Seeded sample: of the sampled targets only 2.3 falls in the changed passages; it is the first two rows.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration of `TauCetiRoadmap/GowersUniformityNorms/Suggested.lean`: 27 `sorry` warnings and nothing else; no `set_option`, no sorried data, single `import Mathlib`.
- One-tactic probe of the new theorem: `rfl` and `simp` with the definitions unfolded do not close it.
- Elaborated type of the new theorem compared with the README: it keeps `IsProbabilityMeasure μ`, `μ.IsAddLeftInvariant`, the probability and Haar hypotheses on `ν` and `MemLp f (2 ^ k) μ`; `k` is unrestricted, as in the README bullet.
- No change outside the roadmap folder. The text scan's two hits are the two spans of N01.

Overlap check: read GowersInverseTheorem, AlmostPeriodicityAndBohrSets, NilsequenceEquidistribution, NilmanifoldsAndNilsequences, PolynomialOrbitsAndCubeGroups, BooleanFunctionAnalysis; the compact Fourier transform and Parseval are owned by AlmostPeriodicityAndBohrSets §5.1 and cited; nothing else shared, and the change adds no shared object.

Source independence: changed passages only; 3 passages (the sentence of 2.1, the paragraph of 7.1, the new docstring) compared with 1 source through the previous review's record of its lines, none shared; largest share Green–Tao 2010, 9 of 22 locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layer 7 adapts Lemma 6.1 of Kravitz–Kuca–Leng (2024); Layers 3, 4 and 6 are the Gowers-norm prerequisites of the quasi-polynomial inverse theorem of Leng–Sah–Sawhney (2024), and Layers 1, 3, 5 state Appendix B of Green–Tao (2010) and Proposition 1.7 of Green–Tao (2008) in measure-theoretic form. Rests on the README's references and the three texts read in the previous review.

## Not verifiable

- KravitzKucaLeng2024 was not opened again in this round: the changed sentences of 2.1 and 7.1 make the comparison the previous review asked for, and were checked against that review's reading of the text.
- The openai/math repository named under Provenance was not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** The Provenance section of the README says the roadmap was extracted from a Lean development partly derived from openai/math at `adc7f124` (Apache-2.0). That repository was not opened; `Suggested.lean` was not compared with it.
- **Scope.** Theorem 7.3 in its stated form (degree `2^k − 1`, bad-pair mass) appears in no cited text; it is derived here from Lemma 6.1 of arXiv:2407.08636v3, a preprint. The derivation was rechecked for `k = 1, 2` in the previous review.
