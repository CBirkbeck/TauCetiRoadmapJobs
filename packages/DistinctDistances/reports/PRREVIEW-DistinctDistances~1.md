# Review of DistinctDistances (pull request #7221 at 6876234)
**Verdict:** accepted

**Summary.** Accepted. There are no findings. Every sampled statement holds as written: the Elekes–Sharir coordinates and their sign convention, the 6N bound for quadrics, the degree reduction with C = 80, the induction constants of §3.3 and §3.4, and the N³ log N bound. Each sampled locator matches Guth–Katz or Guth's lecture notes. The quadric route of §2.3 also repairs a false degree claim in the source's proof of Lemma 2.9 (recorded under source issues). There are three small corrections: a scope sentence that §3.1 contradicts, the Tau Ceti declaration that realises PolynomialMethodInCombinatorics 3.1, and a supplier the description leaves out. There are also three format notes. None of them blocks, and nothing is left for a human to decide.

## C01 — The scope section says incidence bounds for points and lines in ℝ³ are not treated, but §3.1 states one.

A reader checking ownership gets two answers. Line 554 says the roadmap owns "incidences and rich points of lines in ℝ³ by projection". §3.1 states `incidences_lines_le`, the bound `C (#S^(2/3) L^(2/3) + #S + L)` (line 294), and PolynomialPartitioningAndIncidences hands "incidences of points and lines in ℝ³" to this roadmap. But lines 579–580 list among the things not treated "incidences of points and lines in `ℝ³` in the form of a bound for the number of incidences rather than of rich points". The excluded object is presumably the refined incidence bound with a condition on the lines in a plane (Guth, lecture of 2 November 2012, Theorem 0.1), whose rich-point form is §3.4. If so, say that: "the incidence bound for points and lines in ℝ³ with at most B lines in any plane; §3.4 states its consequence for rich points".

## C02 — The supplier contract says PolynomialMethodInCombinatorics 3.1 is implemented by the dimension formula, but the pinned Tau Ceti proves 3.1 itself.

Lines 632–633 say 3.1 and 3.3 are "both implemented by the Tau Ceti declarations above", meaning `TauCeti.finrank_restrictTotalDegree` and `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero`. The first is only the dimension count that 3.1 uses. At the pin, 3.1 itself is `Finset.exists_ne_zero_totalDegree_le_eval_eq_zero` in `TauCeti/RingTheory/MvPolynomial/VanishingOnFinset.lean`: a nonzero polynomial of total degree at most `b` vanishes on any finite `S ⊆ Kⁿ` with `#S < (b + n choose n)`. An implementer of §3.2 would look for that declaration. Name it there, on the *Needs:* line of §3.2 (lines 360–364) and in the "already in the libraries" list (lines 560–562).

## C03 — The description does not list PolynomialMethodInCombinatorics among this roadmap's suppliers.

The description says DistinctDistances "uses the two roadmaps above and the bound on sums of two squares from AnalyticNumberTheoryPartI". But §3.2 cites PolynomialMethodInCombinatorics §§3.1 and 3.3 on its *Needs:* line (line 360), and the README's supplier contracts list it. Would read: "It uses the two roadmaps above, PolynomialMethodInCombinatorics 3.1 and 3.3 (through Tau Ceti) for polynomials vanishing on lines, and the bound on sums of two squares from AnalyticNumberTheoryPartI for the square grid."

## N01 — About twenty-five proposed names are in code font in the API bullets but are not declared in `Suggested.lean`.

Examples: `distinctDistances_mono`, `distinctDistances_eq_empty_iff`, `distinctDistances_image_isometry`, `esLine_injective`, `esLine_skew`, `richPoints_anti`, `motionCount`, `rotationCoord`, `incidences_lines_le`, `card_richPoints_succ`, `exists_polynomial_vanishing_on_lines_sqrt` (lines 66–69, 148–203, 228–236, 294–301, 326). A reader cannot tell them from declared names. Write them as prose, or mark them as proposed names.

