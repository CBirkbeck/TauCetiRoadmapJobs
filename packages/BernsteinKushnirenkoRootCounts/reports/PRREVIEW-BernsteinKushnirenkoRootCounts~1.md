# Review of BernsteinKushnirenkoRootCounts (pull request #4860 at b0fa097)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. The routes of every theorem of Layer 2 except Kushnirenko's rest on a body of results (branches of curves at infinity, the deformation of intersection multiplicities, the toric compactification and its facet formula) that no layer, supplier or pinned declaration provides, so the root counts cannot be built from what the roadmap plans; and one sentence of the route of 1.3 is off by a factor `n!`. Every stated theorem, definition and Check was recomputed or read at its locator and found correct as stated. There are three small corrections and two format notes, none blocking, and four points for the human reviewers.

## R01 (P1) — The routes of 2.1–2.5 and 2.7 use results that no layer, no supplier and no pinned declaration provides

An implementer who starts 2.1 needs, before anything else, a theory of branches of a curve in the torus (the weight vector of a branch, its initial coefficients, and the existence of a branch centred outside the torus for a curve of positive dimension), and none of it is a target anywhere. The same holds for each later route. The Dependencies paragraph of Layer 2 (line 431) says so itself: the routes "rest on the cited results of Mondal's Chapters 2 and 3 and Appendices B–E, which are proved there and are not stated here". A citation is not a supplier: the roadmap's two layers are the definitions and the final statements, and the mathematics between them is unplanned.

What I checked. The inputs the routes name are: Lemma 2.16 (2) and Lemma 2.20 on branches (route of 2.1, and through it 2.2, 2.7); Proposition C.8 (1), (2), (5) and Proposition C.9 (4), the behaviour of the isolated count in a one-parameter family (routes of 2.3 and 2.4, Mondal lines 4968–5001); Proposition 3.20 and Corollary 3.21 (14), which need the toric variety of a lattice polytope, its orbits and the order of a rational function along a complete curve (route of 2.3, Mondal lines 1561–1644); Corollary E.9, the lattice facet formula for the volume (route of 2.3, Mondal line 5555). The pinned Mathlib and Tau Ceti have no branch of a curve, no intersection multiplicity of `n` functions at a point and no normal fan (searched by object; the only toric object at the pin is `TauCeti.Toric.Fan.algebraicRealization`), and no roadmap on main or open plans branches at infinity or the family statement C.9.

The smallest change: state these inputs as targets of the roadmap, each with its hypotheses and its locator, in a layer between the present two (or as numbered items of Layer 2 before 2.1), and list them in the `*Needs:*` lines that use them. At least: (a) branches of a curve in the torus, the weight vector and initial coefficients, the nonvanishing of the weight vector exactly for branches centred at infinity, and the vanishing of the initial forms at the initial coefficients (Lemmas 2.16, 2.20); (b) the properties of `torusMultiplicity` the routes use, additivity under products in one slot and the family statement with its criterion for a drop (C.8 (5), C.9 (4)); (c) the facet formula (14) with the compactification it needs; (d) the lattice facet formula for the volume (E.9). For (c), ConeComplexesAndSubdivisions 7.1 plans the normal fan of a polyhedron as a `TauCeti.Toric.Fan`; if that is the intended carrier, cite it and state what must be proved on its scheme.

## R02 (P2) — The route of nonnegativity in 1.3 says `MV` is `n!` times the coefficient `v_{(1,…,1)}`; it is equal to it

In a roadmap whose point of care is the normalization, this sentence (line 195) contradicts the route of 1.2 two paragraphs earlier, which puts `ρ = v_{(1,…,1)}/n!` and proves `n! ρ = mixedVolume`, hence `mixedVolume = v_{(1,…,1)}`. Mondal's Definition 3.1 also takes `MV` to be `v_{(1,…,1)}` itself. Instance: `n = 2`, `P₁ = P₂` the unit square, `area(λ₁S + λ₂S) = (λ₁ + λ₂)²`, so `v_{(1,1)} = 2 = MV(S, S)`, as in the Check of 1.0, and not `MV = 2! · 2 = 4`. The conclusion `MV ≥ 0` is unaffected. Replace "is `n!` times the coefficient" by "is the coefficient".

## C01 — `Finset.sum_powerset_neg_one_pow_card` is not in the file the supplier contract names

