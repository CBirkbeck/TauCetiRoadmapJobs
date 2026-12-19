# Review of RelativelyHyperbolicGroupsAndDehnFilling (pull request #7204 at 9511a2b)
**Verdict:** needs changes

**Summary.** Changes are needed. All seven findings and all thirteen smaller remarks of the previous review are repaired at this head. Two findings remain. Section 6.2 states Hruska's Theorem 9.1 without "finitely generated", which this roadmap's own definition of a relatively hyperbolic pair requires and which the Lean statement has. Layer 12 states its theorems about "the peripheral subcomplexes" without ever defining them, so the relative cocompactness theorem is vacuous for one peripheral subgroup and a consumer has had to restate it. There are two small corrections and one format note, none blocking. The humans still have to decide on the author-modified theorem of 12.3 and on two sources cited as arXiv preprints.

## R01 (P2) — Section 6.2 states that every relatively quasiconvex subgroup is relatively hyperbolic, but in this roadmap's sense that needs the subgroup to be finitely generated

The Conventions make "`(G, P)` is relatively hyperbolic" include "`G` is finitely generated". Section 6.2 (line 565) says that a relatively quasiconvex `H` "is relatively hyperbolic relative to representatives of the `H`-conjugacy classes of its infinite intersections" with no condition on `H`, and the same item then says that relatively quasiconvex subgroups need not be finitely generated (Hruska, Corollary 9.2). So the first sentence fails by the roadmap's own definition. Instance: `G = F(a, b)` with `P = (G)` is relatively hyperbolic (2.1); `H = [G, G]` is relatively quasiconvex (6.1 Check: the relative Cayley graph has diameter 1) and not finitely generated; its only infinite intersection is `H`, and `(H, (H))` is not relatively hyperbolic here because `H` is not finitely generated. Hruska's Theorem 9.1 is true because his definition, for countable groups, has no finite generation clause.

The Lean statement `IsRelQuasiconvex.exists_isRelativelyHyperbolic` already has the hypothesis (`hfg : Group.FG H`) and its docstring says "finitely generated", so README and Lean are at different generality. Add "finitely generated" to the first item of 6.2 and to the overview sentence "such a subgroup is relatively hyperbolic relative to its infinite intersections" (line 28). The pair `(H, D)` of 9.1, whose cusped space needs a compatible generating set, needs the same word. Of the same kind, in the Conventions (line 82): "an infinite `G` is hyperbolic relative to `(G)`" needs "finitely generated", as 2.1 has it.

## R02 (P2) — Layer 12 never says what "the peripheral subcomplexes" are, and its theorems depend on which subcomplexes are meant

Section 12.1 (line 937) concludes that "the dual cube complex is cocompact relative to the peripheral subcomplexes"; 12.2 assumes that each `P_i` "acts metrically properly on its peripheral cube complex" and passes the convex core property "from the peripheral cube complexes"; 12.3 assumes that each maximal parabolic subgroup "acts properly on its peripheral subcomplex". No section defines these complexes. With HW14, Definition 1.2 read as "there exist `P_i`-invariant subcomplexes `C_i`", the conclusion of 12.1 is empty whenever `P` has one member: take `C_1` the whole complex; then `C = GK ∪ GC_1` holds, and the isolation clause is vacuous because `gC_1 = g′C_1` always. HW14, Theorem 7.10 is not empty because it names the complexes: the duals `C*(gP)` of the hemiwallspaces induced by the peripheral cosets (HW14, Definitions 3.18 and 7.4, Construction 3.21), and Corollary 8.4 is about the duals `C(Y_i)` of the subwallspaces.

