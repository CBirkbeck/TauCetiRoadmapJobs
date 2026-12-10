# Review of FiniteLinearConstraintCertificates (pull request #4976 at c372cff)

**Verdict:** needs changes

**Summary.** Changes are needed: one finding. The control in §4.7 that a subgroup preserving `P` but not the box `B` does not give a stable quotient is false under the complete bounds that Layer 4 assumes: there every integer point of `P` lies in `B`, so stability follows without box preservation. The four findings of the previous review are repaired, and no other computed instance refuted a statement. There are three small corrections and two format notes, none blocking, and two scope questions are left for the human reviewers.

## R01 (P2) — Under the complete bounds of §4.3, preservation of `P ∧ Q` already makes the candidate set stable, so the control "a subgroup preserving P but not B does not give the restricted stable quotient" (§4.7) is false.

An implementer who trusts the control will look for a counterexample that does not exist, and a user of §§2.3 and 4.5 is asked to prove box preservation, which the standing hypotheses make unnecessary.

With complete bounds, `S = {z ∈ B | z ∈ P}` is the set of all integer points of `P` (§2.2). If `z ∈ S` and `g` preserves feasibility at `z`, then `permute g z` is an integer point of `P`, hence lies in `B` by the bounds, hence in `S`; the same argument works with `P ∧ Q`. Instance: the triangle with the valid outward box `[0,2] × [0,3]` (upper witness for `y` of value 2 ≤ 3). The swap preserves `P` and does not preserve `B` (it sends `(0,3)` to `(3,0)`), yet `S` is the six triangle points and is swap-stable. I also proved, on a scratch copy of `Suggested.lean`, stability of `checkedCandidates` from `CompleteBounds` and the forward `P ∧ Q` implication alone, using only `mem_checkedCandidates_iff`; it elaborates.

Box preservation is needed only for a box that is not certified, which is the situation of `checkedCandidates_stable` (it has no bounds hypothesis). Smallest change: in §4.7 replace the control by one that is true, for example "for the triangle with the uncertified box `[0,2] × [0,1]`, the swap sends `(2,0) ∈ B ∩ P` to `(0,2) ∉ B`"; and in §2.3 (line 146), §4.5 (lines 457 and 469) say that box preservation is required only when `B` is not certified by complete bounds, and that under §2.1/§4.3 preservation of `P ∧ Q` on `B` suffices.

## C01 — The outer row of §§3.3, 3.4 part 1 and 4.1 does not use `p ≥ 0`, `δ ≥ 0` or `e ≥ 0`, and `actual_relative_affine_outer` carries all three unused.

From `0 ≤ Re z` and `|Re z − ell(p)| ≤ δ + Σ e p` one gets `0 ≤ Σ (q+e) p + v + δ` with no sign condition. A scratch copy of `actual_relative_affine_outer` without `hkey`, `hdelta` and `he` is provable (it elaborates with a complete proof). The signs matter only for the added rows `−p_k ≤ 0` and for the sup-norm transport of §3.3. Either drop the three hypotheses from the Lean statement, or say in §3.4 part 1 which step each sign condition is for.

## C02 — `actual_key_orbit_covered` has two hypotheses that its conclusion does not use.

`hR : R ⊆ C` plays no part (the conclusion follows from `hcover` and candidate inclusion; Lean reports the binder as unreferenced in the three-line proof I wrote on a scratch copy), and `[Fintype G]` adds nothing since `Equiv.Perm ι` is already finite. §2.3 and §4.5 could say that `R ⊆ C` matters only for the quotient reading, as they already do for preservation.

## C03 — Six of the ten sorried statements ask an implementer for nothing new.

On a scratch copy: `checkFeasible_iff` and `checkUpper_iff` close by `simp` with the definition unfolded (each is `decide_eq_true_iff`); `checkUpper_sound` is one application of `Matrix.vecMul_add_vecMul_dotProduct_le` after `checkUpper_iff`; `checkedCandidates_stable` closes by unfolding the filter; `actual_key_mem_checked_candidates` is one application of `mem_checkedCandidates_iff`, and `actual_key_orbit_covered` one application of that. The statements with content are `integer_solution_mem_box`, `mem_checkedCandidates_iff`, `actual_relative_affine_outer` and `recession_ray_unbounded`. If the two validator equivalences are kept as sanity checks that the `Bool` and `Prop` forms agree, mark them as such; the same for the two §4.6 statements as compositions of the box theorem.

