# Review of ContinuousRankLatticesAndFiltrations (pull request #10754 at 406d12b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 173 changed lines since `8d78605`. Accepted: every changed or new statement (1.3(d) and (e), 8.1(c), 8.3, 8.4, 8.5) and every new Check was recomputed and holds, the routes of 8.1(c) and 8.3–8.5 were followed step by step against the sections they cite, the pinned Tau Ceti CAT(0) declarations and LSABC26 at its files, and `Suggested.lean` elaborates with `sorry` warnings only. This head is the one the previous review read, so its three small corrections and one format note stand unrepaired and are repeated below; none blocks. Nothing is left for a human to decide.

## C01 — 1.1 is a pinned Tau Ceti theorem, but `Suggested.lean` still states it with `sorry` and the item has no `*In Tau Ceti:*` line

An implementer is asked to prove what the library already proves. The revised route of 1.1 says the theorem is Tau Ceti `StrictMono.isModularLattice` for f = val. At the pin, `TauCeti/Order/ModularLattice/Grade.lean` states it for a strictly monotone f into a type with right-cancellative addition and f(a ⊔ b) + f(a ⊓ b) = f(a) + f(b). On a copy of the Lean file that also imports that module, `IsRealValuedLattice.isModularLattice` closes with `exact StrictMono.isModularLattice h.strictMono h.sup_add_inf`.

The smallest repair: add `` *In Tau Ceti:* `StrictMono.isModularLattice`. `` after the theorem of 1.1, and either drop `IsRealValuedLattice.isModularLattice` from `Suggested.lean` (with the "Lean:" pointer in 1.1 and its entry in the module docstring) or keep it as a sanity check proved by that one line with the extra import.

## C02 — Two open roadmaps already state the Hadamard property and the general superadditivity that 8.3–8.5 bring into this roadmap, and the description does not say so

A reader of the pull request cannot tell that it takes over results other open roadmaps state. At its open head, ContinuousRankLatticesAndFiltrationsPartII states that the L² filtrations form a Hadamard space (its Summary and cone theorem, Lean `isCATZeroSpace_squareIntegrableFiltration`) and that M(z, x) + M(z, y) ≤ M(z, x ∗ y) for all filtrations (Lean `integral_mul_add_integral_mul_le_supConv`). LatticeSystemsWithRealScalingAndPlaces proves the Hadamard property for the L² points of a shift lattice (its 2.2) and applies it to the L² filtrations of a continuous rank lattice (its 2.4, "Consequence"). This roadmap is on main, so it is the owner once this lands, and those roadmaps are the ones to cite §§8.3–8.5 or narrow their statements; nothing in this folder needs to change.

The description would name the two roadmaps and say that they are to cite §§8.3–8.5 after the merge. Its "Why" names roadmaps for the strong Birch and Swinnerton-Dyer theorem as the users; no roadmap on main or at an open head cites these sections for that yet, and the sentence would say so or name them.

## C03 — The locator line of 1.3 points to AAC26 files that state the distributive laws and the interval only for continuous rank lattices

A reader who takes the closing locator line as covering all of 1.3 would look in AAC26 for the new general statements and not find them. In AAC26 `SS/MeasuredSystems/DirectedPartialSups.lean`, directed joins and completeness are proved for any real-valued lattice (`existsIsLUB`, `existsIsGLB`, `existsIsLUB_2` with bounds), but the two distributive laws (`infLeInfLeftRelBoundEq`, `supLeSupLeftSupLeSupRightEq`) and the interval (`instIcc`) stand in its namespace of complete rank lattices (AAC26 file lines 241–349). The forms of (d) for families with a join in a real-valued lattice and of (e) for any lattice rest on the route given, which is complete. A clause such as 4.1 has ("the statement for a general G is this roadmap's"), added to the locator line for (d) and (e), would make this clear.

## N01 — The second route of 8.3 goes through 8.2, which its Needs line and the Layer 8 Dependencies no longer list

A sentence outside the Needs paragraph saying that 8.2 is used only by this alternative route for finite-step filtrations would keep the scheduling honest without making 8.3 wait on 8.2.

## Previous findings

The previous review read this same head and had no findings. Its C01, C02, C03 and N01 are not repaired (the head has not moved) and are repeated above under the same numbers; each was checked again here, not copied. Its deferred points: `core = true` is present in `metadata.toml`; the erratum in Loc10, Proposition 2, concerns the source and untouched text.

## Verified sound

