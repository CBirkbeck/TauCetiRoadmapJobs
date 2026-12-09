# Review of MatroidHodgeTheory (pull request #4869 at a751413)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: the degree map normalised to 1 on maximal-flag monomials, which fixes the sign of every Hodge–Riemann form and every intersection number here, is attributed to MatroidZetaFunctions §2.2, and that section does not state it; nobody owns it. Both findings of the previous review are repaired, and every statement of the Lean file agrees with Adiprasito–Huh–Katz at the locators read, with signs and degrees recomputed. There are three small corrections and two format notes, none blocking, and two facts for the human reviewers.

## R01 (P2) — The degree map with `deg(x_F1⋯x_Fr) = 1` on maximal flags is cited to MatroidZetaFunctions §2.2, which fixes no degree map, so the sign of every Hodge–Riemann form rests on an unowned statement

A Poincaré-duality algebra determines its degree map only up to a nonzero scalar, and Hodge–Riemann is not invariant under `deg ↦ −deg`: for `U_(2,3)` the README's own negative control gives `deg ℓ(c) = c1+c2+c3 > 0` with one sign and a failure at `q = 0` with the other. The README takes the normalisation as supplied: "Its top degree is r, and deg(x_F1···x_Fr)=1 for every maximal flag" in the conventions (line 31), "MatroidZetaFunctions §2.2 for the degree normalization" in the `*Needs:*` of §2.2 (line 219), "ring relations/degree" in §3.1 (line 239), and "The normalized degree map is supplied by §2.2" in the module docstring of `Suggested.lean`. MatroidZetaFunctions §2.2 at its open head states the proper-flat ring, its Hilbert series, Poincaré duality "with top degree r−1", integral perfect pairings by AHK Theorem 6.19, and the order-filter rings with pullback, Gysin maps and decomposition. The word degree occurs there only for the top degree, the cohomological degree and "degree adapters"; no isomorphism `A^top ≅ Z` is fixed and no value on a flag monomial is stated. So an implementer of `NormalizedDegree` has no statement that such a functional exists, and the three Lean theorems that quantify over it would be vacuous without one.

Two further inputs of the same kind are cited nowhere. AHK Proposition 5.8 (p. 23: `x_F1⋯x_Fk·α^(r−k)` equals `α^r` for a flag with `rk F_m = m` and vanishes otherwise) is what turns the flag expansion of Lemma 9.4 into Proposition 9.5; the source says so on p. 58, and §3.1 cites Lemmas 9.3–9.4 only. The degree on the order-filter rings used in §§2.1–2.2 is `deg ∘ Φ_(P^c)` (AHK Definition 6.9, p. 32, and p. 49).

The smallest change: add one target here (§3.1 is the natural place, or the head of §1.3) stating that all maximal-flag monomials coincide with `α^r` in `A^r(M)`, that `deg` is the isomorphism `A^r(M) ≅ Z` sending them to 1, that on `A^r(M,P)` it is the composite with the pullback to the full filter, and Proposition 5.8, with the locators AHK Proposition 5.8, Definition 5.9, Proposition 5.10 (pp. 23–24) and Definition 6.9; then replace "supplied" by "§3.1" in the four places above and in the docstring of `NormalizedDegree`. The alternative is that MatroidZetaFunctions §2.2 states the normalised degree and this roadmap cites that sentence; the description's "supplies rings, degrees, flip decomposition and PD" then becomes true as well.

## C01 — "Nef" is defined as the closure of the ample cone, and then the closure statement is listed as a theorem to prove

The conventions say "nef means membership in its closure" (line 39), §1.1 asks to "prove … N=closure(K)" (line 66), and §3.2 proves `α, β ∈ N` by AHK Lemma 9.7, which shows that they are classes of convex functions. With the README's definition the target of §1.1 is empty and Lemma 9.7 does not give `α, β ∈ N` without it. The two notions agree once `K` is nonempty (AHK Propositions 4.3 and 4.5, pp. 14–15), so no result changes. Define the nef cone as the classes of convex piecewise-linear functions in the sense of Definition 4.1 (AHK Definition 4.2), and keep the closure statement as the theorem.