## N01 — Form of `Suggested.lean`.

The module docstring does not say that the README is the roadmap; `Feasible`, `checkFeasible`, `UpperWitness`, `checkUpper`, `integerCast`, `integerBox` and `mem_checkedCandidates_iff` have no docstring; there are no layer section comments.

## N02 — The opening summary names no theorem with its hypotheses.

A reader cannot tell from it what is proved: one sentence each for the box theorem (§2.2), the outer row (§3.4 part 1) and candidate inclusion (§4.6), and a clause on the Tau Ceti Farkas file it consumes, would do.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 feasibility validator | empty rows; zero coordinates | empty sums 0; one empty vector; `simp` closes the iff | sound | C03 |
| 1.2 upper witness | triangle, objective x, λ=(0,1,1); x=1 with μ=−1 | −y+(x+y)=x, value 2; μE=−1=c, value −1 | sound | C03 |
| 1.2 infeasibility | x≤0, −x≤−1, λ=(1,1) | combination 0, value −1<0 | sound | none |
| 2.1 coordinate bounds | triangle; empty system x≤0,x≥1 | box [0,2]²; bound 0 coexists with emptiness | sound | none |
| 2.2 enumeration | triangle; x=1/2; zero coordinates; L>U | 6 of 9 points; S=∅, P≠∅; one vector; empty box | sound | none |
| 2.3 orbit coverage | swap; trivial group; box [0,2]×[0,3] | 4 orbits covered; (1,0) uncovered; S stable though B is not | box preservation redundant | R01 |
| 3.1 perturbation | 0≤x≤2, q=v=1, ε=1/10, δ=0 | R=1/5, x≤6/5; a=9/10, x=10/9 gives ax=1, x>1 | sound | none |
| 3.2 inclusion transport | same | x=6/5 in relaxation, violates a=1 row | sound | none |
| 3.3 affine uncertainty | ell=1−p, g=1−3p/4, e=1/4; e=1; p=−1 | row 3p/4≤1, p≤4/3, ell(4/3)=−1/3, g(4/3)=0; coefficient 0; 1>−1 | sound | C01 |
| 3.4 part 1 | empty family; signs dropped | vacuous; 0≤Re z≤Σ(q+e)p+v+δ without signs | sound | C01 |
| 3.4 part 3 recession | p≥0; p=0; 0·p≤−1,p≥0; p≤1 | ray from 0; Ed=1; Ad=(0,−1), no base point; Ad=1>0; d_t=λAd+μEd≤0 | sound | none |
| 4.1–4.2 outer inclusion | cast ℚ→ℝ of the row | row over ℝ reflects to ℚ by `exact_mod_cast` in scratch proof | sound | C01 |
| 4.3 endpoints | lower bound from −p_t≤0 | witness = that row, value 0 | sound | none |
| 4.4 equality and filter | C⊆B∩P, every p∈B∖C fails P | gives both inclusions; Q=True recovers S | sound | none |
| 4.5 orbit and quotient | realization key(g⁻¹F)=r; box [0,2]×[0,3] | g⁻¹(g r)=r; stability holds without B preserved | hypothesis redundant | R01 |
| 4.6 end-to-end (both) | scratch proofs from `mem_checkedCandidates_iff` | 3 lines each; `hR` unreferenced | sound | C02, C03 |
| 4.7 controls | delete (1,1); x=1/2; P kept, B not | C≠S; S=∅; S still stable (six points) | one control false | R01 |
| 4.8 dependencies | each arrow against Needs lines | 3.4→4.2, 1.2→4.3, 2.2/2.3→4.4/4.5; no back edge | sound | none |
| `recession_ray_unbounded` | s = max(0,(M−x₀t)/d_t+1) | A(x₀+sd)≤b+0; coordinate x₀t+s d_t>M | sound | none |
| `checkedCandidates_stable` | arbitrary box, no bounds | closes by unfolding; hB needed here (B=[0,2]×[0,1]: (2,0)→(0,2)) | sound | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership | TensorProductCombinatorics §1.3, §1.5 | yes (main) | yes | boundary, not a supplier |
| Scope and ownership | ConvexAnalysisAndDuality §§1.4, 5.3 | yes (main) | yes | boundary |
| Scope and ownership | IntegerPolyhedraAndTotalUnimodularity | yes (main) | yes | boundary |
| Scope and ownership | IntegerHullsAndChvatalGomoryCuts, ParetoEfficiencyAndScalarization | yes (open heads) | yes | boundary |
| Downstream instances | CertifiedModularFunctionComputation §§1.1–3.5, CertifiedFourierApproximation, VectorValuedModularFunctions §3.2, ModularRepresentationCertificates, PrincipalPartsOfVectorValuedModularForms | yes (open heads) | yes | consumers only; no Needs line cites them |

