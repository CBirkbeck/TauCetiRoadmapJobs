# Review of BlockDesignAnalysisAndOptimality (pull request #4382 at bb100d8)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, Check and worked example was recomputed (exact rational arithmetic for all numbers, degenerate cases by hand) and none failed; the twelve theorems of `Suggested.lean` elaborate with `sorry` as the only warning and none closes with one tactic; the Bailey–Cameron locators agree with the text. There are two small corrections and four format notes, none blocking. For a human: the Shalabh notes and Oehlert's book could not be read (their hosts were not accepted as authors' pages), so five locators are unverified, and the scope and licence points are listed at the end.

## C01 — The layer guide says Layer 3 needs only Layer 1, but 3.2 lists 2.3, and the route of 3.3 uses 1.2 without listing it

An implementer who plans from the dependency lines gets two different pictures. "How to read the build" (line 45) says of Layer 3 "it needs only Layer 1", while the *Needs:* line of 3.2 (line 478) and the Dependencies of Layer 3 (line 566) give "1.2, 2.3 and 3.1". Conversely the route of 3.3 (line 521) takes `θ_i ≥ 0` from 1.2, which the arithmetic–geometric mean step needs, but its *Needs:* line (line 514) and line 566 list 3.1 only.

Smallest change: in line 45 say that Layer 3 needs Layer 1 and the generalized inverse built in the route of 2.3; add 1.2 to the *Needs:* line of 3.3 and to line 566. (3.4 does not need positivity: `θ_1 ≤` the mean holds for any reals.)

## C02 — GaussianLinearModels 4.4 has `r` observations per cell, not one

In "Scope and ownership" (lines 591–592): "GaussianLinearModels 4.4 is the balanced case with one observation per cell." On main, 4.4 is stated on `ι = I × J × R` with `r = |R|` observations per cell; one observation per cell is its case `r = 1`, and that case is the complete block design meant here. Write "GaussianLinearModels 4.4 with `r = 1` is the complete block design".

## N01 — The References entry for Bailey–Cameron does not match the citations in the layers

It lists §2.4 (p. 9) and §7.2 (p. 26), which no layer cites, and omits §2.3 (cited in 2.3 for the generalized inverse; it is on pp. 8–9) and Theorem 3 (cited in 3.3; p. 15). Likewise Shalabh, Ch. 5, pp. 9–10 and 31 are listed and cited nowhere.

## N02 — "Kshirsagar, Kiefer" are named in the Summary and 3.2 without a reference

The survey cited gives them as A. M. Kshirsagar, Ann. Math. Statist. 29 (1958), 907–910, and J. Kiefer, in *A Survey of Statistical Design and Linear Models* (1975), 333–353. Adding the two entries would let a reader reach the primary statements; the routes here are self-contained, so nothing depends on it.

## N03 — `b` means two things

The Summary (line 20) writes `ν = n − b − v + 1` with `b` "the number of blocks that occur", while the Conventions reserve `b` for the number of labels and `b'` for those that occur, and 1.5 uses `b'`. Using `b'` in the Summary would remove the clash.

## N04 — The routes of 1.3 and 1.5 re-derive a projection identity that an open roadmap states

