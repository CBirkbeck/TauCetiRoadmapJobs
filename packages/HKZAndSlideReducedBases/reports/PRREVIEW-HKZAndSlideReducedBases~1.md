# Review of HKZAndSlideReducedBases (pull request #3381 at 0ffc258)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of Layers 1–3 was recomputed (the exponents of 3.1–3.4, the induction of 2.3, both bounds of 2.2, all Checks and examples) and agrees with the README, with `Suggested.lean` as elaborated, and with the sources read (Nguyen, Hanrot–Stehlé, Aggarwal–Li–Nguyen–Stephens-Davidowitz). There are no small corrections and two format notes, neither blocking. One locator (Gentry–Peikert–Vaikuntanathan, Lemma 2.2) could not be read, and three points are left for the human reviewers.

## N01 — The lower bound of 2.2 is credited to Lagarias–Lenstra–Schnorr in the text, but that paper has no entry under References, and the Lean docstring of `IsHKZReduced.sq_norm_bounds` gives both bounds that name

In 2.2 (README line 229) the upper bound is attributed to Mahler and the lower one to Lagarias–Lenstra–Schnorr, as Nguyen does on p. 19. A reader looking for the latter finds no reference. A line under References "cited through [Nguyen] §1.3.4", as for Gama–Nguyen and Schnorr, would do; the docstring could say "Mahler and Lagarias–Lenstra–Schnorr".

## N02 — Layer 3 for block size `k ≥ 3` is about a predicate the roadmap does not show to be inhabited

The Scope section says so plainly, and for `k = 2` existence is 2.1 with 3.5. The existence of slide-reduced bases for `ε > 0` is a mathematical statement (a potential argument on the block volumes, no running time needed) and would make a natural further target of Layer 3, if the author wishes; Nguyen, §1.9.4, pp. 46–47, is the locator.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.0 `basisProj`, `projBlock` | `b = ((2,0),(1,2))`, `i = 1`; `i = 0` | `π_1 b_1 = (1,2) − (1,0) = (0,2) = b*_1`; `π_0 = id` (empty span) | agrees | none |
| 1.1 `gramSchmidt_projBlock` | dependent `((1,0),(1,0),(0,1))`, `i = 1` | block `((0,0),(0,1))`, its GS `(0,0),(0,1)`; `b*_1 = 0`, `b*_2 = (0,1)` | equal, no independence needed | none |
| 1.2 Hermite's bound | hexagonal `((1,0),(1/2,√3/2))`; `k = 0` | `1 ≤ (2/√3)·(3/4)^{1/2} = 1`; `k = 0`: span `{0}`, no nonzero `v` | equality; `k ≥ 1` needed and present in Lean | none |
| 1.3 `gramSchmidt_dual_rev` | `c = ((1,0),(1,2))` | `d = ((1,−1/2),(0,1/2))`; GS of `(d_1,d_0)` = `(0,1/2),(1,0)` = `c*_1/4, c*_0/1`; unreversed gives `(1,0)` first | reversed index correct | none |
| 1.4 dual bound | `((1,0),(0,2))`; hexagonal | `(1/4)·2 = 1/2 ≤ 2/√3`; `(4/3)(√3/2) = 2/√3` | holds; equality | none |
| 2.0 `IsHKZReduced` | `((1,0),(1/2,1))`; `((2,0,0),(0,2,0),(1,1,1))` | first: `μ = 1/2`, `π_1 L = ℤ(0,1)`; second: `μ_20 = μ_21 = 1/2`, `‖(1,1,1)‖² = 3 < 4` | accepts / rejects as stated | none |
| 2.1 existence | route by induction; `((1,0),(3,1))` | lifting keeps `π_1 c_{l+1} = e_l`; size reduction changes no `b*_i`; `ℤ²` gets `((1,0),(0,1))` | sound | none |
| 2.2 minima bounds | `((2,0,0),(1,2,0),(1,1,2))`; `((1,0),(1/2,1))`; index shift | norms² `4,5,6`; minima² `4,5,5` (`(0,−1,2)` has norm² 5, only `±(2,0,0)` has 4); `6 ≤ (6/4)·5`; Nguyen's `(i+3)/4` from 1 = `(i+4)/4` from 0 | holds; factor 1 would fail (`6 > 5`) | none |
| 2.3 Schnorr profile | `n = 2, k = 1` hexagonal; induction step | `1 ≤ γ_2·(√3/2) = 1`; `(k+1)(A_{k+1}−B_{k+1}) ≤ (n/(n−k))(x_k−B_{k+1}) + nΦ_k ≤ nΦ_{k+1}` recomputed; `Ico (n−k) n` has `i ≥ 1` | equality; induction closes | none |
| 3.0 `IsSlideReduced` | `k = 1`, `((2,0),(0,1))`, `ε = 0`; elaborated body | dual condition `1 ≤ (1+ε)|z|`; body uses `↑j + 1` in ℕ (no wrap-around in `Fin n`) | matches Nguyen (1.44), (1.45) | none |
| 3.1 primal–dual | exponents; `k = 1` | `‖b*_j‖^{k−1} ≤ γ^{k/2}·((1+ε)√γ)^k ‖b*_{j+k}‖^{k−1} = ((1+ε)γ)^k ‖b*_{j+k}‖^{k−1}`; `k = 1`: `2 ≤ 1` false | exponent `k/(k−1)`; `k ≥ 2` needed and present | none |
| 3.2 half volume | exponents | `γ_k`: `k/(k−1) + k/2 + k/2`; `1+ε`: `k/(k−1) + k`; both `= k²/(k−1)`; `j + 2k ≤ n` gives both blocks | agrees with (1.41), (1.49) | none |
| 3.3 Hermite factor | `n = k = 2` hexagonal; exponents; `n = k`, `ε < −1` | `(2/√3)^{1/2}(√3/2)^{1/2} = 1`; `1/2 + (n−k)/(2(k−1)) = (n−1)/(2(k−1))`; `(1+ε)^0 = 1` | agrees with (1.50) | none |
| 3.4 approximation factor | `n = k`; `q = 0`, `n > k`; `q ≥ 1` | factor `1`; factor `≥ 1` since `ε ≥ 0`, `γ_k ≥ 1`; `qk ≤ n − k`, steps `j + k < n` for `j < qk` | agrees with (1.51); `0 ≤ ε` not needed | none |
| 3.5 HKZ ⇒ slide, `k = 2` | 2-dim dual by rotation; rank-4 example | `⟪ρc_0/D, c⟫ = (0,1)`, `⟪ρc_1/D, c⟫ = (−1,0)`; `λ_1(dual) = ‖c*_0‖/D = 1/‖b*_{j+2}‖`; example: `π_1 L`, `π_2 L` have minimum 4 | dual condition with `ε = 0` | none |
| `ε ≥ 0` forced (Conventions) | `w = b*_{j+k}/‖b*_{j+k}‖²` | pairings `0,…,0,1`; condition reads `1 ≤ 1 + ε` | sound | none |

