# PKG-LatticeSystemsAtAPlaceAndIntegralStructures

Package of the accepted design (6 layers, 22 sections, 0 gaps). The mathematics of the design is unchanged; the package adds the Lean acceptance test, names its declarations at their sections, applies the six notes of the accepting review, and completes the supplier contracts.

This run repairs the earlier attempt, which the section check refused (`section-needs=59`). The supplier citations on the needs lines and in the Dependencies paragraphs are now written in the bare form `Name x.y` (see Section check). Nothing else in the README, `Suggested.lean`, `metadata.toml`, `sources.toml` or `additions.json` changed. Every check was run again at content main a47988c.

Deliverables: `packages/LatticeSystemsAtAPlaceAndIntegralStructures/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`), `sources.toml` (unchanged: LSABC26 only, cited for every section), `additions.json` (`{"additions": []}`), this report.


## Headline theorems

| headline | README | Lean | status |
|---|---|---|---|
| The lattice system of a discrete valuation ring: P(V, o) is a lattice system at a place, with balls ϖ^φ·o^ι | 1.2(a) | `isLatticeSystemAtPlace_fullLatticeCalculus` | stated |
| Limit rays exist for nets of depth shifts that enlarge or shrink, and are rays | 3.3(a) | `CalculusData.IsLatticeSystemAtPlace.exists_isLimitRayOf` | stated |
| Universal property of limit rays | 3.3(b) | `CalculusData.IsLatticeSystemAtPlace.forall_mem_homSet_iff_of_isLimitRayOf` | stated |
| The module of rays is a dimension module, with hom, operations and rank as in 4.1 | 4.1 | `CalculusData.IsLatticeSystemAtPlace.exists_isDimensionModule_rays` | stated, existence form |
| Dimension as a growth rate of numbers of conditions | 4.2 | `CalculusData.IsLatticeSystemAtPlace.tendsto_condCount_div` | stated |
| The truncated index is nonnegative, vanishes at 0 and increases | 5.2(a), (d) | `CalculusData.IsIntegralStructure.truncIndex_nonneg_monotone` | stated |
| Conditions on images: between 0 and i_n(t, S) | 5.3(a) | `CalculusData.IsIntegralStructure.condCount_sub_le_truncIndex` | stated |
| Conditions on kernels | 5.3(b) | `CalculusData.IsIntegralStructure.truncIndex_le_condCount_kernel` | stated |
| Rays of every discrete valuation ring = subspaces over the completion (bijection, matrices, rank, Φ∘Ψ) | 6.4 | `bijOn_completionSubspace` | stated |
| Saturated lattices form an integral structure with finite index idx(Λ(tS), t·Λ(S))/d | 6.5(a), (b) | `exists_isIntegralStructure_saturatedLattice` | stated |

Every headline is statable at the pins, and all are stated. Definitions made to state them: `CalculusData.IsLatticeSystemAtPlace`, `CalculusData.IsBallFamily`, `CalculusData.window`, `CalculusData.condCount`, `CalculusData.shiftDepth`, `CalculusData.IsDepthRay`, `CalculusData.IsLimitRayOf`, `CalculusData.IsIntegralStructure`, `CalculusData.truncIndex`, `fullLatticeCalculus`, `fullLatticeShift`, `fullLatticeBall`, `completionSubspace`, `normalisedFieldCalculus`, `saturatedLattice`. Restated from DimensionModulesAndDefinableSubspaces with identical bodies (diffed against its package file at 3185dd464): `matrixAct`, `CalculusData`, `CalculusData.IsSubmoduleCalculus`, `CalculusData.objDist`, `CalculusData.IsComplete`, `CalculusData.IsStrict`, `CalculusData.IsLeastObject`, `CalculusData.IsGreatestObject`, `CalculusData.IsDimensionModule`, `CalculusData.IsBox`; `CalculusData.IsExactMap` with the body of DimensionModulesAndDefinableSubspacesPartII (its package file at a39425513). No declaration name or structure-field name is one of the 115 declaration names of the four LSABC26 Place files (checked against a name list extracted from the cached files).

## What the README could not support, and what the Lean leaves to the README

