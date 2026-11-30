# Review of UniformSpanningTreesAndTransferCurrents (pull request #3276 at f0492fc)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated result was recomputed in exact rational arithmetic against the definitions as `Suggested.lean` writes them (19 networks, including the empty, one-vertex, disconnected and looped ones, and 240 random matrices for 3.1), every source locator was read at its place, and every supplier citation resolves. There is one small correction (a pointer in a Check of 1.1) and three format notes, none blocking. One question of ownership against the scope sentence of LaplacianSpectraAndSpanningTrees is left to the human reviewers.

## C01 — The Foster Check of 1.1 points to 1.2 for a rank that 1.2 does not give

In the last Check of 1.1 (line 127–129), the sum `Σ_e c(e) R(e) = n − 1` is read as "the trace of a projection of rank `n − 1` (1.2)". Section 1.2 proves that `Y` is idempotent; the rank is not stated or proved there (it is the dimension of the star space, which 1.2 only names through LP §2.4). A reader who follows the pointer finds idempotence and nothing about the rank. The numbers are right (on the weighted triangle the diagonal of `Y` is `5/11, 8/11, 9/11`, sum `2`). The smallest change: "the trace of the idempotent of 1.2, whose rank, the dimension of the star space, is `n − 1`".

## N01 — "Dividing by `c(r)` on the left" in 4.1 does not describe the step

In 4.1 (line 452) the passage from the balance identity to stationarity is the substitution `c(r, r') = c(r) p(r, r')`, as step 8 of 4.2 writes it; nothing is divided. Would read better as "writing `c(r, r') = c(r) p(r, r')`".

## N02 — The loop Check of 4.1 prints no value

The second Check of 4.1 (line 479–480) says the loop terms are needed but computes nothing. With `c(0, 0) = 5`, `c(2, 2) = 1/2`, `r' = 0`, `T' = {01, 02}`: the left side is `27 = c(0) w(T') = 9 · 3`, of which the loop term is `15`; without it the sum is `12`.

## N03 — 4.1 does not say that it is empty on a disconnected network

Sections 1.2, 2.1, 2.2 and 3.3 each say what "on every network" means on a disconnected one. In 4.1 the statement quantifies over spanning trees `T'`, so it has no instance there; one clause would say so.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 definitions and basic API (`ust`, `transferCurrent`, `Y(e,e) = c(e)R(e)`, reciprocity) | 19 networks, all ordered pairs; unit and weighted triangle | Unit triangle: `2/3, −1/3, −2/3`. Weighted: `Y(01,12) = −6/11`, `Y(12,01) = −3/11`; masses `3/11, 2/11, 6/11`. `Z > 0` iff connected. | holds | none |
| 1.1 Foster Check | weighted triangle | diagonal `5/11 + 8/11 + 9/11 = 2 = n − 1` | true; pointer loose | C01 |
| 1.2 projection identity | 19 networks, all `e`, `f` incl. loops, zero conductance, disconnected | Unit triangle `e = 01`, `f = 12`: `−2/9 − 2/9 + 1/9 = −1/3` both sides. `K₄`: `1/4 + 1/4 = 1/2`. Disconnected: `0 = 0`. | holds | none |
| 2.1 voltage through forests | all `a ≠ z`, `x` on 19 networks | Weighted triangle `a = 0, z = 2`: `3/11`, `1/11` both sides. Edge plus isolated vertex: `0 = (·)/0`. `a = z` control: `0` against `1`. | holds; `a ≠ z` needed | none |
| 2.2 Kirchhoff's current theorem (`pathCrossing` as in Lean) | all quadruples on 19 networks | 4-cycle `(0,2;0,1)`: `1/2 = 2/4`; reversed `−1/2`. Triangle `(0,1;0,2)`: `1/3`. `a = z`, loops, non-edges: `0 = 0`. | holds | none |
| 3.1 determinantal identity | 240 random integer matrices, `p ≤ 3`, `|E| ≤ 4`, all `S`, four `x`; `p = 0`, `p > |E|`, singular | `3 × 4` Check: `2 = 4 · (9/16 − 1/16)`. `A = (1 1)`, `S = E`: `0 = 2 · 0`. Singular: `0 = 0`. `p = 0`: `Π x_e` both. | holds | none |
| 3.2 transfer-current theorem (a), (b) | connected networks, `k ≤ 3` (`k ≤ 2` on five vertices), all orientations, loops and non-edges, `t ∈ {0, mixed, −1}` | `K₄` adjacent: `3/16 = 1/4 − 1/16`. Weighted triangle, three edges: `det = 0`. One vertex: `Π t_i` both. Repeated pair: `2/3` against `0`. | holds; injectivity and connectivity needed | none |
| 3.3 negative correlation | all disjoint `S₁`, `S₂` of size ≤ 2 on 19 networks | `K₄`: `3/16 ≤ 1/4`; disjoint edges `1/4 = 1/4`. Bridge: `2/3 = 2/3 · 1`. Disconnected: `0 ≤ 0`. `S₁ = S₂`: `2/3 > 4/9`. | holds; disjointness needed | none |
| 4.1 rooted-tree chain (`treeStep` as in Lean) | every `(r', T')` on 19 networks | Unit triangle: `2 = 2 · 1`. Looped weighted triangle: `27 = 9 · 3`. Control without `c(r)`: `14/5 ≠ 3`. | holds | N01–N03 |
| 4.2 Aldous–Broder (`firstEntranceTree` as in Lean) | exact law from every start on 14 connected networks | Weighted triangle from `0, 1, 2`: `3/11, 2/11, 6/11` each time, equal to `w(T)/Z`. One vertex: point mass at `∅` both. | holds | none |
| Supplier `voltage_eq_effResistance` as used in 1.1, 2.1, 3.2 | all `a, z, x` on 19 networks incl. `a = z`, `x = z`, disconnected | both sides equal in every case; disconnected `0 = 0` | consistent with its use | none |

