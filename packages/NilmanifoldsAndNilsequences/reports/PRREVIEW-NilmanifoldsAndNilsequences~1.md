# Review of NilmanifoldsAndNilsequences (pull request #3270 at 7eed092)

**Verdict:** needs changes

**Summary.** Changes are needed. The coordinate formula for horizontal characters in 4.4 is false for the Mal'cev presentations that Layer 4 fixes, and the roadmap's own Check in 2.4 refutes it; two further sentences are false (the horizontal Taylor coefficients of polynomial phases in the worked examples, and dilations as automorphisms in 1.3); eight `*Needs:*` lines cite the supplier's sections by bare numbers that coincide with this roadmap's own; and two headline statements that can be written with the file's own definitions are absent from `Suggested.lean`. There are four small corrections and one format note, none blocking. One licence question is left for the human reviewers.

## R01 (P1) — The formula `η(g) = k · ψ(g)` for horizontal characters fails for a Mal'cev presentation, and the Check of 2.4 is a counterexample

Layer 4 opens by fixing a Mal'cev presentation, and 4.4 (line 593) then asserts that every horizontal character is "`η(g) = k · ψ(g)` for a unique `k ∈ ℤ^d`; `|η| = |k|`". The quantitative Leibman theorem downstream is stated in terms of `|η|`, so a consumer who takes this at the stated generality has a size that is undefined for some characters.

Take the presentation `ψ(x, y) = (x, y + x²)` of `G = ℝ²`, `Γ = ℤ²`, weights `(1, 2)`, from the Check of 2.4 (line 444). The map `η(x, y) = y mod 1` is a continuous homomorphism that vanishes on `Γ`. If `η = k · ψ` then `k₂ = 1` and `k₁ x + x² ∈ ℤ` for every real `x`, which fails at `x = 1/3` for every integer `k₁`, since `(3k₁ + 1)/9` is not an integer. GT, Definition 2.6, derives the formula from properties (iii) and (iv) of a Mal'cev basis, that is from coordinates of the second kind, where each axis is a one-parameter subgroup; 2.4 itself records that the first axis of `ψ` is not one. The vertical statement of the same section is unaffected: on `G_s × G_s` every monomial of `Q_l` has weight at least `2s > s`, so `ψ` restricted to `G_s` is additive.

The smallest change is to state the formula and `|η|` in 4.4 for the presentations that 2.4 derives from a Mal'cev basis of 2.3 (second-kind coordinates), or to add to the definition in 2.4 the property that makes it true (that `ψ` induces a linear map on `G/[G, G]`, for instance that `ψ⁻¹(t) = ∏_l ψ⁻¹(t_l e_l)` with each factor a one-parameter subgroup). NilsequenceEquidistribution states the same formula in its Convention 6 and follows whichever is chosen.

## R02 (P2) — The polynomial phases of the worked examples have one nonzero horizontal Taylor coefficient, not one for each `j`

The first worked example (line 732) says of the phases `e(P(n))` on the circle of degree `s`: "their horizontal Taylor coefficients are `j!` times the coefficients of `P` (0.5)". With the filtration `G_i = ℝ` for `i ≤ s` of 2.1 and the definition of 0.5, `K_j = G_{j+1} = ℝ` for `j < s`, so `Horiz_j = ℝ/ℝ = 0` and `Taylor_j(P) = 0` for every `j < s`; only `Horiz_s = ℝ` is nonzero, with `Taylor_s(P) = s! α_s`, which is what the first Check of 0.5 computes. (For `j < s` the `j`-th difference of `P` also depends on `n`, so it could not be a Taylor coefficient.) GTZ, Example 9.7, says the same of this nilmanifold: the top horizontal torus is the circle and the others are trivial. The repair is to say that the only nonzero horizontal Taylor coefficient is `Taylor_s = s! α_s`.

## R03 (P2) — A dilation `t_σ ↦ λ_σ t_σ` with some `λ_σ = 0` is not an automorphism of the adapted polynomials