## C02 — The determinant argument of §1.3 covers `q ≤ a` only, while Hodge–Riemann for `R[x,y]/(x^(a+1), y^(b+1))` is needed for all `q ≤ (a+b)/2`

"For a≤b and 0≤q≤a, its matrix is A_ij=C(a+b−2q,a−i−j)" (line 108). For `a < q ≤ (a+b)/2` the piece `R^q` has dimension `a+1` and the plan says nothing; the smallest instance is `a = 0, b = 2, q = 1`, where the form on `R^1` is `−deg(y·y) = −1` and the required signature is `−1 + (1−1) = −1`. The range is covered by showing that the primitive space vanishes there: `ℓ^(b−a)` is bijective from `R^a` to `R^b` by the case `q = a`, all pieces between have dimension `a+1`, so `ℓ^(a+b−2q+1)` is injective on `R^q`. AHK's sketch (p. 43) passes over this with a reference to the Hilbert function. One sentence in §1.3 stating this step would close it.

## C03 — §1.1 builds the flag fan of `M` without saying how it relates to the flag cones that MatroidZetaFunctions §1.1 owns

MatroidZetaFunctions §1.1 defines the cones `σ_F = Σ_(F∈F) R_≥0·1_F` of flags of flats in `R^E` and says "The fan/flag adapters … are owned here"; its §2.1 uses that they are unimodular. At the full filter, the cones of `Σ_(M,P)` in §1.1 here are the images of those cones (for flags omitting `E`) in `R^E/R·1`, and §1.1 proves again that they form a regular fan. The foundations table cites that roadmap for §2.2 only. A sentence in §1.1 would settle it: the cones and their unimodularity at the full filter are those of MatroidZetaFunctions §1.1 read modulo `R·1`, and what is owned here is the family over all order filters, the cones with element rays `e_i`, and the fan structure in the quotient lattice.

## N01 — Locators that point beside the statement, or are missing

"Propositions4.3–4.8" (line 80) includes Definition 4.6. "Extend the supplied Chow-ring comparison consistently" (line 76) is AHK Proposition 6.3, p. 29, which is not cited. "HR implies HL" in §1.2 is the unnumbered remark at the top of p. 41, between Propositions 7.5 and 7.6.

## N02 — Source numbers are written without a space

"Proposition2.4", "Definitions3.1–3.2", "Lemma7.8", "Theorem8.8" and so on throughout: a reader who searches the README for "Proposition 7.13" finds nothing.

## Earlier findings