A consumer has already met this: VirtualPropertiesOfThreeManifoldGroups §2.4 (pull request #7251) restates Theorem 7.10 (1) with `C*(P)`, saying that §12.1 here "states HW14, Theorem 7.10 with the peripheral subcomplexes left unspecified" and that the section belongs to this roadmap's Layer 12.

In 12.1, define the induced hemiwallspace of a peripheral coset and its dual `C*(gP)`, and state Theorem 7.10 (1) with them, as HW14 does: `C = GK ∪ ⋃ g C*(P_i)` with `g C*(P_i) ∩ g′ C*(P_j) ⊆ GK` unless `gP_i = g′P_j`. In 12.2 and 12.3, name the complex each hypothesis is about (`C(Y_i)` in Corollary 8.4).

## C01 — `HasBoundedPacking` is described as copied verbatim from CATZeroCubeComplexes §8.3, whose definition is now a different one

The docstring in `Suggested.lean` (line 374) and the supplier contracts (line 1228) say "copied verbatim", and the Conventions (line 100) say the supplier states bounded packing "with the word length of a finite generating family". At its present head (pull request #7208) CATZeroCubeComplexes §8.3 and its `HasBoundedPacking` are stated without a metric: for every finite `F ⊆ G` a bound on families of distinct cosets `gᵢH` with `gᵢ⁻¹gⱼ ∈ HFH`. The copy here still asks for a finite generating family and word length `< D`. The two agree for finitely generated `G`, which is the only case used here (the peripheral subgroups in 7.2 are finitely generated by 5.1), so no statement changes. Copy the supplier's present form, or say "adapted: stated with a word metric, equivalent for finitely generated groups", as is done for the other two adapted definitions.

## C02 — `metadata.toml` lacks `core = true`

The file has only `topic = "math.GR"`. The roadmap is geometric group theory, and its neighbours on main (CoarseGeometryOfGroupsDictionary, FreeGroupsAndLimitGroups) carry `core = true` after the same topic. Without the key, workers that pick core roadmaps pass this one over.

## N01 — Line 499 of `Suggested.lean` is 110 characters long (the docstring of `height_map_le_of_long_hFilling`); break it at 100.

## Questions for the author

- Do the published IJAC numbers of Bow12 agree with the locators used here: Theorem 7.11 (5.2), and Propositions 10.1–10.3, which Bergeron–Wise cite from the 1999 preprint (12.3)? The publisher's page is not readable without a subscription and no open copy of the published version was found, so these were not checked.
- GM18 and GM20 are cited by arXiv numbering only. Do they have published versions whose numbering should be cited? VirtualPropertiesOfThreeManifoldGroups cites a Groves–Manning paper in Amer. J. Math. 143 (2021) as GM21; this was not checked against a publisher's page.

## Earlier findings

- R01 (Agol A.40 without "H infinite"): repaired. 10.2 now reads "`H` infinite and quasiconvex (so of height at least `1`)", with a Check for finite `H`; the overview says "for an infinite quasiconvex subgroup `H` of a hyperbolic group, with the peripheral structure it induces".
- R02 (accessibility in 12.3): repaired: "the limit set of each infinite vertex group is a component of `∂(G, P)`".
- R03 (finite members in 8.1): repaired: "apply Osin07 to `(G, P∞)` with `F` enlarged by the elements of the finite members … (3) makes `φ` injective on each finite `P_i`, which is (1) for it".
- R04 (4.2 Check): repaired: the Check now uses `(ℤ²)`, where `t` is loxodromic.
- R05 (9.1 Check): repaired: "For `H = G` and `P` without finite members, with `D = P`".
- R06 (Osin07 Corollary 1.2 in Lean): repaired: `dehn_filling_isHyperbolicGroup` now assumes `∀ i, IsHyperbolicGroup (P i ⧸ (N i).subgroupOf (P i))`.
- R07 (two missing headlines): repaired: `isFullyRelQuasiconvex_map_of_long_hFilling` and `relHeight` with `IsRelQuasiconvex.relHeight_lt_top` are stated and elaborate.
- C01–C11, N01, N02: all repaired (arXiv:1405.0726; AGM16 §10.1 (2) and GM18 Lemma 6.4(3) cited for fullness; MP09 named and added to the references; no `_root_` declaration; the two nonexistent roadmaps no longer named; the module docstring lists the four groups of headlines that are not statable with their missing carriers; 6.3 on the *Needs:* line of 9.2; Tau Ceti paths corrected; "adapted" for `IsHyperbolicWithGenerators`; "finitely many orbits of rays"; the description names FreeGroupsAndLimitGroups §4.7 and the three existing consumers; no import of another roadmap's module; no pull-request numbers left in the files).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.3 fillings and H-fillings (AGM16 Defs 7.1, 7.9, 7.10; Agol A.11–A.13) | `H = ⟨a⟩`, `⟨a²⟩ ≤ F(a, b)`, `P = (⟨a⟩)`, `N = ⟨aⁿ⟩` | `⟨a⟩` malnormal, so only `g ∈ ⟨a⟩` matter; `⟨aⁿ⟩ ⊆ ⟨a²⟩` iff `n` even | Checks true; matches sources | none |
| 2.1 relatively hyperbolic pairs, `IsRelativelyHyperbolic` | one-vertex graph; `V` empty; `ℤ² ∗ ℤ` on the 2.1 tree | infinite `G`: 𝒬 = {G}; empty `V` not connected; tree: 2 edge orbits, trivial edge stabilisers | determines the object | none |
| 2.3 Osin form (Defs 1.6, 2.35, Thm 1.7) | `ℤ²` relative to `ℤ × 0` | relative Cayley graph a quasi-line (hyperbolic); `δ^rel(4) = ∞`, so Thm 1.7 does not apply | Check true | none |
| 3.3 `isRelativelyHyperbolic_iff_cuspedSpace` | `P = ∅`, `G = ℤ²`; repeated infinite member; finite `G` | Cayley graph not hyperbolic, no fine graph: both false; repeat: both false; finite: both true | holds | none |
| 4.2 Yaman, WGF (Hruska Thm 5.2; Agol A.18–A.24) | `ℤ` relative to `∅`, `(ℤ)`; `ℤ² ∗ ℤ` relative to `(ℤ²)` | 2 and 1 boundary points; `t` loxodromic, its attracting point conical | Checks true | none |
| 5.1 `finite_inf_conj` | finite member; `i = j`, `g ∉ P_i` | finite member: finite intersection; infinite: Osin Prop 2.36 (1), (2) | holds | none |
| 5.2 Bowditch–Osin, `isRelativelyHyperbolic_iff_of_isHyperbolicGroup` | `F(a, b)` with `(⟨a²⟩)`; `(⟨a⟩, ⟨a⟩)`; finite `G` | `⟨a²⟩ ∩ a⟨a²⟩a⁻¹` infinite: both false; repeat, `g = 1`: both false; finite: both true | holds (AGM16 Thm 2.6) | none |
| 5.2 `isHyperbolicGroup_of_isRelativelyHyperbolic` | all members finite | finite groups hyperbolic; Osin Cor 2.41 needs `G` f.g., which the definition has | holds | none |
| 6.1 definitions (Osin Def 4.9, Prop 4.10; Hruska QC-1–QC-5, Props 7.1, 7.6, 7.7, 7.10) | `P = (G)`; `P = ∅` | diameter 1, every `H` qualifies; `P = ∅`: Cayley graph, quasiconvexity | matches | none |
| 6.2 Hruska Thm 9.1 as stated in the README | `F(a, b)` with `P = (G)`, `H = [G, G]` | `H` relatively quasiconvex, not f.g.; `(H, (H))` not relatively hyperbolic by the Conventions | README false without f.g.; Lean has `hfg` | R01 |
| 6.2 `IsRelQuasiconvex.inf`; Cors 9.2, 9.3, 9.5; Thm 1.5 | `H = K`; `ℤ² ∗ ℤ`, `H = ⟨(1, 0), t⟩` | trivial; `H ∩ ℤ² = ⟨(1, 0)⟩`, induced structure `(⟨(1, 0)⟩)` | holds | none |
| 6.3 `IsFullyRelQuasiconvex`, `isRelQuasiconvex_of_isQuasiconvex` | `⟨(1, 0)⟩ ≤ ℤ²`, `P = (ℤ²)`; AGM09 Ex 3.10 | infinite of infinite index: not full; `⟨ba³b⁻¹⟩` index 3 in `b⟨a⟩b⁻¹` | Checks true | none |
| 7.1 `relHeight`, `relHeight_lt_top` (HW09 §1.3, Def 8.1, Thm 1.4) | peripheral `H`; finite `H`; `P = ∅`; `n = 0` | intersections lie in a conjugate of `P_i`: 0; finite: 0; `P = ∅`: equals `height`; empty tuple contributes 0 | two README formulations agree; holds | none |
| 7.2 `IsRelQuasiconvex.hasBoundedPacking` (HW09 Thm 1.1) | `P = (G)` | hypothesis equals conclusion; peripheral groups f.g., so the word-metric form applies | holds | C01 (wording) |
| 8.1 `dehn_filling` (Osin07 Thm 1.1; AGM16 Thm 7.2) | `F(a, b)`, `(⟨a⟩, ⟨[a, b]⟩)`, `N = (⟨a⟩, ⟨[a, b]²⟩)`; `A ∗ B` | kills `[a, b]`: `K ∩ P₂ = P₂ ≠ N₂`; free product: `A/N₁ ∗ B/N₂`, (1), (2) always | holds, `B` existential | none |
| 8.1 `dehn_filling_isHyperbolicGroup` (Osin07 Cor 1.2) | `N_i` of finite index; `P_i/N_i` infinite hyperbolic | both covered by the hypothesis on `P i ⧸ N i`; `G` f.g. as Osin requires | holds | none |
| 8.2 uniform hyperbolicity (AGM09 Lemma 2.2, Prop 2.3; Osin07 Lemma 5.3; GM08 Thm 3.24) | constants; `P = (G)`, `N = G` | `(M + 1)K + 1` with `K = 3C` gives `3(M + 1)C + 1`; quotient horoball a ray with loops | matches | none |
| 9.2 `isFullyRelQuasiconvex_map…`, `inf_fillingKernel…` (AGM16 Thm 7.11 (1), (2)) | `H` finite; `H = G` | no infinite intersections: right side trivial, `φ` injective on `H`; `H = G`: `K(N)` once finite members are in `B` | holds | none |
| 9.3 `not_mem_map_of_long_hFilling` | `⟨a²⟩`, `N = ⟨a³ᵐ⟩`, `m` odd | not an `H`-filling; `a^(1−3m) ∈ H`, so `φ(a) ∈ φ(H)` | Check true | none |
| 10.1 `height_map_le_of_long_hFilling` (AGM16 Thm 7.12) | `G = ℤ²`, `H = 2ℤ × ℤ`, `N ≤ H` of finite index | height 2 (two cosets); image finite, height 0 | holds | none |
| 10.2 Agol A.40, A.16 | `H` finite; `H` infinite almost malnormal; identity filling | finite: `P = ∅`, height stays 0, excluded by hypothesis; `D = (H)`, `φ(H) = H/N` finite: 1 → 0 | holds | none |
| 10.3 `isSeparable_of_forall_residuallyFinite` (AGM09 Thm 0.1) | `H` finite; universes | residual finiteness of `G`; `Γ`, `G` and its quotients all in `Type u` | holds | none |
| 11.1 MP09 Thm 1.1; MMP10 Thm 3.9, Cor 3.10 | `ℤ² ∗ ℤ`, `Q = ⟨t⟩`, `R = ⟨(n, 0)⟩` | `P ∩ Q = 1 ≤ R`; `⟨Q, R⟩ = Q ∗ R` by normal forms | matches; Check true | none |
| 11.2 `exists_isFullyRelQuasiconvex` (MMP10 Thm 1.7) | `P = ∅` | fully = relatively quasiconvex, `H = Q` | holds | none |
| 11.3 MMP10 Thms 1.9, 1.2, Remark 1.10 | `P = ∅` | Thm 1.2 is AGM09 Thm 0.1; torsion-freeness kept for 1.9, dropped for 1.2 as Remark 1.10 allows | holds | none |
| 12.1 HW14 Def 1.2, Thm 7.10, Thm 3.30, Cor 3.31 | one peripheral subgroup, `C_1 = C` | covering holds, isolation vacuous: existential reading is empty; HW14 names `C*(gP)` | README leaves the complexes undefined | R02 |
| 12.3 accessibility item | `F(a, b)`, `P = ∅`; `ℤ² ∗ ℤ` | no infinite vertex group; limit set of `ℤ²` one parabolic point, a component | holds as reworded | none |
| `cuspedSpace` (GM08 Def 3.12) | `P = ∅`; `G = ℤ`, `P = (ℤ)` | Cayley graph; horizontal edges at depth `k + 1` for distance `≤ 2^(k+1)` | correct | none |
| `HasBoundedPacking` against CATZeroCubeComplexes §8.3 | f.g. `G`; non-f.g. `G` | f.g.: balls finite, both forms agree; non-f.g.: this form false, supplier's meaningful | not verbatim | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 2.1 | CoarseGeometryOfGroupsDictionary §§6.1, 6.2 | yes (main) | yes | |
| 2.1 | FreeGroupsAndLimitGroups §4.7 | yes (main) | yes | Bass–Serre tree |
| 2.2 | CoarseGeometryOfGroupsDictionary §§1.3, 3.1, 6.1 | yes | yes | |
| 2.3, 3.1 | CoarseGeometryOfGroupsDictionary §3.1 | yes | yes | |
| 3.3 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3, 6.2 | yes | yes | |
| 3.3 | GromovHyperbolicGroups §§1.3, 3.3 | yes (#7168) | yes | |
| 3.4 | CoarseGeometryOfGroupsDictionary §3.2; GromovHyperbolicGroups §§4.1, 4.3 | yes | yes | |
| 4.1 | CoarseGeometryOfGroupsDictionary §§2.2, 3.2, 5.1; GromovHyperbolicGroups §§4.1, 7.1 | yes | yes | §7.1 there hands the proper case to §4.1 here |
| 4.2 | CoarseGeometryOfGroupsDictionary §§5.2, 5.3, 5.4 | yes | yes | |
| 5.1 | CoarseGeometryOfGroupsDictionary §5.2; GromovHyperbolicGroups §§4.4, 7.2 | yes | yes | |
| 5.2 | CoarseGeometryOfGroupsDictionary §§4.1, 4.2; GromovHyperbolicGroups §§8.1, 9.1 | yes | yes | |
| 6.1 | CoarseGeometryOfGroupsDictionary §4.2 | yes | yes | |
| 6.3 | GromovHyperbolicGroups §§8.1, 8.3, 9.2, 9.4 | yes | yes | §9.4 there leaves relative hyperbolicity of `(G, P)`, `(H, D)` to this roadmap |
| 7.1, 7.4 | GromovHyperbolicGroups §9.1 | yes | yes | |
| 7.2 | CATZeroCubeComplexes §8.3 | yes (#7208) | yes | definition now stated without a metric (C01) |
| 7.3 | ResidualFinitenessAndSubgroupSeparability §1.2 | yes (#7164) | yes | |
| 8.1 | GromovHyperbolicGroups §5.1 | yes | yes | |
| 8.2 | GromovHyperbolicGroups §5.2 | yes | yes | |
| 9.2 | GromovHyperbolicGroups §2.3 | yes | yes | |
| 10.3 | GromovHyperbolicGroups §5.5; ResidualFinitenessAndSubgroupSeparability §§1.2, 1.3 | yes | yes | |
| 11.2 | ResidualFinitenessAndSubgroupSeparability §1.5 | yes | yes | |
| 12.1 | CATZeroCubeComplexes §§6.1, 6.2, 8.1, 8.3, 9.1 | yes | yes | HW14 Thm 3.30, Cor 3.31 are in §8.3 |
| 12.2 | CATZeroCubeComplexes §8.2; CATZeroSpacesPartII §§9.4, 10.3, 11.1 | yes (#7160) | yes | |
| 12.3 | CATZeroCubeComplexes §§8.1, 8.2, 9.3 | yes | yes | axis separation in §8.2; wall form in §9.3 |
| 12.4 | CATZeroSpacesPartII §9.4; CATZeroCubeComplexes §§6.2, 7.4 | yes | yes | |
| 12.5 | CATZeroSpacesPartII §§9.3, 9.4 | yes | yes | |

- Downstream use: Dehn filling theorem (8.1; consumers CubulatedHyperbolicGroupsAreVirtuallySpecial, VirtualPropertiesOfThreeManifoldGroups), 7 clauses: relatively hyperbolic pair → 2.1 `IsRelativelyHyperbolic`; finite `F` → Mathlib `Finset`; sufficiently long → Conventions, `AvoidsSet`; kernels → 1.3 `IsFillingKernels`; `K(N)` → 1.3 `fillingKernel`; quotient pair → Mathlib `QuotientGroup.mk'`; (1)–(3) → `dehn_filling`.
- Downstream use: AGM16 Theorem 7.11 (9.2–9.3), 6 clauses: fully relatively quasiconvex → 6.3 `IsFullyRelQuasiconvex`; `H`-filling → 1.3 `IsHFilling`; long → Conventions; image fully relatively quasiconvex → `isFullyRelQuasiconvex_map_of_long_hFilling`; kernel on `H` → `inf_fillingKernel_of_long_hFilling`; separation → `not_mem_map_of_long_hFilling`.
- Downstream use: HW14 Theorem 7.10 (12.1; consumer VirtualPropertiesOfThreeManifoldGroups), 5 clauses: relatively hyperbolic pair → 2.1; finitely generated relatively quasiconvex `H_i` → 6.1; `H_i`-walls and dual complex → CATZeroCubeComplexes §§6.2, 8.1; relative cocompactness → 12.1 (HW14 Def 1.2); the peripheral subcomplexes → no provider (R02).
- Source locators checked against the text this round: about 75 in 11 sources (Osin06 10, Osin07 3, Hruska 19, Agol appendix 14, AGM09 7, AGM16 13, HW09 9, HW14 7, MMP10 7, MP09 1, GM08 3), covering the fifteen sampled sections and the two findings. Venues of ten sources read in AGM16's bibliography.
- Library declarations opened at the pins: the seven `conedOffCayleyGraph` names in `TauCeti/GroupTheory/ConedOffCayleyGraph.lean`, the eight relative-presentation names in `TauCeti/GroupTheory/RelativelyFinitelyPresented.lean`, `TauCeti.IsTISubgroup`, `TauCeti.SerreGraph.quotient` and `quotientMap`, `TauCeti.GraphOfGroups.trivial` and `π₁`, `TauCeti.IsGeodesicSpace`; Mathlib `SimpleGraph.mulCayley`, `Metric.gromovProduct`, `Group.ResiduallyFinite`, `Group.Generators`.
- Cross-roadmap citations resolved: all section ids on the *Needs:* lines (about 60), against main (Dictionary, FreeGroupsAndLimitGroups) and the present heads of pull requests #7168, #7164, #7208, #7160. The copied definitions were compared with the suppliers' `Suggested.lean`: `IsHyperbolicGroup`, `IsAlmostMalnormal`, `height`, `profiniteTopology`, `IsSeparable` agree; `HasBoundedPacking` does not (C01).
- Overlap check: read CubulatedHyperbolicGroupsAreVirtuallySpecial, CubicalHierarchiesAndCombination, GromovHyperbolicGroups, VirtualPropertiesOfThreeManifoldGroups, CATZeroCubeComplexes, GeometricallyFiniteKleinianGroups, CoarseGeometryOfGroupsDictionary; shared: HW09 Theorem 9.3 (owner here, §7.3; CubicalHierarchiesAndCombination cites it), proper actions inducing convergence actions (owner here, §4.1), family forms of Agol A.31 and A.40 (owner CubulatedHyperbolicGroupsAreVirtuallySpecial, citing §7.4), HW14 Theorem 7.10 (1) with `C*(P)` (stated in VirtualPropertiesOfThreeManifoldGroups §2.4 as belonging here; R02).
- Dependency check: `depcheck: 50 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 24 finding(s)`, all of them UNRESOLVED lines for citations of GromovHyperbolicGroups and ResidualFinitenessAndSubgroupSeparability (see the line on checks set aside); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Elaboration of `Suggested.lean`: 20 `sorry` warnings, no error. The elaborated types of all 50 declarations were compared with the README: every binder is present; the only difference in generality is R01, where the Lean is the correct one. One-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`, `exact?`) on all 20 theorems: none closes, so nothing is padding.

Source independence: 24 passages compared with 11 sources; shared wording only where the statement forces it (the three numbered conclusions of the Dehn filling theorem, hypothesis lists). Largest share of locators: the Agol–Groves–Manning appendix (Ago13), about 25 of 160 citing places. Contents compared with Ago13's appendix: independent; its results are spread over Layers 1, 3, 4, 6, 7, 8, 9 and 10 among eight other sources, in the order the *Needs:* lines force (6.3 → 7.4 → 9.3 → 10.1 → 10.2).

Research link: Layers 8–10 are the Dehn filling, quasiconvex filling and height-reduction theorems that Agol (2013, appendix with Groves and Manning) uses for the virtual Haken theorem and Agol–Groves–Manning (2016) for Wise's malnormal special quotient theorem; Layer 11 is Manning–Martínez-Pedroza (2010). Rests on the README overview and on Ago13, AGM16 and MMP10 as read.

Scope: mainstream mathematics — headline targets are stated in Osin (Mem. AMS 179, 2006; Invent. Math. 167, 2007), Groves–Manning (Israel J. Math. 168, 2008), Hruska (AGT 10, 2010), Hruska–Wise (Geom. Topol. 13, 2009), AGM (Geom. Topol. 13, 2009), Agol (Doc. Math. 18, 2013), Manning–Martínez-Pedroza (Pacific J. Math. 244, 2010); venues read in AGM16's bibliography.

## Not verifiable

- Bow12 (Internat. J. Algebra Comput. 22 (2012)): Theorem 7.11 and Propositions 10.1–10.3. The publisher's page is behind a subscription and no open copy of the published version was found.
- GM18's and GM20's published versions, if any: not looked up; the arXiv version 5 of GM18 is the one the README cites.
- Yam04, Tuk94, Fre95, Far98, GMRS, Sag97, RW97, DGO17, BH, BW12, EG20 and CC07 were not opened this round; they are outside the sample.

Automatic checks set aside as false positives: the section check reports 24 citations of GromovHyperbolicGroups and ResidualFinitenessAndSubgroupSeparability as naming no roadmap, because it reads main only; both roadmaps are open pull requests that the description lists as suppliers to merge first, and every cited section exists at their present heads.

## Source issues

- **Error** in Ago13 at Theorem A.40, p. 28 (arXiv v1): the source says height strictly decreases under long H-fillings with finite-index kernels, with no hypothesis on H; it should assume H infinite (height at least 1), as Theorem A.16 does; affects a stated result.
- **Error** in AGM16 at Theorem 10.3 (arXiv v2, §10.1): the source restates Agol's height-decrease theorem for every quasiconvex H; it should assume H infinite; affects a stated result.
- **Misprint** in MMP10 at the proof of Theorem 1.2, p. 3 (arXiv v3): the source says the image of the quotient group K under π is quasiconvex; it should say π(H) is quasiconvex in K; affects nothing.
- **Misprint** in Osin06 at Definition 4.9, p. 71 (arXiv v2): the source names the vertex v and then bounds the distance from u; it should bound the distance from v; affects nothing.

## For the human reviewers

- Section 12.3 states a "relative wall form" of Bergeron–Wise, Theorem 6.1 that no cited source states as written; the README says it replaces BW's components by walls because BW do not justify that step (`TauCetiRoadmap/RelativelyHyperbolicGroupsAndDehnFilling/README.md`, lines 998–1008).
- GM18 (12.5's headline, Corollary 6.6) and GM20 are cited only as arXiv preprints; GM18's corollary is also stated, citing it, as Einstein–Groves, Proposition 2.3 (Compos. Math. 156 (2020)).
- The pull request's author, kim-em, is not an author of any cited source; no cited manuscript or repository is theirs.