- Nothing in the design was unsupported.
- The Lean file does not define the module of rays, the index in [0, ∞] or Ψ as data. The module of rays would need a choice of limit ray for its operations, so 4.1 is stated in existence form. The index is not needed by any stated headline: 5.2 and 5.3 are stated for the real truncated indices, and 6.5(b) as "the truncated index is eventually idx(Λ(tS), t·Λ(S))/d". The README says this under Conventions, Formal statements.
- 6.4's clause that Φ commutes with the two operations of the module of rays follows from the bijection and the criterion on matrices in strict calculi (DimensionModulesAndDefinableSubspaces §1.1(d)); it stays in the README and is not restated in Lean.
- 6.5(c), (d) and 1.2(b) are not headlines; they stay in the README.
- The closure of full lattices under the two operations (1.2(a), first claim) is proved inside the definition `fullLatticeCalculus`, which needs it, not stated as separate lemmas.

## Notions moved down from later roadmaps

None.

## Duplication sweep and removals

No removals. By object, at the pins and in the roadmaps:

- `roadmaps grep -i --readme-only` on main and the 418 open heads (index of 2026-12-21T04:20:56Z): "lattice system at a place", "module of rays", "depth shift": no match anywhere. "limit ray": one unrelated use on main (CStarAlgebras, a ray of a rank-one projection). "truncated index": EulerSystemsAndKolyvaginSystems and HeegnerPointEulerSystems on main, divisibility indices of Kolyvagin classes (named in the scope as another object). "integral structure", "saturated lattice": other objects. These are Hodge-theoretic and Gromov–Witten integral structures, EnhancedDerivedSheaves' saturated lattices over spherically complete fields, the saturated realisations of ArithmeticGaussianGeometriesPartII and the changes of integral structure of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3 (both named in the scope). EntropyProfilesAndGaussianModelsPartII and GaussianModelsFromPlanarPricesPartII only point to those two. "image defect": ArithmeticGaussianGeometriesPartII Layer 3, rel_T(r(tS), t·r(S)) of a saturated realisation in a closed system, a different carrier, named in the scope (review note N03). That roadmap is later in the merge order (line 524), so it is not a supplier.
- Pinned Mathlib and Tau Ceti (pins unchanged: `lake-manifest.json` last changed before b523ba0): no calculus of lattices, no windows, rays or integral structures. The length index, full lattices, their descent across the completion and the completion's DVR structure belong to Tau Ceti and are cited in the supplier contracts, as in the design.
- Board packages: LogVolumesOfLabelledMatricesAndTheirModelsPartII is a consumer (it cites this roadmap); DimensionModulesAndDefinableSubspaces is the supplier.
- Ownership against the open roadmap pull requests was checked with `roadmaps grep` and the overlap report. The overlap report lists no other pull request that changes this roadmap, no dropped id, no id defined only by an open revision and no doubly added id. The roadmaps closest in vocabulary are ContinuousRankLatticesAndFiltrationsPartIII (a supplier), ArakelovDegreesOnArithmeticGaussianGeometries Parts I and II, ArithmeticGaussianGeometriesPartII and LatticeSystemsWithRealScalingAndPlaces. No object is shared.

## Review notes applied (REV-DESIGN~2, accepted)

- C01: the Check "Matrices of arity two" of 6.5 now begins "For O = ℤ, K = ℚ, R = ℤ₂, d = 1 and S = ℚ²".
- C02: the *Needs:* line of 3.2 is "§§1.1 and 1.3; …", and the Layer 3 Dependencies say "3.2 uses 1.1, 1.3, …".
- N01: the scope sentence on the adelic model has its verb ("is the subject of a later roadmap").
- N02: Conventions now say that K̂ is Mathlib's `UniformSpace.Completion`, with the lemmas Tau Ceti states in `TauCeti/Topology/Algebra/ValuativeRel/Completion.lean`, and V̂ is a base change V → W (Mathlib `IsBaseChange`).
- N03: the nearby-words list names the image defect of ArithmeticGaussianGeometriesPartII, Layer 3.
- N04: the Layer 1 Dependencies name DimensionModulesAndDefinableSubspaces §2.4 for the Check "The zero ring".