- R01 of the previous review (characteristic-coefficient log-concavity absent from the Lean file): repaired. `charPoly`, `charPoly_log_concave` and `reduced_charPoly_coeff_eq_intersection` are declared and elaborate; README line 264, "the latter states the inequality on the actual Whitney polynomial for every finite matroid".
- R02 (star ring and tensor decomposition unowned): repaired. §1.3 lines 121–152 define `A*(star(e,Σ_(M,P)))`, state the product isomorphism, `p_e`, `π_e` and the degree compatibility; the `*Needs:*` line cites the supplier "for the smaller-rank order-filter rings and PD only". What remains of it is the degree map itself (R01 above).
- C01 (sanity check): repaired, the docstring of `alpha_beta_independent` begins "Sanity check". C02 (three locators): repaired, lines 193–194, 240–241, 254–255. C03 (`ℓ1` nef): repaired, "For any ℓ1∈A^1(M)_R, nef ℓ2" (line 246).
- N01–N04: pull-request numbers are gone from the README; docstrings and theorem names are in place; the `U_(2,3)` sign Check is at lines 281–285.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 fans, stars | AHK Def 3.1–3.2, Prop 3.4–3.5 read; `P=∅`; rank-2 flat with 5 points, `r=2` | unreduced fan has a 5-dimensional cone; reduced has `|I|≤r`; star formulas as Prop 3.5(1),(2) | agrees | C03 |
| 1.1 strict submodular ⇒ ample | `U_(2,3)`, `c≡1` on proper nonempty sets | three pair types: `0+1<2`, `0+0<2`, `1+0<2`; `deg ℓ(c)=3` | Check true | none |
| nef cone | Def 4.2, Prop 4.3, 4.5, Lemma 9.7 read | source: nef = convex classes; closure is a proposition | two notions agree | C01 |
| 1.2 forms, signature | `r=2,q=1`, `dim R^1=n` | signature `−1+(n−1)=n−2`: one negative on `ℓ`, `n−1` positive primitive | agrees with Prop 7.6 | none |
| 1.2 HR ⇒ HL | `a∈ker L^q` | `a∈P^q`, `Q(a,a)=0`, so `a=0`; equal dimensions by PD | holds | N01 |
| 1.3 Hankel matrix | general `i,j`; `(a,b,q)=(1,1,1)` | coefficient of `x^(a−i−j)` in `(x+y)^N` is `C(N,a−i−j)`; `[[0,1],[1,0]]`, `det=−1`, sign `(−1)^1` | agrees with Lemma 7.8 | none |
| 1.3 LGV endpoints | sources `(i,−i)`, sinks `(b−q+j,a−q−j)` | east `b−q+j−i`, north `a−q+i−j`, total `N`; hooks for `i<i'` disjoint; reversal sign `(−1)^(q(q+1)/2)` | holds | none |
| 1.3 range of `q` | `a=0,b=2,q=1` | `Q^1=−1`, required signature `−1`; `P^1=0` | true, not covered by plan | C02 |
| 1.3 star ring, `π_e` | Def 5.4, §5.2 (1)–(3), p. 28, Prop 7.13 read; top degrees | `rk F−1 + rk M−rk F−1 = r−1`; `p_e(a)=0 ⇒ x_e a=0`, so `π_e` well defined | agrees | none |
| 2.1 flip | `z=1`; `z≥2`; Claim (1) of Prop 8.7 | `z=1`: no Gysin summand (Prop 6.7); `dim T_Z = z−2+r−z = r−2`; scaling `t^(p−z/2)`; minus sign on `T_Z` | agrees | none |
| 2.2 `hard_lefschetz` | rank 1; `U_(2,m)`, `q=0`; `2q=r` | `ℓ^0=1` on `R`; `1↦(Σc_i)H≠0`; identity at `2q=r` | true | none |
| 2.2 `hodge_riemann` | rank 1; `U_(2,3)` with `c`, `−c` | `deg(a²)=λ²>0`; `deg ℓ=3>0`; `−3` fails | true | R01 |
| `NormalizedDegree` | `r=0`; `deg` and `−deg` | empty product: `deg 1=1`; PD alone allows `−deg`, flags exclude it | determines `deg`; existence unowned | R01 |
| 3.1 `reduced_charPoly_coeff_eq_intersection` | rank 1; `U_(2,m)`; `U_(3,4)`; Boolean 3 | `q=1`: `1=1`; `q=t−(m−1)`: `μ=(1,m−1)`; `(t−1)(t²−3t+3)`: `(1,3,3)`; `(1,2,1)` | true | R01 |
| 3.2 degree inequality | Lemma 9.6 read; `r≥2` | `ℓ1` arbitrary, `ℓ2` nef, as in source | agrees | none |
| 3.2 `intersection_log_concave` | `U_(3,4)`, `k=1`; Boolean 3; `k>r` junk | `1·3≤9`; `1·1≤4`; `α^0β^k` has degree `k≠r`, value 0 | true | none |
| 3.2 truncation | `U_(3,4)` → `U_(2,4)` | `μ=(1,3,3)` and `(1,3)` | agrees with p. 57 | none |
| `charPoly_log_concave` | loop; empty matroid; `U_(2,m)`, `k=1` | `χ=0`; `χ=1`: `0≤0`; `(m−1)·1≤m²` | true | none |
| `charPoly` | against TuttePolynomialAndArrangements §2.1 | same Whitney sum over subsets of `M.E`, same `toNat` ranks | same polynomial | none |
| `alpha_beta_independent` | one-term probe | first half closes by `Ideal.subset_span`; marked as a sanity check | by definition | none |

