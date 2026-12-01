# Review of WeisfeilerLemanAndFractionalIsomorphism (pull request #3372 at 2c1f60c)

**Verdict:** accepted

**Summary.** Accepted: no finding. The previous review's one finding is repaired (fractional isomorphism and common equitable colourings are now stated for `G` on `V` and `H` on `W`, and the eight dependent theorems with them), and a full second pass over every statement, route and Check found no false statement: the routes were re-derived for a rectangular `X`, the exhaustive Checks were recomputed on all graphs with at most seven vertices, and all sampled locators agree with the texts. There is one small correction (two source lines that cite an unbounded statement for a bounded one) and no format note; one licence question is left for a human.

## Earlier findings

- R01 (fractional isomorphism only on one vertex type): repaired. `Suggested.lean` line 81 now reads `FractionallyIsomorphic (G : SimpleGraph V) (H : SimpleGraph W)` with `X : Matrix V W ℝ`, `IsCommonEquitableColouring` takes `χ : V → ℕ`, `ψ : W → ℕ`, and 1.1–1.4, 2.1, 2.2, 3.1, 3.2 are stated for `V` and `W` (1.4 with both nonempty); the Conventions say "Every target allows two vertex types". The two Checks asked for are in 1.0 (agreement with `doublyStochastic` for `W = V`; `|V| = |W|` forced).
- N01 (references without versions): repaired; the References give `arXiv:1802.08876v2`, `arXiv:1307.5697v2`, `arXiv:2105.03274v1`.
- N02 (unused `DecidableEq` in 2.3 and 2.4): repaired; the elaborated types of both carry only the two `Fintype` instances.
- N03 (owner of single-matrix equitable partitions): repaired; the scope names EquitableOperatorReduction.

## C01 — The source lines of 2.3 and 2.4 cite statements over all test graphs for results stated with a bound on the number of vertices

