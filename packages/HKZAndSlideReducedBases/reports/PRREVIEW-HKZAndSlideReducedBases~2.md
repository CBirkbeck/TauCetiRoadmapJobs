# Review of HKZAndSlideReducedBases (pull request #3381 at 038a581)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of Layers 1–3 was recomputed at this head (the exponents of 3.1–3.4, the induction of 2.3, both bounds of 2.2, every Check and example), `Suggested.lean` elaborates with `sorry` as its only warning, and the definitions now built on Tau Ceti's forms, minima, Gram–Schmidt coefficient and unit ball say what the README says. There is one small correction (Tau Ceti already has the dual lattice the Conventions define by hand) and four format notes, none blocking. One locator (Gentry–Peikert–Vaikuntanathan, Lemma 2.2) again could not be read, which leaves one question for the author; four points are for the human reviewers.

## C01 — The dual lattice of the Conventions is Tau Ceti's `ZLattice.dual` cut down to the real span, and the README does not say so

The Conventions define the dual lattice of an independent family `c` as the vectors of the real span with integer pairings (README line 58), and 1.4, 3.0 and 3.5 are stated with it; the list "Already in the libraries" (line 437) and the section "From Tau Ceti" do not mention a dual lattice. A reader concludes that the library has none, and an implementer may build a second one. The pinned Tau Ceti has `ZLattice.dual L` for any `L : Submodule ℤ E` of a real inner product space (`TauCeti/Algebra/Module/ZLattice/Dual.lean`, the `BilinForm.dualSubmodule` of the inner product), with `ZLattice.dual_span_basis` (the dual of the span of a basis is the span of the dual basis, which is the step "its dual lattice is `L(d)`" in the route of 3.5) and `ZLattice.dual_comap_subtype_of_le` (the dual inside a subspace containing `L` is the ambient dual intersected with it). The roadmap's dual lattice of `c` is `ZLattice.dual (span ℤ (range c))` intersected with the real span of `c`; the ambient dual also contains the orthogonal complement of the span, which is why the intersection is needed.

The smallest change: one clause in the Conventions saying this, and an entry for `ZLattice.dual` under "From Tau Ceti". The Lean statements of 1.4 and 3.0 spell the membership out and are equivalent as they stand; whether to restate them with `ZLattice.dual` is the author's choice.

## N01 — The module docstring of `Suggested.lean` says the two Hermite definitions "are to be replaced by that roadmap's declarations"

That clause (line 17) describes a future edit and not the mathematics. "They agree with that roadmap's `hermite` and `hermiteConstant`" would say the same without a plan.

## N02 — The Check of 3.1 writes "the real exponent `1/0 = 0`"

This is the convention for division in Lean's real numbers, not a real exponent; as mathematics the exponent `k/(k−1)` has no value at `k = 1`. "The bound has no meaning at `k = 1`, and with the exponent read as `0` it would say `2 ≤ 1`" keeps the Check and names the convention.

## N03 — Two steps of the route of 2.1 are pinned Tau Ceti declarations that the *Needs:* line could name

The step "adding to `c_i` a vector of the span of `c_{<i}` changes no Gram–Schmidt vector" is `InnerProductSpace.gramSchmidt_eq_iff_sub_mem_span_Iio` (`TauCeti/Analysis/InnerProductSpace/GramSchmidt/Unitriangular.lean`), and the formula "`gramSchmidt f l = f_l − P_l f_l`, also when some `f_j` vanish" used in 1.1 and 1.3 is close to `InnerProductSpace.starProjection_eq_sum_rankOne_gramSchmidtNormed` (`TauCeti/Analysis/InnerProductSpace/GramSchmidt/Ortho.lean`). Neither changes a statement.

## N04 — Layer 3 for block size `k ≥ 3` is still about a predicate the roadmap does not show to be inhabited

The Scope section says so, and block size 2 is covered by 2.1 with 3.5. Existence for every `ε ≥ 0` is a mathematical statement with no running time in it (Nguyen asserts it after Theorem 12, p. 42, and treats the algorithmic form in §1.9.4, pp. 46–47); it would be a natural further target of Layer 3 if the author wishes.

## Questions for the author