## N02 — `exists_polynomial_vanishing_on_lines` quantifies over `K : Type` (`Suggested.lean`, line 125), but the README says any infinite field.

`∀ (K : Type*) …` in the statement would match the README.

## N03 — Several sections of one supplier are cited as `LinesOnSurfacesInThreeSpace §1.1, §1.2, §1.3, §2.1`.

This occurs on lines 265, 286, 312, 360, 405, 472 and 491. House style is `§§1.1, 1.2, 1.3 and 2.1`. The citation reader parses the present form correctly, so this is form only.

## Verified sound

| statement | instances tried | values computed (roadmap / check) | result | change |
|---|---|---|---|---|
| 1.1 `distinctDistances`, Erdős bound | unit square; equilateral triangle; N = 1 | square: {1, √2}, 4−2 = 2 ≤ 8; triangle: 1 ≤ 2; N = 1: ℕ-subtraction 0 ≤ 0 | holds | none |
| 1.2 Cauchy–Schwarz bound | square; triangle; N = 0, 1 | square: n₁ = 8, n_√2 = 4, #Q = 80, 144 ≤ 160; triangle 36 ≤ 36 (equality) | holds; matches Guth–Katz, Lemma 2.1 proof | none |
| 1.3 grid | n = 2, 3 | n = 3: squared distances {1,2,4,5,8}; 3, 6, 7 not sums of two squares; bound from ANT-I §3.13 at X = 2n² | holds | none |
| 2.1 motions and quadruples | P = {0,1}; identity | #Q = 4; motions id, z ↦ 1−z, count 2 each; (2·2−2)·2 = 4; m(m−1) = ∑_{k=2}^{m}(2k−2) | holds; matches GK eq. (2.2), Lemma 2.4 | none |
| 2.2 coordinates, `esLine` | a = e^{iθ}; p = 0, c = 1, t = 0, 1 | i(a+1)/(a−1) = cot(θ/2); inverse a = (t+i)/(t−i); c = (p+q)/2 + t·i(q−p)/2; t = 1: a = i, 0 ↦ 1−i, line point 1; GK sign gives −i | holds; agrees with Guth lecture 11 Prop. 2 | none |
| 2.3 planes, quadrics (6N) | f = x²+y²−t²−1, p = 0; empty Z(f) | V₀·∇f = 2t f (degree 3), g = 0; ODE order m−1 vs ≥ m; 3 bad points ⇒ ∇f ≡ 0; count 2N+4(N−2) = 6N−8 | holds | none (source error recorded) |
| 3.1 projection, `card_richPoints_le` | L concurrent lines; 2m axis lines in a plane | P_k = 1 point ≤ C·L/k; m² vs L²/8 = m²/2 | holds; GK Thm 4.6 | none |
| 3.2 degree reduction | L = 1; regulus x₁x₂ = x₃ with A = m; A ≤ 20√L | D = 3 ≤ 4, (5)(6) = 30 > 6; √3456 ≈ 58.8 ≤ 60; 4/μ ≤ A/(36L) < 1/36; 60+17.8 ≤ 80; 2 = L/A | holds | none |
| 3.3 two and three lines | K₀ = 400; regulus with B = √L | 120/400 + 83200/400² = 0.82 < 1; 80/400 + 32000/400² = 0.4 < 1; 9d ≤ 720B/K₀ < K₀B; without quadric bound: L²/4 > K₀L^{3/2} | holds | none |
| 3.4 k-rich lines | {1..m}³ with k = 3, B = 2m; k = 2 regulus | (6L/k²)^{3/2}·4/k² ≈ 58.8L^{3/2}k⁻⁵ ≤ Φ/4 for k ≥ 7; Hölder 18·2^{2/3} ≈ 28.6 ≤ 29; k = 2: L²/4 vs O(L^{3/2}) | holds; GK Thm 4.5 | none |
| 4.1 #Q ≤ C N³ log N | N = 2; N points on a line | N³+12K₀N³+6CN³∑_{3}^{N}1/k; ∑ ≤ log N − 1/2; line: ∑4(N−δ)² ≈ 4N³/3 | holds; GK Prop. 2.2 | none |
| 4.2 Guth–Katz | N = 2; N = 1 junk | (N²−N)² ≥ N⁴/4; #D ≥ N/(4C log N); N = 2: c ≤ (log 2)/2 ≈ 0.347; N = 1: Lean 0 ≤ 0 | holds; GK Thm 1.1 | none |
| C01 scope sentence | §3.1 vs line 579 | §3.1 states an incidence bound in ℝ³; line 579 excludes one | contradiction in commentary | C01 |
| C02 PMC 3.1 | Tau Ceti at pin | `Finset.exists_ne_zero_totalDegree_le_eval_eq_zero` exists; README names only dimension count | pointer imprecise | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | AnalyticNumberTheoryPartI §3.13 | main | yes: `landau_ramanujan`, count ∼ C X/√log X | route derives bound for all X ≥ 2 |
| 2.3 | LinesOnSurfacesInThreeSpace §1.1 | PR head | yes: line in Z(P) iff restriction zero | |
| 2.3 | LinesOnSurfacesInThreeSpace §1.2 | PR head | yes: `plane_subset_zeroLocus_iff_dvd` | |
| 2.3 | LinesOnSurfacesInThreeSpace §1.3 | PR head | yes: `dvd_of_lines_subset`, infinite field | 5 > 2·2 lines |
| 2.3 | LinesOnSurfacesInThreeSpace §2.1 | PR head | yes: point on three lines is critical or flat, char 0 | |
| 3.1 | PolynomialPartitioningAndIncidences §3.1 | PR head | yes: `incidences`, `HasDegreesOfFreedom` | |
| 3.1 | PolynomialPartitioningAndIncidences §3.2 | PR head | yes: k = 2, s = 1 for lines | |
| 3.1 | PolynomialPartitioningAndIncidences §3.3 | PR head | yes: C(n²/r³ + n/r) for lines | |
| 3.2 | PolynomialMethodInCombinatorics §3.1 | main | yes | realised in Tau Ceti (C02) |
| 3.2 | PolynomialMethodInCombinatorics §3.3 | main | yes | |
| 3.2 | LinesOnSurfacesInThreeSpace §1.1 | PR head | yes | |
| 3.3 | LinesOnSurfacesInThreeSpace §5.3 | PR head | yes: ≤ 13d², plane / irreducible quadric / ≤ 9d | |
| 3.3, 3.4 | LinesOnSurfacesInThreeSpace §5.2 | PR head | yes: ≤ 5d², plane / ≤ 3d points on two further lines | |
| 3.4 | PolynomialPartitioningAndIncidences §2.2 | PR head | yes: n = 3, degrees ≤ 18·2^{J/3}, classes ≤ #S/2^J | |
| 3.4 | PolynomialPartitioningAndIncidences §2.4 | PR head | yes: `line_card_signClass_le` | |