The last bullet of 1.3 (line 315) says that "the dilations `t_σ ↦ λ_σ t_σ` (`λ ∈ ℤ^σ`) act on adapted polynomials by Lie algebra automorphisms". For `σ = Unit`, `λ = 0` the map sends `P = t ⊗ v` to `0`, so it is not injective; the dilate `n ↦ g(0 · n)` of 0.3 that it is meant to match is the constant `g(0)`. The supplier section it rests on, NilpotentLieHeightsAndFiltrations §3.4, states the automorphism only for `λ ∈ Rˣ`. Write "by Lie algebra endomorphisms, automorphisms when every `λ_σ ≠ 0`".

## R04 (P2) — Eight `*Needs:*` lines cite sections of NilpotentLieHeightsAndFiltrations by bare numbers that are also section numbers of this roadmap

The `*Needs:*` lines of 1.1, 1.2, 1.3, 2.1, 2.2, 2.3, 2.4 and 2.5 write the supplier's sections without a section sign: for instance "NilpotentLieHeightsAndFiltrations 3.1, 4.2, 4.3, 5.2" in 1.2 (line 298) and "NilpotentLieHeightsAndFiltrations 2.3, 1.3" in 2.5 (line 466). This roadmap has sections 1.2, 1.3, 2.1, 2.3, 3.1, 3.2, 3.4, 4.2, 4.3 and 5.2 of its own, so a bare number in such a list reads as this roadmap's own section: the supplier edge is lost and a false internal edge appears (2.5 on its own 2.3 and 1.3 happens to be harmless; 1.2 on its own 3.1, 4.2, 4.3 and 5.2 would be a forward dependency of Layer 1 on Layers 3 to 5). The sections cited all exist in the supplier and state what is used (table under "Verified sound"); only the form is wrong. Write each with the roadmap's name and a sign: `NilpotentLieHeightsAndFiltrations §7.3` (1.1), `§§3.1, 4.2, 4.3 and 5.2` (1.2), `§3.4` (1.3), `§§0.3, 2.1, 3.1 and 4.2` (2.1), `§7.4` (2.2), `NilpotentLieHeightsAndFiltrations §§1.2–1.4 and 3.2 and NilpotentLieHeightsAndFiltrations Layer 8` (2.3), `§§8.1–8.2` (2.4), `§§2.3 and 1.3` (2.5).

## R05 (P2) — Two headline statements that can be written with the file's own definitions are absent from `Suggested.lean`

The Summary lists as headlines that the polynomial maps on `ℤ^σ` are exactly the products `∏_j g_j^{binom(n, j)}`, and that nilsequences of bounded complexity form an algebra up to a polynomial loss. The module docstring leaves both out, the first because the form on `ℤ^σ` needs "a total order on the multi-indices", the second because the product presentation is "not prototyped". Neither reason is a missing carrier. The Taylor expansion can be stated with a list `l : List (σ → ℕ)` enumerating without repetition the multi-indices of weighted degree at most `s`, the product taken in list order (GTZ, Lemma B.9, allows any total order). The product statement can quantify the presentation on `G × G'` existentially:

```lean
theorem exists_prod_presentation (d d' s : ℕ) :
    ∃ C E : ℕ, ∀ {G G' : Type*} [Group G] [TopologicalSpace G] [Group G'] [TopologicalSpace G']
      (P : MalcevPresentation G d s) (P' : MalcevPresentation G' d' s) (M : ℕ), 2 ≤ M →
      P.ComplexityLE M → P'.ComplexityLE M →
      ∃ P'' : MalcevPresentation (G × G') (d + d') s, P''.ComplexityLE (C * M ^ E) ∧
        ∀ {σ : Type*} [DecidableEq σ] (w : σ → ℕ) (K K' : ℝ) (f f' : (σ → ℤ) → ℂ),
          1 ≤ K → 1 ≤ K' → IsNilsequence P w K f → IsNilsequence P' w K' f' →
          IsNilsequence P'' w (C * M ^ E * K * K') (f * f') := by
  sorry
```

Every carrier here is declared in the file or is Mathlib's product group and product topology; I could not elaborate it (see "Not verifiable"), so the binders may need adjusting. State the two headlines, or give in the docstring a carrier that is in fact missing. The nilcharacter decomposition, which needs the quotient by `G_s`, and the statements of 1.3 and 2.1–2.3, which need the BCH group, are rightly named as not stated.

## C01 — `IsNilsequence.conj` holds by unfolding the definition

