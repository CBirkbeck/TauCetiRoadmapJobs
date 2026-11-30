# Review of NonnegativePolynomialsAndSumsOfSquares (pull request #3352 at 8de9e85)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every one of the eleven statements was recomputed at its degenerate cases and every Check and worked identity was re-evaluated exactly (the Robinson determinant, the Motzkin certificate, the half-Newton-polytope lattice points, the Powers–Reznick bound at the smallest admissible exponent for binary and ternary forms); all hold, and the sections of Reznick's survey and the equations of Tan cited support the statements as written. There are two small corrections and two format notes, none blocking. Three points are left for the human reviewers: the reliance on one survey for nearly all locators, the paywalled Powers–Reznick paper, and the licence of two outside Lean developments the README offers for reuse.

## C01 — The Mathlib counterexample file proves nonnegativity over a linearly ordered commutative ring, not over "any ordered commutative ring"

In the "Prior formalization" paragraph (README line 455) the Motzkin lemma of Mathlib is described as holding "in any ordered commutative ring". The file at the pin, `Counterexamples/Motzkin.lean` line 22, assumes `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`; without a linear order squares need not be nonnegative, so a reader who takes "ordered" in Mathlib's sense is told more than the file proves. Write "in any linearly ordered commutative ring".

## C02 — The description says the Powers–Reznick paper is cited through Reznick 2000, which does not contain the bound

The description's sentence "the Powers–Reznick paper itself (J. Pure Appl. Algebra 164, 2001) and the original papers of Hilbert, Pólya, … are cited through Reznick 2000 and were not read" is wrong for the first item: §6 of Reznick 2000 states Pólya's theorem without any explicit bound (it mentions only that De Loera and Santos made estimates), and the README itself, in 4.1, takes the bound from Tan 2018, (1)–(2), for two variables and proves the general case. The text that would be right: "the Powers–Reznick paper was not read; its bound is quoted from Tan 2018, (1)–(2), for two variables, and proved in the README for every `n`; the original papers of Hilbert, Pólya, Motzkin, Robinson, Choi–Lam and Choi–Lam–Reznick are cited through Reznick 2000 and were not read".

## N01 — Layer 2 carries two titles

The README has "Layer 2: Hilbert's positive cases"; the section comment of `Suggested.lean` (line 58) has "Layer 2: Hilbert's cases in which nonnegative means sum of squares". One title would let the two files be matched at a glance.

## N02 — The Layer 2 example has a source and no locator