| statement | instances tried | stated side | independently computed side | result / change |
|---|---|---|---|---|
| 1.3(d), directed law without ⊤ | Lebesgue measure algebra on ℝ; a_n = [0, 1 − 1/n], b = [1/2, 3] | b ⊓ ⨆ a_n = ⨆ (b ⊓ a_n) | left [1/2, 1]; the b ⊓ a_n = [1/2, 1 − 1/n] have join [1/2, 1] | agree; [0, n] has unbounded val, no join |
| 1.3(d), route in a real-valued lattice | general; t = ⨆ (b ⊓ a_i), s = ⨆ a_i | val(b ⊓ s) = val(t), t ≤ b ⊓ s | val(b ⊓ s) − val(b ⊓ a_i) ≤ rd(s, a_i) = val(s) − val(a_i), infimum 0; (ii) gives t = b ⊓ s | route valid; no ⊤ used; dual needs (iv) |
| 1.3(d), Check that (iv) is needed | subgroups of ℤ, val(nℤ) = Σ_p 2^(−p)·2^(−v_p(n)); b = 3ℤ, a_n = 2ⁿℤ | 3ℤ ⊔ 0 = 3ℤ; ⨅ (3ℤ ⊔ 2ⁿℤ) = ℤ | 3ℤ + 2ⁿℤ = ℤ as gcd is 1; ⋂ 2ⁿℤ = 0; val(2ⁿℤ) → Σ_(p≠2) 2^(−p) > 0 | law fails exactly where (iv) fails |
| 1.3(d), empty family and Lean predicates | ⊥ present; Mathlib definitions printed at the pin | prose covers ∅; Lean excludes it | b ⊓ ⊥ = ⊥; b ⊔ ⊤ = ⊤; both predicates require `d.Nonempty` and preserve `IsLUB` / `IsGLB` of directed / codirected sets | README and Lean agree |
| 1.3(e), order of ⊓ and ⊔ (Check) | pentagon 0 < a < c < 1 with b; u = b | (b ⊓ c) ⊔ a = a; (b ⊔ a) ⊓ c = c | b ⊓ c = 0, so a; b ⊔ a = 1, so c | agree; separates the two maps |
| 1.3(e), rank formula | K², dimension, [ℓ₁, K²]; u = ℓ₂, u = ℓ₁ | val((u ⊓ a) ⊔ b) − val(b) = val(u ⊓ a) − val(u ⊓ b) | ℓ₂: 2 − 1 = 1 − 0; ℓ₁: 1 − 1 = 1 − 1; general: (i) on (u ⊓ a, b) with meet u ⊓ b | agree |
| 1.3(e), interval Checks | ℚ ∩ [0, 1], [1/4, 3/4]; ℕ, [2, 5]; linear order | not continuous rank; total rank 3; `Set.projIcc` | rationals ↑ 1/√2 ≈ 0.707 ∈ [1/4, 3/4], no rational bound of that value; 5 − 2 = 3; pin: `max a (min b x)` | all true |
| 8.1(c), general bound | route; K²: y = 1_(ℓ₁), y′ = 1_(ℓ₂), x = 1_(ℓ₁); constants | abs(M(y, x) − M(y′, x)) ≤ d(y, y′)·M(x, x)^(1/2) | route: 2t·Δ ≤ M(y,y) − M(y′,y′) + d² + 2d·d(y, t·x), ÷2t, t → ∞; K²: 1/2 ≤ 1·0.707; constants: equality at const_1 | holds; uses only the triangle inequality |
| 8.3, all L² filtrations | route; Lebesgue [0, 1]: X = ω, Y = ω², Z = ω; K²: z = 1_(ℓ₃) | M(z, x) + M(z, y) ≤ M(z, x ∗ y) | x_a ⊓ y_b ≤ (x ∗ y)_(a+b) (take b′ = a); 1/3 + 1/4 = 7/12 = E[ω(ω + ω²)]; 0 + 0 < 1/2 | agree; D(⊤) = 0 makes ID_D(z) = ∫ D(z_a) da |
| 8.4, comparison inequality | expansion; K²: x = 1_(ℓ₁), y = 1_(ℓ₂), z = 1_(ℓ₃), r = 1/2 | 1/4 ≤ 3/4 | both sides expand to (1−r)²Mxx + r²Myy + 2r(1−r)Mxy + Mzz − 2(1−r)Mzx − 2rMzy; K²: 1/4 + 1/2 − 1/2 = 1/4; 1/2 + 1/2 − 1/4 | agree, strict |
| 8.4, geodesic | z = x, z = y, z = w_s; K² Check | d(w_r, w_s) ≤ (s − r)·d(x, y); d(x, w_r)² = r² | (1 − r)s² + r(1 − s)² − r(1 − r) = (s − r)²; K²: 1/2 + ((1−r)² + r²)/2 − (1 − r) = r² | agree; hypotheses of `TauCeti.isGeodesicSegment_of_dist_le` met |
| 8.4, four-point inequality | pinned quadruple inequality at (x, x′, y′, y); K²: x = y = 1_(ℓ₁), x′ = y′ = 1_(ℓ₂) | M(x,y) − M(x′,y) − M(x,y′) + M(x′,y′) ≤ d(x,x′)·d(y,y′) | expanding, M(u,u) cancel, halving gives the claim; K²: 1/2 + 1/2 = 1 = 1·1 | agree; (y, y′, x, const_0) gives 8.1(c) |
| 8.4, Lean dilation | c = 0; c = 1/2 | const_0; x at 2a | a ≤ 0: ⨆_b x_b = ⊤; a > 0: empty join ⊥; ⨆_(b ≥ 2a) x_b = x_(2a) | agrees with 3.3 |
| 8.5, non-expansive | route; K²: x = 1_(ℓ₁), y = 1_(ℓ₂), w = 1_(ℓ₃) | d(x ∗ w, y ∗ w) ≤ d(x, y); 0 ≤ 1 | d² ≤ Mxx + Myy + 2Mww + 2Mxw + 2Myw − 2(Mxy + Myw + Mww + Mwx) = d(x, y)²; K²: both convolutions const_1 | agree |
| 1.1 via Tau Ceti (C01) | one-line `exact` on a copy of the Lean file | statement of 1.1 | elaborates at the pin with no error | closes in one tactic |
| 1.3 locator (seeded sample) | AAC26 `DirectedPartialSups.lean` | (b), (c) for real-valued; (d), (e) | `existsIsLUB`, `existsIsGLB` at file lines 170–194 for real-valued lattices; laws and `instIcc` at 294–346 for complete rank lattices | supports (b), (c) and the continuous cases; C03 for the general (d), (e) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 1 Dependencies (changed paragraph) | VonNeumannAlgebras Layers 2 and 5 | yes, main | yes | headings "Layer 2: Elementary algebra, corners, and tensors", "Layer 5: Projection comparison and finite factors" |
| Layer 1 Dependencies (changed paragraph) | VonNeumannAlgebras §§V4.Core and V4.Normality | yes, main | yes | bold labels on main; the paragraph changed only by the Tau Ceti clause |
| Downstream consumers (added line) | CATZeroSpaces Layer 6 | yes, main | consumer pointer, not a need | "Layer 6: examples" |