The contract under "From Mathlib" (line 526) places it in `Mathlib/Algebra/BigOperators/Ring/Finset.lean`. At the pin it is in `Mathlib/Data/Nat/Choose/Sum.lean`, and it is stated for integer values (`(-1 : ℤ) ^ #m`), so the route of 1.1 uses its cast to `ℝ`. Correct the file name and say that the lemma is integer valued.

## C02 — The fourth Check of 2.0 says every multiplicity is `⊤`; that holds only at the common zeros

For `f₁ = f₂ = 1 + x + y` (line 242) the points off the line have multiplicity `0`, as the Conventions say. Write "the multiplicity is `⊤` at every common zero".

## C03 — "Every statement about `mixedVolume` assumes nonempty polytopes" is contradicted by the symmetry of 1.3

The Conventions (line 49) say this, while 1.3 states symmetry "for all families of sets" and `mixedVolume_comp_perm` has no polytope hypothesis. Write "every statement below except symmetry".

## N01 — Two sentences describe a temporary state of the files

"copied verbatim into `Suggested.lean` until that declaration exists" (README, line 555) and "the copy is to be replaced by that declaration" (the comment before `AddMonoidAlgebra.newtonPolytope` in `Suggested.lean`) will be out of date after the supplier merges. "The definition is that of IrreducibilityCriteriaAndPrimeDivisors 1.4, restated so that the file elaborates" says the same without a time.

## N02 — The module docstring of `Suggested.lean` does not say that the roadmap is the README

It would help a reader who opens the Lean file first to be told that the README is the roadmap, that this file states its headline theorems against the pinned libraries, and that all of them are statable.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.0 `mixedVolume` | `n = 0`; `n = 1` interval; triangle `P`, quadrilateral `Q`; unit square; cube | `1`; `b − a`; areas `1, 3/2, 15/2`, so `MV(P,Q) = 5`; `2`; `6` | agrees with Checks and Mondal (6), (7) |
| 1.1 polarization | `n = 0, 1, 2`; `n = 3` Check; non-symmetric `ρ` | both sides `ρ(∅)`; `ρ(h) − ρ(0)`, `ρ(0) = 0`; `6 · 1308 = 7848 = 7848`; `2 ≠ 1` | true; symmetry needed; F.3, F.4 are for semigroups, nonempty `I`, as said |
| 1.2 Minkowski | `n = 0`; `s = 0, n ≥ 1`; `c = (2, 3)` on `P, Q` | `1 = 1`; `0 = 0`; `2·area(2P+3Q) = 95 = 8 + 60 + 27` | true; D.8 is for real `λ ≥ 0`, F.1 for integer `λ` |
| 1.3 properties | diagonal sum; `P₁ = ∅`; `{0,1}²`; `R = conv{0,(1,1)}`; `a = b = 0` | `∑(−1)^(n−r)C(n,r)rⁿ = n!`; `−1`; `0` vs `2`; `MV(P,R) = 3`, `MV(Q,R) = 2`, `MV(2P+Q,R) = 8`; `0 = 0` | statements true; route sentence on `v_{(1,…,1)}` wrong (R02) |
| Layer 1 Examples | dense `(2,3)`, `(1,2,2)`; Mondal Example 3.26 | `6`, `4`; `MV(P₁,P₂,P₃) = 5` (exact 3-dimensional hull volumes) | agree |
| 2.0 definitions | `ν = 0`; `f = 0`; `x³ − 1` in char 3; coercion `ℕ∞ → ℝ≥0∞` | `initialForm = f`; `0`; one zero of length `3`; elaborates as `ENat.toENNReal` | Definition 3.6 and (80) match; Check wording (C02) |
| 2.1 finiteness | `n = 0`; `m = 0, n ≥ 1`; `(1+x+y, 1+x+y)` | one point; degenerate, zero set infinite; `ν = (−1,−1)` gives `x + y`, zero `(1,−1)` | Corollary 3.13, Lemmas 2.16, 2.20, 3.12 as cited; inputs unowned (R01) |
| 2.2 genericity | `m = 0`; `n = 0`; `m = 1, n = 2`, `A = {0, e₁}`; `A = {0}` | forces `n = 0`, `D = 1`; `D = ∏ cⱼ`; `dim = 1 = m`, every `a + bx` degenerate; constant non-degenerate | Theorem 3.9 hypothesis `m ≥ min{n, dim + 1}` matches |
| 2.3 bound | `n = 0`; `n = 1`; some `fⱼ = 0` | `1 ≤ 1`; at most `max A − min A`; isolated count `0` | Theorem 3.5 (8); route inputs unowned (R01) |
| 2.4 criterion | `n = 0`; `n = 1`; `(1+x+y, 2+x+y)`; bilinear pair; Laurent pair; `fⱼ = 0` | `1 = 1`; always equal; `0 < 1`, degenerate; `5 − 2x − 19x² = 0`, count `2`; quintic in `x`, count `5`; formula gives `−1` | Theorem 3.7; `fⱼ ≠ 0` needed and present |
| 2.5 Bernstein | `n = 0`; `MV = 0`; dense `(2,3)`; Example 3.26 coefficients; `A₁ = ∅` | `1 = 1`; no zeros; `6`; resultant `z⁶ · (degree 6)`, one simple zero `(0,0,−3)` off the torus, so `5`; `⊤ ≠ 0` | Theorem 3.5 (9); first conjunct in Lean follows from the second |
| 2.6 Kushnirenko | `n = 0`; `f₁ = f₂ = 1 + x`; pentagon | `P = univ`, `1 = 1`; both sides `0`, degenerate; area `6`, `2!·6 = 12` | v1 Theorem 3.27 lacks `Vol P > 0`; v5 Corollary VII.10 has it |
| 2.7 strict inequality | `n = 0`; some `fⱼ = 0`; `f₁ = f₂ = 1+x+y` | no point of multiplicity `⊤`; `0 < MV`; `0 < 1` | Proposition 3.28; route through 2.3–2.5 closes |