Statement 2.4 is Lovász's theorem with test graphs of at most `max(|V(G)|, |V(H)|)` vertices, and 2.3 is the hom/injective-hom equivalence for test graphs with at most `k` vertices, for every `k`. Their source lines (2.4: "Source: [DGR, §1], attributing the theorem to Lovász (1967)"; 2.3: "the key step of Lovász's proof as described in [DJR, §3 …]") point to passages that state the versions over all finite test graphs: DGR line 43–46 says "for all `F`", and DJR line 432–435 takes all `C` in the category of finite structures. A reader who opens the locator to find the bounded statement does not find it. Both bounded statements are true and the routes prove them (the partition identity of 2.3 only involves quotients with at most as many vertices; the sharpness Checks of 2.4 were recomputed), so nothing stated changes: one clause in each source line would do, for instance "stated there for all test graphs; the bound on the number of vertices comes from the route below".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.0 Definitions | `W = V`; `V = ∅`, `W` a point; `K₂` vs `2K₁` with `χ = 0`, `ψ = 1`; `k = 1` | `mem_doublyStochastic` is `Iff.rfl` on the same three conditions; entry sum `|V|` by rows, `|W|` by columns; colour 0: 2 vs 0 vertices; `RefinementIndist 1` = equal degree | All four Checks true; class sizes exclude the neighbour-only variant | none |
| 1.1 Common equitable colourings | (⇐) rectangular `X`; (⇒) `Z` on `V ⊕ W`; `V = W = ∅`; `|V| ≠ |W|` | `(A_G X) v w = b(χv,ψw)/n_{ψw}`, `(X A_H) v w = b(ψw,χv)/n_{χv}`, equal by `n_c b(c,d) = n_d b(d,c)`; `Σ_{q∈Q}(MZ)(z,q) = f(z)`, `Σ_{q∈Q}(ZM)(z,q) = Σ Z(z,z') f(z')`; both sides true on `∅`, false for unequal orders | Route sound; source GKMS 4.1, 5.2 match | none |
| 1.2 Tinhofer | all graphs on ≤ 7 vertices; stabilisation index | Refinement classes 1, 1, 2, 4, 11, 34, 152, 1022 against 1, 1, 2, 4, 11, 34, 156, 1044; four merged pairs on six vertices, degree sequences `2⁶`, `2⁴3²`, `2²3⁴`, `3⁶`; classes ≤ `|V|+|W|` so stable by `K` | True; "152 against 156, four cases" confirmed | none |
| 1.3 Main eigenvalues | `C₆`, `2C₃`; `V = ∅`; rectangular `X` | Spectra `2,1,1,−1,−1,−2` and `2,2,−1,−1,−1,−1`; `A_G(Xx) = θ Xx`, `𝟙·(Xx) = (𝟙ᵀX)·x = 𝟙·x`; no main eigenvalue on `∅` | True; Check true | none |
| 1.4 Largest eigenvalue | `C₆`, `2C₃`; branch `λ₁ < 0`; one side empty | Largest `2 = 2`, smallest `−2 ≠ −1`; `λ₁|u| ≤ |Au| ≤ A|u|` feeds the Collatz–Wielandt bound, `ofReal λ₁ ≤ ofReal r`; `𝟙·(Xv) = 𝟙·v > 0`; empty side excluded by `[Nonempty]` on both | True; both Tau Ceti inputs have the cited signatures | none |
| 2.1 Trees | `V = W = ∅`; `V = ∅`, `W` a point; `Fin 0`; `C₆`, `2C₃`, `C₃` | `∅`: counts `0 = 0`, FI true; one-vertex tree `0 ≠ 1`; `Fin 0` is no tree; `hom(C₃,C₆) = 0`, `hom(C₃,2C₃) = 12`, tree counts `6·2ᵐ` both; interpolation product is 1 on `D`, 0 on other `≈ₖ₊₁` classes | True; DGR Theorem 1 (i) ⇔ (iii) matches | none |
| 2.2 Paths | `C₆ + K₁` vs centre with three legs of two edges; rectangular `X` | Walk counts `7, 12, 24, …, 98304` (`k = 0..14`) on both; `u₂ = (3/2, 1, 1/2)`, `‖u₂‖² = 6`; `u₀ = (−1/2, 0, 1/2)`, `‖u₀‖² = 1`; refinement classes differ (degree 0 vs none) | Check true; `X𝟙 = Σ u_θ = 𝟙`, `𝟙ᵀX = 𝟙ᵀ`; DGR Theorem 2 matches | none |
| 2.3 Hom and injective hom | `k = 0`; identity both directions | `Fin 0`: both counts 1 on each side; `hom(F,G) = Σ_π inj(F/π,G)`, `|F/π| < |F|` unless `π` discrete, all quotients on ≤ `k` vertices | True | C01 (source line) |
| 2.4 Lovász | all pairs of graphs on ≤ 5 vertices, tests on < max order; `min` variant | Exactly two agreeing non-isomorphic pairs: (0 vertices, 1 vertex) and (`K₂`, `2K₁`); `hom(K₂,K₂) = 2`, `hom(K₂,2K₁) = 0`; empty vs point agree on `Fin 0` (1 = 1) | All three Checks true; `max` is sharp | C01 (source line) |
| 3.1 Separated vertices | asymmetric graphs on ≤ 7 vertices; `C₆` vs `2C₃` | Asymmetric: 0 on 2–5 vertices, 8 on 6, 152 on 7, all refinement-discrete (and no other discrete graph); count at `c = χ u` is `[G.Adj v u]` vs `[H.Adj (σv)(σu)]` | True; Check and Example true | none |
| 3.2 Forests | all graphs on ≤ 7 vertices; `C₇` vs `C₃ ⊔ C₄` | Merged refinement classes: 4 on six vertices, 22 on seven, none contains a forest; `C₇` and `C₃ ⊔ C₄` have equal refinement histograms; step 1 swap `p' ≈ₖ q ≈ₖ p ≈ₖ e p`; step 2 uses `u ≈_j e u`, `x ≈_{j−1} y` | True; Checks true | none |
| Layer 1 Examples | `d`-regular `G` on `V`, `H` on `W`, `|V| = |W| = n` | `A_G J = d J = J A_H` for the `V × W` all-ones `J`; `J/n` has unit row and column sums | True | none |