`P_{V_t ⊔ V_β} = P_{V_β} + P_K` with `K = P_{V_βᗮ}(V_t) = (V_t ⊔ V_β) ⊓ V_βᗮ` and the dimension count are the theorem `starProjection_sup_eq_add` of AnalysisOfCovariance, 1.1 (open, a new roadmap). No target here restates it, so nothing is owned twice; the routes could cite it instead of re-deriving it, at the price of one more supplier. Offered, not required.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 Gram form of `C`, `Q` | blocks `{0,1},{0,2}`; unused treatment; `ι` empty | `C = [[1,−½,−½],[−½,½,0],[−½,0,½]]`, row sums 0; `Q_0 = (y₁−y₂)/2+(y₃−y₄)/2`; zero row for unused `p` | agrees |
| 1.2 rank + components | `{0,1}²,{2,3}²`; `T` empty; `N = [[1],[−1]]` (sign control) | rank 2 + 2 comps = 4; `0+0=0`, empty graph not connected; signed `N`: rank 2 + 1 ≠ 2 | agrees; `hN` needed |
| 1.3 normal equations, SS, estimability | design of 1.1, `y=(1,2,3,5)`; `w=(1,1,0)`; `ι` empty | `Q=(−3/2,½,1)`, `Cτ̂=Q` for `(0,1,2)`, `τ̂·Q=5/2=39−73/2`; `∑w≠0`; empty: range `C`={0}, both sides `w=0` | agrees |
| 1.4 BLUE | `w=(1,−1,0)`, `z=(2,0,2)` | `Cz=w`, `w·z=2`, `z·Q=y₁−y₂` | agrees |
| 1.5 `F` law | `v=1`; one complete block; complete blocks; Fano | degree 0 → zero measure; `ν=0`; `C=b(I−J/v)`, `ν=(b−1)(v−1)`; `ν=8`; between SS `27/4` vs adjusted `5/2` | agrees; supplier 3.6 needs `dim K=v−1>0`, `dim M=ν>0`: both in scope |
| 2.1 iff | Fano; triangle; non-binary `{2,2},{1,2},{0,2},{0,1}`; `k=v=3`; `k=0`; `k=1`; `B` empty | `(7/3)(I−J/7)`; `(3/2)(I−J/3)` twice; `I−J/3` at `λ=1`; RHS true, LHS false in each control (`λ=0` for `k=1`, `B=∅`) | agrees; each hypothesis used |
| 2.2 BIBD `F` law | Fano; `2`-`(9,3,1)`, `b=12`; `B` empty | `E=7/9`, `6σ²/7`; `ν=16`, `E=3/4`; `B=∅` contradicts `0<ℓ` via `card_pair`; `ν ≥ v(k−2)+1` | agrees |
| 2.3 TFAE | `v=1`; `v=2`; disconnected pairs; non-binary example; Fano | all hold; `c=2a`; `d=2` but `C_{01}=−½≠0=C_{02}`; `d=4/3=2/c`; `d=6/7`; `G=(d/2)(I−J/v)` re-derived | agrees |
| 3.1 trace | Fano; Fano with `{0,0,1}`; `k=0`; `B` empty | 14; `40/3`; `0 > −b`; `0 ≤ 0`, equality, binary vacuous | agrees |
| 3.2 A | Fano; cyclic `{i,i+1,i+2}`; modified Fano; `v=1` | 36 = bound; `1680/41`, mean `40/41`; `159/4`, mean `53/56`; `0=0`, `C=0` | agrees |
| 3.3 D | Fano; cyclic; modified; `v=0,1`; `k=1`; `v=2,b=1,k=0` | `117649/729=c⁶`; `82369/729`; `76832/729`; `1=1`; `0=0`, `C=0`; `0>−1` | agrees; trees: `7⁵·7/3⁶` |
| 3.4 E | Fano; cyclic; modified; `v=1`; `b=0` | `7/3`; `1.31703`; eigenvalues `4/3, 8/3, 7/3×4`; `e=1>c=0`; `e≤0`, `C=0` | agrees |
| C01 | lines 45, 478, 514, 521, 566 | "only Layer 1" vs "1.2, 2.3 and 3.1"; `θ_i ≥ 0` from 1.2 in route of 3.3 | small correction |
| C02 | GaussianLinearModels README on main, 4.4 | `ι = I × J × R`, `r` per cell | small correction |

- Source locators checked against the text: 9 into Bailey–Cameron (Theorem 1 (d) p. 8; generalized inverse §2.3 p. 9; `L = kR − NNᵀ` §2.4 p. 9; Theorem 2 pp. 10–11; mean variance, D and E criteria §3.2 p. 11; Kshirsagar, Kiefer and the trace §4.1 pp. 13–14; Theorem 3 p. 15; §7.2 p. 26), all as cited (BaileyCameron2013 lines 436–446, 467–472, 482, 543–551, 564–590, 682–688, 727–729, 1261–1263).
- Library declarations opened at the pin: 15 in Mathlib (`SimpleGraph.fromRel_adj`, `lapMatrix_mulVec_eq_zero_iff_forall_adj`, `card_connectedComponent_eq_finrank_ker_toLin'_lapMatrix`, `Matrix.PosSemidef.dotProduct_mulVec_zero_iff`, `Matrix.rank_eq_finrank_range_toLin`, `Matrix.rank_le_card_width`, `LinearMap.finrank_range_add_finrank_ker`, `Submodule.inner_starProjection_left_eq_right`, `starProjection_minimal`, `orthogonal_orthogonal`, `finrank_add_finrank_orthogonal`, `Matrix.IsHermitian.spectral_theorem`, `det_eq_prod_eigenvalues`, `Real.geom_mean_le_arith_mean_weighted`, `Finset.sum_mul_sq_le_sq_mul_sq`), all present in the files named; Tau Ceti `noncentralFMeasure` (`TauCeti/Probability/Distributions/NoncentralF/Basic.lean`): zero measure unless both degrees positive, as the Conventions say. No block design, information matrix or concurrence graph in either pin.
- Cross-roadmap citations resolved: GaussianLinearModels 1.1, 2.1, 2.3, 3.6, 4.1, 4.4 (main; the four copied or cited declarations match character for character or in signature); StronglyRegularGraphsAndDesigns 5.1 (`Design.IsTwoDesign` identical, `card_blocks_through`, `incMatrix_mul_transpose`, `rank_incMatrix` present); LinearAlgebraMethodInCombinatorics 1.3; DelsarteTheoryOfCodesAndDesigns 4.2; TwoWayAnovaAndBalancedDesigns 1.1, 2.2 at its open head (`factorSpace` identical).
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates, 12 `sorry` warnings and nothing else; single `import Mathlib` plus one Tau Ceti module; no `set_option`, no sorried data. Signatures compared with the README: three definitions drop section binders their types do not mention (`IsCenteredWithCovariance`, `factorSpace`, `concurrenceGraph`), which changes no statement.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`) on a copy: all 12 theorems remain open; no padding.
- Downstream use: 1.5 intrablock `F` law, 7 clauses: design → binders `t`, `β`; connected → `concurrenceGraph` (1.2); `b'` → `Finset.image β`; projections → Mathlib `starProjection` on `factorSpace`; Gaussian errors → Mathlib `stdGaussian`, `HasLaw`; law → Tau Ceti `noncentralFMeasure`; noncentrality → `infoMatrix` (1.1).
- Downstream use: 2.1 `2`-design iff, 5 clauses: binary, block size, `2 ≤ k < v` → explicit hypotheses; a block exists → `[Nonempty B]`; `2`-design → StronglyRegularGraphsAndDesigns 5.1; `C` → 1.1. Downstream use: 3.2–3.4 Kiefer bounds, 4 clauses: class of designs → `Matrix T B ℕ` with column sums `k`; variance factors → solutions of `C z = e_p − e_q` (1.4); bound `c` → explicit; equality case → `C = c(I − J/v)`.