Given the data `(g, F)` of the hypothesis, `(g, conj ∘ F)` satisfies each clause because conjugation preserves the norm and commutes with subtraction. As a target it asks an implementer for nothing. If it is kept as a sanity check of `IsNilsequence`, say so in its docstring; the statement of 5.2 with content is the product (R05).

## C02 — Two hypotheses of the quotient construction in 2.5 hold for every ideal

In 2.5 (line 459) the ideal `I` is required to satisfy "`I ⊆ F_j` for some `j`", which holds with `j = 1` because the filtration is full, and "`Γ ∩ I` of full rank in `I`", which follows from `scaledLattice X q ⊆ Γ`. Neither restricts anything. If a condition tying `I` to the filtration is intended (for the degree of the quotient), state that one; otherwise drop both.

## C03 — `IsCyclicNilsequence` admits `N = 0`, which the README excludes

Convention 9 and 6.1 take `N ≥ 1`. The Lean definition has `{N : ℕ}` with no such hypothesis; for `N = 0`, `ZMod 0` is `ℤ` and `ZMod.val` is the absolute value, so the definition describes `x ↦ ψ(|x|)`. Add `[NeZero N]`. The definition is also used by no statement of the file, as the docstring says.

## C04 — The deduction of the weighted Taylor expansion in 0.4 uses an identification that 0.2 states only for `w = 1`

0.4 (line 230) deduces the `ℕ`-filtered form for the weighted filtration "through 0.2". The bullet of 0.2 it needs (line 169) identifies polynomial maps for the degree filtration with those for the multidegree filtration `a ↦ F_{|a|}`; the weighted case needs the same with `a ↦ F_{|a|_w}`. It is true by the same argument; state it in 0.2 for weights `w`.

## N01 — README and Lean normalise two quantities differently