The second representation `x⁶ + y⁶ = (x³ − 2xy²)² + (2x²y − y³)²` (README line 217) is the homogenized form of the example `t⁶ + 1` in Reznick 2000, §3a (Reznick2000 line 96). A locator there would be consistent with the rest of the layer.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `exists_sum_sq_iff_exists_posSemidef` | `M = ∅`; `x²+2xy+2y²`; `x⁴+1` on `{1,x,x²}` | `M = ∅`: both sides `f = 0`. Gram `[[1,1],[1,2]]`, det 1. Family `(1,0,c),(0,−2c,0),(c,0,1)` PSD iff `−1 ≤ c ≤ 0`; `c=−1` gives `(x²−1)²+2x²` | holds | none |
| `exponentVector`, `newtonPolytope` | `f = 0`; constant; wrong variant `conv({0} ∪ supp)` | `f=0`: empty hull. Motzkin: with `0` adjoined nothing changes; for `S` (3.2) adjoining `0` would add degree `<3` exponents, excluded by 3.2's degree count | determines object | none |
| 1.2 `two_smul_exponentVector_mem_newtonPolytope` | `σ = ∅`; `q = 0`; `(x+1)²+(x−1)²`; `(x²−1)²+2x²` | `σ=∅`: `2·0 = 0 ∈ {0}`. `2x²+2`: hull `[0,2]`, exponents `0,1` doubled lie in it. `x⁴+1`: `2·1 = 2 ∈ [0,4]`, coefficient of `x²` is 0 | holds | none |
| 1.3 `exists_eq_sum_sq_choose` | `n=0`; `d=0`; `f=0`; `n=1,d=2` | `n=0`: `C(d,d)=1`, `f=c≥0=(√c)²`. `d=0`: `C(n,0)=1`. Monomials of degree `≤d`: `C(n+d,d)` = card `Sym (Fin (n+1)) d`. `C(3,2)=3` | holds | none |
| 2.1 `exists_eq_sq_add_sq_of_nonneg` | `p=0`; constant; `x⁴−2x³+3x²−2x+1`; `natDegree` junk | `p=0`: `a=b=0`, `0 ≤ 0`. `(x²−x+1)²` expands to the quartic. Leading coefficients of `a²+b²` cannot cancel, so `2 deg ≤ deg p` | holds | none |
| 2.1 Check, `x²+y²+1` | Gram on `{1,x,y}` | each of the six monomials comes from one unordered pair, so Gram = identity, rank 3 > 2 | Check true | none |
| 2.2 `isSumSq_of_totalDegree_le_two` | `σ=∅`; degree 0, 1; `x²−2xy+2y²−2y+1` | linear nonnegative forces constant. Gram rows `(1,0,−1),(0,1,−1),(−1,−1,2)`: trace 4, minors 3, det 0, eigenvalues `0,1,3` | holds | none |
| 3.1 `not_isSumSq_motzkin` | lattice points of half polytope; `M(1,1)`; factored vs expanded | points `(0,0),(1,1),(2,1),(1,2)`; only `(1,1)+(1,1)=(2,2)`; coefficient `−3 < 0`. `M(1,1)=0`. Factored form equals expanded on 200 rational points | holds | none |
| Layer 1 Example, Motzkin certificate | 200 random rational points | `(x²+y²)²M − [(x³y+xy³−2xy)²(1+x²+y²)+(x²−y²)²] = 0` at all | true | none |
| 3.2 `choiLamS_nonneg_and_not_isSumSq` | ten cubic exponents; `S(1,1,1)`, `S(1,2,0)` | barycentric `9a,9b,9c` nonnegative only at `(2,1,0),(0,2,1),(1,0,2),(1,1,1)`; only `(1,1,1)` twice gives `(2,2,2)`; values `0` and `4` | holds | none |
| 3.3 `robinson_nonneg_and_not_isSumSq` | ten points of `Z`; evaluation matrix; Schur form | `R = 0` at all ten; determinant `−128` in my ordering; `(u−v)²(u+v−w) + w(u−w)(v−w) ≥ 0`; `R(1,0,0)=1` | holds | none |
| 3.4 `exists_nonneg_isHomogeneous_not_isSumSq` | `(n,d) = (3,3),(4,2),(3,2),(2,d),(n,1)` | hypothesis true at `(3,3),(4,2)`, false at the other three (Hilbert's positive cases). `Q`: surviving monomials `xy,xz,yz,w²`, no product `xyzw`, coefficient `−4`; `Q(1,1,1,1)=0` | holds | none |
| 4.1 `coeff_pos_of_lt` | `n=0`; `d=0`; `d=1,N=0`; `x²−xy+y²`; `x²−1.9xy+y²`; ternary `∑x²−c∑xy`, `c=1/2, 9/10, 19/20` | `n=0`: hypothesis on `N` forces `N+d>0`, no `β`. Binary: `N=2`, `N=38` give coefficient `0`; `N=3`, `N=39` minimum `1`. Ternary: smallest `N = 5, 29, 59` minimum `1`; one less gives `0` | holds, bound attained | none |
| 4.1 route | each line for general `n` | coefficient `= N!(N+d)^d/β! · F`; `∑(d!/α!)(β)_α = (N+d)⋯(N+1)`; `F ≥ λ − L·t·d(d−1)/2` | route sound | none |
| 4.2 `exists_isSumSq_sum_sq_pow_mul` | `n=0` with `f=−1`; `d=0`; `x⁴−x²y²+y⁴`; `x²−2y²`; `M₃` | `n=0`: `N=1` gives `0`. `(x²+y²)p = x⁶+y⁶`. `x²−2y²` is `−2` at `(0,1)`. `M₃(1,1,1)=0` | holds | none |
| Generality, README against Lean | all 16 elaborated types | every binder explicit, no `variable` block; `[Fintype σ]` in 1.2 and 2.2 as in the README; `↑d * (↑d − 1) / 2` is real subtraction | agree | none |
| C01 | Mathlib lemma hypotheses | `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]` at `Counterexamples/Motzkin.lean:22` | README wording looser | C01 |

- Source locators checked against the text: 12 into Reznick2000 (§2 lines 61–68; §3a lines 79–104; §4a lines 261–268; §4b lines 337–351; §4c lines 381–390; §5b lines 479–521; §6 lines 587–615) and Tan2018 lines 26–37 for (1)–(2); all support the statements.
- Library declarations opened at the pin: 24 in Mathlib (among them `LinearAlgebra/Matrix/PosDef.lean:397`, `Analysis/InnerProductSpace/Positive.lean:574`, `Analysis/Matrix/Spectrum.lean:143`, `Analysis/Matrix/PosDef.lean:42`, `Algebra/MvPolynomial/Funext.lean:83`, `Analysis/LocallyConvex/Separation.lean:223`, `Data/Sym/Card.lean:112`, `Algebra/Polynomial/Div.lean:555`, `Analysis/Complex/Polynomial/Basic.lean:37`, `Algebra/Polynomial/Homogenize.lean:167, 181`, `Analysis/MeanInequalities.lean:395, 402`, `Data/Nat/Choose/Multinomial.lean:351`, `Data/Nat/Choose/Vandermonde.lean:30`, `Topology/MetricSpace/Bounded.lean:320`, `Topology/Order/Compact.lean:255`, `Algebra/Ring/SumsOfSquares.lean:42, 139, 224`) and `Counterexamples/Motzkin.lean`; every name, file and quoted hypothesis in the supplier contracts is as stated.
- Duplication by object: no statement about Gram matrices of polynomials, Newton polytopes, the Motzkin polynomial, Pólya's theorem or sums of squares of polynomials in the pinned Mathlib or Tau Ceti; `TauCeti/Geometry/RealAlgebraic/` exists and holds what the README says.
- Cross-roadmap citations resolved: 3 (HankelFormsAndRealMomentProblems scope, line 487; MixedHodgeModulesAndIrregularHodgeTheory, definition of the Newton polytope with the origin adjoined, line 989; AsymptoticSpectra, Strassen duality). None is a supplier.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: eleven `sorry` warnings and nothing else. One-tactic probe (`simp`, `rfl`, `exact?`) on a copy: none of the eleven closes. Elaborated types read from one pass and compared with the README; nothing changed.
- Headline theorems (1.1, 1.2, 1.3, 2.1, 2.2, 3.1–3.4, 4.1, 4.2): all stated in `Suggested.lean`; none unstatable; no padding.
- Overlap check: the three closest-roadmap lists are empty; read the scope of HankelFormsAndRealMomentProblems, MixedHodgeModulesAndIrregularHodgeTheory, AsymptoticSpectra, RealAlgebraicGeometry (completed; leaves the Positivstellensätze outside) and PositiveDefiniteSequencesAndToeplitzForms (Fejér–Riesz on the circle); nothing shared. QuadraticFormInvariantsPartII mentions in a Check that the Motzkin polynomial is not a sum of squares of polynomials and does not own it. Open pull requests were searched by object (Motzkin, Choi–Lam, sums of squares of polynomials or forms, Hilbert's 17th problem, Positivstellensatz, Powers–Reznick): no other owner.

Source independence: 13 locator passages and 7 further passages (routes of 1.2, 3.3, 3.4 and 4.2, the Conventions, two docstrings) compared with 2 sources, none shared; largest share Reznick2000, 12 of 13 locators; contents compared with Reznick2000 (sections 2, 3a–c, 4a–c, 5a–c, 6, 7): independent — Layer 1 is §5b, Layer 2 is §3a, Layer 3 is §4a, §4c, §4b with §3a, Layer 4 is §6, and the order 1 before 2.2 and 3 is forced by their *Needs:* lines. PowersReznick2001 could not be read.

Research link: Layers 1–3 are the Gram matrix and Newton polytope methods of Choi–Lam–Reznick (1995) and Reznick (1978) applied to the forms of Motzkin, Robinson (1973) and Choi–Lam (1977); Layer 4 is Pólya (1928) with the Powers–Reznick (2001) bound that Tan (2018) refines. Rests on Reznick2000 §4–§6 and Tan2018.

## Not verifiable

- PowersReznick2001 (J. Pure Appl. Algebra 164): paywalled, recorded as uncertified; the bound was checked in Tan2018 (1)–(2) for two variables, and for every `n` by the README's route and exact ternary tests.
- Reznick 1978, Choi–Lam–Reznick 1995, Choi–Lam 1977, Robinson 1973, Hilbert 1888, Pólya 1928: cited through Reznick2000 without their own locators; not opened.
- The descriptions of the outside Lean developments (formal-conjectures, lean-pool, cslib-frontier, atlas-lean, sos) at the commits named: those repositories were not opened.
- Reznick2000 was read as an OCR of the author's scan; several displayed formulas are garbled, the sentences around them are legible.

## Source issues

- none

## For the human reviewers

- Scope: 12 of the 13 section or equation locators point to one survey (Reznick2000); the primary papers are named in the references and were read neither by the author (per the description) nor in this review.
- Licence: README lines 485–496 offer reuse of a lemma of atlas-lean, described there as "Apache-2.0 with a use restriction", and of one of lean-pool; neither repository nor its licence was opened in this review.
- Licence: the README says formal-conjectures states 3.1 and the parent of 3.4 with `sorry`, and the description says `motzkin` once coincided with its expression; the Lean here now uses a factored form. Not compared with that repository.
- Not tested: PowersReznick2001, the source of the bound in 4.1, could not be read; wording was not compared with it.