- Source locators checked against the text: 31 (Mondal v1: Theorems 3.2, 3.5, 3.7, 3.9, 3.11, 3.27, D.8; Definition 3.6; Remarks 3.4, 3.8; Lemmas 2.16, 2.20, 3.12, F.1, F.3; Corollaries 3.13, 3.16, 3.21, E.9, F.4; Propositions 3.14, 3.20, 3.23, 3.28, C.8, C.9; Claims 3.15, 3.17, 3.19, 3.22; Fact B.3; equations (6)–(14), (80), (82); Example 3.26; v5: Theorem VII.7, Corollary VII.10).
- Library declarations opened at the pin: 11 (`Finset.sum_powerset_neg_one_pow_card` in `Mathlib/Data/Nat/Choose/Sum.lean`; `Convex.add_smul`; `convexHull_sum`; `MeasureTheory.Measure.addHaar_smul`; `AddMonoidAlgebra.lift`; `RingHom.ker_isPrime`; `MvPolynomial.funext`; `Ideal.height_le_spanRank_toENat`; `Ideal.isRegularLocalRing_localization_atPrime_of_spanFinrank_le_height`; `TauCeti.IsRegularLocalRing.isCohenMacaulay`; `Module.IsCohenMacaulay.isRegular_iff_supportDim_add_length_eq_supportDim`), and `TauCeti.Toric.Fan.algebraicRealization`.
- Cross-roadmap citations resolved: 6 (IrreducibilityCriteriaAndPrimeDivisors 1.4 at its open head, definition identical to the copy; NonnegativePolynomialsAndSumsOfSquares 1.2; ZeroDimensionalIdeals 2.1; GroebnerGeometry 2.7; MixedHodgeModulesAndIrregularHodgeTheory Layer 10; IntegralGeometryOfConvexBodies, scope).
- Automatic checks: all passed on this head. Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 14 warnings, all `declaration uses sorry`, no error. `#check @name` on all 28 declarations: each type agrees with its README statement; no binder lost; `[IsAlgClosed k]` is on every theorem of Layer 2 and on no definition. No `set_option`, no sorry'd data.
- One-tactic probe (`rfl`, `simp`, `simp_all`, `infer_instance`) on the 14 theorems: none closes. No padding found.
- Downstream use: Bernstein's theorem (2.5, from the Summary), 7 clauses: algebraically closed `k` → Mathlib `IsAlgClosed`; Laurent ring → Mathlib `AddMonoidAlgebra k (Fin n →₀ ℤ)`; nonempty finite supports → `Finset`, hypothesis `hA`; generic coefficients → 2.0 `sparseSystem`, Mathlib `MvPolynomial`; multiplicity and count on the torus → 2.0; all zeros isolated → 2.0 (equality of the two counts); mixed volume of the lattice polytopes → 1.0, 2.0.
- Downstream use: Kushnirenko's criterion (2.6, from the Summary), 5 clauses: Newton polytope → IrreducibilityCriteriaAndPrimeDivisors 1.4; `vol P ≠ 0` → Mathlib `volume`; isolated count → 2.0; `n! vol P` in `ℝ≥0∞` → Mathlib; non-degeneracy → 2.0. Both statements are in `Suggested.lean` and elaborate; the proofs' inputs are the subject of R01.

