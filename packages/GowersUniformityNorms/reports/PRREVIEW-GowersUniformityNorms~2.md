# Review of GowersUniformityNorms (pull request #3266 at d03a50f)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the uniqueness of the invariant probability measure, which Layer 0.2 plans and `Suggested.lean` states, is already a Mathlib theorem at the pin and must be cited instead of planned. No stated result was found false: every identity, Check and proof route was recomputed, including the routes of the smoothing inequality, the generalised von Neumann theorem and both concatenation theorems. There are six small corrections (two downstream consumers that do not consume this roadmap, an attribution of 7.3 to a proposition that states something else, three library pointers, missing locators, the description, three non-headline declarations) and one format note, none blocking. Two points are left for the human reviewers.

## R01 (P2) — The uniqueness of an invariant probability measure on a measurable abelian group is in Mathlib at the pin, so Layer 0.2 re-plans it

An implementer following 0.2 would prove by Fubini, and add to the library, a theorem Mathlib already has. Layer 0.2 ("Uniqueness", lines 142–144) plans it with a proof route, the scope section lists "uniqueness … of invariant probability measures on measured abelian groups" among what the roadmap owns (line 722), and `Suggested.lean` states it as `eq_of_isAddLeftInvariant` (line 75). At the pinned Mathlib, `MeasureTheory.measure_eq_sub_vadd` (the additive form of `measure_eq_div_smul`, `Mathlib/MeasureTheory/Group/Prod.lean` line 331) says that for σ-finite left-invariant measures `μ'`, `ν'` on a measurable additive group with `MeasurableAdd₂` and `MeasurableNeg`, and a set `s` with `ν' s ≠ 0`, `ν' s ≠ ∞`, one has `μ' = (μ' s / ν' s) • ν'`. With `s = Set.univ` and two probability measures this is the statement: on a scratch copy, `simpa using measure_eq_sub_vadd μ' μ (s := Set.univ) (by simp) (by simp)` closes `eq_of_isAddLeftInvariant` with its exact binders.

The smallest change: in 0.2 replace the uniqueness bullet's proof by the citation (keeping its three consequences, `μ.neg = μ`, `ν ∗ μ = μ` and the measure-preservation of surjective homomorphisms, which are this roadmap's), remove `eq_of_isAddLeftInvariant` from `Suggested.lean`, drop "uniqueness" from the owned list, and add `MeasureTheory.measure_eq_sub_vadd` to the Mathlib contracts under "Groups with measures".

## C01 — The overview and the downstream section name two consumers that do not consume this roadmap

A reader placing the roadmap is told (lines 46–48) that it feeds "the Gowers norms of functions on integer boxes in **NilmanifoldsAndNilsequences**" and (lines 709–713) that NilsequenceEquidistribution consumes Layers 3, 4 and 6. At its open head, NilmanifoldsAndNilsequences says under its scope that "No item of this roadmap uses a Gowers norm" (its README, lines 773–774), and NilsequenceEquidistribution's README does not cite GowersUniformityNorms anywhere. GowersInverseTheorem does (its 3.2, 4.1, 5, 6.1–6.3 citations resolve). Name GowersInverseTheorem alone as the consumer in both places, or say that the other two are neighbours that state nothing about Gowers norms.

## C02 — Theorem 7.3 is not the case `B = G` of Kravitz–Kuca–Leng's Proposition 6.2

The sentence closing the proof of 7.3 (lines 668–670) says the theorem "is the case `B = G` of Kravitz–Kuca–Leng's Proposition 6.2, in a form that replaces the concatenated directions". Proposition 6.2 (KravitzKucaLeng2024 lines 1960–1973) takes `s` multisets `H_{1i}, …, H_{si}` per index and concludes a box norm along the differences `H_{j i_ε} − H_{j i_ε'}` over the triples `(j, ε, ε')` it lists; there are `Σ_j 2^{s−j} 4^{j−1} = 2^{s−1}(2^s − 1)` of them, so for `s = 2` its degree is 6, while 7.3 concludes `U^3`. Theorem 7.3 is a different statement (one direction repeated `k` times, generic pairs replaced by `μ` after every step, degree `2^k − 1`), obtained from Lemma 6.1 by the induction the README describes; I rederived that induction and it is sound. Say that 7.3 is derived from Lemma 6.1 by the iteration scheme of Proposition 6.2's proof, and that it is not a case of that proposition.

