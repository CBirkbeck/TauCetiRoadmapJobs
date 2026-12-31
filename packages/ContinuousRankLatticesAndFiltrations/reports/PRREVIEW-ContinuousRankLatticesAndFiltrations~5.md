# Review of ContinuousRankLatticesAndFiltrations (pull request #10754 at 406d12b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 173 changed lines since `8d78605`. Accepted: every changed or new statement (1.3(d) and (e), 8.1(c), 8.3, 8.4, 8.5) and every new Check was recomputed and holds; the routes of 8.3–8.5 were checked step by step against the pinned Tau Ceti CAT(0) declarations and against LSABC26 at its files; `Suggested.lean` elaborates with `sorry` warnings only. There are three small corrections and one format note, none blocking: 1.1 is now a one-line consequence of a pinned Tau Ceti theorem but is still stated with `sorry`; two open roadmaps (ContinuousRankLatticesAndFiltrationsPartII and LatticeSystemsWithRealScalingAndPlaces) state the same CAT(0) results, and once this lands they are the ones that should cite §§8.3–8.5; and the general forms of 1.3 are this roadmap's own, not AAC26's. Nothing is left for a human to decide.

## C01 — 1.1 is now a pinned Tau Ceti theorem, but `Suggested.lean` still states it with `sorry` and the item has no `*In Tau Ceti:*` line

As things stand, an implementer would be asked to prove something the library already proves. The revised route of 1.1 says that the theorem is Tau Ceti `StrictMono.isModularLattice` for f = val. At the pin, `TauCeti/Order/ModularLattice/Grade.lean` declares it for any strictly monotone f into a type with right-cancellative addition satisfying f(a ⊔ b) + f(a ⊓ b) = f(a) + f(b). On a copy of the Lean file that imports that module, `IsRealValuedLattice.isModularLattice` closes with `exact StrictMono.isModularLattice h.strictMono h.sup_add_inf`. The roadmap's practice for a statement the pinned library proves is a record line, not a `sorry` restatement.

The smallest repair is to add `` *In Tau Ceti:* `StrictMono.isModularLattice`. `` after the theorem of 1.1. Then either drop `IsRealValuedLattice.isModularLattice` from `Suggested.lean` (together with the "Lean:" pointer in 1.1 and its entry in the module docstring), or keep it as a sanity check, proved by that one line with the extra import.

## C02 — Two open roadmaps already state the Hadamard property and the general superadditivity that 8.3–8.5 now bring into this roadmap, and the description does not say so

A reader of this pull request cannot tell that it moves the ownership of these results. At its open head, ContinuousRankLatticesAndFiltrationsPartII states:

- that (𝔉(L), d) is a Hadamard space (7.2(a), README line 757; Lean `isCATZeroSpace_squareIntegrableFiltration`);
- superadditivity of M for all filtrations (7.3, line 791; Lean `integral_mul_add_integral_mul_le_supConv`), introduced as extending this roadmap's 8.3 beyond finite-step filtrations;
- the geodesic points ((1 − t)·x) ⊞ (t·y) and the bound d(x ⊞ y, x′ ⊞ y′) ≤ d(x, x′) + d(y, y′) (4.2(c) and (e), lines 324 and 328), with ⊞ = ∗ by its 7.2(b).

LatticeSystemsWithRealScalingAndPlaces proves the Hadamard property for the L² points of a shift lattice (2.2) and applies it to the L² filtrations of a continuous rank lattice (2.4). Once this lands, these become restatements of §§8.3–8.5. PartII's sentence that its 7.3 extends 8.3, and its Check saying that 8.3 does not cover filtrations with infinitely many values, also become false. This roadmap is on main, so it is the owner, and the open roadmaps are the ones that cite §§8.3–8.5 (or narrow their statements). Nothing in this folder needs to change.

The description would name these two roadmaps and their sections, and say that they are to cite §§8.3–8.5 once this merges. Its "Why" names roadmaps for the strong Birch and Swinnerton-Dyer theorem; no roadmap on main or at an open head cites these sections for that, and the one that reaches those results does so through PartII.