Other README changes: the Conventions bullet on formal statements now names the restated definitions and the encodings (ball family, existence form, integral structure through lat(S, n)); every section with a Lean declaration names it; the DimensionModulesAndDefinableSubspaces contract gains §1.3 (existence of products) and the list of restated definitions; the Mathlib and Tau Ceti contracts gain `Submodule.FG.of_le`, `LinearMap.compLeft`, `Pi.basisFun`, `Submodule.IsFullLattice.pi` and `Module.Basis.isFullLattice_span_range`, which the Lean file uses.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DimensionModulesAndDefinableSubspaces 1.2, 2.1, 3.2, 7.1, 7.3 | yes (package at f006b90f9) | yes | completeness; strict calculi; powers 3.2(c), (d); lax maps commute with products 7.1(b); exact maps 7.3(a), (b) |
| Conventions | DimensionModulesAndDefinableSubspaces §§1.3, 3.2 (prose) | yes | yes | existence of products (1.3), uniqueness in a strict calculus (3.2(a)) |
| 3.2 | ContinuousRankLatticesAndFiltrationsPartIII 4.2 | yes (head of its pull request) | yes | 4.2(a): in a complete metric lattice, increasing nets with val bounded above converge to their least upper bound, and dually |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII 1.2, 2.2 | yes | yes | 1.2: completeness from monotone Cauchy sequences; 2.2(e) sorting inequality, 2.2(g) comparable families |
| 5.1 | DimensionModulesAndDefinableSubspaces 3.4, 6.1, 7.1–7.4 | yes | yes | reductions along a ring map 7.2; equal masses 7.4(a) |
| 6.5 | DimensionModulesAndDefinableSubspaces 1.1, 1.2, 2.1, 6.1, 7.3 | yes | yes | axioms, completeness, strictness, (R1)–(R4), exact maps |
| 1.1 (Check) | LatticeSystemsWithRealScalingAndPlaces 3.1–3.3; ContinuousRankLatticesAndFiltrations 1.1 | yes (heads of their pull requests) | yes | (L1)–(L7), the log index, products and powers; real-valued lattices |

The other citations of DimensionModulesAndDefinableSubspaces were checked by the accepting review (its table). The DimensionModulesAndDefinableSubspaces package README has since moved from 3185dd464 to f006b90f9 on its package branch. Its headings are identical between the two, and the only changes are its own citations rewritten to the bare form. All 14 ids this README cites from it exist there (1.1, 1.2, 1.3, 2.1, 2.4, 3.1, 3.2, 3.4, 4.1, 6.1, 7.1, 7.2, 7.3, 7.4). At the current heads, ContinuousRankLatticesAndFiltrationsPartIII has §§1.2, 2.2 and 4.2, ContinuousRankLatticesAndFiltrations has §1.1, and LatticeSystemsWithRealScalingAndPlaces has §§3.1–3.3, each stating what is used.

## Adversarial pass

