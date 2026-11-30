# Review of TotalNonnegativityAndBidiagonalFactorization (pull request #3337 at 8a23f98)

**Verdict:** needs changes

**Summary.** Needs changes, for two inputs of proof routes that have no owner; no stated theorem, Check or example was found false, and all twelve statements and every Check were recomputed. Lindström's lemma, on which 2.1, 2.2, 2.4 and 2.5 rest, is neither proved nor cited here, while the open roadmap NonintersectingPathsAndLGV owns it (§1.2); and the triangular test that carries the route of 2.6 is taken from an outside Lean repository, with no target, route or published locator in this roadmap. There are two small corrections and one format note, none blocking, and two points on reuse of outside Lean code for the human reviewers.

## R01 (P2) — Lindström's lemma is used in 2.1, 2.2, 2.4 and 2.5 without an owner, and NonintersectingPathsAndLGV §1.2 already owns it

The *Needs:* line of 2.1 (README line 144) reads "Lindström's lemma and Lemmas 6 and 7 of Fomin–Zelevinsky, whose proofs are recalled in the route". The route recalls the proofs of Lemmas 6 and 7 only; Lindström's lemma is invoked ("by Lindström's lemma each minor is a sum, over the families of vertex-disjoint paths…", line 149), and again through Lemma 6 in 2.2 and 2.5 and for the parameter-sum formula in 2.4 (line 229). No layer here states it, the supplier contracts list no roadmap, and neither pinned library has it (no path-matrix or nonintersecting-path determinant in Mathlib or Tau Ceti at the pins). So an implementer of 2.1 must first prove the lemma, and would prove it a second time: the open roadmap NonintersectingPathsAndLGV states it as `det_pathMatrix` in its §1.2, for a weighted quiver with finitely many paths between the chosen sources and sinks, and its scope section leaves "total positivity of general planar networks" to others, which is exactly the part 2.1 needs on top of it (the network of `imaxWord`, its weight matrix equal to `imaxProduct`, its total connectivity, the unique path families of the initial minors).

Smallest change: in the *Needs:* lines of 2.1, 2.2, 2.4 and 2.5 cite "NonintersectingPathsAndLGV §1.2 (the Lindström–Gessel–Viennot lemma)", add a `### From TauCetiRoadmap.NonintersectingPathsAndLGV` entry to the supplier contracts and a sentence in the scope section, and reword line 144 so that only Lemmas 6 and 7 are said to be recalled. The description's "No roadmap is a supplier" then changes with it, and it should name that roadmap as a dependency. If the dependency is unwanted, the alternative is to state the lemma for the one network used as a target of Layer 2 with its own route.

## R02 (P2) — The route of 2.6 rests on a triangular test that no target, supplier or source locator of this roadmap provides