The Needs lines of the changed sections (1.1, 1.3, 8.1, 8.3, 8.4, 8.5) cite no other roadmap.

- Downstream use: the CAT(0) headline (Summary; 8.4), 10 clauses: continuous rank lattice → 1.1; complete-lattice structure → 1.3(d); L² filtrations → 3.1 `SquareIntegrableFiltration`; d → 5.1 `filtrationDist`; metric → 5.3; completeness → 6.2; dilation → 3.3(b), inline in the Lean statement; convolution → 7.1 `supConv`; CAT(0) → Tau Ceti `TauCeti.IsCATZeroSpace`; geodesic segment → Tau Ceti `TauCeti.IsGeodesicSegment`.
- Changed passages: every hunk of the diff read (README, Lean file, `metadata.toml`). No layer or item of the README at the merge base is removed, renumbered or retitled. The statements of 1.3(d), (e), 8.1(c) and 8.3 for continuous rank lattices, one-step and finite-step filtrations are kept as special cases, so the citations of §1.3 and §8.1 in the open Parts II–IV and EntropyProfilesAndGaussianModels still hold. The two removed Lean names occur in no other roadmap's text.
- Source locators checked against the text: LSABC26 `src/Lib/ValuedLattice/RealFiltration/Sum.lean` (`mean_restrict`, `restrict_coneAdd_restrict_le`, `integrable_and_inner_coneAdd_sub`, `inner_add_inner_le`, the `CatZeroCone` instance; file lines 173–224, the route of 8.3) and `src/Lib/CatZero/Basic.lean` (`dist_coneAdd_right_le`, `dist_coneAdd_coneAdd_le`, `inner_sub_sub_add_le_dist_mul_dist`, `dist_combination_sq_le`; file lines 302–371, with the other route for the four-point inequality as the README says); AAC26 `SS/MeasuredSystems/DirectedPartialSups.lean` for 1.3.
- Library declarations opened at the pins: Tau Ceti `Topology/MetricSpace/Length.lean` (`TauCeti.IsGeodesicSegment`, `TauCeti.isGeodesicSegment_of_dist_le`), `CATZero.lean` (`TauCeti.IsCATZeroSpace`, geodesic and CN at midpoints, no completeness; `TauCeti.IsGeodesicSegment.dist_sq_le`; `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`), `CATZero/Midpoint.lean` (`of_exists_dist_sq_le`, needs `CompleteSpace`), `CATZero/Geodesic.lean` (`eqOn_of_isCATZeroSpace`, needs `MetricSpace`), `Order/ModularLattice/Grade.lean`; Mathlib `Order/ScottContinuity.lean`, `Order/ScottContinuity/Complete.lean` (its `upperScottContinuous_inf_right` is for another class of lattices: no match), `Order/Interval/Set/ProjIcc.lean`.
- Lean: `Suggested.lean` elaborates with 17 `sorry` warnings and nothing else; no `set_option`, no `lemma`, no bare `import Mathlib`. The elaborated types of the two 1.3(d) declarations, the changed 8.3 declaration and the new 8.4 and 8.5 declarations match the README and lost no binder. A one-tactic probe (`rfl`, `simp`, `simp_all`, `infer_instance`) closes none of the 17; only 1.1 closes, by the one library lemma of C01.
- Automatic checks: every check passed at this head. Run again here: dependency check `depcheck: 160 roadmaps, 1121 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 8d786056487f (CYCLE, UNRESOLVED and HELD block)`. No file outside the folder changes besides the pull request's own fingerprint record.
- Fingerprints: 48 transitions read (45 editorial, 3 strengthened, none unclassified). 1.3, 8.1 and 8.3 require more and are marked strengthened. 1.1 changes only its route and Needs; Layers 1 and 8 only their Examples and Dependencies; the rest only through the opening material. 8.4 and 8.5 are new.
- Filed text: none found.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, ContinuousRankLatticesAndFiltrationsPartIII, ContinuousRankLatticesAndFiltrationsPartIV, LatticeSystemsWithRealScalingAndPlaces and EntropyProfilesAndGaussianModels at their open heads, and CATZeroSpaces on main. Shared with PartII: the Hadamard property of the L² filtrations and superadditivity of M for all filtrations. Shared with LatticeSystemsWithRealScalingAndPlaces: the Hadamard property (its 2.2 with 2.4). Owner of both: ContinuousRankLatticesAndFiltrations, on main and earlier; the open roadmaps cite it (C02). PartIII, PartIV and EntropyProfilesAndGaussianModels only cite §§1.1, 1.3, 7.1, 7.2, 8.1, whose statements stay. CATZeroSpaces owns the general CAT(0) theory, which 8.4 uses only through pinned Tau Ceti declarations.