## C03 — Three library pointers do not hold at the pin

An implementer looking these up finds nothing, or a lemma that does not apply. (a) `inner_mul_le_norm_mul_norm` (1.3, line 232) is not a declaration of the pinned Mathlib; the Cauchy–Schwarz inequality there is `norm_inner_le_norm` (`Mathlib/Analysis/InnerProductSpace/Basic.lean` line 455). (b) `MeasurePreserving.integral_comp` (0.3, line 181, and the contracts) requires a `MeasurableEmbedding`, which the cube maps `(x, h) ↦ x + ω·h` are not; the change of variables they need is `MeasureTheory.integral_map` applied to the measure-preserving map. (c) The scope section cites Tau Ceti's `Finset.sum_sum_pow_four_le` in a file `BoxCauchySchwarz.lean` "not at the pinned commit" (lines 764–765); the pinned Tau Ceti has neither, so the sentence describes a library state a reader cannot open. Correct (a) and (b), and drop (c) or cite what the pin contains.

## C04 — Outside Layers 2 and 7 no theorem carries a locator

Every locator of the README points into Kravitz–Kuca–Leng (§3.3, (20), (21), Lemma 3.5(i)–(ii), Lemma 6.1, Proposition 6.2). The Gowers–Cauchy–Schwarz inequality (1.3, 3.2), the inductive formula and nesting (3.2), the `U^2` Fourier identity (4.1, 4.2), the generalised von Neumann theorem (Layer 5) and Freiman invariance (6.3) are standard, and the references list names works for them, but only by topic, so a reader cannot check a hypothesis (for instance the condition on multiplication by `1, …, k − 1` in Layer 5) against a text. Add a theorem or section number at each of these claims.

## C05 — The description places phase invariance and pullbacks in Layer 4

The description's list says "4. Fourier identity for `U^2`, definiteness for `k ≥ 2`, invariance under polynomial phases, pullbacks and coset multipliers". At the head, phase invariance and pullback are bullets of 3.2 (lines 376–382); Layer 4 has the Fourier identities, definiteness, Fourier multipliers and the coset bound. The right text: "3. … nesting, phase invariance, pullback, dual functions, many large derivatives. 4. Fourier identity for `U^2`, definiteness for `k ≥ 2`, Fourier multipliers and the coset bound."

## C06 — Three declarations of `Suggested.lean` are not headline statements

`boxNorm_tensor` restates the first Check of 1.4, `gowersNorm_one` is the boundary case `k = 1` of the norm, and `integral_uniformOn_univ` is a compatibility lemma between two Mathlib notions; none is among the headline theorems the module docstring lists. If they are kept as sanity checks of the definitions (the tensor identity does separate the definition from one without conjugations), say so in their docstrings, as `boxNorm_tensor` already does; otherwise the README keeps them as the bullets and Check they already are.

## N01 — The README's names and the Lean file's names differ

