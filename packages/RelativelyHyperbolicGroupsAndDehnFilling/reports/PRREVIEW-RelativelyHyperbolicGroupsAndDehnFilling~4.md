# Review of RelativelyHyperbolicGroupsAndDehnFilling (pull request #7204 at c74a4d4)
**Verdict:** needs changes

**Summary.** Changes are needed: three findings. Section 6.2 still states Hruska's Theorem 9.1 without "finitely generated", which this roadmap's definition of a relatively hyperbolic pair requires (the previous review's first finding, not repaired). Section 12.2 states Hruska–Wise's Corollary 8.4 without its standing hypothesis that `G` acts properly on the dual cube complex, and is false without it. In 12.3 the criterion's peripheral hypothesis is about a different complex from the one in the lemma that concludes its proof. The new 12.1 repairs the undefined peripheral subcomplexes. There are six small corrections and one format note, none blocking; the humans still decide on the author-modified theorem of 12.3.

## R01 (P2) — Section 6.2 states that every relatively quasiconvex subgroup is relatively hyperbolic, which in this roadmap's sense needs the subgroup to be finitely generated

This is the first finding of the previous review, and the text is unchanged. The Conventions make "`(G, P)` is relatively hyperbolic" include "`G` is finitely generated". The first item of 6.2 (line 565) says that a relatively quasiconvex `H` "is relatively hyperbolic relative to representatives of the `H`-conjugacy classes of its infinite intersections" with no condition on `H`, and then says that relatively quasiconvex subgroups need not be finitely generated. Instance: `G = F(a, b)` with `P = (G)` is relatively hyperbolic (2.1); `H = [G, G]` is relatively quasiconvex (6.1 Check) and not finitely generated; its only infinite intersection is `H`, and `(H, (H))` is not relatively hyperbolic here. Hruska's Theorem 9.1 is true because his definition, for countable groups, has no finite generation clause. The Lean statement `IsRelQuasiconvex.exists_isRelativelyHyperbolic` has `hfg : Group.FG H`, so README and Lean are at different generality.

Add "finitely generated" to the first item of 6.2 and to the overview sentence "such a subgroup is relatively hyperbolic relative to its infinite intersections" (line 28). The pair `(H, D)` of 9.1, whose cusped space needs a compatible generating set, needs the same word; for the fully relatively quasiconvex `H` of 9.2–10.1 it holds (the proof of Hruska, Corollary 9.2 with 5.1), and 6.3 would be the place to say so. Of the same kind, in the Conventions (line 82): "an infinite `G` is hyperbolic relative to `(G)`" needs "finitely generated", as 2.1 has it.

## R02 (P2) — Section 12.2 states HW14, Corollary 8.4 without the hypothesis that `G` acts properly on the dual cube complex, and the statement is false without it

Section 12.2 (line 1019) reads: "if each `P_i` acts metrically properly on its peripheral subcomplex `C*(P_i)` … `G` acts metrically properly on the dual cube complex, and linear separation is inherited likewise." In HW14 the corollary stands in §8.1, whose results assume that `G` acts properly on `C(X)`, that is with finite stabilisers (HW14, Proposition 8.1, of which Corollary 8.4 is items (3) and (4); its proof begins "Since `G` acts properly, cocompactly on … `GK`"; HW14 line 2130). Without it: `G = F(a, b)`, `P = ∅`, `H = 1`, and the `H`-wall obtained by deleting the `b`-edge from `1` to `b` in the Cayley tree. The translates are the `b`-edges, the dual cube complex is the tree of `a`-lines, and the vertex `⟨a⟩` has stabiliser `⟨a⟩`. The peripheral hypothesis is empty and `G` does not act properly. An implementer given the sentence as written is asked to prove a false statement.

Add "and `G` acts properly on the dual cube complex" to the hypothesis, for both conclusions.

## R03 (P2) — In 12.3 the criterion assumes properness on one peripheral complex and its proof concludes with a lemma that assumes it on another

This is what remains of the previous review's second finding, which asked that 12.2 and 12.3 name the complex each hypothesis is about. The first item of 12.3 now assumes that each `gP_ig⁻¹` "acts properly on its peripheral subcomplex `g C*(P_i)` (12.1)". The criterion (lines 1071–1073) still assumes that each maximal parabolic subgroup "acts properly on the cube complex dual to its intersections with finitely many such walls", and its route ends "the first item concludes". These are different complexes. The second is the dual of the induced subwallspace on `P_i`; HW14, Remark 7.5 (HW14 line 1696) says why it is not the hemiwallspace dual: several walls of `G` induce the same or the vacuous partition of `P_i`, and walls transverse in `G` may induce walls that are not transverse in `P_i`. A concrete difference: a wall one of whose halfspaces meets `P_i` in a nonempty set and every `N_r(P_i)` in a bounded set (the wall `{p}`, `G ∖ {p}` of the trivial subgroup, say) gives a hyperplane of the induced complex and none of `C*(P_i)`. No step of the section passes from properness on the one to properness on the other. The words "finitely many such walls" also leave open which family: the route chooses its finite family later, to cover the thick part, and needs the peripheral hypothesis for that family.

State the criterion's peripheral hypothesis as the first item uses it: for every finite family of such walls (or for the family the proof chooses and every larger one), each `P_i` acts properly on `C*(P_i)` of the dual cube complex. Or keep the induced-wall hypothesis in a form that does imply it, for instance that the number of walls separating `1` from `p` tends to infinity with `p ∈ P_i`, which gives properness of `P_i` on the whole dual complex by CATZeroCubeComplexes §8.2 and so on the convex subcomplex `C*(P_i)`. VirtualPropertiesOfThreeManifoldGroups §2.5 copies the present wording.

## C01 — `HasBoundedPacking` is still described as copied verbatim from CATZeroCubeComplexes §8.3, whose definition is a different one

Unchanged since the previous review. The docstring in `Suggested.lean` (line 374) and the supplier contracts say "copied verbatim", and the Conventions say the supplier states bounded packing "with the word length of a finite generating family". At its present head CATZeroCubeComplexes' `HasBoundedPacking` has no metric: for every finite `F ⊆ G` a bound on families of distinct cosets with `x⁻¹y ∈ F` for representatives. The copy here asks for a finite generating family and word length `< D`. They agree for finitely generated `G`, the only case used here. Copy the supplier's present form, or say "adapted: stated with a word metric, equivalent for finitely generated groups".

## C02 — `metadata.toml` still lacks `core = true`

The file has only `topic = "math.GR"`. The roadmap is geometric group theory, and CoarseGeometryOfGroupsDictionary and FreeGroupsAndLimitGroups on main carry `core = true` after the same topic.

## C03 — `U*(Y)` is defined in 12.1 for every `Y ⊆ G`, but it is a hemiwallspace only when `Y` has infinite diameter

Section 12.1 (line 976) says "For `Y ⊆ G`, `U*(Y)` is the hemiwallspace of the halfspaces `U` with `U ∩ N_r(Y)` of infinite diameter for some `r`", and takes the peripheral subcomplexes to be the `C*(gP_i)` for all peripheral cosets. For bounded `Y` no halfspace qualifies, so `U*(Y)` contains no halfspace of any wall (HW14, Definition 7.4 says this, and HW14 takes `P` to consist of infinite subgroups). This roadmap allows finite members. Say "for `Y` of infinite diameter" and take the peripheral subcomplexes over the cosets of the members of `P∞`.

## C04 — The definition of relative cocompactness in 12.1 is attributed to HW14, Definition 1.2 but has the isolation clause of Theorem 7.10

The README's clause is "`gC_i ∩ g′C_j ⊆ GK` unless `gP_i = g′P_j`". HW14, Definition 1.2 has "unless `gC_i = g′C_j` and `i = j`", which is weaker: for one peripheral subgroup and `C_1 = C` it holds for every action. The README's form is the better one (it is what Theorem 7.10 (1) proves, and it is not empty). Say that the clause is stated in the form of Theorem 7.10, stronger than Definition 1.2 as printed.

## C05 — Section 6.4 cites "Hruska, Definitions 10.1 and 10.2" for distortion; 10.1 is a theorem

In Hruska's paper 10.1 is the theorem on the quasi-isometric embedding of relative Cayley graphs; the relation `≼` is defined in the unnumbered paragraph before Definition 10.2, and distortion in Definition 10.2. Cite "Hruska, Definition 10.2 and the paragraph before it".

## C06 — The overview and the pull request's description name three consumers and do not mention the distortion theorem; the head has four consumers and a new section 6.4

The overview (line 59) and the description say the roadmap supplies CubulatedHyperbolicGroupsAreVirtuallySpecial, GeometricallyFiniteKleinianGroups and VirtualPropertiesOfThreeManifoldGroups; *Downstream consumers* now also lists SurfaceSubgroupsOfHyperbolicThreeManifolds. The description's list of headline results has neither Hruska's distortion theorem (6.4) nor the hemiwallspace form of relative cocompactness (12.1), both added at this head. Add the fourth consumer in both places and a clause for 6.4 in the description.

## N01 — Line 499 of `Suggested.lean` is 110 characters long (the docstring of `height_map_le_of_long_hFilling`); break it at 100.

## Questions for the author

- GM18 is cited by arXiv numbering only (version 5). Has it a published version whose numbering should be given beside it? No publisher's page was read this round.

## Earlier findings

- R01 (6.2 without "finitely generated"): not repaired; lines 28, 82 and 565 are unchanged. Raised again as R01.
- R02 (peripheral subcomplexes undefined): partly repaired. 12.1 now defines hemiwallspaces, `U*(Y)` and `C*(Y)`, calls the `C*(gP_i)` the peripheral subcomplexes and states HW14, Theorem 7.10 (1) with them: "the dual cube complex `X` satisfies `X = GK ∪ ⋃ g C*(P_i)` for a compact `K`". 12.2 and the first item of 12.3 name `C*(P_i)`. The criterion of 12.3 does not (R03), and reading 12.2 against HW14 §8 showed a dropped hypothesis (R02).
- C01 (`HasBoundedPacking` "verbatim"), C02 (`core = true`), N01 (line 499): not repaired; `Suggested.lean` and `metadata.toml` are unchanged.
- Question on Bow12's numbering: settled. Bowditch's own copy of the paper has Theorem 7.11 and Propositions 10.1–10.3 under those numbers.
- Question on GM20: the reference is no longer cited.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2 relative Dehn function (Osin Thms 1.1, 2.34, Cor 2.57, Ex 1.3) | `ℤ²` relative to `⟨a⟩`, `S = {b}`; `ℋ = ∅` | `[aⁿ, b]` length 4, area linear in `n`: `δ^rel(4) = ∞`; empty family: ordinary Dehn function | matches source | none |
| 3.1 combinatorial horoballs (GM08 Def 3.1, Thm 3.8, Lemmas 3.10, 3.11) | `Γ` Cayley graph of `ℤ`; `Γ` finite; depth 0 | depth-0 edges: `d ≤ 2⁰`, the edges of `Γ`; distance `n` gives `2 log₂ n + O(1)`; finite `Γ`: quasi-ray | matches | none |
| 4.2 Yaman, WGF (Hruska Thm 5.2; Agol A.18–A.24) | `ℤ` relative to `∅`, `(ℤ)`; `ℤ² ∗ ℤ` relative to `(ℤ²)` | 2 and 1 boundary points; `t` loxodromic, attracting point conical | Checks true | none |
| 6.1 definitions (Osin Def 4.9, Prop 4.10; Hruska QC-1–QC-5) | `P = (G)`; `P = ∅` | diameter 1, every `H` qualifies; `P = ∅`: quasiconvexity | matches | none |
| 6.2 Hruska Thm 9.1 as stated | `F(a, b)`, `P = (G)`, `H = [G, G]` | `H` relatively quasiconvex, not f.g.; `(H, (H))` not relatively hyperbolic by the Conventions | README false without f.g.; Lean has `hfg` | R01 |
| 6.3 `IsFullyRelQuasiconvex` | `⟨(1, 0)⟩ ≤ ℤ²`, `P = (ℤ²)`; AGM09 Ex 3.10 | infinite of infinite index: not full; `⟨ba³b⁻¹⟩` index 3 in `b⟨a⟩b⁻¹` | Checks true | none |
| 6.4 Hruska Thm 10.5 | `O` empty; `H = ⟨(1, 0)⟩ ≤ ℤ²`, `P = (ℤ²)`; `δ_O ≤ Cn + C` | `f = 0`, `f̄ = 0`, `Δ ≼ 0` means `Δ(n) ≤ Cn + C`; `O = (H)`, `f ≃ n`; `f̄(n) ≤ Cn + Cr ≤ 2Cn` | holds; both consequences follow | C05 (locator) |
| 7.1 relative height (HW09 Def 8.1, Thm 1.4) | peripheral `H`; finite `H`; `P = ∅` | 0; 0; equals `height` | two formulations agree with Def 8.1 | none |
| 7.3 HW09 Thm 9.3, Cor 8.7 | `P = ∅`, `H = ⟨a⟩ ≤ F(a, b)` | no double coset with infinite intersection: `K = G` | matches; "loxodromic" there is "neither elliptic nor parabolic" | none |
| 7.4 Agol Defs A.27–A.29, Lemma A.30, Thm A.31, Cor A.33 | `H` finite, `P = ∅` | no component with infinite image: multiplicity 0; height 0 | matches | none |
| 9.2 AGM16 Thm 7.11 (1), (2) | `H` finite; `H = G` | no infinite intersections: `φ` injective on `H`; `H = G`: `K(N)` | holds | none |
| 9.3 separation | `⟨a²⟩`, `N = ⟨a³ᵐ⟩`, `m` odd | not an `H`-filling; `a^(1−3m) ∈ H`, so `φ(a) ∈ φ(H)` | Check true | none |
| 10.2 Agol A.40, A.16 | `H` finite; `H` infinite almost malnormal | finite: excluded by hypothesis; height 1 → 0 | holds | none |
| 11.1 MP09 Thm 1.1 | `ℤ² ∗ ℤ`, `Q = ⟨t⟩`, `R = ⟨(n, 0)⟩` | `P ∩ Q = 1 ≤ R`; `⟨Q, R⟩ = Q ∗ R` | Check true | none |
| 12.1 hemiwallspaces, HW14 Thm 7.10 (1) | `ℤ²` relative to `(ℤ²)`, unbounded halfspaces; bounded `Y`; one peripheral, `C_1 = C` | `N_r(P) = G`: `U*(P)` all halfspaces, `C*(P) = X`, `K = ∅`; bounded `Y`: `U*(Y) = ∅`; README's clause forces `C ⊆ GK`, HW's is empty | theorem as HW14 states it | C03, C04 |
| 12.1 close-cosets lemmas (HW09 Thm 8.9, Prop 7.8) | uniqueness clause | HW: unique coset with nonempty `R`-intersections, and those are unbounded; README: unique with unbounded ones | follows | none |
| 12.2 HW14 Cor 8.4 as stated | `F(a, b)`, `P = ∅`, `H = 1`, wall across one `b`-edge | hypothesis empty; dual is the tree of `a`-lines, stabiliser `⟨a⟩` infinite | false without "`G` acts properly on `C(X)`" | R02 |
| 12.2 HW14 Def 9.1, Ex 9.2, Thm 9.3, Cors 9.4, 9.5 | `ℤ²` with coordinate walls; diagonal `ℤ` | square tiling, proper and cocompact; diagonal line convex for the CAT(0) metric only | match | none |
| 12.3 first item (BW Lemmas 6.4, 6.5) with "cut" in place of "nested" | loxodromic `g` fixing a 0-cube | infinitely many pairwise transverse `gⁿW`; first close-cosets lemma gives a unique coset `bP`, `g`-invariant, so `g ∈ bPb⁻¹` | holds by 12.1's lemma | none |
| 12.3 the criterion | singleton wall `{p}`, `P_i ∖ {p}` | a hyperplane of the induced complex, none of `C*(P_i)` | hypothesis and concluding lemma on different complexes | R03 |
| 12.4 EG Def 2.1, Props 2.2, 2.4; CC Thm 5.1 | `ℤ² ∗ ℤ` on the tree of 2.1; on the Bass–Serre tree | stabilisers conjugates of `ℤ²` or trivial; vertex `ℤ` infinite, not conjugate into `ℤ²` | Check true | none |
| `HasBoundedPacking` against CATZeroCubeComplexes §8.3 | f.g. `G`; non-f.g. `G` | f.g.: balls finite, forms agree; non-f.g.: this form false | not verbatim | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 2.1 | CoarseGeometryOfGroupsDictionary §§6.1, 6.2 | yes (main) | yes | |
| 2.1 | FreeGroupsAndLimitGroups §4.7 | yes (main) | yes | |
| 2.2, 2.3, 3.1, 3.3, 3.4, 4.1, 4.2, 5.1, 5.2, 6.1 | CoarseGeometryOfGroupsDictionary §§1.3, 2.2, 3.1, 3.2, 3.3, 4.1, 4.2, 5.1–5.4, 6.1, 6.2 | yes (main) | yes | |
| 6.4 | CoarseGeometryOfGroupsDictionary §4.2 | yes (main) | yes | bi-Lipschitz inclusion of quasiconvex subgroups, read this round |
| 3.3, 3.4, 4.1, 5.1, 5.2, 6.3, 7.1, 7.4, 8.1, 8.2, 9.2, 10.3 | GromovHyperbolicGroups §§1.3, 2.3, 3.3, 4.1, 4.3, 4.4, 5.1, 5.2, 5.5, 7.1, 7.2, 8.1, 8.3, 9.1, 9.2, 9.4 | yes (open pull request) | yes | headings resolved at the present head; contents read at the previous round |
| 7.3, 10.3, 11.2 | ResidualFinitenessAndSubgroupSeparability §§1.2, 1.3, 1.5 | yes (open pull request) | yes | as above |
| 7.2 | CATZeroCubeComplexes §8.3 | yes (open pull request) | yes | definition now without a metric (C01) |
| 12.1 | CATZeroCubeComplexes §§6.1, 6.2, 8.1, 8.3, 9.1 | yes | yes | HW14 Thm 3.30, Cor 3.31 are in §8.3; read this round |
| 12.2 | CATZeroCubeComplexes §8.2; CATZeroSpacesPartII §§9.4, 10.3, 11.1 | yes | yes | read this round |
| 12.3 | CATZeroCubeComplexes §§8.1, 8.2, 9.3 | yes | yes | §8.2's axis separation needs finite dimension; here 12.1's lemma replaces it |
| 12.4 | CATZeroSpacesPartII §9.4; CATZeroCubeComplexes §§6.2, 7.4 | yes | yes | |
| 12.5 | CATZeroSpacesPartII §§9.3, 9.4 | yes | yes | |

- Downstream use: Dehn filling theorem (8.1; consumers CubulatedHyperbolicGroupsAreVirtuallySpecial, VirtualPropertiesOfThreeManifoldGroups), 7 clauses: relatively hyperbolic pair → 2.1 `IsRelativelyHyperbolic`; finite `F` → Mathlib `Finset`; sufficiently long → Conventions, `AvoidsSet`; kernels → 1.3 `IsFillingKernels`; `K(N)` → 1.3 `fillingKernel`; quotient pair → Mathlib `QuotientGroup.mk'`; (1)–(3) → `dehn_filling`.
- Downstream use: AGM16 Theorem 7.11 (9.2–9.3), 6 clauses: fully relatively quasiconvex → 6.3 `IsFullyRelQuasiconvex`; `H`-filling → 1.3 `IsHFilling`; long → Conventions; image → `isFullyRelQuasiconvex_map_of_long_hFilling`; kernel on `H` → `inf_fillingKernel_of_long_hFilling`; separation → `not_mem_map_of_long_hFilling`.
- Downstream use: relative boundary criterion (12.3; consumers SurfaceSubgroupsOfHyperbolicThreeManifolds, VirtualPropertiesOfThreeManifoldGroups), 6 clauses: relatively hyperbolic pair → 2.1; `∂(G, P)` and `ΛU` → 3.4; `H`-walls → CATZeroCubeComplexes §8.1; quasi-isometrically embedded `H` → 6.2, 6.4; dual cube complex → CATZeroCubeComplexes §6.2; peripheral properness → 12.1 `C*(P_i)` in the first item, the induced-wall complex in the criterion (R03).
- Source locators opened this round: about 45 in 9 sources (HW14 19, Hruska 8, Osin06 5, GM08 4, HW09 6, Agol appendix 6, Einstein–Groves 4, Charney–Crisp 1, Bergeron–Wise 4, Bowditch 4). The sampled sections 4.2, 6.1, 6.3, 9.2, 9.3, 10.2 and 11.1 are unchanged since the previous review, which checked their locators; their rows above repeat its computations.
- Library declarations: `Suggested.lean` is unchanged since the previous review and the pins are the same; its declarations were opened then (the coned-off Cayley graph, relative presentation, Serre graph and graph-of-groups names in Tau Ceti; Mathlib `SimpleGraph.mulCayley`, `Metric.gromovProduct`, `Group.ResiduallyFinite`, `Group.Generators`).
- Cross-roadmap citations: every section id on the *Needs:* lines resolves, on main or at the present heads of the four open suppliers; the sections cited by the changed sections were read this round.
- Overlap check: read VirtualPropertiesOfThreeManifoldGroups, CubulatedHyperbolicGroupsAreVirtuallySpecial, GromovHyperbolicGroups, CubicalHierarchiesAndCombination, CATZeroCubeComplexes, SurfaceSubgroupsOfHyperbolicThreeManifolds, CoarseGeometryOfGroupsDictionary; shared: hemiwallspaces with HW14, Theorem 7.10 (1), and the relative boundary criterion (owner here, §§12.1, 12.3; VirtualPropertiesOfThreeManifoldGroups §§2.4, 2.5 restate them in sections it says belong to this roadmap's Layer 12); Hruska, Theorem 10.5 (owner here, §6.4; the other two cite it); HW09, Theorem 9.3 (owner here, §7.3); proper actions inducing convergence actions (owner here, §4.1).
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 24 finding(s)`, all UNRESOLVED lines for GromovHyperbolicGroups and ResidualFinitenessAndSubgroupSeparability (see below); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The citation-sign check reports 0 problems.
- Elaboration of `Suggested.lean` at this head: 20 `sorry` warnings, nothing else. The file is the one the previous review compared declaration by declaration with the README and probed with one tactic (none of the 20 theorems closed); the only difference in generality remains R01, where the Lean is right. No headline added at this head is a `Suggested.lean` target: 6.4 and 12.1 are not in the overview's list, and 12.1's carriers (cube complexes) are named in the module docstring as missing.

Source independence: 12 passages compared with 6 sources this round (6.4 with Hruska §10; 12.1 with HW14 §§3.4, 7.2–7.4 and HW09; 12.2 with HW14 §§8.1, 9; 12.3 with Bergeron–Wise §6; 12.4 with Einstein–Groves §2; 3.1 with GM08 §3), none shared beyond formulas and hypothesis lists; 24 passages with 11 sources at the previous round. Largest shares of the roughly 195 source mentions in the layers: Osin's two papers 32, Hruska 27, the Agol–Groves–Manning appendix 27, HW14 23. Contents compared with Hruska's section list and with HW14's: independent. Hruska's results are spread over 3.3, 4.2, 5.1, 6.1, 6.2 and 6.4 among Osin, GM08 and Agol, in the order the *Needs:* lines force (6.1 → 6.2 → 6.4); HW14's are confined to 12.1–12.2. The appendix was compared at the previous round.

Research link: Layers 8–10 are the Dehn filling, quasiconvex filling and height-reduction theorems that Agol (2013, appendix with Groves and Manning) uses for the virtual Haken theorem and Agol–Groves–Manning (2016) for the malnormal special quotient theorem; Layer 12 is Hruska–Wise (2014) and Bergeron–Wise (2012). Rests on the README overview and on those sources as read.

Scope: mainstream mathematics — headline targets are stated in Osin (Mem. AMS 179, 2006; Invent. Math. 167, 2007), Groves–Manning (Israel J. Math. 168, 2008), Hruska (AGT 10, 2010), Hruska–Wise (Geom. Topol. 13, 2009; Compos. Math. 150, 2014), AGM (Geom. Topol. 13, 2009), Agol (Doc. Math. 18, 2013), Manning–Martínez-Pedroza (Pacific J. Math. 244, 2010); venues read in AGM16's bibliography at the previous round.

## Not verifiable

- The published versions of the sources: every locator was checked in the arXiv versions the README names (and Bowditch's own copy for Bow12), not on the publishers' pages.
- GM18's published version, if any: not looked up.
- Yam04, Tuk94, Fre95, Far98, GMRS, Sag97, RW97, DGO17, BH and GM18 were not opened this round; they are outside the sample.

Automatic checks set aside as false positives: the section check reports 24 citations of GromovHyperbolicGroups and ResidualFinitenessAndSubgroupSeparability as naming no roadmap, because it reads the base branch only; both are open pull requests that the description lists as suppliers to merge first, and every cited section exists at their present heads.

## Source issues

- **Error** in Ago13 at Theorem A.40, p. 28 (arXiv v1): the source says height strictly decreases under long H-fillings with finite-index kernels, with no hypothesis on H; it should assume H infinite (height at least 1), as Theorem A.16 does; affects a stated result.
- **Error** in AGM16 at Theorem 10.3 (arXiv v2, §10.1): the source restates Agol's height-decrease theorem for every quasiconvex H; it should assume H infinite; affects a stated result.
- **Gap** in HW14 at Corollary 8.4, §8.1 (arXiv v3): the source states the inheritance of metric properness and linear separation with no mention of a proper action; it should repeat the subsection's standing hypothesis that G acts properly on the dual cube complex, as Proposition 8.1 does; affects a stated result.
- **Misprint** in HW14 at Corollary 9.5, §9 (arXiv v3): the source says G acts properly on the associated wallspace; it should say on the cube complex dual to it, as Theorem 1.3 does; affects nothing.
- **Misprint** in MMP10 at the proof of Theorem 1.2, p. 3 (arXiv v3): the source says the image of the quotient group K under π is quasiconvex; it should say π(H) is quasiconvex in K; affects nothing.
- **Misprint** in Osin06 at Definition 4.9, p. 71 (arXiv v2): the source names the vertex v and then bounds the distance from u; it should bound the distance from v; affects nothing.

## For the human reviewers

- Section 12.3 states a "relative wall form" of Bergeron–Wise, Theorem 6.1 that no cited source states as written; the README says it replaces BW's components by walls because BW do not justify that step (`TauCetiRoadmap/RelativelyHyperbolicGroupsAndDehnFilling/README.md`, lines 1069–1079).
- GM18 (12.5's headline, Corollary 6.6) is cited only as an arXiv preprint; its corollary is also stated, citing it, as Einstein–Groves, Proposition 2.3 (Compos. Math. 156 (2020)).
- The pull request's author, kim-em, is not an author of any cited source; no cited manuscript or repository is theirs.