## C03 — The locator line of 1.3 points to AAC26 files that state the distributive laws and the interval only for continuous rank lattices; the forms for real-valued lattices are this roadmap's own

A reader who takes the closing locator line as covering all of 1.3 would look in AAC26 for the new general statements and not find them. In AAC26 `SS/MeasuredSystems/DirectedPartialSups.lean`:

- directed joins (b), completeness (c) and the existence of all joins for bounded lattices are proved for any real-valued lattice (`existsIsLUB`, `existsIsLUB_2`);
- the two distributive laws (`infLeInfLeftRelBoundEq`, `supLeSupLeftSupLeSupRightEq`) and the interval structure (`instIcc`) are proved only in its namespace of complete rank lattices, that is, continuous rank lattices with their complete-lattice structure (AAC26 file lines 241–252 and 294–347).

The new forms of (d), for families with a join in any real-valued lattice, and of (e), for any lattice, rest on the route given, which is complete. A clause like the one 4.1 has ("the statement for a general G is this roadmap's"), added to the locator line of 1.3 for (d) and (e), would make this clear.

## N01 — The second route of 8.3 goes through 8.2, which the Needs line and the Layer 8 Dependencies no longer list

A sentence outside the Needs paragraph saying that 8.2 is needed only for this alternative route would keep the scheduling honest without making 8.3 wait on 8.2.

## Previous findings

The previous review (of the head `6aa627a` of an earlier pull request on this roadmap) had no findings.

- N01 of that review (other open roadmaps' docstrings still call their `IsSystemHom` a restatement from this roadmap's Lean file): about files outside this folder; untouched.
- D01 (deferred: `core = true` missing): repaired. `TauCetiRoadmap/ContinuousRankLatticesAndFiltrations/metadata.toml` now reads `topic = "math.RA"` and `core = true`, which is right for a roadmap in lattice theory and measure theory.
- D02 (deferred: an erratum in Loc10, Proposition 2): about the source, not the roadmap; it stands.

## Verified sound