Overlap check: read UnimodularTriangulationsAndKnudsenMumfordWaterman, CombinatorialConvexPolytopes, IrreducibilityCriteriaAndPrimeDivisors, IntegerHullsAndChvatalGomoryCuts, MixedHodgeModulesAndIrregularHodgeTheory, NonnegativePolynomialsAndSumsOfSquares; shared: the Newton polytope of a Laurent polynomial, owner IrreducibilityCriteriaAndPrimeDivisors 1.4 (cited here, restated only so that the file elaborates); nothing else shared. GroebnerEliminationAndBezout names the BKK bound as outside its scope; IntegralGeometryOfConvexBodies leaves mixed volumes to another roadmap.

Source independence: 16 passages compared with 1 source in two versions (Mondal v1, v5), none shared beyond formulas and statements of a dozen words; largest share Mondal, 66 of 66 locators; contents compared with Mondal Chapter 3 (§§1–7): independent (two layers against seven sections; Layer 1 joins §2 with Appendices D and F; in Layer 2 the order 2.1 → 2.2 → 2.3 → 2.4 → 2.5 is forced by the `*Needs:*` lines, where the source states 3.5 and 3.7 before proving 3.13 and 3.9).

Research link: The headline targets are the theorems of Bernstein (1975) and Kushnirenko (1976) in the characteristic-free form of Mondal (2021, Chapter VII; arXiv v1 Chapter 3), which that book uses for weighted Bézout theorems and counts on affine space; rests on the README's references and the source read.

## Not verifiable

- Bernstein (1975) and Kushnirenko (1976): cited for attribution only; the texts were not read, so the page ranges in the References were not checked.
- The declarations attributed to PaperLib: two files of the cited commit were read through a fetched page summary (definition of `Convex.mixedVolume`, the names in `Basic.lean` and `Properties.lean`); `Polynomial.lean`, `Positivity.lean`, the formal-papers-2023 file and `LaurentZero.lean` were not opened.
- The description's statements about Tau Ceti after the pin (`TauCeti.LaurentRing`): not at the pin, not checked.

## Source issues

- **Error** in Mondal at Theorem 3.27 of arXiv v1 (Chapter 3, §7): the source says that when every Newton polytope is `P` the bound is attained exactly for non-degenerate systems, with no condition on `P`; it should be assumed that `P` has positive volume (for `f₁ = f₂ = 1 + x` in two variables both sides are `0` and the system is degenerate); affects a stated result; corrected in print at arXiv v5, Corollary VII.10.
- **Misprint** in Mondal at Proposition 3.23 of arXiv v1 (Chapter 3, §6): the source says the larger mixed volume has first argument indexed `j`; it should be indexed `1`; affects nothing.

## For the human reviewers

- Scope and boundary: GroebnerEliminationAndBezout (open, another author) lists the BKK bound under "Beyond this roadmap" (its README, line 1499); the description asks that author whether this roadmap may take it. No answer is recorded in the files.
- Licence: `mixedVolume` and the names `mixedVolume_const`, `mixedVolume_comp_perm`, `mixedVolume_nonneg` coincide with google-deepmind/formal-papers, `PaperLib/Geometry/Convex/MixedVolume/` (commit `91adefe6`), on another carrier and normalization; the README discloses it and gives the licence as Apache-2.0, which I did not confirm.
- Reuse inside the project: `AddMonoidAlgebra.newtonPolytope` in `Suggested.lean` (lines 92–93) is a verbatim copy of the declaration of the open roadmap IrreducibilityCriteriaAndPrimeDivisors, on which this pull request depends.
- Sources: all 66 locators are to one book (Mondal, Springer 2021, read as arXiv v1 and v5); the original papers of Bernstein and Kushnirenko are cited for attribution and were not read.