Overlap check: read AnalysisOfCovariance, NestedAndSplitPlotDesigns, TwoWayAnovaAndBalancedDesigns, RandomEffectsAndVarianceComponents, SteinerTripleSystemsAndQuasigroups, GaussianLinearModels, StronglyRegularGraphsAndDesigns, SpatialLinearPredictionAndLikelihood; nothing shared (TwoWayAnovaAndBalancedDesigns excludes incomplete block designs; RandomEffectsAndVarianceComponents treats complete blocks with random effects only; the projection identity of AnalysisOfCovariance 1.1 is used in routes here, not stated: N04). Ownership was checked against all open roadmap heads and main by searching for the objects (information matrix, concurrence, intrablock, variance balance, A/D/E-optimality, Kiefer, incomplete block).

Source independence: 9 passages compared with 1 source, none shared (longest common run 5 words, a standard phrase); largest share BaileyCameron2013, 11 of 18 locators; contents compared with BaileyCameron2013: independent (the layers are information matrix and linear model, balance, optimality; the source runs graphs, criteria, special designs, then one section per criterion by graph invariants, and has no least-squares or `F` material). ShalabhAnovaCh5, ShalabhAnovaCh6 and Oehlert2000 could not be read.

Research link: Layer 3 is the optimality of balanced incomplete block designs due to Kshirsagar (1958) and Kiefer (1975) as Bailey and Cameron (2013), §4.1, report it; Layers 1–2 are the information-matrix (Laplacian) framework that survey uses for A-, D- and E-optimal designs. Rests on BaileyCameron2013 §§3–4.

## Not verifiable

- Shalabh, Ch. 5, p. 16 (1.5) and Ch. 6, pp. 7, 10, 11–12, 13 (2.1, 2.2, 2.3): the sources service did not accept the host as an author's page; text not read. Each of these targets is proved in the README by a route that was checked, so no statement rests on the locator.
- Oehlert, §14.1, Examples 14.1 and 14.2 (2.2, Examples of Layer 2): same reason. The arithmetic attached to them (`16` error degrees, `E = 3/4`, `c = 3/2`, `d = 4/3`) was recomputed; that the examples are those designs was not checked.
- The outside Lean repositories described under "Prior formal work" (four repositories, with commits and declaration names) were not opened.

## Source issues

- **Misprint** in BaileyCameron2013 at §2.3, printed page 9: the source says the generalized inverse is introduced with a stray "of" before its symbol; it should be "the Moore–Penrose generalized inverse `L⁻` of `L`"; affects nothing.

## For the human reviewers

- **Scope.** The three sources are a survey chapter (Bailey–Cameron, CUP 2013), course notes (Shalabh, IIT Kanpur) and a textbook (Oehlert 2000); the primary papers the survey credits (Kshirsagar 1958, Kiefer 1975) are not in the References (README lines 699–708).
- **Licence.** The Shalabh notes and Oehlert's PDF are cited at `home.iitk.ac.in/~shalab` and `users.stat.umn.edu/~gary`; the sources service did not classify either as an author's page, so their status is unsettled and their text was not compared for wording.
- **Licence.** The README credits four outside Lean repositories (lines 606–638). None was opened, so agreement of `Suggested.lean` with them was not tested; by the README's own account their names and shapes differ (`cMatrix`, block-by-treatment, there).