- In 1.3 the README says that Gentry–Peikert–Vaikuntanathan's Lemma 2.2 "prints the right side with the index `i` in place of `n−i+1`". Does the lemma index `d_i` by position in the reversed list, or does `d_i` denote the dual vector of `b_i`, orthogonalised in reverse order? In the second reading the printed index is correct (the identity of 1.3 says exactly that the Gram–Schmidt vector attached to the dual of `c_i` is `c*_i/‖c*_i‖²`), and the remark about the source would have to go. I could not read the text: the author's page did not resolve and the ePrint copy was refused.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.0 `basisProj`, `projBlock` | `b = ((2,0),(1,2))`, `i = 1`; `i = 0`; `i > n` | `π_1 b_1 = (1,2) − (1,0) = (0,2) = b*_1`; `i = 0`: empty span, identity; `i > n`: projection off the whole span | agrees | none |
| 1.1 `gramSchmidt_projBlock` | dependent `((1,0),(1,0),(0,1))`, `i = 1` | block `((0,0),(0,1))`, its Gram–Schmidt `(0,0),(0,1)`; `b*_1 = 0`, `b*_2 = (0,1)` | equal; no independence needed | none |
| 1.2 Hermite's bound | hexagonal family; `k = 0` | `1 ≤ (2/√3)(3/4)^{1/2} = 1`; `k = 0`: span `{0}`, no nonzero `v`; `M_{ji} = 0` for `i < j` (upper triangular) | equality; `0 < k` present in Lean | none |
| 1.3 `gramSchmidt_dual_rev` | `c = ((1,0),(1,2))` | `d = ((1,−1/2),(0,1/2))`; Gram–Schmidt of `(d_1,d_0)`: `(0,1/2), (1,0)` = `c*_1/4, c*_0/1`; `d_0` first would give `(1,−1/2)` | reversed order correct | none |
| 1.4 dual bound | `((1,0),(0,2))`; hexagonal | `(1/4)·2 = 1/2 ≤ 1.1547`; `(4/3)(0.8660) = 1.1547 = γ_2` | holds; equality | none |
| 2.0 `IsHKZReduced` | `((1,0),(1/2,1))`; `((2,0,0),(0,2,0),(1,1,1))`; projected blocks | first: `μ = 1/2`, norms² `(a+b/2)² + b² ≥ 1`; second: `μ_20 = μ_21 = 1/2`, `3 < 4`; block `μ` equal to the basis's | accepts, rejects; block claim true | none |
| 2.1 existence | route; `((1,0),(3,1))` | `π_1 c_{l+1} = e_l`; subtracting `round(μ_ij) c_j` changes `μ_il` only for `l ≤ j`; `ℤ²` gets `((1,0),(0,1))` | sound | none |
| 2.2 minima bounds | `((2,0,0),(1,2,0),(1,1,2))`; `((1,0),(1/2,1))`; index shift | norms² 4, 5, 6; minima² 4, 5, 5 (`(1,2,0)`, `(0,−1,2)`); `6 ≤ 7.5`; `(i+3)/4` from 1 is `(i+4)/4` from 0 | holds; factor 1 fails (`6 > 5`) | none |
| 2.3 Schnorr profile | `n = 2, k = 1` hexagonal; induction step | `1 ≤ γ_2 · √3/2 = 1`; coefficient of `B_{k+1}`: `k(n−k−1)/(n−k) − k − 1 = −n/(n−k)`; `Φ_{k+1} = Φ_k + h_{n−k}/(n−k−1)`; `i ≥ n−k ≥ 1` | equality; induction closes | none |
| 3.0 `IsSlideReduced` | `k = 1`, `((2,0),(0,1))`, `ε = 0`; `k = 0`; index shift | dual condition `1 ≤ (1+ε)|z|`; `k = 0`: only `j = 0`, empty block; Nguyen's `j ≡ 1 (mod k)`, `j ≤ d−k` is `k ∣ j`, `j + k < n` | matches (1.44), (1.45) | none |
| `ε ≥ 0` forced (Conventions) | `w = b*_{j+k}/‖b*_{j+k}‖²` | pairings `0, …, 0, 1` with the block; condition reads `1 ≤ 1 + ε` | sound | none |
| 3.1 primal–dual | exponents; `k = 1` | `‖b*_j‖^{k−1} ≤ γ^{k/2}((1+ε)√γ)^k ‖b*_{j+k}‖^{k−1} = ((1+ε)γ)^k ‖b*_{j+k}‖^{k−1}`; `k = 1`: `2 ≤ 1` false | exponent `k/(k−1)`; `2 ≤ k` present | none |
| 3.2 half volume | exponents | `γ`: `k/(k−1) + k/2 + k/2`; `1+ε`: `k/(k−1) + k`; both `k²/(k−1)`; `j + 2k ≤ n` gives the dual block at `j` | agrees with (1.41), (1.49) | none |
| 3.3 Hermite factor | `n = k = 2` hexagonal; exponents; `n = k`, `ε < −1` | `(1.1547·0.8660)^{1/2} = 1`; `1/2 + (n−k)/(2(k−1)) = (n−1)/(2(k−1))`; `C^{(p−1)/(2k)} = ((1+ε)γ)^{(n−k)/(2(k−1))}`; `(1+ε)^0 = 1` | agrees with (1.50) | none |
| 3.4 approximation factor | `n = k`; `q = 0`; `q ≥ 1` | factor `1`; factor `≥ 1` (`ε ≥ 0`, `γ_k ≥ 1`); `qk ≤ m−1 < n`, so `qk ≤ n−k` and each step has `j + k < n` | agrees with (1.51) | none |
| 3.5 HKZ ⇒ slide, `k = 2` | planar dual by rotation; rank-4 example | pairings of `ρc_0/D, ρc_1/D` with `c`: `(0,1), (−1,0)`; `λ_1(dual) = ‖c*_0‖/D = 1/‖b*_{j+2}‖`; example: `π_1 L`, `π_2 L` have minimum 4 | dual condition with `ε = 0` | none |
| Layer 3 example | even rank, `k = 2`, `ε = 0` | `γ_2^{n−2} = (4/3)^{(n−2)/2}`; derived in Lean from 2.1, 3.5, 3.4 in three lines | holds | none |
| `hermite`, `hermiteConstant` on Tau Ceti's minimum | definitions at the pin | `TauCeti.PosDefForm.minimum` is `sInf` of `A.eval x` over `x ≠ 0` integral, `0` in rank 0; LatticePackingsAndPerfectForms 1.1 has the same `sInf` | same object | none |
| C01 dual lattice | `ZLattice.dual` at the pin | `BilinForm.dualSubmodule (innerₗ E) L`; contains `(span c)ᗮ`, so the roadmap's dual is its intersection with the span | see C01 | a clause |