| statement | instances tried | stated side | independently computed side | result / change |
|---|---|---|---|---|
| 1.3(d), directed law in a real-valued lattice without ⊤ | Lebesgue measure algebra on ℝ; a_n = [0, 1 − 1/n], b = [1/2, 3] | b ⊓ ⨆ a_n = ⨆ (b ⊓ a_n) | b ⊓ [0, 1] = [1/2, 1]; the b ⊓ a_n = [1/2, 1 − 1/n] have join [1/2, 1]; both of measure 1/2 | agree; [0, n] has no upper bound of finite measure, as the Check says |
| 1.3(d), Check that (iv) is needed | subgroups of ℤ, val(nℤ) = Σ_p 2^(−p)·2^(−v_p(n)); b = 3ℤ, a_n = 2ⁿℤ | 3ℤ ⊔ 0 = 3ℤ, ⨅ (3ℤ ⊔ 2ⁿℤ) = ℤ | gcd(3, 2ⁿ) = 1 gives 3ℤ + 2ⁿℤ = ℤ; ⋂ 2ⁿℤ = 0; val(2ⁿℤ) → Σ_(p≠2) 2^(−p) > 0 = val(0) | the law fails exactly where (iv) fails; Check true |
| 1.3(d), empty family and the Lean predicates | ℕ with ⊥ = 0; Mathlib definitions printed at the pin | empty family covered in prose; Lean needs nonempty sets | b ⊓ ⨆ ∅ = b ⊓ 0 = 0 = ⨆ ∅; `UpperScottContinuous`/`LowerScottContinuous` require `d.Nonempty`, `DirectedOn (≤)`/`(≥)`, preserve `IsLUB`/`IsGLB` | README and Lean agree |
| 1.3(d), route in a real-valued lattice | (b) without bounds; 1.2(c) with b fixed | val(b ⊓ s) = val(⨆ (b ⊓ a_i)) | val(b ⊓ s) ≤ val(b ⊓ a_i) + val(s) − val(a_i); inf over i of the last two is 0 since val(s) = sup val(a_i) | route valid; uses no ⊤ |
| 1.3(e), order of ⊓ and ⊔ (Check) | pentagon 0 < a < c < 1 with b; u = b | (b ⊓ c) ⊔ a = a; (b ⊔ a) ⊓ c = c | b ⊓ c = 0 gives a; b ⊔ a = 1 gives c | agree; separates the two maps |
| 1.3(e), rank formula | K² with dimension, [ℓ₁, K²]; u = ℓ₂ and u = ℓ₁ | val((u ⊓ a) ⊔ b) − val(b) = val(u ⊓ a) − val(u ⊓ b) | ℓ₂: 2 − 1 = 1 − 0; ℓ₁: 1 − 1 = 1 − 1 | agree |
| 1.3(e), real-valued needed; without ⊤ | ℚ ∩ [0, 1] with [1/4, 3/4]; ℕ with [2, 5] | not a continuous rank lattice; total rank 3 | rationals ↑ 1/√2 ≈ 0.7071 lie in [1/4, 3/4]; no rational upper bound has value 1/√2 − 1/4; 5 − 2 = 3 | both Checks true; `Set.projIcc b a h u = max b (min a u)` at the pin |
| 8.1(c), general bound | K² normalised: y = 1_(ℓ₁), y′ = 1_(ℓ₂), x = 1_(ℓ₁); constants | abs(M(y, x) − M(y′, x)) ≤ d(y, y′)·M(x, x)^(1/2) | 1/2 − 0 = 1/2 ≤ 1·(1/2)^(1/2) ≈ 0.707; constants: equality at x = const_1, val(⊤) ≤ val(⊤) | holds; route's limit d(y, t·x)²/t² → M(x, x) checked |
| 8.3, all L² filtrations | Lebesgue [0, 1]: X = ω, Y = ω², Z = X (not finite-step); K²: z = 1_(ℓ₃) | M(z, x) + M(z, y) ≤ M(z, x ∗ y) | 1/3 + 1/4 = 7/12 = E[ω(ω + ω²)]; 0 + 0 < 1/2 | agree; each route step checked against 1.3(e), 3.4, 7.1, 7.2(b), 8.1(b), (d) |
| 8.4, comparison inequality (Check "Strict in K²") | x = 1_(ℓ₁), y = 1_(ℓ₂), z = 1_(ℓ₃), r = 1/2 | 1/4 ≤ 3/4 | w = const_(1/2); M(w, w) = 1/4, M(z, z) = 1/2, M(z, w) = 1/4 give d² = 1/4; right 1/2 + 1/2 − 1/4 | agree, strict |
| 8.4, geodesic (Check "A geodesic in K²") | same x, y; r < 1/2 and r > 1/2 computed from the convolution formula | d(x, w_r)² = r² | middle value ℓ₁ (r < 1/2) or ℓ₂ (r > 1/2); joint law (δ_(1,1−r) + δ_(0,r))/2; so d² = r² | agree; also at r = 1 |
| 8.4, segment bound and endpoints | r ≤ s in [0, 1]; dilation by 0 | (s − r)²·d²; w_0 = x, w_1 = y | (1 − r)s² + r(1 − s)² − r(1 − r) = (s − r)²; 0·y = const_0, x ∗ const_0 = x | agree; hypotheses of `TauCeti.isGeodesicSegment_of_dist_le` met |
| 8.4, four-point inequality | `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` at (x, x′, y′, y); K²: x = y = 1_(ℓ₁), x′ = y′ = 1_(ℓ₂) | d(x, y′)² + d(x′, y)² ≤ d(x′, y′)² + d(y, x)² + 2d(x, x′)d(y′, y) | the pinned statement gives exactly this; expanding gives M(x, y) − M(x′, y) − M(x, y′) + M(x′, y′) ≤ d·d; K²: 1 = 1 | agree; the case (y, y′, x, const_0) is 8.1(c) |
| 8.4, degenerate total rank 0 | val(⊤) = 0 | complete CAT(0) | one L² filtration; constant geodesic; CN holds trivially | agree |
| 8.5, non-expansive | K²: x = 1_(ℓ₁), y = 1_(ℓ₂), w = 1_(ℓ₃); w = const_c | 0 ≤ 1; equality | x ∗ w = y ∗ w = const_1; x ∗ const_c = shift_c(x) translates ν_(x,y) by (c, c), so d is unchanged | agree |
| 8.5, route identity M(x ∗ w, w) = M(w, w) + M(w, x) | x = 1_(ℓ₁), w = 1_(ℓ₃) | stated by 7.1 and 7.2(c) | M(w, const_1) = 1/2 = 1/2 + 0 | agree; the route needs only ≥, which 8.3 also gives |
| 1.1 via Tau Ceti (C01) | `exact StrictMono.isModularLattice h.strictMono h.sup_add_inf` on a copy of the Lean file | statement of 1.1 | elaborates at the pin with no error | closes in one tactic |
| Lean 8.4, dilation formula | c = 0, c = 1/2 | const_0; x at 2a | a ≤ 0: ⨆_b x_b = ⊤ by 3.1(3); a > 0: empty join ⊥; ⨆_(b ≥ 2a) x_b = x_(2a) | agrees with 3.3(b) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 1 Dependencies (changed paragraph) | VonNeumannAlgebras Layers 2 and 5 | yes, main | yes | "Layer 2: Elementary algebra, corners, and tensors"; "Layer 5: Projection comparison and finite factors" |
| Layer 1 Dependencies (changed paragraph) | VonNeumannAlgebras §§V4.Core and V4.Normality | yes, main | yes | bold labels on main; this paragraph changed only by the Tau Ceti clause |
| Downstream consumers | CATZeroSpaces Layer 6 | yes, main | consumer pointer, not a need | "Layer 6: examples" |