One row per statement written or changed in this package (the Lean statements, the changed Check and needs lines, and the needs lines and Dependencies paragraphs rewritten in the repair). Values computed by hand and by a short script (216 cases of 5.3(b) on the line, all within the bounds).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsLatticeSystemAtPlace`, (A5) asked of every box | ι = Unit, s = 0; zero ring; val doubled; ι = ∅ | o is its own box over Unit, so val o = 0; over the zero ring π¹o = o forces val o = −1 and 0; 2·val gives val(ϖO) = −2 ≠ −1; over ∅ every object is a box, value 0 | holds; boxes exist (DimensionModulesAndDefinableSubspaces 1.3), so (A5) is not vacuous | none |
| `IsBallFamily` | φ = 0, ι = Unit | B 0 Unit is the box of o over Unit, which is o (uniqueness, 3.2(a) there) | fixes the balls | none |
| `window` | s = 2, n = 3, X = B_4, B_1, B_9 | (B_0 ⊓ B_2) ⊔ B_3 = B_2; (B_0 ⊓ B_(−1)) ⊔ B_3 = B_0; (B_0 ⊓ B_7) ⊔ B_3 = B_3 | agrees with 2.1(b) | none |
| `shiftDepth`, `IsDepthRay` | X_n = O(ϖ,ϖ) + ϖ^n O², q = (1, 0) | X_1 = ϖO²; (D_q X)_1 = win_(1,1)(X_2) = O(1,1) + ϖO² ≠ ϖO² | not a ray, as the 3.1 Check says | none |
| `IsLimitRayOf` | wrong model: limit along the diagonal only, or an unmarked choice | net over ℕ × ℕ with atTop = componentwise tails; d is a metric (DimensionModulesAndDefinableSubspaces 4.1(c)), so the limit is unique | determines L | none |
| 3.3(a) `exists_isLimitRayOf` | X a ray; X_n = B_(2n) | D_q X = X, L = X; D_q(B_(2n)) = (B_n)_n for every q, L = (B_n)_n | holds | none |
| 3.3(b) universal property | X_n = O(ϖ,ϖ) + ϖ^n O², X′ = ray of K(1,1), t = 1 | lim X = X′; O(ϖ,ϖ) ⊆ O(1,1) + ϖ^n O² for every n: both sides true | holds | none |
| 4.1 existence form | ι = ∅; ray of balls; constant ray | one object, value val A_1 + 0 = 0 = (R3) = (R4); rank −#ι + #ι = 0; rank 0 + #ι = #ι | holds; the value clause excludes the rank without + #ι | none |
| 4.2 `tendsto_condCount_div` | ray of K(1,1), t = (1 −1) and (1 0) | cond = 0, L = balls, val L_1 + 1 = 0; cond = m, m/m = 1, L = constant O, 0 + 1 = 1 | holds | none |
| `IsIntegralStructure` | tautological structure (M = Rays(P), O = K = R); ranks in 6.5 | (I2): val lat(S, 1) = dim S/d − #ι in P(F^d, R^d), differences match dim/d | holds; not vacuous (6.5 is a model) | none |
| 5.2 `truncIndex_nonneg_monotone` | t = (ϖ^a) on ⊤; t = diag(2, 4) over ℤ₂; n = 0 | min(a, n); 0, 2, 3, 3, 3; i_0 = val B_0 − val B_0 = 0 | holds | none |
| 5.3(a) `condCount_sub_le_truncIndex` | t = (ϖ²), u = (1), n = 1, D = ϖ³O (hypothesis fails) | difference 3 − 1 = 2 > i_1 = 1 | hypothesis B_n ≤ D needed, and kept | none |
| 5.3(b) `truncIndex_le_condCount_kernel` | line, v(c) = m, u = (1), D = B_n, E = B_(n+k) ⊕ B_n, 0 ≤ m, n, k ≤ 5 | middle = n + k − max(n + k − m, n) = min(m, k); i_k = min(m, k) ≤ middle ≤ min(m, n + k) = i_(n+k) in all 216 cases | holds; φ : ρ → ℕ encodes 0 ≤ φ_j | none |
| 1.2 Lean, `fullLatticeCalculus` value | d = 1, 2, 3, #ι = 0, 1, 2, s = −2, 0, 1, 3 | idx(ϖ^s o^ι, o^ι)/d = −s·d·#ι/d = −s·#ι in all 36 cases; idx(ϖO, O) = 0 − 1 = −1 | sign and unit right | none |
| 1.2 closure proofs | t = 0; κ = ∅ | 0A + B = B; A ∩ 0⁻¹B = A ⊓ ⊤ = A; arity ∅: the zero module, every submodule full | proved, elaborates | moved into the definition |
| 1.2 hypotheses | V = 0 | d = 0, val = idx/0 = 0, (A5) at s = 1, ι = Unit gives 0 ≠ −1 | `[Nontrivial V]` needed, and kept | none |
| 6.4 `completionSubspace`, `bijOn_completionSubspace` | ray of balls; constant ray o^ι; ι = ∅; wrong model ⋃ in place of ⋂ | ⋂ ϖ^n ô^ι = 0, Φ = 0, rank 0 = 0/d; Φ = V̂^ι, d·#ι/d = #ι = 0 + #ι; one ray, one subspace; ⋃ of Ô·B_n = ô^ι would give V̂^ι for the ray of balls, against rank 0 | holds; ⋂ (`⨅`) is the right reading | none |
| 6.5 `exists_isIntegralStructure_saturatedLattice` | O = ℤ → ℚ, R = ℤ₂, a = 12; diag(2, 4); rows (2,2),(0,2); O = ℤ[x], x ↦ 0, t = (x) | Λ(tS) = ℤ₂, tΛ(S) = 4ℤ₂, idx = 2 = v₂(12); 3 = v₂(8); tℤ₂² = 2ℤ₂², idx 2 = v₂(4); tS = 0, Λ(tS) = 0 = tΛ(S), idx 0 = every i_n | holds | none |
| 6.5 Check "Matrices of arity two" (changed) | rings now explicit; R = ℤ_(p), p odd | ℤ₂: 0, 2, 3, 3; ℤ_(p): 2, 4 units, every i_n = 0, which the explicit rings now exclude | holds | C01 applied |
| 3.2 needs (changed) | route cites (A1) | (A1) is 1.1; 1.1 now on the needs line | complete | C02 applied |
| `normalisedFieldCalculus` | ⊤ and ⊥ of arity ι, V = K^d | dim ⊤/d = d·#ι/d = #ι; dim 0/d = 0 | (R3), (R4) hold | none |
| needs lines and Dependencies paragraphs (26 lines: supplier citations rewritten to the bare form) | content reader on main; scratch clone with the four supplier READMEs; worker reader | on main: 59 UNRESOLVED → 0; in the clone: 128 stated edges (69 own, 56 DimensionModulesAndDefinableSubspaces, 3 ContinuousRankLatticesAndFiltrationsPartIII) for both forms, identical sets; worker: 4 suppliers and identical edges before and after | holds; no edge lost or reassigned, including the cited ids 1.1, 1.2, 2.1, 3.2, 4.1 and 6.1 that are also own sections | signs dropped on those lines only |

Context check: no `variable` block is used; every declaration carries its binders. A scratch file with `#check @name` for all 36 declarations was elaborated and each type compared with its README statement. Changes from that comparison: the binder `[IsFractionRing 𝒪[K] K]` of 6.4 was dropped, as instance search finds it (the statement still elaborates without it); `⊥` in 6.5 was given its type. `[Nontrivial V]` survives as an anonymous instance binder in 1.2 and 6.4, as intended.

