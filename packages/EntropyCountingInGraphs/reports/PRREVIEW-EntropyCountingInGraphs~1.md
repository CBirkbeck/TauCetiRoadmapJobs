# Review of EntropyCountingInGraphs (pull request #3368 at 7867459)

**Verdict:** accepted

**Summary.** Accepted: no finding. The eight statements were recomputed on degenerate and small instances (empty vertex type, `d = 0`, zero rows, non-symmetric targets, `K_3`, `K_4`, `C_5`–`C_8`, `K_{3,3}`, Petersen) and all hold, every route step was followed, and every locator into Galvin's notes and Zhao's paper was read at its place and supports the statement. There are two small corrections and three format notes, none blocking. Two points are left for the human reviewers: the main source is an arXiv set of lecture notes, and the Lean file was not compared against the public formalisations the README lists.

## C01 — `subLabel` is declared in `Suggested.lean`, but no statement of the file uses it.

The Lean file keeps only the definitions a stated theorem needs. `labelEntropy` is needed by the local entropy inequality (2.1); `subLabel` (line 65 of `TauCetiRoadmap/EntropyCountingInGraphs/Suggested.lean`) occurs in no theorem there: it is used only in the route of 2.2 in the README, through the supplier's submodularity inequality. An implementer reading the file would look for the statement it serves and find none.

The smallest repair is to drop the `subLabel` declaration from the Lean file and, with it, the half-sentence of the module docstring and of the Conventions that says it is copied; the README's route of 2.2 and the supplier contract already name it as EntropyAndSourceCoding §1.1's.

## C02 — The summary sentence "The proofs follow Galvin's lecture notes on entropy and counting" does not describe the routes the layers give.

A reader of the overview expects the notes' proofs, and the layers deliberately give others: 1.1 replaces the entropy argument by Jensen's inequality, 2.2 uses submodularity where the notes use Kahn's conditional form of Shearer's lemma (Galvin2014 line 1257), 2.3 uses two orders where the notes use one, 2.2 and 2.3 drop the notes' hypotheses `d ≥ 2`, `n ≥ d + 1`, and Layer 3 rests on Zhao's paper, not on the notes. The sentences after it in the same paragraph already say this accurately.

Would the author replace the sentence by one that says what is taken, for instance "The statements of Layers 1 and 2 are cited to Galvin's lecture notes on entropy and counting, and Layer 3 to Zhao's paper; the routes are the roadmap's own where they differ", or simply delete it, since the following four sentences carry the information.

## N01 — Page locators are those of the arXiv versions.

"Zhao2010, Lemma (§2, p. 2)" and "pp. 2–3" are pages of arXiv:0909.3354v1, while the reference leads with the journal pagination 315–320; say once in the References that pages are those of the arXiv versions (v1 for both texts). The proof of Theorem 6.3 in Galvin's §6.3 ends on p. 26, so "§6.3 (p. 25)" in 2.2 would read "pp. 25–26".

## N02 — A few library names appear without their namespace.

In the Needs line of 1.3, `adjMatrix_mulVec_const_apply` is `SimpleGraph.adjMatrix_mulVec_const_apply`; in the Conventions and in the Needs of 2.3, `IsRegularOfDegree` and `IsBipartite` are `SimpleGraph.IsRegularOfDegree` and `SimpleGraph.IsBipartite`. The supplier contracts give the full names.

## N03 — The References list no primary source for five of the eight results.

