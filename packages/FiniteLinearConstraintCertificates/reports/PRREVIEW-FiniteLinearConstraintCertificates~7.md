# Review of FiniteLinearConstraintCertificates (pull request #4976 at 36ed7ec)

**Verdict:** accepted

**Summary.** Accepted: no finding. The finding of the previous review (the false control on box preservation in §4.7) is repaired, and no computed instance refutes a statement; all twelve statements of `Suggested.lean` were proved on a scratch copy, so none is false as written. There are three small corrections and two format notes, none blocking. Three scope questions are left for the human reviewers.

## C01 — `actual_relative_affine_outer` is the integer-key statement of §§4.1–4.2, not the real-key statement of §3.4 part 1 under which the Lean file files it.

A reader matching the Lean statement to the prose finds two statements of different generality. §3.4 part 1 (line 303) takes `key : X → (Fin d → ℝ)` and concludes the row over ℝ; the Lean theorem takes `key : X → ι → ℤ` and concludes the row over ℚ, which is §3.4 part 1 followed by the cast reflection of §4.2. The section comment above it reads "Layer 3", and the Summary cites the name for the Layer 3 statement. Either say in §4.2 that this declaration is the statement of §§4.1–4.2 (and move its comment to Layer 4), or state the real-key row of §3.4 part 1 as well.

## C02 — `target_iff_orbit_of_verified_lift` mentions none of the roadmap's objects and follows from its hypotheses in six lines.

As an acceptance target it does not test the finite-box theory: `C` and `R` are arbitrary finite sets, the action on keys is an arbitrary `MulAction`, and `C` only links `hNoLoss` to `hCover`. On a scratch copy the forward direction is `hCover` at `hNoLoss`, then `hInjective` with `hStable`, `hEquivariant` and `hLiftKey`; the reverse is `hStable` at `hLiftTarget`. If it is kept as a composition statement, its docstring would say so, as the docstrings of the two §4.6 statements now do; a statement that tests the roadmap would take `C = checkedCandidates …` with complete bounds and the `permute` action, so that no-loss and the cover come from `actual_key_orbit_covered`.

## C03 — "Realizing every r" in §4.5 (line 496) holds only for representatives whose orbit contains an actual key.

The argument given (apply the inverse to an actual `F` with `key F = g·r`) realizes `r` only when such an `F` exists. With an empty admissible family and nonempty `R`, an action preserving `Adm` and intertwining `key` exists and no `r` is realized. Say "every representative of an actual key".

## N01 — Form of `Suggested.lean` and one repeated paragraph.

The section comments run Layer 1, 2, 4, 3; README order would put the Layer 3 block before Layer 4. The paragraph on sign conditions at the end of §3.4 part 1 (lines 331–337) repeats that of §3.3 and refers to a coefficient `c_j` and a sup-norm estimate that §3.4 does not introduce.

## N02 — "does not preserve" in §4.7 (line 538) means "need not preserve".