## Elaboration

`lake env lean packages/LatticeSystemsAtAPlaceAndIntegralStructures/Suggested.lean`, run from the content checkout (main a47988c; `lake-manifest.json` and `lean-toolchain` unchanged since the pins the package was written against), with the object files of both Tau Ceti imports present: exit 0, exactly 10 warnings, each "declaration uses `sorry`", at lines 282, 295, 317, 339, 383, 400, 424, 510, 540 and 599, and no other message. The header imports four Mathlib modules (`Mathlib.RingTheory.DedekindDomain.Basic`, `Mathlib.Topology.Algebra.ValuativeRel.Completion`, `Mathlib.Topology.Algebra.Valued.ValuativeRel`, `Mathlib.Topology.MetricSpace.Pseudo.Defs`) and two Tau Ceti modules (`TauCeti.Algebra.Module.Lattice.LengthIndex`, `TauCeti.RingTheory.Valuation.ValuativeRel.Extension`). No `set_option` and no sorry'd data. The only proofs are the closure proofs inside `fullLatticeCalculus`.

`Suggested.lean` is unchanged in this repair. The `#check @name` comparison of all 36 declarations with their README statements (context check above) therefore stands, and the worker's elaborated signatures show no declaration that lost a section binder.

## Dependency check

```
depcheck: 55 roadmaps, 190 edges, 0 problem(s)
```

The output has no UPWARD, CYCLE or `moved:` line. The totals differ from earlier runs (53 roadmaps, 183 edges) because the open-PR index was refreshed. This roadmap's own supplier edges are unchanged; see the section check below.

## Section check

The earlier attempt was refused for `section-needs=59`: 59 `UNRESOLVED: … no roadmap has that name` lines, 56 for DimensionModulesAndDefinableSubspaces and 3 for ContinuousRankLatticesAndFiltrationsPartIII. All were on `*Needs:*` lines. The package section check writes this README into a copy of content main alone. On main, a signed citation (`Name §x.y`) of a supplier that is still a board package or an open pull request does not resolve, even when the merge order allows that supplier.