- Source locators checked against the text: 20 of 20 (DGR Theorem 1 at line 134, Theorem 2 at line 161, §1 at line 43, §3 at line 259, §4 at line 365, definition at lines 104–125; GKMS abstract line 22, Theorem 4.1 line 417, Theorem 5.2 line 547, definition line 476; AKRV §1 lines 65–86 with items 2 and 3, Theorem 9 in §4 at line 440, §5 at lines 493–507 with Corollary 10; DJR introduction lines 60–65, §3 at line 432).
- Library declarations opened at the pin: Mathlib `doublyStochastic` and `mem_doublyStochastic` (`Analysis/Convex/DoublyStochasticMatrix.lean` lines 42, 52), `eigenvalues₀_antitone` and `spectrum_real_eq_range_eigenvalues` (`Analysis/Matrix/Spectrum.lean` lines 63, 213), `det_vandermonde_ne_zero_iff` (`LinearAlgebra/Vandermonde.lean` line 234), `adjMatrix_pow_apply_eq_card_walk` (`Combinatorics/SimpleGraph/AdjMatrix.lean` line 402), `dotProduct_mulVec`, `mulVec_transpose`, `vecMul_transpose`, `transpose_mul` (`Data/Matrix/Mul.lean` lines 786, 1124, 1128, 1199), `pathGraph` (`Hasse.lean` line 137), `SimpleGraph.sum` (`Sum.lean` line 34), `Fintype.card_le_of_injective` (`Data/Fintype/Card.lean` line 240); Tau Ceti `Matrix.exists_mulVec_eq_smul_of_nonneg` and `Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec` (`LinearAlgebra/Matrix/PerronFrobenius/Nonnegative.lean` lines 149, 158), `SimpleGraph.card_injective_hom_eq_labelledCopyCount` (`Combinatorics/SimpleGraph/Counting.lean` line 116). All as cited. Neither library has fractional isomorphism, colour refinement, common equitable colourings, or a hom/injective-hom inversion on finite graphs.
- Cross-roadmap citations resolved on main: SpectralGraphBounds 1.1 (`adjEigenvalues`, `largestEigenvalue`) and GraphSpectra 3.9 (`adjEigenspace`, `onesVec`, `IsMainEigenvalue`, `walkCount_eq_sum_mainAngle`); the five local copies agree with main word for word and sit in this roadmap's namespace. DenseGraphLimits is among the completed roadmaps; EquitableOperatorReduction is an open roadmap.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else; no `set_option`, no sorry'd data, single `import Mathlib`. One-tactic probe on a copy of the file (`simp`, `rfl`, `trivial`, `infer_instance`, `simp` with the four definitions unfolded): none of the ten theorems closes. The elaborated types of all 19 declarations were compared with the README statements and agree; the three definitions whose types omit a section instance (`onesVec`, `RefinementIndist`, `RefinementIndistinguishable`) do not use it.
- Headline theorems (1.1, 1.2, 1.3, 1.4, 2.1, 2.2, 2.4, 3.1, 3.2, with 2.3 as the step to 2.4): all stated, none unstatable at the pins, no padding.
- Automatic checks: all passed.
- Overlap check: read QuasirandomGraphs, GraphReconstruction, ExpanderWalksAndCodes, CharacteristicPolynomialsAndStarComplements, GraphSpectra, GraphSymmetryAndCayleyGraphs, and also EquitableOperatorReduction and SpectralGraphBounds; nothing shared (main eigenvalues and walk counts: GraphSpectra; largest eigenvalue: SpectralGraphBounds; single-matrix equitable partitions: EquitableOperatorReduction, whose scope excludes Weisfeiler–Leman theory; this roadmap owns fractional isomorphism, two-graph equitable colourings and the refinement relation).

Source independence: 20 passages compared with 4 sources (12 locators and 8 further passages: the definition of fractional isomorphism, the routes of 1.1, 2.1, 2.2, 2.3, 3.1 and 3.2, and the docstring of 2.4), none shared; largest share AKRV, 9 of 20 locators; contents compared with AKRV and with DGR: independent (the routes of 2.1 and 2.2 are different arguments from DGR §3 and §4, and 3.2 does not go through AKRV Theorem 9).

Research link: The headline targets are Tinhofer's theorem and the tree and path theorems of Dell–Grohe–Rattan (2018); the tree theorem is the case `k = 1` of Dvořák's theorem on `k`-dimensional Weisfeiler–Leman, and 3.1–3.2 are instances of the amenability classification of Arvind–Köbler–Rattan–Verbitsky (2015). Rests on DGR, DJR and AKRV as read.

## Not verifiable

- The "Prior formalization" paragraph (cslib-frontier, atlas-lean, ilg-wl, lean-pool at the named commits): the repositories were not read, so the declaration names and the claim that none states these theorems are unchecked.
- Lovász (1967), Tinhofer, Ramana–Scheinerman–Ullman, Godsil, Edmonds and Dvořák (2010) are cited only through DGR, GKMS, AKRV and DJR; the primary texts were not read (no statement rests on them alone).
- DGR Figure 1 is an image, so the pair in the Check of 2.2 could not be compared with the source's example; the Check itself was recomputed.

## Source issues

- none

## For the human reviewers

- **Licence.** `README.md` lines 517–525 cite atlas-lean and ilg-wl without a stated licence, four external Lean repositories in all; none was read in this review. `Suggested.lean` shares no declaration name with those the README lists from them.