Brégman's theorem, Radhakrishnan's argument, the Alon–Friedland comparison, Kahn's bipartite bound and the Galvin–Tetali theorem are cited only through Galvin's notes, which give their references as [9], [51], [4], [35] and [30] (Galvin2014 lines 830, 858, 876, 1092, 1074). Adding those five papers to the References, each beside the statement it is the origin of, would let a reader reach the refereed source directly. The notes prove Theorems 6.2 and 6.3 only in the colouring case and say the general case is alike (lines 1082, 1250); the README's own routes cover every target `H`, so nothing depends on this.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Brégman | all-ones 3×3; `(2)` 1×1; empty index type; a zero row | perm 6 = 6; 2 > √2 (hypothesis needed); 1 ≤ empty product 1; 0 ≤ product with factor `1^0 = 1` | holds | none |
| 1.1 route, steps 1–3 | weight sum by induction; rank of `i` in `Q = π⁻¹(R_i)` | weights of length-`N` sequences sum ≤ 1; each rank 1..r_i taken by `N!/r_i` orders, mean `log(r_i!)/r_i` | sound | none |
| 1.2 Alon–Friedland | `K_4`, `K_3`, `K_{3,3}`, `C_6`, empty graph on empty type, one vertex | 3² = 9 ≤ 9; 0 ≤ 2; 36 ≤ 36; 4 ≤ 4; 1 ≤ 1; 0 ≤ 0 | holds | none |
| 1.3 Kahn–Lovász | `K_{3,3}`, `K_4`, Petersen, a degree-0 vertex | 6 = 6; 3³ = 27 ≤ 36; 6³ = 216 ≤ 7776; 0 ≤ product with factor `1^(0⁻¹) = 1` | holds | none |
| 2.1 local entropy inequality | uniform `Y`, `X` uniform on `S b` of size `s`; `d = 0`; `p_b = 0` terms; empty `S b` | both sides `log(|B| s^d)`; `H(Y) ≤ log |B|` (`0^0 = 1` in the sum); terms vanish; forces `p_b = 0` | holds; route's three steps recomputed | none |
| 2.2 Kahn's bound | `K_4`/equality on 2 points; `C_5`/`H_ind`; `K_4` and `C_5`/a non-symmetric relation on 3 points; Petersen/`H_ind`; `d = 0`; empty `V`; empty `W` | 8 ≤ 8; 121 ≤ 189; 216 ≤ 512; 144 ≤ 512; 438976 ≤ 2679075; 1 ≤ 1; 1 ≤ 1; 0 ≤ RHS (d ≥ 1) or 1 ≤ 1 (d = 0) | holds | none |
| 2.2 route, steps 2–5 | submodularity pairs (`T_{k−1}`, `P ∪ {v}`) and (segment before `u_j`, `{u_1..u_j}`); double count of `d − p(v)`; `Σ_C |S_C|^p` | unions `T_k`, intersections `P(v_k)` and `{u_1..u_{j−1}}`; `Σ_v (d − p(v)) Δ(v) = Σ_w Σ_{u∈P(w)} Δ(u)`; equals `hom(K_{p,p}, H)`, 1 at `p = 0` | sound | none |
| 2.3 Galvin–Tetali | `C_6`/`K_3`; `C_6`/non-symmetric relation; `K_4`/equality (not bipartite); `d = 0`; empty `V` with any `d` | 66⁴ = 18974736 ≤ 18⁶ = 34012224; 130321 ≤ 262144; 64 > 16 (hypothesis needed); 1 ≤ 1; 1 ≤ 1 | holds | none |
| 3.1 Zhao's lemma | `K_3`, `k = 0..4`; `C_5`, `k = 0..6`; dropping the bipartite condition | `K_3`: 1, 6, 9, 0, 0 on both sides; `C_5`: 1, 10, 35, 50, 25, 0, 0 on both; without it 2 ≠ 0 at `K_3`, `k = 3` | holds, both directions of the bijection checked in the route | none |
| 3.2 Kahn–Zhao | `C_7`, `C_8`, Petersen, `K_{3,3}`, `d = 0`, empty `V` | 29⁴ = 707281 ≤ 823543; 47 ≤ 49; 76⁶ = 192699928576 ≤ 576650390625; 15 = 15; 1 ≤ 1; 1 ≤ 1; `2^(d+1) − 1 ≥ 1`, no truncation | holds | none |
| `homCount`, `indepSetCount` | simple-graph target; `H_ind` on `Bool`; `K_{0,0}` | agrees with Tau Ceti's count of adjacency-preserving maps; `i(K_{d,d}) = 2^(d+1) − 1`; 1 | the intended objects | none |
| `labelEntropy` (C01 touches `subLabel`) | body against the supplier's at its open head | identical bodies and binders; `subLabel` unused by any theorem here | as claimed | C01 |
| Summary sentence (C02) | routes of 1.1, 2.2, 2.3, Layer 3 against Galvin2014 | Jensen vs entropy; submodularity vs conditional Shearer; two orders vs one; Zhao's paper | sentence inaccurate | C02 |