Downstream use: the approximation factor of a slide-reduced basis (Summary; Gama–Nguyen), 7 clauses: independent family → Mathlib `LinearIndependent`; size reduction → Tau Ceti `InnerProductSpace.lllCoefficient`; primal blocks → 1.0; dual blocks and dual lattice → Conventions, 3.0; `γ_k` → `hermiteConstant` (LatticePackingsAndPerfectForms 2.1, bounded by its 1.8); `k ∣ n`, `k ≥ 2` → hypotheses of 3.4; conclusion for every nonzero `v ∈ L(b)` → 3.4.

Downstream use: the successive-minima bounds of an HKZ basis (Summary; Lagarias–Lenstra–Schnorr), 5 clauses: HKZ → 2.0; full rank → `Fin (finrank ℝ E)` with independence; successive minima from 0 → Tau Ceti `ZLattice.successiveMin`, indexed by `Fin (finrank ℝ E)`; unit ball → `ConvexBody.closedUnitBall`; both inequalities → 2.2.

Downstream use: existence of HKZ bases (cited as "HKZAndSlideReducedBases 2.1" by FactorizationOfPolynomials on main), 3 clauses: independent `b` → hypothesis; HKZ `c` → 2.0; same lattice → 2.1. A test corollary (every lattice of even rank has a basis with `‖c_0‖ ≤ γ_2^{n−2} ‖v‖`) elaborates from 2.1, 3.5 and 3.4 with no extra hypothesis.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | LatticePackingsAndPerfectForms 1.1 | on main | yes: `min A` as `sInf` over nonzero integer vectors | same at the two open revisions |
| Conventions, 1.2 | LatticePackingsAndPerfectForms 1.5 | on main | yes: `hermite A = min A / (det A)^{1/n}` | |
| Conventions, 1.2, 2.3, 3.4 | LatticePackingsAndPerfectForms 2.1 | on main | yes: `hermiteConstant`, `1` in rank 0, `1 ≤ γ_n` | |
| 1.2, 2.3, 3.4 | LatticePackingsAndPerfectForms 1.8 | on main | yes: `hermite_le_pow`, `n ≥ 1` | bounds the range of the supremum |
| Conventions, Scope | LatticePackingsAndPerfectForms 2.3, 4.10 | on main | yes: `γ_2 = (4/3)^{1/2}`, `γ_3 = 2^{1/3}`, `γ_4⁴ = 4` | |
| Summary, Scope | GeometryOfNumbersAndQuadraticArithmetic 5.1 | on main | yes: families `Fin n → V`, `lllCoefficient`, zero-based | |
| Scope | EffectiveDiophantineMethods 1.2 | on main | yes: lattice distances from a reduced basis | not used by a target |