The README writes `MeasureTheory.gowersNorm`, `MeasureTheory.boxNorm`, `Finset.cubes`, `Finset.relGowersNorm`, `DiscreteCube.weight`, while the file declares them under `TauCetiRoadmap.GowersUniformityNorms` (the Conventions say so in one sentence), and the theorem names of the file (`concat_step`, `concatenation`, `gowersNorm_succ_pow`, `norm_progressionCount_le`, …) appear nowhere in the README. Naming each stated theorem once in its section would let a prose statement be matched to its formal one.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 0.1 discrete cubes | `k = 1, 2`; `Fin.cons` split | weight even on `2^{k−1}` vertices; `shift` of zero vertex `0`; product splits in two halves | holds |
| 0.2 uniqueness, cube maps | `ZMod N`; `ν = (δ₀+δ₁)/2` on `ZMod 3` | fibres `N²`; difference law `(1/2, 1/4, 1/4)`; Mathlib `measure_eq_sub_vadd` closes uniqueness | true; R01 |
| 0.3 integrability | `2^k` factors in `L^{2^k}` | Hölder weights `2^k · 2^{−k} = 1` | holds |
| 1.1 box inner product | `k = 0, 1` | `k = 0`: `∫F`; `k = 1`: `∫∫ F(x⁰) conj F(x¹) = ‖∫F‖²` | holds |
| 1.2 inductive formula, positivity | `k = 0, 1, 2` | extra conjugation on the `true` half gives `F(a,y) conj F(a',y)`; inner `= ∫‖∫_a …‖² ≥ 0` | holds |
| 1.3 Gowers–Cauchy–Schwarz (box) | `k = 1`; `F = (1, −1)` on `Fin 2` | `‖∫F₀ ∫conj F₁‖ ≤ ‖∫F₀‖‖∫F₁‖`; `0 ≤ 0` | holds |
| 1.4 cut norm, definiteness, tensor Check | `k = 1, 2`; `F = (−1)^{x+y}` | vertex `e_j` carries `u_j`; rectangle `= u₀u₁` needs `k ≥ 2`; tensor: `∏‖f_i‖_{2^{k−1}}`; norm `1`, mean `0` | holds |
| 2.1–2.2 directional norms, source convention | `k = 1`, `ν = μ`, `ν = δ₀` | `‖∫f‖²`; `‖f‖₂²`; source (20) uses pairs `(h, h')`, 3.5(i), (ii) as cited | holds |
| 2.3 difference laws, Haar directions | `ZMod 6`, `{0,3}`, `{0,2,4}` | `ν∗ν.neg` symmetric so `ν.neg = ν`; product of Haar directions idempotent; `H + K = G` | holds |
| 2.4 smoothing | `k = 1`; general `k` | Jensen and invariance; last direction is a `k = 1` norm of `g_y ∈ L²` inside the inductive formula | holds |
| 3.1 derivatives | two derivatives | both orders give `f(x) conj f(x+h) conj f(x+h') f(x+h+h')` | holds |
| 3.2 Gowers norm, nesting, phases, pullback | `1_{0}` on `ZMod N`; character; `e(x²/N)`, `N` odd; `k = 0` | `N^{−(k+1)/2^k}`; `U¹ = 0`, `U^k = 1`; `U² = N^{−1/4}`, `U³ = 1`; `k = 0` Lean forms true | holds |
| 3.3 dual function | definition unfolded | `conj(Df) = ∏_{ω≠0} C^{|ω|} f`, so `∫ f conj(Df) = ‖f‖^{2^k}` | holds |
| 3.4 popularity | `X ∈ [0,1]`, `c = η^{2^{k+1}}/2` | `2c ≤ ∫X ≤ μS + c`, so `μS ≥ c` | holds |
| 3.5 Gowers ≤ directional | `λ_i = μ` in 2.4 | `ν_i ∗ μ = μ`; coset average equals Haar-direction formula | holds |
| 4.1–4.3 Fourier identity, definiteness | `f = ψ₀`; `f = 1_A` | both sides `1`; `E(A)/N³`; `Σ‖f̂‖⁴ ≤ max‖f̂‖² ‖f‖₂²` | holds |
| 4.4 coset bound | `ZMod 4 → ZMod 2`, `f = (−1)^x`, `k = 1` | coefficients sum to `1`; `U¹`: `0` before, `1/2` after | holds for `k ≥ 2` |
| Layer 5 von Neumann | `k = 2`; induction on `m` | `∫f₀∫f₁`; coefficients met are index differences, `< k` in absolute value; pushforward suffices, no inverse needed | holds |
| 6.1 cubes in a finite set | `k = 0, 1`; `Q = {0,1,3}` | `#Q`; `#Q²`; `9 + 9 − 3 = 15`, no other parallelogram | holds |
| 6.2 relative norms | `Q = ∅`; `k = 0, 1` | `0/0 = 0` both sides; `‖𝔼_Q f‖`; ambient factor `#cubes / card^{k+1}` | holds |
| 6.3 Freiman invariance, finite models | `range N` in `ZMod M` | sums in `[0, 2N−2]`, injective for `M ≥ 2N`; fails in `ZMod 2` (`1+1 = 0+0`) | holds |
| 7.1 one step | `s = 0` in Fourier terms; general `s` | `(Σ c_ξ‖f̂‖²)² ≤ Σ c_ξ²‖f̂‖²`; difference law of `H_j ∗ H_i.neg` is that of `t₁ − t₀`; dimension `2s + 1` | holds; source Lemma 6.1 agrees |
| 7.2 generic pairs | terms in `[0,1]` | replaced terms equal on good pairs, differ by at most `w_i w_j` on bad ones | holds |
| 7.3 concatenation | `k = 1`; step `k − 1 → k` | `N = 2`, `C = 1`; degree `2(2^{k−1} − 1) + 1 = 2^k − 1`; `(B+b)^n ≤ B^n + (2^n − 1) b` | holds; C02 |