5.1 bounds `‖F‖_Lip ≤ M` (sup norm plus Lipschitz constant) while `IsNilsequence` bounds the sup norm and the Lipschitz constant by `K` separately (equivalent up to a factor 2); 3.1 takes `ν : G → ℝ≥0` while `chainDist` takes `ν : G → ℝ`. A sentence in each place saying which form the Lean uses would let a reader match them.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 filtrations, lower central | Heisenberg; `G_0 = G`, `G_i = 1`; rescaling by `k` | `⌈i/k⌉ + ⌈j/k⌉ ≥ ⌈(i+j)/k⌉`; `G^{(k)}_i = 1` iff `i > ks`; `[G_1, G_s] ≤ G_{s+1} = 1` | true | none |
| 0.1 total-degree filtration | `F_a` normalises `⨆_{|c| ≥ n} F_c` | `x f x⁻¹ = [x, f] f ∈ F_{a+c} F_c`, `|a + c| ≥ |c|` | true | none |
| 0.2 `IsPolynomialMap` | `G = ℝ`, `G_2 = 0`, `n²`; empty list | second difference `2 ≠ 0`; `m = 0` gives `g(n) ∈ G_0` | matches GTZ B.1 (`n ∈ H_0`) | none |
| 0.3 Lazard–Leibman, ordering needed | `I = ℕ²` discrete order, `S₃`: `G_0 = 1`, `G_{e₁} = S₃`, `G_{e₂} = 1`, `G_{e₁+e₂} = ⟨a⟩`; `H_0 = 0` | `g = c` off `ℤe₂`, `g' = a` off the axes: `(gg')(h+k)(gg')(h)⁻¹ = c a c⁻¹ ∉ ⟨a⟩` | failure without the axioms confirmed | none |
| 0.3 substitution | `P` of degree `k`, `m` derivatives, indices `i_j ≤ k` | need `m ≥ ⌈Σ i_j / k⌉`; `Σ i_j ≤ km` | true | none |
| 0.4 Taylor, Heisenberg Check | `g(n) = exp(nX) exp(nY)` | `g_1^n = exp(nX + nY + nZ/2)`; `n²/2 − n/2 = binom(n, 2)`; `g_2 = exp Z` | true | C04 |
| 0.4 Lean, one variable | `s = 0`; uniqueness | `layer 1 = ⊤ = ⊥`, `G` trivial; `c_0 = g(0)` | true | R05 |
| 0.5 `K_i`, `Taylor_i` | `i = 1`; Heisenberg `i = 2`; circle of degree `s`, `j < s` | `K_1 = G_2`; `∂²(gg')(0) = exp Z ∈ K_2 = [G, G]`; `Horiz_j = ℝ/ℝ = 0` | 0.5 true (GTZ 9.6 convention `G_{(1,2)} = G_{(2,0)}`); worked example false | R02 |
| 1.2 group filtration from Lie filtration | bracket with `k ≥ 1` copies of `x`, `l ≥ 1` of `y` | lies in `F_{ki+lj} ≤ F_{i+j}` | true | none |
| 1.3 logarithmic description | `n^a v`, `k_σ` derivatives along `e_σ` | nonzero only if `k_σ ≤ a_σ`, weight `Σ w_σ k_σ ≤ |a|_w` | true | none |
| 1.3 multidegree, infinite degree | `F_a = ℝ` for all `a` | every map `ℤ → ℝ` is polynomial, `2^n` included | negative control true | none |
| 1.3 dilations | `σ = Unit`, `λ = 0`, `P = t ⊗ v` | image `0` | not injective | R03 |
| 2.1 Heisenberg Check | `exp(aX) exp(bY) exp(cZ)` | `aX + bY + (c + ab/2) Z`; `2ℤ³ ⊆ Γ ⊆ ½ℤ³`; `X ⋆ Y = X + Y + Z/2 ∉ ℤ³` | true; GT A.7 matches | none |
| 2.2 lattice, rational subgroups | GT 1.10, A.10 read | cocompactness of `Γ ∩ G_i`; `F_1 ∩ L' = L'` | supported | none |
| 2.4 presentation, Check | `ψ(x, y) = (x, y + x²)` | `P_2 = t_{0,2} + t_{1,2} + 2 t_{0,1} t_{1,1}`, weight 2; `ψ⁻¹(ℤ²) = ℤ²`; `ψ(1) = 0` forced by `G_{s+1}` | true | none |
| 2.4 fundamental domain, centre | triangular induction; `[G_1, G_s] ≤ G_{s+1}` | first nonzero coordinate of `δ` is an integer in `(−1, 1)`, so `0` | true for every presentation | none |
| 2.6 every nilmanifold rational | GT A.8 (ii); ComplexKahlerGeometry §8.2 | Mal'cev basis with rational structure constants is a weak basis | supported | none |
| 3.2 left translation | `d(x, y) ≥ 1` and `< 1` | `d(gx, gy) ≤ d + 2|ψ g| ≤ (1 + 2|ψ g|) d`; conjugation polynomial vanishing at `u = 0` | true | none |
| 3.2 change of presentation | `z = (R, −R²)` | `d°(z, 1) = R²`, `d(z, 1) ≤ |ψ z| = R` | non-global, as stated | none |
| 3.3 diameter, covering, torus Check | fundamental domain; `ℝ^d/ℤ^d` | `nilDist ≤ |ψ f| + |ψ f'| ≤ 2`; sup distance to `ℤ^d` has maximum `1/2` | true | none |
| 3.4 Lipschitz algebra, extension | product; real and imaginary parts | `(a + L)(b + L') ≥ ab + aL' + bL`; `√2 ≤ 2` | true; LSS 3.4, B.3 match | none |
| 4.1 coordinates of polynomial sequences | presentation of 2.4, `g = (a₁ + b₁n, a₂ + b₂n + c₂ binom(n, 2))` | `ψ(g)_2` of degree `2 = ω_2`; `ψ(x^m)_l` of degree `≤ ω_l / j` for `x ∈ G_j` | true for presentations, not only GT 6.7 | none |
| 4.3 rational points | `ψ(γ^m)_l = m γ_l +` rational polynomial vanishing at `0` | integer for `m` divisible by the denominators | true; GT 1.11, 1.17, A.11, A.12 match | none |
| 4.4 horizontal characters | presentation of 2.4, `η = y` | `k₁ x + x² ∉ ℤ` at `x = 1/3` | false | R01 |
| 4.4 vertical characters | `u, u' ∈ G_s` | monomials of `Q_l` have weight `≥ 2s > s` | true | none |
| 5.1 Checks | `F = e` on `ℝ/ℤ` | `|e(x) − e(y)| ≤ 2π ‖x − y‖`; `1 + 2π ≈ 7.28 < 8` | true | N01 |
| 5.2 algebra | product `FF'` | sup `KK'`, Lipschitz `≤ 2KK'` times the metric comparison | true | R05 |
| 5.3 vertical Fourier (Lean) | `m_s = 0`; `d = 0` | `S = {0}`, `F' = F` | true | none |
| 5.4 existence, decomposition | `k = 0`; Heisenberg `k ≠ 0` | `F = 1`, `D = 1`; no unit scalar section of a line bundle of Chern class `k` | true; LSS B.4 matches | none |
| 6.1 Checks | `e(n²/(2N))` | `((n+N)² − n²)/(2N) = n + N/2`; `e(N/2) = −1` for odd `N` | true | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ScatteringDiagrams §0.4 | yes | yes: group on the carrier, inverse, powers, *BCHGroup.map*, subalgebras | |
| 1.1 | NilpotentLieHeightsAndFiltrations 7.3 | yes | yes: product polynomials, `x⁻¹ = −x` | form: R04 |
| 1.1 | LieGroups §5.3 (the roadmap RepresentationTheory/LieGroups) | yes | yes: global BCH group, simply connected integration | |
| 1.2 | NilpotentLieHeightsAndFiltrations 3.1, 4.2, 4.3, 5.2 | yes | yes: filtrations, degree–rank, multidegree, word expansions | form: R04 |
| 1.3 | NilpotentLieHeightsAndFiltrations 3.4 | yes | yes: `w`-adapted polynomials; dilations only for units | form: R04; R03 |
| 2.1 | NilpotentLieHeightsAndFiltrations 0.3, 2.1, 3.1, 4.2 | yes | yes: `denomGrid`, `scaledLattice`, `lieStructureConst` declared | form: R04 |
| 2.2 | NilpotentLieHeightsAndFiltrations 7.4 | yes | yes: grid closure, stable lattices | form: R04 |
| 2.3 | NilpotentLieHeightsAndFiltrations 1.2–1.4, 3.2, Layer 8 | yes | yes: adapted and nesting bases with heights, second-kind coordinates | form: R04 |
| 2.4 | NilpotentLieHeightsAndFiltrations 8.1–8.2 | yes | yes: triangular group law of weighted degree `≤ ω l`, heights | form: R04 |
| 2.5 | NilpotentLieHeightsAndFiltrations 2.3, 1.3 | yes | yes: subalgebras, quotients, sections | form: R04 |
| 2.6 | ComplexKahlerGeometry §8.2 | yes | yes: `span_ℚ(log Γ)` rational form, Γ-adapted Mal'cev basis | |