- Source locators read in the text: Nguyen 16 of 16 (pp. 12, 13, 19, 36, 40–45; Nguyen lines 436–489, 757–792, 1516–1528, 1659–1936); HS07 4 of 4 (lines 181–183, 499–502, 549–552, 855–882; printed pp. 10, 11, 16–17); ALNS20 2 of 2 (lines 293–296, 546–552; printed p. 13). GPV08: 0 of 1.
- Library declarations opened at the pins: `TauCeti.PosDefForm` (`PosDefForm/Basic.lean:65`), `eval_apply` (:85), `minimum` (`PosDefForm/Minimum.lean:99`), `exists_eval_eq_minimum` (:130), `minimum_one` (:449); `InnerProductSpace.lllCoefficient` (`GramSchmidt/LLL.lean:65`), `IsLLLReduced` (:120) and its two bounds (:149, :169); `ConvexBody.closedUnitBall` (`Analysis/Convex/Body.lean:147`); `ZLattice.successiveMin` (`ZLattice/SuccessiveMinima.lean:111`), `successiveMin_le` (:129), `exists_linearIndependent_gauge_eq_successiveMin` (:402), `monotone_successiveMin` (:411); `Module.Basis.exists_basis_eq_iff` (`Primitive/Basic.lean:295`); `IsPosDef.minimum_le_rpow_mul_determinant_rpow` (`IntegralLattice/PosDef/Hermite.lean:81`); `ZLattice.dual` (`ZLattice/Dual.lean:120`); Mathlib `gramSchmidt_def`, `gramSchmidt_orthogonal`, `gramSchmidt_inv_triangular`, `span_gramSchmidt_Iio`, `gramSchmidt_ne_zero` (`GramSchmidtOrtho.lean:57, 80, 112, 152, 208`), `posDef_gram_of_linearIndependent` (`GramMatrix.lean:108`), `det_of_isUpperTriangular` (`Matrix/Block.lean:607`), `span_of_finite`, `basisOfLinearIndependentOfCardEqFinrank`, `gauge_closedBall`, `Fin.revPerm`.
- Duplication by object: no HKZ, slide or size-reduction predicate, projected block, Hermite invariant or constant of a real form, and no identity `det Gram = ∏ ‖c*_i‖²` in the pinned Mathlib or Tau Ceti (the `PosDefForm`, `GramSchmidt`, `Gram` and `ZLattice` folders read); Tau Ceti's Minkowski-reduced bases (`IntegralLattice/PosDef/Reduction.lean`) are another notion. Only the dual lattice is there (C01).
- Cross-roadmap citations resolved on main: 10 (table above); the two open revisions of LatticePackingsAndPerfectForms keep 1.1, 1.5, 1.8, 2.1, 2.3 and 4.10. FactorizationOfPolynomials on main cites this roadmap's 2.1, which states what it is cited for.
- Elaboration: `Suggested.lean` elaborates with 12 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `trivial`, `simp`, `simp` with the six definitions unfolded, `infer_instance`, `positivity`, `norm_num`): none of the 12 theorems closes. Elaborated types of the 18 declarations compared with the README: no binder lost, generality equal; `j + 1` and `j + k` in `IsSlideReduced` are natural-number sums.
- Headline theorems (2.1, 2.2, 2.3, 3.3, 3.4, with 3.1, 3.2, 3.5) are all stated; nothing is declared not statable.
- Automatic checks: all passed. Dependency check output: `depcheck: 29 roadmaps, 119 edges, 0 problem(s)`. No change outside the roadmap folder.
- Previous review (at 0ffc258): no finding to repair. Its note on the missing reference is taken up ("J. C. Lagarias, H. W. Lenstra Jr. and C. P. Schnorr … cited through [Nguyen] §1.3.4"; docstring "The bounds of Mahler and Lagarias–Lenstra–Schnorr"): repaired. Its note on existence for `k ≥ 3` was an offer and is unchanged (N04). Pull request text read against the head: 12 theorems, 6 definitions, three Tau Ceti imports, suppliers and boundaries as described; no correction.