- Source locators checked against the text: 38 in AHK arXiv v2 (Theorem 1.4; Proposition 2.4; Definitions 3.1–3.2, Propositions 3.3–3.5; Definitions 4.1–4.2, 4.6, Propositions 4.3–4.5, 4.7–4.8; Definition 5.4, §5.2 (1)–(3), Definitions 5.7, 5.9, Propositions 5.8, 5.10; Definition 6.1 and p. 28, Proposition 6.3, Definition 6.9; Definitions 7.1, 7.3–7.4, Propositions 7.2, 7.5–7.7, Lemmas 7.8, 7.11, Propositions 7.13, 7.15–7.16; Lemma 8.1, Propositions 8.2, 8.5, 8.7, Definitions 8.3, 8.4, 8.6, Theorems 8.8–8.9; Lemmas 9.3–9.4, 9.6–9.7, Propositions 9.5, 9.8, Theorem 9.9); printed pages agree with the README's.
- Library at the pin: no matroid Chow ring and no matroid characteristic polynomial in Mathlib (`Mathlib/Combinatorics/Matroid`) or Tau Ceti (no file mentions matroids); `TauCeti/LinearAlgebra/QuadraticForm/Witt/Signature.lean` and `TauCeti/Geometry/Toric/Algebraic/Fan` exist as cited.
- Cross-roadmap citations resolved: 8 (MatroidZetaFunctions §2.2 and §1.1 at its open head; MatroidOptimization §§4.1–4.4, TuttePolynomialAndArrangements §§2.1–2.2 with the largest-element convention, NonintersectingPathsAndLGV §§1.1–1.2, QuadraticFormInvariants Layer 4, on main; AnalyticToricGeometry Layer 0, completed; ConeComplexesAndSubdivisions at its open head). NonintersectingPathsAndLGV §2.2 treats `det C(a_i,b_j)` with strictly increasing `a`; the determinant of §1.3 has constant upper index, so it is not restated. ConeComplexesAndSubdivisions §4.1 defines convexity cell by cell on a cone complex, a different notion from the link condition used here.
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. MatroidZetaFunctions is an open new roadmap and is named in the description's dependency list.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings and nothing else; no `set_option`, no sorry'd data. One-tactic probe (`rfl`, `simp` with the definitions unfolded, `infer_instance`) closes none of the six. Elaborated types of the 20 declarations compared with the README: `ProperFlat`, `FlatPolynomial`, `StrictSubmodular` carry no `[Fintype E]`, which their types do not use; nothing needed was lost. Uniqueness of the quotient `q` in `reduced_charPoly_coeff_eq_intersection` elaborated as a separate example.
- Automatic checks: all passed.
- Downstream use: AHK Theorem 1.4 (HL and HR for `A*(M)_R`), 9 clauses: finite matroid → Mathlib `Matroid`; loopless → `Matroid.IsLoop`; rank `r+1` → `Matroid.eRank`; Chow ring → MatroidZetaFunctions §2.2, `Chow`; graded pieces → `piece`; strictly submodular `c` → conventions, `StrictSubmodular`; `ℓ(c)` and its ampleness → `ampleClass`, §1.1; normalised degree → no provider (R01); HL, HR → §2.2.
- Downstream use: Heron–Rota–Welsh (AHK Theorem 9.9(2)), 6 clauses: `χ_M` → TuttePolynomialAndArrangements §2.1, `charPoly`; reduced coefficients → §3.1; `μ_k = deg(α^(r−k)β^k)` → §3.1, with Proposition 5.8 and the degree unowned (R01); inequality → §3.2; passage from `χ̄` to `χ` → §3.2; matroids with loops → §3.2.