- Downstream use: the conclusion of the inverse theorem on `ZMod N` (Downstream consumers; LSS, Theorem 1.2), 5 clauses: nilmanifold of degree `s`, dimension `d`, complexity `M` → 2.1, 2.4 (`MalcevPresentation`, `ComplexityLE`); polynomial `g` → 0.2 (`IsPolynomialMap`, `weightedFiltration`); Lipschitz `F` on `G/Γ` → 3.3, Convention 7 (`nilDist`); evaluation at representatives → 6.1 (`IsCyclicNilsequence`); Gowers norm and correlation → GowersUniformityNorms and Mathlib. The statement was written over an existentially quantified `MalcevPresentation`; it was not elaborated.
- Downstream use: the quantitative Leibman theorem of NilsequenceEquidistribution (Downstream consumers; GT, Theorem 2.9), 5 clauses: presentation → 2.4; metric and Lipschitz norm → 3.3, 3.4; polynomial sequence in coordinates → 4.1; horizontal character and its size `|η|` → 4.4, false at the stated generality (R01); smoothness norm → the consumer's own.
- Source locators checked against the text: 58 (GT 31, GTZ 20, LSS 7), including every locator of the 15 sampled sections; all support the statements as written.
- Library declarations opened at the pins: `Subgroup.lowerCentralSeries` (Mathlib/GroupTheory/Nilpotent/LowerCentralSeries.lean), `Group.IsNilpotent` (Mathlib/GroupTheory/Nilpotent.lean), `LipschitzOnWith.extend_real` (Mathlib/Topology/MetricSpace/Lipschitz.lean), `QuotientGroup.instTopologicalSpace` (Mathlib/Topology/Algebra/Group/Quotient.lean), `Height.mulHeight₁` (Mathlib/NumberTheory/Height/Basic.lean, real-valued), `UnitAddTorus.mFourier`, `ZLattice.exists_basis_triangular`, `TauCeti.binomialPolynomialBasis`, `TauCeti.mem_ringChooseSpan_X_iff_existsUnique`. No file of the pinned Mathlib or Tau Ceti mentions nilsequences, nilmanifolds, Mal'cev bases or Host–Kra cubes.
- Cross-roadmap citations resolved: 11 (table above), plus the 13 names of the supplier's `Suggested.lean`, all declared there.
- Dependency check: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed, the targeted build included. The elaborated types of the 42 declarations were compared with the README statements; none has lost a binder.
- Pull request text: title and description agree with the head.
- Overlap check: read PolynomialOrbitsAndCubeGroups, NilsequenceEquidistribution, GowersInverseTheorem, NilpotentLieHeightsAndFiltrations, GowersUniformityNorms; Host–Kra cube groups as abstract groups, horizontal Taylor coefficients, partitions of unity and existence of nilcharacters are owned here and cited by the others; the Leibman square is owned by PolynomialOrbitsAndCubeGroups; nothing has two owners.