A subgroup preserving `P` but not `Q` can still preserve the filtered set (for instance when it is empty).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 feasibility validator | empty rows; zero coordinates | empty sums 0; one empty vector; `simp [checkFeasible]` closes the iff | sound, marked sanity check | none |
| 1.2 upper witness | triangle, objective x, λ=(0,1,1); x=1 with μ=−1 | −y+(x+y)=x, value 2; μE=−1, value −1 | sound | none |
| 1.2 infeasibility | x≤0, −x≤−1, λ=(1,1) | combination 0, value −1<0 | sound | none |
| 2.1 coordinate bounds | triangle; scratch proof of `integer_solution_mem_box` | box [0,2]²; proof by native soundness and `exact_mod_cast` | sound | none |
| 2.2 enumeration | triangle; x=1/2; zero coordinates; L>U | 6 of 9 points; S=∅ with P≠∅; one vector; empty box | sound | none |
| 2.3 orbit coverage | swap; trivial group | orbits {(0,0)},{(0,1),(1,0)},{(0,2),(2,0)},{(1,1)}; (1,0),(2,0) uncovered | sound | none |
| 3.1 perturbation | 0≤x≤2, q=v=1, ε=1/10, δ=0 | R=1/5, x≤6/5; a=9/10, x=10/9: ax=1, x>1 | sound | none |
| 3.2 inclusion transport | same | x=6/5 in relaxation, violates the a=1 row | sound | none |
| 3.3 affine uncertainty | ell=1−p, g=1−3p/4, e=1/4; q=−1,e=1; p=−1 | row 3p/4≤1; g(4/3)=0, ell(4/3)=−1/3; coefficient 0; sup 1 > sum −1 | sound | none |
| 3.4 part 1 / `actual_relative_affine_outer` | scratch proof without sign hypotheses | 0≤Re z≤ell+δ+Σe·p via `Complex.abs_re_le_norm`; cast to ℚ | sound | C01 |
| 3.4 part 3 / `recession_ray_unbounded` | p≥0; p=0; 0·p≤−1,p≥0; p≤1; s=max(0,(M−x₀t)/d_t+1) | ray from 0; Ed=1; Ad=(0,−1), no base point; Ad=1; coordinate >M | sound | none |
| 4.1–4.2 outer inclusion | integer key cast ℚ→ℝ | real row reflects to ℚ by `exact_mod_cast` | sound | C01 |
| 4.3 endpoints | lower bound from −p_t≤0 | witness is that row, value 0 | sound | none |
| 4.4 equality and filter | C⊆B∩P and each p∈B∖C fails P | both inclusions; Q=True recovers S | sound | none |
| 4.5 stable quotient (both Lean forms) | scratch proofs; boxes [0,2]×[0,1] and [0,2]×[0,3] | uncertified: (2,0)→(0,2)∉B; certified: six points stable, (0,3)→(3,0)∉B | sound | C03 |
| 4.6 end-to-end (both) | scratch proofs from `mem_checkedCandidates_iff` | one application each | sound, marked compositions | none |
| 4.7 controls | delete (1,1); x=1/2; two boxes | C≠S; S=∅; values as in the 4.5 row | sound | N02 |
| 4.8 / `target_iff_orbit_of_verified_lift` | scratch proof; unrealizable c∈C; R⊆C | key(g·lift r)=g·r=c so c realized; r=key(lift r)∈C by no-loss | sound | C02 |
| 4.9 dependencies | each arrow against the Needs lines | 3.4→4.2, 1.2→4.3, 2.2/2.3→4.4/4.5; no back edge | sound | none |
| Residual example | a∈[0.9,1.1], ax≤1 | x≤1/a≤10/9<6/5 | sound | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership | TensorProductCombinatorics §1.3, §1.5 | yes (main) | yes | boundary, not a supplier |
| Scope and ownership | ConvexAnalysisAndDuality §§1.4, 5.3 | yes (main) | yes | boundary |
| Scope and ownership | IntegerPolyhedraAndTotalUnimodularity | yes (main) | yes | boundary |
| Scope and ownership | IntegerHullsAndChvatalGomoryCuts, ParetoEfficiencyAndScalarization | yes (open heads) | yes | boundary |
| Downstream instances | CertifiedModularFunctionComputation §§1.1–3.5, CertifiedFourierApproximation, VectorValuedModularFunctions §3.2, ModularRepresentationCertificates, PrincipalPartsOfVectorValuedModularForms | yes (open heads) | yes | consumers only; no Needs line cites them |

Downstream use: candidate inclusion (§4.6, named in the Summary), 7 clauses: X, Adm, key → hypotheses (§4.1); outer inclusion → §§3.4 part 1, 4.2, `actual_relative_affine_outer`; witness soundness → `Matrix.vecMul_add_vecMul_dotProduct_le`; endpoints → `CompleteBounds` (§2.1); box → `integerBox`, `Fintype.piFinset`; filter and Q → `checkedCandidates` (§4.4); C=S → hypothesis. Stated in Lean.