- Source locators checked against the text: 7 (KravitzKucaLeng2024 lines 728–751, 758–777, 1890–1955, 1960–1973).
- Library declarations opened at the pin: 26 elaborated with `#check`; one absent, one with a hypothesis the use does not meet (C03); `measure_eq_sub_vadd` at `Mathlib/MeasureTheory/Group/Prod.lean` line 331.
- Cross-roadmap citations resolved: AlmostPeriodicityAndBohrSets §5.1 (characters, `cft`, Parseval, convolution identity: present at its head); FourierAnalyticAdditiveCombinatorics 1.1–1.3 (present); GowersInverseTheorem, NilsequenceEquidistribution, NilmanifoldsAndNilsequences, PolynomialOrbitsAndCubeGroups (open heads read); ClassicalErgodicTheory and Regularity (main).
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration of `TauCetiRoadmap/GowersUniformityNorms/Suggested.lean`: `sorry` the only warning; no `set_option`, no sorried data, single `import Mathlib`.
- One-tactic probes: `eq_of_isAddLeftInvariant` closes from one Mathlib lemma (R01); `integral_uniformOn_univ` and `gowersInner_eq_dirBoxInner` do not close by `simp` or `rfl`.
- Elaborated types of all 47 declarations compared with the README: every theorem keeps its probability, invariance and integrability hypotheses; the binders missing from definitions are ones a definition does not need.
- No change outside the roadmap folder.

Overlap check: read GowersInverseTheorem, AlmostPeriodicityAndBohrSets, NilsequenceEquidistribution, NilmanifoldsAndNilsequences, PolynomialOrbitsAndCubeGroups, BooleanFunctionAnalysis; Parseval on compact abelian groups is owned by AlmostPeriodicityAndBohrSets §5.1 and cited (4.1 keeps a finite-group lemma from Mathlib and says how it differs); nothing else shared.

Source independence: 12 passages compared with 1 source, none shared; largest share KravitzKucaLeng2024, 7 of 7 locators; contents compared with KravitzKucaLeng2024: independent (its sections 3.3 and 6 supply Layers 2 and 7 only).

Research link: Layer 7 generalises Lemma 6.1 of Kravitz–Kuca–Leng (2024); Layers 3, 4 and 6 are the Gowers-norm prerequisites of the quasi-polynomial inverse theorem of Leng–Sah–Sawhney (2024), as GowersInverseTheorem's citations confirm. Rests on the README's references and KravitzKucaLeng2024.

## Not verifiable

- The displayed formulas of (20), (21), Lemma 3.5(i) and Lemma 6.1 in KravitzKucaLeng2024: the text was recognised by OCR and the displays are partly illegible; hypotheses, exponents and index sets were read from the surrounding lines.
- Gowers 2001 and 2007, Green–Tao 2010, Tao–Vu, Tao 2012, Kuca 2024, Tao–Ziegler 2016: the README gives no locator into them, so none was opened.
- The openai/math repository named under Provenance was not opened.

Automatic checks set aside as false positives: the twelve TeX-style subscripts reported outside code spans all sit inside inline code spans, some of which wrap across a line break.

## Source issues

- none

## For the human reviewers

- **Licence.** The Provenance section (README lines 820–836) says the roadmap was extracted from a Lean development partly derived from openai/math at `adc7f124` (Apache-2.0). That repository was not opened; `Suggested.lean` was not compared with it.
- **Scope.** Theorem 7.3 in its stated form (degree `2^k − 1`, bad-pair mass) appears in no cited text; it is derived here from Lemma 6.1 of arXiv:2407.08636v3, a preprint. The derivation was rechecked.