- Source locators checked against the text: 12 in LP (lines 2345–2386, 6035–6040, 6447–6456, 6469–6474, 6511–6515, 6879–6881, 7027–7032, 31185), 4 in Ly (lines 491, 518–522, 842–843, 877–882), 1 in BP (lines 84–89, printed page 3); all agree with the README.
- Library declarations opened at the pins: Mathlib `Matrix.mul_nonsing_inv` (NonsingularInverse.lean:209), `nonsing_inv_apply_not_isUnit` (:173), `det_one_add_mul_comm` (SchurComplement.lean:400), `det_succ_column` (Determinant/Basic.lean:795), `det_reindex_self` (:255), `PosSemidef.submatrix` (PosDef.lean:83), `IsTree.existsUnique_path` (Acyclic.lean:260), `IsTree.card_edgeFinset` (:293), `isTree_iff_connected_and_card` (:480), `Measure.ext_of_singleton` (Dirac/Basic.lean:59), `Finset.instMeasurableSpace` and `Finset.instMeasurableSingletonClass` (Constructions.lean:1050, 1114); Tau Ceti `plucker` (Plucker.lean:104), `det_mul_transpose_eq_sum_plucker_mul` (:194), `Matrix.det_mul_transpose_eq_sum_plucker_sq` (:209), `PosSemidef.det_fromBlocks_le` (Determinant.lean:85), `markovChainLaw` (MarkovChain.lean:161), `markovChainLaw_eq_comp` (:188), `markovChainLaw_dirac_ae_apply_zero` (:241), `markovChainLaw_map_prefix_apply_singleton` (:357).
- Cross-roadmap citations resolved: 11 (ElectricalNetworksAndRandomWalks 1.1, 2.1, 2.5, 3.2, 3.3; LaplacianSpectraAndSpanningTrees 2.1, 2.2, 3.1, 3.2; CoverTimeBoundsByEffectiveResistance 1.1 (a) at its open head; MarkovChainsAndRenewal 3.2), plus SpanningTreesAndShortestPaths 5.2, GeometricTopology 4.4.5 and DirectedMatrixTreeAndBEST in the scope section. The 13 copied definitions are identical to their owners' up to whitespace.
- Duplication by object: the pinned Tau Ceti has no spanning-tree measure, transfer current or effective resistance; no roadmap on main or open states a transfer-current matrix, a uniform spanning tree measure or the Aldous–Broder theorem (CoverTimeBoundsByEffectiveResistance, ElectricalNetworksAndRandomWalks, LaplacianSpectraAndSpanningTrees and DeterminantalPointProcesses each list them as not treated).
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `TauCetiRoadmap/UniformSpanningTreesAndTransferCurrents/Suggested.lean`: 8 `sorry` warnings, nothing else. One-tactic probe (`rfl`, `simp`, `simp` with the five definitions unfolded, `infer_instance`, `aesop`, `norm_num`) on a scratch copy: none of the 8 theorems closes. The 26 elaborated signatures were compared with the README: the binders reported as dropped are instances the copied definitions do not use; no hypothesis of a stated theorem is lost.
- Headline theorems (projection identity, forest formula for voltages, Kirchhoff's current theorem, determinantal identity, transfer-current theorem, negative correlation, stationarity of the rooted weight, Aldous–Broder): all eight are stated in `Suggested.lean` at the README's generality.
- The pull request's title and description agree with the head (a new roadmap, 8 theorems, 5 new definitions, the open supplier named).

Overlap check: read CoverTimeBoundsByEffectiveResistance, HittingAndCoverTimes, SpectralSparsification, ElectricalNetworksAndRandomWalks, LaplacianSpectraAndSpanningTrees, LaplacianEigenvaluesOfGraphs; nothing shared as a stated object. The edge probability `c(a, z) R(a ↔ z)` and Kirchhoff's resistance formula are owned by LaplacianSpectraAndSpanningTrees 3.2 and 3.1 and cited here, not restated; the three-point voltage identity is owned by CoverTimeBoundsByEffectiveResistance 1.1 (a) and cited.

Source independence: 11 passages compared with 3 sources, none shared; largest share LP, 12 of 17 locators; contents compared with LP (Chapter 2 §4 and Chapter 4 §§1–6 by their running heads): independent, the layers draw on LP §2.4, the exercises of Chapter 4, §4.2 and the notes §4.4 in an order LP does not have, and Layer 3 rests on Ly.

Research link: The transfer-current theorem is Burton–Pemantle 1993 (BP Theorem 1.1), extended by Lyons 2003 to determinantal measures (Ly Theorem 5.1); LP (2016, Chapters 4 and 10) builds uniform spanning forests of infinite networks on it. Rests on the README's sources and on LP lines 6033–6040, 6535, 17913–17920.

## Not verifiable

- Aldous 1990 and Broder 1989: not opened; the README attributes them through LP, whose Corollary 4.9 was read.
- Kirchhoff 1847: not opened; the attribution of 2.2 was read in LP (line 31185).
- The page numbers of the 2016 printed edition of LP: the README cites the authors' corrected version of 19 August 2026, which is the text read; the printing was not compared.
- Semantic search of the libraries by docstring was unavailable; duplication was checked by searching the pinned sources for the objects.

## Source issues

- none

## For the human reviewers

- **Scope.** LaplacianSpectraAndSpanningTrees (on main, its scope section, the boundary sentence) places with itself every statement proved through spanning trees or forests of a simple graph; Layers 2–3 here are such statements, and the README says so. Whether this stands as a separate roadmap or as that roadmap's Part II is yours.