Source independence: 19 passages compared with 3 sources, none shared; largest share GT, 32 of 62 locators in the layers; contents compared with GT (§§1–9 and Appendix A): independent, GT's material is spread over Layers 0, 2, 3, 4 and 5, and Layers 1 and 6 have no counterpart.

Research link: Layers 2–5 are the nilmanifold, metric and nilcharacter prerequisites of the quantitative Leibman and factorisation theorems of Green–Tao (2012) and of the inverse theorems of Green–Tao–Ziegler (2012) and Leng–Sah–Sawhney (2024 preprint); rests on the README's Summary and on GT §§1–2, GTZ §6 and LSS §§1–3 as read.

Scope: mainstream mathematics — headline targets are stated in Green–Tao, Ann. of Math. (2) 175 (2012) 465–540, and Green–Tao–Ziegler, Ann. of Math. (2) 176 (2012) 1231–1372; venues read in the bibliography of the Leng–Sah–Sawhney preprint, which is cited for comparison only. No cited author is the pull request's author.

## Not verifiable

- Elaboration of `Suggested.lean` and of probe copies: the worktree's package directory is missing, so `lake env lean` stops before elaborating. The worker's targeted build of this head passed; the one-tactic probes and R05's witness were decided by reading.
- Corwin–Greenleaf, Chapter 5: text not read; no statement cites it by locator.
- Lazard (1954) and Leibman (2002): texts not read; bibliographic details agree with GT's bibliography.
- openai/math at `adc7f124`: not read, so `Suggested.lean` was not compared with it.
- The publication venue of Leng–Sah–Sawhney: only the arXiv version (v3) was read.

## Source issues

- **Misprint** in GT at the paragraph before Lemma A.12, p. 60: the source says a sequence is `Q`-rational if each `γ(n)Γ` is rational; it should be if each `γ(n)Γ` is `Q`-rational, as in Definition 1.17; affects nothing.
- **Misprint** in GT at Definition 2.6: the source refers to properties (iii) and (iv) of Proposition 2.1; it should be Definition 2.1; affects nothing.
- **Misprint** in GTZ at Corollary B.5: the source says the composite `g ∘ h` lies in the polynomial maps from `H` to `K`; it should be from `K` to `G`; affects nothing.
- **Misprint** in GTZ at Example 1 after Definition B.1: the source says `H_i = H` for `i = 0, 1` and `H_i = {0}` for `i > 0`; it should be for `i > 1`; affects nothing.

## For the human reviewers

- **Licence.** The README's Provenance (line 858) says the roadmap was extracted from a Lean development partly derived from openai/math at `adc7f124` (Apache-2.0). That repository was not read, so the names and statements of `Suggested.lean` were not compared with it.