Downstream use: candidate inclusion (§4.6, README and Summary), 7 clauses: X, Adm, key → hypotheses (§4.1); outer inclusion → §3.4 part 1 / `actual_relative_affine_outer`; witness soundness → `Matrix.vecMul_add_vecMul_dotProduct_le`; endpoints → `CompleteBounds` (§2.1); box → `integerBox`, `Fintype.piFinset`; filter and Q → `checkedCandidates` (§4.4); C=S → hypothesis. Stated in Lean.

Downstream use: orbit form (§4.6), 2 further clauses: subgroup of `Equiv.Perm ι` with `permute` → §2.3; cover → hypothesis. Stated in Lean.

- Previous findings: R01 (no Lean file) repaired, the file states the box, inclusion and orbit theorems; R02 repaired, §1.2 and "From Tau Ceti" cite the four declarations; R03 repaired, the sibling roadmaps stand under "Downstream instances" and no Needs line cites them; R04 repaired, no decoding, timeout, reporting or module-table text remains. C01–C04 and N01–N03 repaired.
- Source locators checked against the text: 1 (Kaibel, Theorem 1(i); Kaibel2010 lines 105–110).
- Library declarations opened at the pin: 4 in `TauCeti/Geometry/Convex/Cone/Farkas.lean` (hypotheses as the supplier contracts give them); `arrowAction` in `Mathlib/Algebra/Group/Action/Basic.lean`; `Fintype.piFinset`, `mem_piFinset` in `Mathlib/Data/Fintype/Pi.lean`; `Mathlib/Data/Int/Interval.lean` exists.
- Cross-roadmap citations resolved: 12 roadmaps (4 on main, 8 at open heads), all present.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (10). `#check` types compared with the README: the dropped binders are unused `DecidableEq` instances only; nothing changed.
- One-tactic probe: 6 of 10 close (C03); two further scratch theorems proved (R01, C01).
- Automatic checks: all passed.

Overlap check: read CertifiedModularFunctionComputation, IntegerHullsAndChvatalGomoryCuts, ParetoEfficiencyAndScalarization, ExactPenalties, FiniteAffineBoundTightening, ConvexLifting, InteriorPointMethods (the last three by object search); Farkas witnesses are shared with TensorProductCombinatorics §1.3 and ConvexAnalysisAndDuality §1.4, owner the pinned Tau Ceti file, cited here; nothing else shared.

Source independence: 3 passages compared with 1 source (the reference entry and the infeasibility witness of §1.2 against Kaibel Theorem 1), none shared; largest share Kaibel2010, 1 of 1 locators; contents compared with Kaibel2010: independent. No other section cites a source, so five further passages could not be compared.

Research link: none found. The README rests on Farkas' lemma (Kaibel 2010, Theorem 1) and names as intended use the enumeration of integer keys in sibling roadmaps on vector-valued modular functions; no published result is named as using these statements (README only).

## Not verifiable

- Boyd–Vandenberghe, *Convex Optimization*: cited as background with no locator; nothing to verify against it.

## Source issues

- none

## For the human reviewers

- Scope: the targets are elementary finite algebra (witness soundness, box filter, orbit cover); six of ten Lean statements close in one step; no refereed source states them; the only locator is Kaibel2010 Theorem 1 (README, References).
- Scope: the text is framed as validators and supplied certificates (README §§1.1–2.2); the earlier program-specification passages are gone, and whether the remaining framing is mathematics rather than checker specification is yours to decide.
- Scope: the pull request description credits drafting and source review to named AI tools (description, last paragraph).