Downstream use: orbit form (§4.6), 2 further clauses: subgroup of `Equiv.Perm ι` with `permute` → §2.3; cover → hypothesis. Stated in Lean.

Downstream use: actual finite-list equivalence (§4.8), 7 clauses: actions on X and on keys → `MulAction` instances; no-loss → §4.6 when its hypotheses hold, else hypothesis; cover, stability, equivariance, restricted injectivity, verified lifts → hypotheses. Stated in Lean (C02).

- Previous review: R01 repaired (§4.7 now contrasts the uncertified box [0,2]×[0,1] with the certified box [0,2]×[0,3]; §§2.3 and 4.5 require box preservation only without complete bounds; `checkedCandidates_stable_of_completeBounds` added). C01 applied (sign binders dropped, §§3.3 and 3.4 say what each sign is for). C02 applied (`hR` and `[Fintype G]` removed). C03 applied by marking the docstrings as sanity checks and compositions. N01 and N02 applied.
- Source locators checked against the text: 1 (Kaibel, Theorem 1(i); Kaibel2010 lines 105–110). The sampled targets carry no source locator; each was checked by computation and by a scratch proof instead.
- Library declarations opened at the pin: the four cited declarations in `TauCeti/Geometry/Convex/Cone/Farkas.lean`, with the hypotheses the supplier contracts give; `arrowAction` and its local-instance attribute in `Mathlib/Algebra/Group/Action/Basic.lean`; `Mathlib/Data/Fintype/Pi.lean`, `Mathlib/Data/Int/Interval.lean`, `Mathlib/LinearAlgebra/Matrix/DotProduct.lean` exist.
- Cross-roadmap citations resolved: 10 roadmaps (3 on main, 7 at open heads), all present with the cited sections.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (12). Elaborated types compared with the README: the dropped binders are unused `DecidableEq` and `Fintype` instances only; nothing changed.
- Probe: all 12 sorried statements proved on a scratch copy (the two validator equivalences by `simp`, the rest in 2 to 15 lines); no duplicate of them found in the pinned Mathlib or Tau Ceti.
- Automatic checks: all passed. No change outside the roadmap folder.

Overlap check: read CertifiedModularFunctionComputation, IntegerHullsAndChvatalGomoryCuts, ParetoEfficiencyAndScalarization, ExactPenalties, FiniteAffineBoundTightening, ConvexLifting, InteriorPointMethods; Farkas witnesses are shared with TensorProductCombinatorics §1.3 and ConvexAnalysisAndDuality §1.4, owner the pinned Tau Ceti file, cited here; nothing else shared (FiniteAffineBoundTightening owns real interval tightening, not integer-box enumeration).

Source independence: 3 passages compared with 1 source (the reference entry and the infeasibility witness of §1.2 against Kaibel Theorem 1), none shared; largest share Kaibel2010, 1 of 1 locators; contents compared with Kaibel2010: independent. No other section cites a source, so five further passages could not be compared.

Research link: none found. The README rests on Farkas' lemma (Kaibel 2010, Theorem 1) and names as intended use the enumeration of integer keys in sibling roadmaps on vector-valued modular functions; no published result is named as using these statements (README only).

## Not verifiable

- Boyd–Vandenberghe, *Convex Optimization*: cited as background with no locator; nothing to verify against it.

## Source issues

- none

## For the human reviewers

- Scope: every one of the 12 statements of `Suggested.lean` was proved on a scratch copy in at most 15 lines; no refereed source states them; the only locator is Kaibel2010 Theorem 1 (README, References).
- Scope: the text is framed as validators and supplied certificates (README §§1.1–2.2, 4.8); whether this is mathematics rather than a checker specification is yours to decide. Research link: none found.
- Scope: the pull request description credits drafting and source review to named AI tools (description, last paragraph).