- Source locators read in the text: Nguyen 14 of 14 (pp. 12, 13, 19, 36, 40–45; Nguyen lines 436–488, 758–790, 1516–1528, 1662–1935); HS07 3 (lines 181–183, 499–503, 551–552, 855–882); ALNS20 2 (lines 296, 547–553). GPV08: 0 of 1.
- Library declarations opened at the pins: `ZLattice.successiveMin` (`TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean:111`), `successiveMin_le` (:128), `exists_linearIndependent_gauge_eq_successiveMin` (:407), `monotone_successiveMin` (:416); `Module.Basis.exists_basis_eq_iff` (`TauCeti/Algebra/Module/Primitive.lean:203`); Mathlib `gramSchmidt_def` (`GramSchmidtOrtho.lean:57`), `gramSchmidt_orthogonal` (:80), `gramSchmidt_inv_triangular` (:112), `span_gramSchmidt_Iio` (:152), `gramSchmidt_ne_zero` (:208), `Matrix.posDef_gram_of_linearIndependent` (`GramMatrix.lean:110`), `Matrix.det_of_isUpperTriangular` (`Matrix/Block.lean:404`), `FiniteDimensional.span_of_finite` (`FiniteDimensional/Defs.lean:199`), `basisOfLinearIndependentOfCardEqFinrank` (`FiniteDimensional/Lemmas.lean:292`), `gauge_closedBall` (`Convex/Gauge.lean:590`), `Fin.revPerm` (`Data/Fin/Rev.lean:40`), the `ZLattice/Basic.lean` instances (:318, :441).
- Duplication by object: no HKZ, slide or size-reduction predicate, projected block, or Gram-determinant/Gram–Schmidt product identity in the pinned Mathlib or Tau Ceti (`TauCeti/Analysis/InnerProductSpace/GramSchmidtOrtho.lean` and `Gram/Hadamard.lean` read); none in the roadmaps on main or at the open heads (ExplicitNumberFields and ShortGRH only mention Korkine–Zolotarev bases in a route or an origin note).
- Cross-roadmap citations resolved on main: LatticePackingsAndPerfectForms 0.1, 1.1, 1.5, 1.8, 2.1, 2.3, 4.10; GeometryOfNumbersAndQuadraticArithmetic 1.2.14, 5.1; EffectiveDiophantineMethods 1.2. The eight copied definitions have the bodies of their owners (`LatticePackingsAndPerfectForms/Suggested.lean` lines 53, 60, 66, 176, 210, 224; `GeometryOfNumbersAndQuadraticArithmetic/Suggested.lean` lines 92, 426), in a different namespace.
- Elaboration: `Suggested.lean` elaborates with 12 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`, `positivity`, `norm_num`, `exact trivial`): none of the 12 theorems closes. Elaborated types of all 24 declarations compared with the README: no binder lost, generality equal.
- Headline theorems (2.1, 2.2, 2.3, 3.1–3.5) are all stated; nothing is declared not statable.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`. No change outside the roadmap folder.
- Pull request text read against the head: 12 theorems, 12 definitions, suppliers and boundaries as described.

