# Review of WeisfeilerLemanAndFractionalIsomorphism (pull request #3372 at 8432103)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: fractional isomorphism and common equitable colourings are defined only for two graphs on one vertex type, which is narrower than the sources and than the roadmap's own refinement relation, so eight of the ten theorems are stated below their natural generality. No false statement was found: every theorem, route and Check was recomputed (including the exhaustive claims on graphs with at most seven vertices) and all eleven sampled locators agree with the texts. There are no small corrections and three format notes; one licence question is left for a human.

## R01 (P2) — Fractional isomorphism is defined only for two graphs on the same vertex type, narrower than the sources and than the roadmap's own refinement relation

The Conventions say (line 37) that fractional isomorphism, common equitable colourings and "1.1–1.4, 2.1, 2.2, 3.1 and 3.2 concern two graphs on one vertex type `V`", and `FractionallyIsomorphic` and `IsCommonEquitableColouring` in `Suggested.lean` (lines 80 and 87) take `G H : SimpleGraph V`. An implementer who has `G` on `V` and `H` on `W` cannot apply any of these eight theorems: the roadmap's own example `C₇` against `C₃ ⊔ C₄` (Layer 1 Examples; Check of 3.2), with the disjoint union on Mathlib's sum type, is not an instance, and transporting along a bijection `V ≃ W` needs invariance of fractional isomorphism under relabelling, which is no target here. The library would then fix a homogeneous definition that has to be replaced later.

The sources state the heterogeneous form. DGR line 104–119 takes vertex sets `V` and `W` and a `V × W` matrix `X` with `AX = XB`, `X𝟙 = 𝟙`, `𝟙ᵀX = 𝟙ᵀ`, and Theorems 1 and 2 (DGR line 134, line 161) are "for all graphs `G` and `H`"; GKMS line 476–477 takes vertex sets `V₁`, `V₂` and `X` indexed by `V₂ × V₁`. In the same file `RefinementIndist` and `RefinementIndistinguishable` (lines 96 and 106) already take `G : SimpleGraph V` and `H : SimpleGraph W`, and 2.3 and 2.4 do too, so the restriction is only in the two new definitions. The routes of 1.1, 1.2, 2.1 and 3.2 already argue on a disjoint union of two vertex sets.

The smallest change: define `FractionallyIsomorphic (G : SimpleGraph V) (H : SimpleGraph W)` as the existence of `X : Matrix V W ℝ` with all entries `≥ 0`, `X *ᵥ 1 = 1`, `1 ᵥ* X = 1` and `G.adjMatrix ℝ * X = X * H.adjMatrix ℝ`; take `χ : V → ℕ`, `ψ : W → ℕ` in `IsCommonEquitableColouring`; and state 1.1–1.4, 2.1, 2.2, 3.1 and 3.2 for `V` and `W` (1.4 with both nonempty; the routes go through unchanged, with `X` rectangular). Two Checks then pin the definition: for `W = V` the condition is membership in Mathlib's `doublyStochastic ℝ V` (by `mem_doublyStochastic`, which is `Iff.rfl`, `Mathlib/Analysis/Convex/DoublyStochasticMatrix.lean` line 52), and a solution forces `|V| = |W|`, both being the sum of all entries of `X` (so on `V` empty and `W` a point there is none).

## N01 — Three references carry no version

AKRV is cited as `arXiv:1502.01255v3`; DGR, GKMS and DJR have no version. The locators agree with DGR v2, GKMS v2 and DJR v1 (the paragraph "Generic and degenerate elements" is in §3 of v1); naming the versions keeps the section locators stable.

## N02 — An unused instance in 2.3 and 2.4

`forall_card_hom_eq_iff_forall_card_injective_hom_eq` and `nonempty_iso_iff_forall_card_hom_eq` inherit `[DecidableEq V]` from the section `variable` line (`Suggested.lean` line 141); neither statement uses it.

## N03 — The scope could name the owner of single-matrix equitable partitions