- Downstream use: `card_distinctDistances_ge`, 5 clauses: finite P in `EuclideanSpace ℝ (Fin 2)` → Mathlib; `distinctDistances` → §1.1; N ≥ 2, c > 0, `Real.log` → Mathlib; bound → §1.2 + §4.1; transport → §1.1 isometry invariance + `Complex.orthonormalBasisOneI`.
- Downstream use: `card_distanceQuadruples_le_mul_log`, 6 clauses: Q(P) → §1.2; reduction → §2.2; plane and quadric bounds → §2.3; P₂ → §3.3; P_k, k ≥ 3 → §3.4; harmonic sum → `harmonic_le_one_add_log`.
- Downstream use: `card_richPoints_two_le`, 5 clauses: lines/planes → `IsLine`/`IsPlane`; irreducible degree-2 Q → Mathlib `Irreducible`, `totalDegree`; low-degree polynomial → §3.2; structure → LinesOnSurfacesInThreeSpace §5.3 (Lean signature over `[Field K] [CharZero K]`, same carriers); induction step → §3.1 `card_richPoints_succ`.
- Source locators checked against the text: 23 (Guth–Katz 16 by arXiv v3 numbering; Guth lectures 11, 12, 15, 20, 24: 7). Elekes–Sharir fetched, cited as a whole.
- Library declarations opened at the pin: 14 Mathlib (e.g. `Mathlib/GroupTheory/CosetCover.lean` `Subspace.biUnion_ne_univ_of_top_notMem`; `Mathlib/Probability/Moments/Variance.lean` `IndepFun.variance_sum`, `meas_ge_le_variance_div_sq`; `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean` Markov) and 4 Tau Ceti.
- Cross-roadmap citations resolved: 15 (table above). Elaboration: `lake env lean` of `Suggested.lean`, 15 `sorry` warnings only; `#check` of the elaborated types matched the README; one-tactic probe (`rfl`, `simp`, `omega`, `norm_num`, `positivity`, `decide`) closed none of the 15 theorems.
- Dependency check: `depcheck: 44 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. Citation-sign reader: 0 problems.
- Automatic checks: the six undeclared code-font names became N01; the bare `import Mathlib` note is not a remark.
- Overlap check: read PolynomialMethodInCombinatorics (main and its open revision), IncidenceGeometryAndTheCrossingLemma (open), LinearAlgebraMethodInCombinatorics (main). Shared: polynomials vanishing on finite sets and along lines, owned by PolynomialMethodInCombinatorics and cited here. Planar point–line incidences are consumed from PolynomialPartitioningAndIncidences; IncidenceGeometryAndTheCrossingLemma also states Szemerédi–Trotter in ℝ², which concerns that supplier, not this folder. Nothing else is shared. No public formalisation matches a declaration; the formal-conjectures Erdős 89 file states a big-O variant under other names.

Source independence: 24 passages compared with 2 sources (Guth–Katz; Guth's lecture notes, five lectures), none shared beyond forced formulas; largest share Guth–Katz, 18 of 26 locators; contents compared with Guth–Katz §§1–4: independent (Layers 1–2 both draw on its §2, Layer 3 merges §§3–4 by other routes, Layer 4 is the conclusion its §2 states; the *Needs:* lines force this order).

Research link: Layers 2–4 are the Elekes–Sharir reduction and the incidence theorems for lines in ℝ³ with which Guth and Katz (Ann. of Math. 2015) prove the N/log N bound for Erdős's distinct distances problem; rests on README motivation and Guth–Katz §§2–4.

Scope: mainstream mathematics — headline targets stated in Guth–Katz, Ann. of Math. 181 (2015) 155–190 (verified on the Annals page) and Elekes–Sharir, Combin. Probab. Comput. 20 (2011) 571–608 (verified on the Cambridge page); combinatorial geometry; no cited source is by the pull request's author.

## Not verifiable

- Erdős (1946) and Elekes–Kaplan–Sharir (2011): named without locators; not opened.
- AnalyticNumberTheoryPartI §3.13's own source for the Landau–Ramanujan theorem: the supplier's citation, not checked here.

## Source issues

- **Error** in GuthKatz at proof of Lemma 2.9, p. 9: the source says V·∇f has degree 2 because f does; V has entries of degree 2, so V·∇f has degree 3 (2z f for x²+y²−z²−1); it should subtract 2z·f or use seven lines; affects the proof.
- **Misprint** in GuthKatz at proof of Lemma 2.12, p. 11: the source cites Proposition 2.4; it should be Lemma 2.4; affects nothing.
- **Misprint** in GuthKatz at equation (2.3), p. 8: with θ counterclockwise the printed direction has the wrong sign in its first two coordinates; the printed line is that of the pair (q, p); affects nothing.
- **Misprint** in GuthLect11 at the definition before Lemma 1, p. 1: the displayed set d(P) ranges over all pairs and so contains 0; it should require p₁ ≠ p₂, as the text says; affects nothing.

## For the human reviewers

- none