Overlap check: read LatticePackingsAndPerfectForms, SuccessiveMinima, GeometryOfNumbersAndQuadraticArithmetic; Hermite's constant is owned by LatticePackingsAndPerfectForms (2.1), the Gram–Schmidt coefficient and LLL reduction by GeometryOfNumbersAndQuadraticArithmetic (5.1), successive minima by Tau Ceti and SuccessiveMinima; this roadmap cites each and owns none of them; nothing shared. Ownership against the open pull requests was searched at their heads: no other owner of HKZ or slide reduction.

Source independence: 9 passages compared with 3 sources (Nguyen, HS07, ALNS20), none shared beyond a five-word run forced by the mathematics; largest share Nguyen, 14 of 19 locators; contents compared with Nguyen (§1.2.9, §1.3.4, §1.8.3, §1.9.2–1.9.3 feed Layers 1, 2, 2, 3 respectively, Layer 1 also drawing on §1.9.2–1.9.3, Layer 2 on HS07, 3.5 on no source): independent; the layer order is forced by the Needs lines of 2.3, 3.1 and 3.5. GPV08 could not be read.

Research link: Layer 3 states the bounds of Gama–Nguyen 2008 (slide reduction), which Aggarwal–Li–Nguyen–Stephens-Davidowitz 2020 extend; 2.3 is the lemma Hanrot–Stehlé 2007 use to analyse Kannan's algorithm; 2.2 is the Mahler and Lagarias–Lenstra–Schnorr 1990 comparison. Rests on the README's references and on Nguyen, HS07 and ALNS20 as read.

## Not verifiable

- 1.3, the locator "GPV08, Lemma 2.2, p. 9" and the README's statement that it prints the unreversed index: the author's copy could not be fetched (name resolution failed three times) and the IACR ePrint copy was refused; the identity of 1.3 itself was recomputed and is correct with the reversed index.
- Scope, "Prior formalization": of the three public developments only `Cited/GN08/Local.lean` and `Cited/GN08/Block.lean` of anthropics/formal-math were opened (they contain `IsSlideReduced`, `Sharp`, `DualSharp`, `gsSq_block` on rational Gram matrices, as described); the remaining statements about that repository, cslib-frontier and atlas-lean were not checked.
- Gama–Nguyen 2008, Schnorr 1987 and Lagarias–Lenstra–Schnorr 1990 are cited through Nguyen and HS07 and were not read.

## Source issues

- **Misprint** in Nguyen at §1.8.3, third bullet, p. 36: the source says the shortest vector found in the second step lies in the projected lattice `π_1(L)`; it should be `π_2(L)`, the lattice the routine was just called on; affects nothing.
- **Misprint** in Nguyen at §1.9.2, proof of Lemma 10, first sentence, p. 41: the source derives (1.37) from `b_1` being shortest in `L(b_1,…,b_d)` and the definition of `γ_d`; it should be `L(b_1,…,b_{d−1})` and `γ_{d−1}`, as in (1.35) and the next display; affects nothing.
- **Misprint** in HS07 at Lemma 4, p. 11: the source lets `k` range from `0` to `d−1`; it should start at `1`, since `Γ_d(k)` is defined for `k ≥ 1` and the exponent `d/k` needs `k ≠ 0`; affects nothing (the roadmap states `1 ≤ k < n`).

## For the human reviewers

- Scope: 14 of 19 locators are to one survey chapter (Nguyen, in *The LLL Algorithm*, Springer 2010); the primary papers (Gama–Nguyen 2008, Lagarias–Lenstra–Schnorr 1990, Schnorr 1987) are cited through it and were not read.
- Licence: `IsSlideReduced` in `TauCetiRoadmap/HKZAndSlideReducedBases/Suggested.lean` shares its name with anthropics/formal-math `lattices/proof/QL/Cited/GN08/Local.lean` (Apache-2.0 per the README); binders and statement differ (rational Gram matrix there, a family in an inner product space here).
- Not tested: GPV08 (one locator, 1.3) could not be read; the README's claim of a misprinted index in its Lemma 2.2 is unchecked.