"Not treated here: equitable partitions of a single matrix, quotient matrices …" (line 464) names no roadmap; the open roadmap EquitableOperatorReduction owns these (and GraphSpectra's scope already points to it), so a reader would be helped by the name. Nothing is shared: this roadmap owns the two-graph notion only.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.0 Definitions | `G = K₂`, `H` edgeless on 2 vertices, `χ = 0`, `ψ = 1`; `k = 1` | Neighbour condition vacuous; colour 0 has 2 vs 0 vertices; `A_G X` row sums 1, `X A_H = 0`. `RefinementIndist 1` = bijection of neighbour sets = equal degree | Checks true; class sizes exclude the wrong variant | R01 (carrier) |
| 1.1 Common equitable colourings | `V = ∅`; (⇐) entries; (⇒) block matrix | Both sides true on `∅`. `(A_G X) v w = b(χv,ψw)/n_{ψw}`, `(X A_H) v w = b(ψw,χv)/n_{χv}`, equal by `n_c b(c,d) = n_d b(d,c)`; `Σ_{q∈Q}(MZ)(z,q) = f(z)`, `Σ_{q∈Q}(ZM)(z,q) = Σ Z(z,z') f(z')` | Route sound | R01 |
| 1.2 Tinhofer | all graphs on ≤ 7 vertices | Refinement classes: 1, 1, 2, 4, 11, 34, 152, 1022 against 1, 1, 2, 4, 11, 34, 156, 1044 graphs; four merged pairs on 6 vertices, degree sequences `2⁶`, `2⁴3²`, `2²3⁴`, `3⁶` | README's 152/156 and "four cases" confirmed | R01 |
| 1.3 Main eigenvalues | `C₆`, `2C₃`; `V = ∅` | Spectra `2,1,1,−1,−1,−2` and `2,2,−1,−1,−1,−1`; `𝟙·(Xx) = 𝟙·x`; no main eigenvalue on `∅` either side | True; Check true | R01 |
| 1.4 Largest eigenvalue | `C₆`, `2C₃`; `λ₁ < 0` branch | Largest `2 = 2`, smallest `−2 ≠ −1`; `λ₁|u| ≤ |A u| ≤ A|u|`; `y = Xv ≥ 0`, `𝟙·y = 𝟙·v > 0` | True; route's two Tau Ceti inputs exist as stated | R01 |
| 2.1 Trees | `V = ∅`; `n = 0`; `C₆`, `2C₃`, `C₃` | `∅`: hom = 0 both sides and FI true; `Fin 0` is no tree (`IsTree` extends `Connected`); `hom(C₃,C₆) = 0`, `hom(C₃,2C₃) = 12`; tree counts `6·2ᵐ` both | True; interpolation step checked (`g` constant on `≈ₖ₊₁` classes) | R01 |
| 2.2 Paths | `C₆ + K₁` vs spider with three legs of length 2 | Walk counts `7, 12, 24, …, 196608` for `k = 0..15` on both; `u₂ = (3/2, 1, 1/2)`, `‖u₂‖² = 6`, `u₀ = (−1/2, 0, 1/2)`, `‖u₀‖² = 1`; row of isolated vertex `(−1/2, 0, 1/2)` | Check true; `X𝟙 = 𝟙`, `𝟙ᵀX = 𝟙ᵀ` verified for the route's `X` | R01 |
| 2.3 Hom and injective hom | `k = 0`; partition identity | `Fin 0`: hom = inj = 1 both sides; `hom(F,G) = Σ_π inj(F/π,G)` with `|F/π| < |F|` unless `π` discrete | True | none |
| 2.4 Lovász | all pairs of graphs on ≤ 5 vertices, tests on < max order | Exactly two non-isomorphic agreeing pairs: (0 vertices, 1 vertex) and (`K₂`, `2K₁`); `hom(K₂,K₂) = 2`, `hom(K₂,2K₁) = 0` | All three Checks true; bound `max` sharp | none |
| 3.1 Separated vertices | asymmetric graphs on ≤ 7 vertices; `C₆` | Asymmetric: 0 on 2–5 vertices, 8 on 6, 152 on 7; all refinement-discrete; neighbour count at `c = χ u` is `[G.Adj v u]` vs `[H.Adj (σv)(σu)]` | True; Example true | R01 |
| 3.2 Forests | all graphs on ≤ 7 vertices; `C₇` vs `C₃ ⊔ C₄` | No merged refinement class contains a forest (0 of 4 on 6 vertices, 0 of 22 on 7); steps 1–4 checked (swap `p' ≈ₖ q ≈ₖ p ≈ₖ e p`; index `j−1` in step 2) | True; Checks true | R01 |

- Source locators checked against the text: 11 of 11 (DGR Theorem 1 at line 134, Theorem 2 at line 161, §3 at line 259, §4 at line 365, §1 at line 43; GKMS abstract line 22, Theorem 4.1 line 417, Theorem 5.2 line 547; AKRV §1 lines 66–86, Theorem 9 line 440, §5 lines 493–507 with Corollary 10; DJR introduction lines 60–65, §3 line 432).
- Library declarations opened at the pin: 15 Mathlib (`doublyStochastic` line 42, `mem_doublyStochastic_iff_sum` 56, `sum_col_of_mem_doublyStochastic` 84, `transpose_mem_doublyStochastic_iff` 114, Birkhoff `doublyStochastic_eq_convexHull_permMatrix` 164, `eigenvalues₀_antitone`, `spectrum_real_eq_range_eigenvalues`, `det_vandermonde_ne_zero_iff`, `adjMatrix_pow_apply_eq_card_walk`, `isHermitian_adjMatrix`, `pathGraph`, `IsTree`, `IsAcyclic`, `labelledCopyCount`, `Fintype.card_le_of_injective`) and 3 Tau Ceti (`Matrix.exists_mulVec_eq_smul_of_nonneg` line 149, `Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec` line 158, `SimpleGraph.card_injective_hom_eq_labelledCopyCount` line 116); all exist with the stated signatures. No declaration on fractional isomorphism, colour refinement or common equitable colourings in either library.
- Cross-roadmap citations resolved on main: GraphSpectra 3.9 (`adjEigenspace`, `onesVec`, `IsMainEigenvalue`, `walkCount`, `walkCount_eq_sum_mainAngle`) and SpectralGraphBounds 1.1 (`adjEigenvalues`, `largestEigenvalue`); the five copies are verbatim and sit in this roadmap's namespace. DenseGraphLimits is among the completed roadmaps.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else. One-tactic probe (`simp`, `rfl`, `infer_instance`, `trivial`, `simp` with the four definitions unfolded) on a copy of the file: none of the ten theorems closes. The elaborated types of all 19 declarations were compared with the README statements: they agree; the four definitions whose types omit a section instance (`onesVec`, `IsCommonEquitableColouring`, `RefinementIndist`, `RefinementIndistinguishable`) do not need it.
- Automatic checks: all passed.
- Headline theorems (1.1, 1.2, 1.3, 1.4, 2.1, 2.2, 2.4, 3.1, 3.2, with 2.3 as the step to 2.4) are all stated; none is unstatable at the pins; no padding.
- Overlap check: read GraphReconstruction, QuasirandomGraphs, CharacteristicPolynomialsAndStarComplements, GraphSpectra, GraphSymmetryAndCayleyGraphs, and also EquitableOperatorReduction; nothing shared (main eigenvalues and walk counts: GraphSpectra; largest eigenvalue: SpectralGraphBounds; single-matrix equitable partitions: EquitableOperatorReduction; Lovász's edge-reconstruction theorem in GraphReconstruction is a different statement).

Source independence: 19 passages compared with 4 sources (11 locators and 8 further passages: the definition of fractional isomorphism, the routes of 1.1, 2.1, 2.2, 2.3, 3.1 and 3.2, and the docstring of 2.4), none shared; largest share AKRV, 8 of 18 locators; contents compared with AKRV and with DGR: independent (the routes of 2.1 and 3.2 are different arguments from the sources' proofs).

Research link: The headline targets are Tinhofer's theorem and the tree and path theorems of Dell–Grohe–Rattan (2018); the tree theorem is the case `k = 1` of Dvořák (2010) on `k`-dimensional Weisfeiler–Leman, and 3.1–3.2 are the base cases of the amenability classification of Arvind–Köbler–Rattan–Verbitsky (2015). Rests on DGR, DJR and AKRV as read.

## Not verifiable

- The "Prior formalization" paragraph (cslib-frontier, atlas-lean, ilg-wl, lean-pool at the named commits): the repositories were not read, so the declaration names and the claim that none states these theorems are unchecked.
- Lovász (1967), Tinhofer, Ramana–Scheinerman–Ullman, Godsil and Dvořák (2010) are cited only through DGR, GKMS, AKRV and DJR; the primary texts were not read (no statement rests on them alone).

## Source issues

- none

## For the human reviewers

- **Licence.** `README.md` lines 492–500 cite atlas-lean and ilg-wl without a stated licence, and four external Lean repositories in all; none was read in this review. `Suggested.lean` shares no declaration name with those the README lists from them.