The whole weight of 2.6 falls on the step at lines 286–288: a lower triangular matrix whose minors on consecutive rows and initial columns are positive is totally nonnegative. The README gives it no proof route and no locator in the literature; the *Needs:* line (269–271) says it is "proved in solved-conjectures (Scope), to be ported or reproved". That is an outside repository, not a supplier: it is not a target here, not a section of a roadmap, not a declaration at the pins. The statement is a theorem in its own right (it is the triangular case of the Cryer and Gasca–Peña criteria that Fomin–Zelevinsky's Theorem 29 quotes), and it does not follow from 1.1, which needs consecutive columns in every position, not initial ones. I checked it on 25,170 integer lower triangular matrices of orders 2 to 4 satisfying the hypothesis, with no violation, so the statement is right; what is missing is its place in the plan.

Smallest change: state the triangular test as a target of Layer 2 (its own numbered item, or a named first step of 2.6) with its hypotheses as in line 505–506, and give it either a route (for instance the induction on the order used in the outside development, described in the roadmap's own words) or a published locator; 2.6's *Needs:* line then cites that item. The pointer to the outside formalization can stay in the prior-formalization paragraph. Closedness of total nonnegativity under limits is continuity of the determinant and needs no more than a clause.

## C01 — The Choudhury locators are not the numbers of the arXiv version that the reference links

The reference list gives arXiv:2103.05624 for Choudhury and, unlike the Fomin–Zelevinsky entry, does not say whose numbering is used. In the arXiv text (v4, the last version, marked there as the final one) the cited results are numbered one higher than in the README: the `S⁺(Ax) ≤ S⁻(x)` theorem quoted from Pinkus 3.3 is Theorem 4.2 (README 3.2 says 4.1, which there is the definition of `S⁻` and `S⁺`), the totally nonnegative one from Pinkus 3.4 is Theorem 4.3 (README 3.3 says 4.2), Whitney density is Theorem 5.4 (README 2.3 says 5.3, which there is a different theorem), and the duality lemma is Lemma 5.5 (README 3.1 says 5.4). Theorem 2.3 agrees. The README's numbers would fit a printing that numbers definitions and examples separately, which I could not read. Either give the arXiv numbers, or say in the reference entry that the numbering is that of the journal version and add the arXiv numbers beside it.

## C02 — The Desnanot–Jacobi identity is needed by 1.1, 1.2 and 4.1 but is stated only inside the route of 1.2

Three targets in two layers list "the Desnanot–Jacobi identity … proved by the implementer", and the Dependencies paragraph of Layer 4 says "4.1 uses no earlier target". The identity appears once, in 1.2 (line 114), in the special form with the last row and column, while 4.1 uses it for two arbitrary rows and columns with the sign `ε`, and 1.1 for a bordered matrix. As written, three implementers each prove it, in three shapes. It would help to state it once, in general form (rows `i < i'`, columns `j < j'`, any commutative ring), as an item of Layer 1 that the three *Needs:* lines cite; neither pinned library has it.

## N01 — The Fallat–Vishwakarma reference lacks its journal

The reference entry gives only the arXiv identifier; the arXiv record lists Linear Algebra Appl. 694 (2024), 360–413. The numbering used (Theorem A, Theorem 2.4, Theorem 3.1) is that of arXiv v4.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Conventions: `imaxWord`, `imaxProduct` | `n = 0..4` from the Lean bodies; `decide` in Lean for `n = 0, 3` | `[]`, `[0]`, `[1,0,1]`, `[2,1,2,0,1,2]`, `[3,2,3,1,2,3,0,1,2,3]`; FZ line 591 gives `(3,2,3,1,2,3)` for order 4 | agrees |
| 1.1 Fekete–Schoenberg | all `4⁹` matrices with entries 1..4, `k = 1,2,3`; `k = 0`, `k > n`; three-term identity `m = 2` by hand | 909 with minors of order ≤ 2 positive, 597 totally positive; both sides agree on every matrix; `k = 0` both sides `1 > 0` | true; source C line 278 |
| 1.2 Cryer | 5945 invertible TN `3×3`, entries 0..3; `[[0,0],[0,1]]`; `n = 0` | count 5945, leading minors all `> 0` (all principal minors too); control has minor 0; empty minor 1 | true; FZ line 602 |
| 2.1 parametrization | Check values; 160 random positive parameter sets, orders 1..4 | `n=1` matrix as stated; Vandermonde from `s=(1,1,1), d=(1,1,2), u=(2,1,1)`; Pascal, 19 minors in `{1,2,3,5,6}`; all products totally positive | true; FZ lines 328, 593 |
| 2.2 uniqueness | `n = 1` formulas; order 3 `LDU` formulas symbolically | `L₂₁ = s₂`, `L₃₁ = s₁s₂`, `L₃₂ = s₁+s₃`; `U₁₂ = u₂`, `U₁₃ = u₂u₃`, `U₂₃ = u₁+u₃` | determines parameters; FZ line 335 |
| 2.3 Whitney density | the two `2×2` limits; the three steps of the route (rank 0, rank `n`) | minors `1,1,1,1+ε,ε` and `ε,1,ε²,2ε,ε²`; bordered minor `0 + δ·det B[1..r] > 0` | route sound; FZ line 419, C line 797 |
| 2.4 Loewner–Whitney | `[[1,1],[1,1]]`, `[[2,0],[1,3]]`; FZ parameter-sum formula on 160 random products | det `d₀d₁ > 0` vs 0; `s=(1/2), d=(2,3), u=(0)`; formula equals sum of parameters each time, 11 at Vandermonde | true; FZ lines 597–642 |
| 2.5 initial minors | all `4⁹` matrices; `[[1,−1],[0,1]]`; Vandermonde | initial-minor test selects exactly the 597; control has `a₁₂ = −1`; initial minors `1×5, 1, 2, 1, 2` | true; FZ line 399 |
| 2.6 test for TN | entries `{−1,0,1,2}` and `{1,2,3,4}`, order 3; the `0/1` control | 488 and 2562 satisfy the hypotheses, all TN; control minor rows/cols `{1,3}` is `−1` | true; FZ line 1409 |
| 2.6 triangular step (R02) | 25,170 lower triangular integer matrices, orders 2–4, satisfying the hypothesis | 0 not totally nonnegative; `P_ε[α|1..k] = (P_ε U_ε)[α|1..k]` since `U[γ|1..k] = 0` unless `γ = 1..k` | statement true, unowned |
| 3.1 duality | all vectors of length 1..6, entries −2..2 | `S⁺ + S⁻(x̄) = length − 1` always; `S⁺(1,0,1) = 2`, `S⁺(0,0,0) = 2`; C sets `S⁺(0) = n` (line 602) | true for all `x` |
| 3.2 `S⁺(Ax) ≤ S⁻(x)` | Vandermonde, 124 nonzero `x`; 9000 random pairs, orders 1..5; `x = 0`; `A = 1` | no violation; `x = 0`: `n−1 > 0`; identity: `2 > 0` | true; C line 606 |
| 3.3 `S⁻(Ax) ≤ S⁻(x)` | two `3×3` matrices, all 125 `x`; 9000 random TN pairs incl. singular; `diag(1,−1)` | no violation; control `1 > 0` | true; C line 614 |
| 4.1 partial Laplace sums | Check matrix; all 2210 TN `3×3` entries 0..2, `l = 0..4`; 750 random TN, orders 1..5; non-TN control; route signs, both cases of `ε` | values `2,0,0 / 2,1,0 / 0,1,0`; partial sums `3,1,1 / −2,2,1 / 0,−1,1`; no violation; control `−12`, det 13 | true; FV Theorem A(1), sign `(−1)^{i+l}` 1-indexed |

- Source locators checked against the text: 18 (FZ: Corollaries 3–4, Theorems 5, 9, 11, 13, 14, 29, Lemmas 6, 7, 15, the formula in the proof of Theorem 14; C: Theorem 2.3, Definition 4.1, Theorems 4.2, 4.3, 5.4, Lemma 5.5; FV: Theorem 2.4, Theorem A and its proof).
- Library declarations opened at the pins: `Matrix.IsTotallyNonneg` (Mathlib `LinearAlgebra/Matrix/Determinant/TotallyNonneg.lean:48`, square, `PartialOrder ι`), `.submatrix` (:52), `Matrix.transvection` (`Transvection.lean:81`), `List.signVariations` and the three cited lemmas (`Data/List/SignVariations.lean:47, 61, 73, 79`), `Matrix.det_succ_row`/`det_succ_column`/`det_mul` (`Determinant/Basic.lean:779, 795, 141`), `Matrix.mul_adjugate` (`Adjugate.lean:263`), Tau Ceti `Matrix.det_mul_eq_sum_prod_mul_det_submatrix` (`LinearAlgebra/Matrix/Divisibility.lean:183`).
- Duplication by object: no total positivity, bidiagonal factorization, `S⁺`, Desnanot–Jacobi or Lindström statement in Mathlib or Tau Ceti at the pins; Tau Ceti's `Data/List/SignVariations.lean` has `signVariations_append`, `signVariations_reverse`, not the targets of Layer 3.
- Cross-roadmap statements resolved: ClusterAlgebras (Layer 6, double Bruhat cells), EigenvalueAndSingularValueInequalities (Fischer, Koteljanskii in Tau Ceti), StochasticOrders (variation diminishing outside its scope), NonintersectingPathsAndLGV §1.2 and scope at its open head.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: `Suggested.lean` elaborates with twelve `sorry` warnings and nothing else. One-tactic probe (`simp`, `simp` with the definitions unfolded, `rfl`) on a copy of the file: all twelve stay open. Each elaborated signature was read against its README statement: same generality, no lost binder.
- Automatic checks: all passed at this head; none set aside.

Overlap check: read NonintersectingPathsAndLGV (the one close roadmap listed), and ClusterAlgebras, EigenvalueAndSingularValueInequalities, StochasticOrders named in the scope; shared object: the Lindström–Gessel–Viennot lemma, owner NonintersectingPathsAndLGV §1.2 (R01); nothing else shared. All open roadmap heads were searched for total positivity, bidiagonal factorization, variation diminishing, Gasca–Peña, Loewner–Whitney: no second owner.

Source independence: 18 passages compared with 3 sources (FZ, C, FV), none shared beyond formulas and statements of a dozen words; largest share FZ, 12 of 22 source mentions in the layers; contents compared with FZ (planar networks; theorems of Whitney and Loewner; double wiring diagrams; factorization schemes; double Bruhat cells; oscillatory matrices): independent, Layer 2 draws on three of its sections in another order and Layers 1, 3, 4 on other sources.

Research link: Layer 2 is the parametrization of Fomin–Zelevinsky (2000, Theorems 13, 14) underlying double Bruhat cells and cluster algebras; Layer 3 is used in Choudhury (2022) for single-vector tests; 4.1 is Theorem A(1) of Fallat–Vishwakarma (2024). Rests on the sources read.

## Not verifiable

- The journal printing of Choudhury (Bull. London Math. Soc. 54): not read; only arXiv v3 and v4 were, so whether the README's numbers are the journal's is open (C01).
- Pinkus, *Totally Positive Matrices*, Theorems 3.3 and 3.4: not read; cited through Choudhury, whose text attributes them as the README says (C lines 606, 614).
- The outside repositories of the prior-formalization paragraph were not cloned. One file of solved-conjectures was looked at online: it contains `isTotallyNonneg_of_lowerTriangular_flag_pos` for `Fin N` matrices and `isStrictlyTotallyPos_of_consecutive_cols` for `ℕ`-indexed ones, as the README says; the other claims about those repositories were not checked.
- FV was read from the arXiv v4 PDF; the sources service did not finish extracting it, so FV has no line-numbered text and its locators above are by theorem number.

## Source issues

- **Misprint** in FV at the proof of Theorem A, §5, printed page 15 (arXiv v4): the source says the two displayed sums after the index-row operation run over `i = 1..l` while their summands depend on `k`; it should be a sum over `k = 1..l`; affects nothing.

## For the human reviewers

- Licence: the route of 2.6 (README lines 269–271, 495–507) proposes porting a proof from solved-conjectures (stated MIT); the prior-formalization paragraph says implementers "may reuse or adapt" atlas-lean, stated Apache-2.0 with a notice restricting machine-learning training use (lines 478–480).
- Reuse: `IsTotallyPos` in `TauCetiRoadmap/TotalNonnegativityAndBidiagonalFactorization/Suggested.lean` line 29 coincides, by the README's own account (line 496–497), with `IsStrictlyTotallyPos` of solved-conjectures; both are Mathlib's `Matrix.IsTotallyNonneg` with `<`.