Overlap check: read MatroidZetaFunctions, SwitchingGamesForestCountsAndBracedGrids (no shared object), ToricWeakFactorization with its supplier ConeComplexesAndSubdivisions, MatroidOptimization, TuttePolynomialAndArrangements; the Chow ring, Poincaré duality and flip decomposition are owned by MatroidZetaFunctions §2.2, the flag cones of a matroid by MatroidZetaFunctions §1.1 (C03), the characteristic polynomial by TuttePolynomialAndArrangements §2.1, submodularity by MatroidOptimization Layer 4, normal fans and star subdivisions by ConeComplexesAndSubdivisions; the normalised degree map has no owner (R01).

Source independence: 12 passages compared with 1 source (AHK Theorem 1.4, Definitions 3.1–3.2, 4.1, 5.4, 7.3–7.4, Proposition 3.5, Lemma 7.8, Proposition 7.13, §8.1, proofs of Theorem 8.8 and Lemma 9.6, and three docstrings), none shared beyond formulas; largest share AHK, every locator of the README; contents compared with AHK: sections pair as 1.1 ↔ §§2–4, 1.2 ↔ §7.1, 1.3 ↔ §5.2, §7.2–7.3, 2.1 ↔ §8.1, 2.2 ↔ §8.2, 3.1 ↔ §9.1, 3.2 ↔ §9.2, with §6 left to the supplier; the layers merge source sections and the order is forced by the `*Needs:*` lines of 1.3, 2.1, 2.2 and 3.2, so it is reported to the human reviewers and not raised.

Research link: The headline targets are the main theorems of Adiprasito–Huh–Katz (2018): Hard Lefschetz and Hodge–Riemann for matroid Chow rings (Theorems 1.4, 8.8) and the Heron–Rota–Welsh log-concavity of characteristic coefficients (Theorem 9.9). Rests on the README's source section and the arXiv v2 text read.

## Not verifiable

- The description's statements about an external elaboration job, its hashes and its pins: no record of them is in the repository.
- Ewald's book, to which AHK Proposition 2.4 delegates truncations of polytopes: not opened; the README cites it for no statement of its own.
- The Annals version of AHK: not opened; the README cites arXiv v2, which is the text read.

## Source issues

- **Gap** in AHK at the proof of Lemma 7.8, p. 43: the source says the Hilbert function alone forces the primitive spaces to vanish in degrees above r1; it should be derived from the Lefschetz isomorphism in degree r1 and the constant dimensions between r1 and r2; affects the proof.
- **Misprint** in AHK at the proof of Proposition 7.7, p. 45: the source says the top summand of the block attached to a primitive vector of degree p carries the degree label q; it should be the same vector, of degree p; affects nothing.
- **Misprint** in AHK at the proof of Proposition 5.2, p. 20: the source says the star's ray generators lie in the quotient by the span of a cone indexed by F; it should be the cone indexed by the flag G; affects nothing.

## For the human reviewers

- Scope/arrangement: the roadmap has a single source, AHK (arXiv:1511.02888v2), and its seven sections follow AHK §§2–4, 7.1, 5.2 with 7.2–7.3, 8.1, 8.2, 9.1, 9.2 in order; the order is dependency-forced. Whether that is independent enough is yours to judge.
- Credit: the README's last section credits "Original drafting assistance: **sol 6.1**" (`TauCetiRoadmap/MatroidHodgeTheory/README.md` line 311); whether such a credit belongs in a roadmap is a project decision.