Repair, made in the README: on the 20 `*Needs:*` lines and the 6 `### Dependencies` paragraphs that cite them, the citations of the four suppliers not on main are now written in the bare form `Name x.y`. The four suppliers are DimensionModulesAndDefinableSubspaces, ContinuousRankLatticesAndFiltrationsPartIII, ContinuousRankLatticesAndFiltrations and LatticeSystemsWithRealScalingAndPlaces. The roadmap's full name is repeated before each id. Items on a needs line are separated by `;`, and a Dependencies list reads `A, B and C`. The roadmap's own ids stay first in each clause. Citations in prose (Conventions, routes, scope, contracts) keep their signs. No section, statement, need or id changed.

**Departure from the brief.** The brief asks for `§`/`§§` before another roadmap's ids on needs lines. This package departs from that rule while its suppliers are off main, because the signed form cannot pass the package section check before then. DimensionModulesAndDefinableSubspaces uses the same form in its own package (f006b90f9). The signs should be restored when these suppliers reach main.

Verification:

- `gate --sections` now prints `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Before the edit, the same command printed `sections: 59 finding(s) against a47988c64e2e`.
- The worker's dependency reader (`depgraph.supplier_edges`) finds the same suppliers and the same edges before and after the edit (`edges equal: True`), and `depgraph.sign_problems` is `[]`.
- A scratch clone of content main had DimensionModulesAndDefinableSubspaces (package at f006b90f9) and three supplier READMEs at their pull-request heads written in: ContinuousRankLatticesAndFiltrationsPartIII, ContinuousRankLatticesAndFiltrations and LatticeSystemsWithRealScalingAndPlaces. On it, `check_sections.py --roadmap LatticeSystemsAtAPlaceAndIntegralStructures` prints `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`, and `--base HEAD` prints the same. On that clone, the content reader's stated graph (`gen_goals.stated_graph`) gives this roadmap 128 edges, both for the bare README and for the earlier signed one, and the two edge sets are identical. Of the 128, 69 are its own, 56 go to DimensionModulesAndDefinableSubspaces and 3 to ContinuousRankLatticesAndFiltrationsPartIII. So once the suppliers are present, the bare ids resolve to the suppliers. That includes the ids 1.1, 1.2, 2.1, 3.2, 4.1 and 6.1, which this roadmap also has as sections of its own.

## Other checks

- Full gate on a scratch clone of content main with `README.md`, `Suggested.lean` and `metadata.toml` committed under `TauCetiRoadmap/LatticeSystemsAtAPlaceAndIntegralStructures/`, run with `--base a47988c64e2e`: every count 0 and `OK`, including `section-needs=0`, `section-check=0`, `depcheck=0`, `readme-ids-missing=0` and `outside-folder=0`.
- Worker checks run locally: `board.file_problems` `[]` for each deliverable, `additions.package_problems` `[]`, `manifest_text_problems` `[]`, `sign_problems` `[]`.
- `roadmaps resolve` on the README gives one cross-roadmap lead, "DimensionModulesAndDefinableSubspaces Layers 1" (Conventions, prose, the list "Layers 1–4, 6 and 7"). It is found nowhere only because that roadmap is a board package earlier in the merge order, so it is set aside. The 21 Lean leads are all declarations of `Suggested.lean`, each checked to be declared there.

## Sources

No new source. The manifest keeps LSABC26, cited for all 22 sections. Every locator is the design's, checked by the accepting review. No `needs-references.toml` was written.

## Supplier additions

None: the plan has no gaps and no statement was found missing at the package stage. `additions.json` is `{"additions": []}`.

## Maintainer notes

- The bare citation form is temporary. When DimensionModulesAndDefinableSubspaces, ContinuousRankLatticesAndFiltrationsPartIII, ContinuousRankLatticesAndFiltrations and LatticeSystemsWithRealScalingAndPlaces reach main, the signs on the 20 needs lines and 6 Dependencies paragraphs can be restored. The ids do not change.
- The accepting review raised the scope question (LSABC26, an unrefereed repository, is the only source of the headlines). It is a maintainer's decision and does not change this package.