The Needs lines of the changed sections (1.1, 1.3, 8.1, 8.3, 8.4, 8.5) cite no other roadmap.

- Downstream use: the CAT(0) headline (Summary; 8.4), 10 clauses: continuous rank lattice → 1.1 `IsContinuousRankLattice`; complete-lattice structure → 1.3(d) `IsContinuousRankLattice.exists_isLUB`; L² filtrations → 3.1 `SquareIntegrableFiltration`; d → 5.1 `filtrationDist`; metric → 5.3; completeness → 6.2; dilation → 3.3(b), written inline in the Lean statement; convolution → 7.1 `supConv`; CAT(0) → Tau Ceti `TauCeti.IsCATZeroSpace`; geodesic segment → Tau Ceti `TauCeti.IsGeodesicSegment`. Downstream use: the end goal of the Summary (finite-mass systems for RealisationOfMatrixRankFunctionals) rests on 10.3, untouched.
- Changed passages: all 21 hunks read (16 in the README, 4 in the Lean file, 1 in `metadata.toml`). No layer or item of the README at the merge base is removed, renumbered or retitled; the two removed Lean names occur in no other roadmap on main or at the open heads.
- Source locators checked against the text: LSABC26 `src/Lib/CatZero/Basic.lean` (`dist_combination_sq_le`, `inner_sub_sub_add_le_dist_mul_dist`, `dist_coneAdd_right_le`, `dist_coneAdd_coneAdd_le`; their routes match 8.4's description, including the other route for the four-point inequality) and `src/Lib/ValuedLattice/RealFiltration/Sum.lean` (`mean_restrict`, `restrict_coneAdd_restrict_le`, `integrable_and_inner_coneAdd_sub`, `inner_add_inner_le`, the `CatZeroCone` instance; same route as 8.3); AAC26 `SS/MeasuredSystems/DirectedPartialSups.lean` for 1.3 (C03).
- Library declarations opened at the pins: Tau Ceti `TauCeti/Topology/MetricSpace/Length.lean` (`TauCeti.IsGeodesicSegment`, `TauCeti.isGeodesicSegment_of_dist_le`), `CATZero.lean` (`TauCeti.IsCATZeroSpace` without completeness, `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`), `CATZero/Midpoint.lean` (`of_exists_dist_sq_le`, needs `CompleteSpace`), `CATZero/Geodesic.lean` (`eqOn_of_isCATZeroSpace`, needs `MetricSpace`), `Order/ModularLattice/Grade.lean`; Mathlib `Order/ScottContinuity.lean`, `Order/ScottContinuity/Complete.lean` (its `upperScottContinuous_inf_right` needs a complete linear order: no match), `Order/Interval/Set/ProjIcc.lean`.
- Lean: `Suggested.lean` elaborates with 17 `sorry` warnings and nothing else. The elaborated types of the two new 1.3(d) declarations, the changed 8.3 declaration and the new 8.4 and 8.5 declarations match the README; none lost a binder. The one-tactic probe closes only `IsRealValuedLattice.isModularLattice` (C01).
- Automatic checks: every check passed at this head, and the full gate run again here reports every counter 0. Dependency check: `depcheck: 160 roadmaps, 1121 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8d786056487f (CYCLE, UNRESOLVED and HELD block)`. No file outside the folder changes besides the pull request's own fingerprint record.
- Fingerprints: 48 transitions read (45 editorial, 3 strengthened, none unclassified). 1.3, 8.1 and 8.3 require more and are marked strengthened. Each editorial unit keeps its statement: 1.1 changes only its route and Needs; Layers 1 and 8 change only their Dependencies and Examples; the rest change only through the opening material. 8.4 and 8.5 are new.
- Filed text: none found.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, ContinuousRankLatticesAndFiltrationsPartIII, ContinuousRankLatticesAndFiltrationsPartIV, LatticeSystemsWithRealScalingAndPlaces and EntropyProfilesAndGaussianModels at their open heads, and CATZeroSpaces on main. Shared with PartII: the Hadamard property of the L² filtrations, superadditivity of M for all filtrations, the geodesic points and the bound for sums (its 7.2(a), 7.3, 4.2(c), (e)). Shared with LatticeSystemsWithRealScalingAndPlaces: the Hadamard property (its 2.2 with 2.4). Owner of both: ContinuousRankLatticesAndFiltrations, on main and earlier; the open roadmaps cite it (C02). PartIV excludes CAT(0) geometry; PartIII and EntropyProfilesAndGaussianModels share nothing changed here; CATZeroSpaces owns the general CAT(0) theory, which 8.4 uses only through pinned Tau Ceti declarations.

Source independence: changed passages only. 9 passages were compared with 5 texts: LSABC26 `Sum.lean` and `CatZero/Basic.lean`, AAC26 `DirectedPartialSups.lean`, the Mathlib Scott-continuity docstrings and the Tau Ceti CAT(0) and modularity docstrings. Nothing is shared beyond forced formulas and the dozen-word statement of `StrictMono.isModularLattice` in the supplier list. No layer is added, removed or reordered, so the arrangement is not compared again. The largest share of locators is AAC26's, 85 of 101 file locators.

Research link: Layers 3–8 make the filtrations of a modular lattice with a real rank a complete CAT(0) space with a superadditive pairing, which Cornut (arXiv 1703.08047, §2.3, Proposition 6) proves for modular lattices of finite length in the Harder–Narasimhan formalism; AAC26 project 11 uses these foundations. Rests on Cornut, read, and on the README.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, meets publication, personal mathematics and fit for AAC26. AAC26 carries the central notions and a complete CAT(0) instance for its L² points (`SS/CAT0Geometry`). The general 8.3–8.5 are also located in LSABC26 (unrefereed; owner L. Sernau) and, for finite length, in Cornut, arXiv 1703.08047 (venue unverified). The field is mathematics; no cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- Cornut, arXiv 1703.08047: the arXiv text gives no journal reference, and its venue was not verified; it is used only in the Research link and Scope lines.
- AAC26 `SS/L2Filtrations/AEqTop.lean`, the third file of the locator line of 1.3, was not opened. The other two files were.
- The seeded targets in untouched text (1.2, 2.2, 3.2, 3.4, 4.2, 6.2, 6.3, 7.2, 10.1–10.3, 11.1) were not opened at their locators again. This review covers the change, and those passages are unchanged; 1.2(c), 3.3, 3.4, 4.4, 5.1(c), 5.3, 6.2, 7.1 and 7.2 were read as the inputs of the new routes.

## Source issues

- none

## For the human reviewers

- none