- Source locators checked against the text: 14 (Galvin2014: Theorems 5.1, 5.2, 6.2, 6.3, §§5.2, 5.3, 6.2 with (18) and (19), 6.3, the remark on p. 23, p. 22; Zhao2010: Lemma, Corollary 3, proof of Theorem 2); all agree, printed pages as cited.
- Library declarations opened at the pin: 25 in Mathlib (among them `Matrix.permanent`, `LinearAlgebra/Matrix/Permanent.lean` line 33; `SimpleGraph.bipartiteDoubleCover`, `Combinatorics/SimpleGraph/Bipartite.lean` line 538; `Real.concaveOn_negMulLog`, `Analysis/SpecialFunctions/Log/NegMulLog.lean` line 227; `MeasureTheory.measureReal_biUnion_finset`, `MeasureTheory/Measure/Real.lean` line 290; `Finset.equivFin`, `Data/Fintype/EquivFin.lean` line 320) and 2 in Tau Ceti (`SimpleGraph.card_hom_eq_card_adjPreservingMaps`, `Combinatorics/SimpleGraph/Counting.lean` line 61; `TauCeti.DenseGraphLimits.sidorenko_cycleGraph_four`, `Combinatorics/DenseGraphLimits/Applications.lean` line 433). No Brégman, Kahn–Lovász, Galvin–Tetali or independent-set count at either pin.
- Cross-roadmap citations resolved: 7 (EntropyAndSourceCoding §1.1 with `labelEntropy`, `subLabel` and `labelEntropy_subLabel_union_add_inter_le`, and §1.2, at its open head; ProbabilisticAndMetricNumberTheory §5.1a, ClassicalErgodicTheory §4.6, EntropyMethodAndProductConcentration §3.2, MatchingTheory's scope and the completed DenseGraphLimits on main).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; the one open supplier, EntropyAndSourceCoding, adds a new roadmap folder and is named in the description.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (8 of them); a single `import Mathlib`, no `set_option`, no sorried data; the 12 elaborated signatures were compared with the README statements and agree (`subLabel` mentions no measurable space, as in the supplier).
- One-tactic probe: `simp`, `rfl`, and `first | omega | positivity | aesop | infer_instance` each fail on all 8 theorems; nothing is padding. All headline theorems (1.1, 1.3, 2.2, 2.3, 3.2) are stated; none is unstatable.
- The pull request's text agrees with the head (new roadmap, 8 theorems, 4 definitions, one open supplier); no change outside the folder; the automatic checks all passed.
- Overlap check: read EntropyAndSourceCoding, QuasirandomGraphs, MatchingTheory, SpectralGraphBounds; nothing shared (submodularity and Shearer's lemma are EntropyAndSourceCoding's and cited; MatchingTheory lists the counting of perfect matchings as outside its scope).

Source independence: 13 passages compared with 2 sources, none shared beyond formulas the mathematics forces; largest share Galvin2014, 11 of 14 locators; contents compared with Galvin2014: Layer 1 ↔ §5 and Layer 2 ↔ §6 share subjects, but §§2–4 and 7 are absent, 2.1 is extracted, 2.2/2.3 reverse §6.2/§6.3, Layer 3 is Zhao's: independent.

Research link: 3.2 is Zhao's 2010 proof of the Alon–Kahn conjecture (Zhao2010, Conjecture 1 and Corollary 3); 2.3 is Galvin and Tetali's theorem and 1.1, 1.3 Brégman's and Kahn–Lovász's, whose non-bipartite and irregular extensions Galvin2014 §§7.1–7.2 presents as open. Rests on the two sources read.

## Not verifiable

- The README's statements about the public Lean developments it lists (which files contain `sorry`, what each proves, their licences): those repositories were not opened.
- Whether the published version of Zhao's paper numbers the Lemma and Corollary 3 as arXiv v1 does: only the arXiv text was read.

## Source issues

- **Misprint** in Galvin2014 at §6.3, printed pp. 25–26: the source says the local sum of entropies is at most the colouring count of `K_{p(v),p(v)}`; it should be at most the logarithm of that count; affects nothing.
- **Misprint** in Galvin2014 at §5.2, equation (9), printed p. 19: the source says the averaged summand is the entropy of `f(τ_k)`; it should be the entropy of `f(k)`, as in equation (8) which it averages; affects nothing.
- **Gap** in Galvin2014 at Theorem 5.1, printed p. 17: the source says the row sums are non-negative integers and writes the factor `(d_i!)^(1/d_i)`; it should say that a zero row contributes the factor 1; affects nothing.

## For the human reviewers

- Scope: Galvin2014, the source of 11 of the 14 locators, is an arXiv text of lecture notes with no journal reference in the README; the results it presents have refereed origins, which the README does not list. Zhao2010 is refereed.
- Licence: `Suggested.lean` was not compared with atlas-lean (described in the README's scope section as under a licence restricting machine-learning use) or the other listed repositories; the README says nothing is taken, and the names it reports there differ.