Source independence: changed passages only. 8 passages compared with 5 texts (LSABC26 `Sum.lean` and `CatZero/Basic.lean`, AAC26 `DirectedPartialSups.lean`, the Mathlib Scott-continuity definitions, the Tau Ceti CAT(0) and modularity docstrings); nothing shared beyond forced formulas and the one-clause statement of `StrictMono.isModularLattice` in the supplier list. No layer is added, removed or reordered, so the arrangement is not compared again. Largest share of locators: AAC26, 85 of the 95 in the layers.

Research link: 8.3–8.5 state, for the L² filtrations of a continuous rank lattice, the CAT(0) cone structure (superadditive pairing, comparison inequality, non-expansive sum) that LSABC26 (Sernau, with Claude, 2026, a rewriting of the Lean proofs of Alpöge et al.) builds in `src/Lib/CatZero/Basic.lean` and `RealFiltration/Sum.lean`; AAC26 project 11 uses the lattices and filtrations. Rests on LSABC26, read, and the README.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, meets publication, personal mathematics and fit for AAC26. AAC26 carries the central notions and a complete CAT(0) instance for its L² points (`SS/CAT0Geometry`). The general 8.3–8.5 are also located in LSABC26 (unrefereed; owner L. Sernau) and, for finite length, in Cornut, arXiv 1703.08047 (venue unverified). The field is mathematics; no cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- The pull request's live head is `ed870d0`, which is not in the checkout reviewed; this review reads `406d12b` only and says nothing about later commits.
- Cornut, arXiv 1703.08047, named in the carried `Scope:` line, was not opened in this round.
- AAC26 `SS/L2Filtrations/AEqTop.lean` and `SS/MeasuredSystems/RealValuedLattice.lean`, the other two files of the locator line of 1.3, were not opened; `DirectedPartialSups.lean` was.
- The seeded targets in untouched text (1.2, 2.1, 3.4, 4.2, 4.3, 6.4, 7.2, 9.1–9.3, 10.1–10.3, 11.2) were not checked at their locators again: they are unchanged. 1.2, 3.3, 3.4, 4.3, 4.4, 5.1, 5.3, 7.1 and 7.2 were read as the inputs of the new routes.

## Source issues

- none

## For the human reviewers

- none