Overlap check: read FactorizationOfPolynomials, SuccessiveMinima, LatticePackingsAndPerfectForms; Hermite's constant and Hermite's inequality are owned by LatticePackingsAndPerfectForms (1.5, 1.8, 2.1), LLL reduction and its existence by GeometryOfNumbersAndQuadraticArithmetic 5.1 and FactorizationOfPolynomials 6.3, successive minima and Gram–Hadamard by SuccessiveMinima and Tau Ceti; this roadmap cites each and owns none; HKZ and slide reduction have no other owner on main or at the open heads searched.

Source independence: 11 passages compared with 3 sources (Nguyen, HS07, ALNS20), none shared beyond runs of five words forced by the mathematics; largest share Nguyen, 16 of 23 locators; contents compared with Nguyen (§1.2.9, §1.9.2 and §1.9.3 feed Layer 1, §1.3.4 and §1.8.3 Layer 2 with HS07, §1.9.2–1.9.3 Layer 3; 1.1, 2.1 and 3.5 are proved without a source): independent, the order of the layers being forced by the Needs lines of 2.3, 3.1 and 3.5. GPV08 could not be read.

Research link: Layer 3 states the bounds of Gama–Nguyen 2008 for slide reduction, which Aggarwal–Li–Nguyen–Stephens-Davidowitz 2020 extend; 2.3 is the lemma Hanrot–Stehlé 2007 use to analyse Kannan's algorithm; 2.2 is the comparison of Mahler and Lagarias–Lenstra–Schnorr 1990. Rests on the README's references and on Nguyen, HS07 and ALNS20 as read.

## Not verifiable

- 1.3, the locator "GPV08, Lemma 2.2, p. 9" and the statement that it prints the unreversed index: the author's copy did not resolve (three attempts) and the IACR ePrint copy was refused; the identity of 1.3 itself was recomputed and holds as the README states it.
- Scope, "Prior formalization": the three public repositories were not opened in this round; what the README says of their contents is unchecked here.
- Gama–Nguyen 2008, Schnorr 1987 and Lagarias–Lenstra–Schnorr 1990 are cited through Nguyen and HS07 and were not read.

## Source issues

- **Misprint** in Nguyen at §1.8.3, third bullet, p. 36: the source says the shortest vector returned by the call on the second projected lattice lies in the first projected lattice; it should be the second, the lattice the routine was called on; affects nothing.
- **Misprint** in Nguyen at §1.9.2, proof of Lemma 10, first sentence, p. 41: the source derives (1.37) from the first vector being shortest in the lattice of all `d` vectors and from `γ_d`; it should be the first `d−1` vectors and `γ_{d−1}`, as in (1.35) and the next display; affects nothing.
- **Misprint** in HS07 at Lemma 4, p. 11: the source lets `k` range from `0` to `d−1`; it should start at `1`, since `Γ_d(k)` is defined for `k ≥ 1` and the exponent `d/k` needs `k ≠ 0`; affects nothing.

## For the human reviewers

- Scope: 16 of 23 source locators are to one survey chapter (Nguyen, in *The LLL Algorithm*, Springer 2010); the primary papers (Gama–Nguyen 2008, Lagarias–Lenstra–Schnorr 1990, Schnorr 1987) are cited through it and were not read.
- Scope: Layer 3 for `k ≥ 3` concerns a predicate whose existence the roadmap does not prove (`TauCetiRoadmap/HKZAndSlideReducedBases/README.md`, Scope and ownership); whether existence belongs in this roadmap is a choice of scope.
- Licence: `IsSlideReduced` in `TauCetiRoadmap/HKZAndSlideReducedBases/Suggested.lean` shares its name with a declaration of anthropics/formal-math (`lattices/proof/QL/Cited/GN08/Local.lean`, Apache-2.0 per the README); the README says binders and statement differ; not re-read in this round.
- Not tested: GPV08 (one locator, 1.3) could not be read; the README's claim of a misprinted index in its Lemma 2.2 is unchecked.
