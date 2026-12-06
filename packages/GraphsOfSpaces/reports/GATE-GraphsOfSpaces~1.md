# GATE-GraphsOfSpaces~1: answers to the review of pull request 3773

Head reviewed: `e915550`. Repairs are in commit `85306ba` (not pushed). All README line numbers
refer to `TauCetiRoadmap/GraphsOfSpaces/README.md` at `85306ba`.

H01–H15 are the points of the review by CBirkbeck (F01–F04, C01–C06, N01–N04, and the source
note), in order. H16–H29 are the fourteen bullets of the reply by kim-em, in order.

## H01 (CBirkbeck) — applied

Already repaired at `996e92d`: no `def`, `abbrev` or `instance` in `TauCetiRoadmap/GraphsOfSpaces/Suggested.lean` has a `sorry` body. Each `≃*` is now an `exists_…` theorem carrying its value on the base vertex group. The four bicollar declarations are removed, and the module docstring names §6.1 as not statable because the dual graph of a bicollared map has no construction at the pins (gate: `sorry-data=0`).

## H02 (CBirkbeck) — applied

Already repaired at `e915550` with the twisted morphisms of FreeGroupsAndLimitGroups §4.1 (README lines 148–155, 188–195, 446–458). I recomputed the formulas. The composite twist is `ψ(γ_e)·γ'_e` and the inverse twist is `φ⁻¹(γ_e)⁻¹`. The twisted map respects `rev e · e`, the dart relation and the tree darts. In Mathlib's product, the twisting loop `β'_e · ω_e(λ)⁻¹ · β_e⁻¹ · δ_{tgt e}` satisfies `φ_t(ω#(c)) = γ_e ω'#(φ_e c) γ_e⁻¹`. The compatibility with the van Kampen isomorphisms holds on `of v₀ g` and on `of v g` one tree dart from `v₀`; the second uses the square `λ × I` in the cylinder. The review's `F(x, y)` counterexample is now the §3.1 Check.

## H03 (CBirkbeck) — applied

Already repaired at `e915550`. Splitting the edges now assumes locally path-connected edge spaces, and splitting the vertices also assumes path-connected edge spaces (README lines 554–562). Both statements are true under these hypotheses: path components are then clopen, and a nonempty path-connected edge space maps into one component.

## H04 (CBirkbeck) — applied

Already repaired at `e915550`. §3.3 and the overview now cite Geoghegan, Proposition 6.2.2 and the Appendix to Section 6.2 (README line 491). Hatcher is kept only for the one-edge cases, Examples 1B.12–1B.13 on pp. 92–93, which I checked in the author's copy. Geoghegan (GTM 243, Springer) is paywalled, so its locators are cited unverified (`uncertified`): no legal copy was readable here.

## H05 (CBirkbeck) — applied

Already repaired at `e915550` (README line 263). In `⟨a, e | e a² e⁻¹ = a⟩` one has `e⁻¹ a e = a²`, so `e⁻¹ a² e = a⁴`. Imposing `e⁻¹ a² e = a` as well gives `a³ = 1`. The Check now says exactly this.

## H06 (CBirkbeck) — applied

Already repaired at `e915550`: §§5.1 and 5.4 and the overview say that Hatcher, Theorem 1B.11, proves the case of CW `K(G, 1)` pieces. On p. 92 (Hatcher2002 lines 3961–3988), Hatcher's graph of groups puts one homomorphism from tail group to head group on each oriented edge and has no edge groups. His space is built from CW `K(G_v, 1)`s and mapping cylinders, which confirms the remark.

## H07 (CBirkbeck) — applied differently

Locators were added for §§5.1, 5.3 and 5.4. Hatcher p. 95 is checked: the paragraph after the proof of 1B.11 describes the tree of the universal cover. The Leary–Stancu locators did not match the text that can be read (see H22). They now follow arXiv:math/0701892v1: Theorem 22 for §5.4 and Corollary 24 for §5.1 (README lines 618–619, 692–693, 1027–1031). §§1.3, 1.5, 2.3–2.6, 3.4, 3.5 and 6.1 remain the roadmap's own statements with their proof routes. No legal source states them in this setting.

## H08 (CBirkbeck) — applied

Already repaired at `820e136`. Downstream consumers no longer cites the revision-only "FourManifolds §3.10" or "GeometricTopology §9.1.2", and GeometricTopology is no longer a supplier. GeometricTopology is cited by sections that exist on main: §1.3 "Gluing along the boundary and handle attachment" (its README line 330) and Layer 9 on Heegaard splittings. The dependency check reports no UPWARD or CYCLE edge.

## H09 (CBirkbeck) — applied differently

The suggested body does not elaborate at the pins. Inside a module, `def … : 𝔸.π₁Tree T ≃* (ofGraphOfGroups 𝔸).π₁Tree T := MulEquiv.refl _` fails with "Type mismatch … `GraphOfGroups.π₁Tree` ↦ … not unfolded because their definition is not exposed": `TauCeti/GroupTheory/GraphOfGroups/Presentation.lean:91` defines `π₁Tree` without `@[expose]`. The point still stands that this comparison is a routine transport between two presentations and not a headline theorem. `exists_π₁TreeEquivOfGraphOfGroups` is therefore removed from `Suggested.lean`, and README §1.2 keeps the comparison as a target in prose (line 197).

## H10 (CBirkbeck) — applied

Already repaired at `e915550`: §1.2's Check now points to §§2.6, 6.2 (line 209), whose Checks are the two solid tori glued along their boundary tori.

## H11 (CBirkbeck) — applied

Already repaired at `e915550`. `public import Mathlib` replaces the four Mathlib submodule imports, which is the form ClassifyingSpaces and AlgebraicTopology use on main. The gate accepts the imports (`imports=0 mathlib-subimports=0`).

## H12 (CBirkbeck) — applied

At `e915550` the title was fixed, but the docstring still called the file "not exhaustive" and "suggested forms", spoke of "main definitions", and listed the carriers as a catalogue of names. It now says that the roadmap is `README.md` and this file is not the roadmap, and that the file states the headline theorems against the pins with only the definitions they need. It keeps the conventions paragraph and names the two headline results that cannot be stated (§5.3's identification with the Bass–Serre tree, §6.1).

## H13 (CBirkbeck) — applied

A code-font name of this roadmap's own is a claim that `Suggested.lean` declares it, and at `e915550` about eighty such names were declared nowhere (eight of them, such as `Basing.π₁Graph_α`, `TotalSpace.mk_eq_mk_iff` and `cylinder_zero`, also failed the gate as `readme-ids-missing=8`). The Conventions "Names" bullet (line 64) now states that rule. Every undeclared proposed name in Layers 1–6 is now written in prose: `vanKampenEquiv` → "the van Kampen isomorphism", `splitEdges` → "splitting the edges", the gluing identities as equations, and so on. No statement changed (gate: `readme-ids-missing=0`; resolver: no Lean name found nowhere).

## H14 (CBirkbeck) — applied

Already repaired at `e915550`: the overview reads "the base point of the vertex space of v₀" (line 18). No other LaTeX or TeX-style markup remains (`latex=0 tex=0` in the gate).

## H15 (CBirkbeck) — answered

Confirmed: Kwon, arXiv:1807.01572v1, §2, p. 3, has "isomomorphism" twice in the definition of an isomorphism of graphs of groups (Kwon2018 lines 102–103). The roadmap cites only Kwon's Theorem 2.4, so nothing changes.

## H16 (kim-em) — answered

Verified at `e915550`: no data declaration has a `sorry` body, `exists_vanKampenEquiv` carries the value on `of v₀ g`, and the module docstring explains why §6.1 is omitted (see H01).

## H17 (kim-em) — applied differently

The twisted-morphism repair is mathematically right (computations in H02). But the `TwistedHom` structure it added to `Suggested.lean` is used by no statement there, and an acceptance test carries only definitions that a headline statement needs. It is removed, and README §1.1 describes twisted morphisms in prose (line 148).

## H18 (kim-em) — answered

Verified at `e915550`. The new hypotheses are the ones the review asked for. The ℚ-edge counterexample is excluded, because ℚ is not locally path connected.

## H19 (kim-em) — answered

The Hatcher part checks out: Examples 1B.12 and 1B.13 are on pp. 92–93, and Theorem 1B.11 asserts asphericity and injectivity, not a presentation. Geoghegan's Proposition 6.2.2 (pp. 150–151), the Appendix to Section 6.2 (pp. 157–158), Theorem 6.2.11 and p. 156 could not be checked: the book is paywalled. They stand as unverified locators (`uncertified`).

## H20 (kim-em) — answered

Verified: the Check at line 263 uses the review's wording, and the arithmetic `e⁻¹ a² e = (e⁻¹ a e)² = a⁴` is correct.

## H21 (kim-em) — answered

Verified against Hatcher pp. 91–92 (Hatcher2002 lines 3956–3977). Each oriented edge carries one homomorphism between vertex groups, and there are no edge groups. The References entry (lines 1014–1019) and §§5.1, 5.4 describe this correctly.

## H22 (kim-em) — disputed

The only legal copy, arXiv:math/0701892v1, does not number Leary–Stancu as cited. There asphericity is Theorem 22 and injectivity of vertex groups is Corollary 24 (LearyStancu2007 lines 528–531, 603–604). Remark 25 is an aside on an algebraic proof, 27 is a lemma on finite groups fixing a vertex, and Scott–Wall's Proposition 3.2 is not cited anywhere. The README now cites the version that was read (lines 618–619, 692–693, 699, 1027–1031) and drops the Scott–Wall proposition numbers, whose only source was that citation. The published version (ANT, MSP) could not be read. If it does number them as Theorem 24 and Remarks 25 and 27 citing Scott–Wall 3.2, a reader holding it can restore those numbers.

## H23 (kim-em) — answered

Verified. GeometricTopology on main has §1.3 and a Heegaard splittings layer (Layer 9), and Haken and JSJ material in Layer 8 (§8.3). This roadmap names no supplier outside main, and the dependency check reports `0 problem(s)`.

## H24 (kim-em) — answered

The elaboration failure is reproduced (error quoted in H09). The repair is to remove the non-headline comparison from `Suggested.lean`, not to keep it as `exists_π₁TreeEquivOfGraphOfGroups`.

## H25 (kim-em) — answered

Verified: §1.2's Check cites §§2.6, 6.2, and both sections carry the two-solid-tori Check.

## H26 (kim-em) — answered

Verified: the file imports `Mathlib` and individual `TauCeti.*` modules only, all present at the pin, and the gate accepts the imports.

## H27 (kim-em) — applied

The repair was incomplete at `e915550`: "not exhaustive", "suggested forms" and the carrier catalogue remained. They are removed (see H12).

## H28 (kim-em) — disputed

A Conventions bullet cannot override the house rule that a code-font name of this roadmap's own must be declared in `Suggested.lean`. At `e915550` the README broke that rule for about eighty names, eight of which failed the gate. The bullet is rewritten and the names are in prose (see H13).

## H29 (kim-em) — answered

Verified: line 18 reads "the vertex space of v₀", and no TeX remains in the overview.

## Build

    lake build TauCetiRoadmap.GraphsOfSpaces.Suggested
    Build completed successfully (18410 jobs).

The only warnings are thirteen `declaration uses 'sorry'`, one per theorem.

## Gate

    gate GraphsOfSpaces: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

Dependency check (`gate --depcheck … --movable --pr 3773`):

    depcheck: 50 roadmaps, 247 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

## Elaborated signatures

All 31 declarations of `Suggested.lean` went through `#check @name` in one scratch file, elaborated once against the built module, with no error. Every theorem keeps its binders: the path-connectedness, `T₁`, local path-connectedness, semilocal simple connectivity, asphericity and π₁-injectivity hypotheses all appear in the elaborated types of `exists_vanKampenEquiv`, `injective_map_vertexIncl`, `injective_map_cylinder` and `isAspherical_totalSpace`. Each elaborated type matches its README statement except one. `injective_map_cylinder` is stated for every section `t : I`, while README §5.1 said "the middle section". The README now says "any section `X_[e] × {t}`" (line 627); the statement is true at `t = 0` and `t = 1`, where it is the injective `α_e` or `ω_e` followed by an injective vertex inclusion. The topology binders that `GlueRel`, `glueAlong`, `SelfGlueRel` and `selfGlue` drop are not needed by their bodies.

## Adversarial pass on the statements changed or added

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Twisted composite `ψ(γ_e)·γ'_e` (§1.1) | general | `ψφ(ωc) = ψ(γ)γ' ω''(ψφc) γ'⁻¹ψ(γ)⁻¹` | holds | none |
| Twisted inverse `φ⁻¹(γ_e)⁻¹` (§1.1) | general | `φ⁻¹(ω'd) = φ⁻¹(γ)⁻¹ ω(φ⁻¹d) φ⁻¹(γ)` | holds | none |
| Twisted map respects relations (§1.2) | `rev e·e`; dart relation; tree dart in both orientations | images `1`; `k_s of(γ_{rev e}α'(φc)γ_{rev e}⁻¹)k_s⁻¹ = image of of(α c)`; `1` | holds | none |
| Twisted map of untwisted morphism (§1.2) | `γ ≡ 1` | `k_v = 1`; `of v a ↦ of v (φ a)`, `edge e ↦ edge e` | equals induced map | none |
| Twisting loop of two basings (§3.1) | general; the `F(x, y)` Check | `ℓ⁻¹·(β'ω(λ)⁻¹ω(c)ω(λ)β'⁻¹)·ℓ ≃ δ⁻¹βω(c)β⁻¹δ`; Check: `γ_e = y` | holds; no strict iso in the Check (`y` would commute with `x^ε` in `F₂`) | none |
| Compatibility with van Kampen (§3.1) | `of v₀ g`; `of v g` one tree dart from `v₀` | both sides `[δ⁻¹ g δ]`; both sides `[δ⁻¹ τ_v a τ_v⁻¹ δ]` via square `λ × I` | holds | order of composition made explicit |
| Values of van Kampen iso (§3.3) | `of v₀ g`, `of v g`, `edge e` | `map (vertexIncl v₀) g`, `[τ_v g τ_v⁻¹]`, `[τ_{tgt e} P_e⁻¹ τ_{src e}⁻¹]` | matches §3.2 definition | restated without names |
| Gluing identities (§2.2) | `t = 0` via `rev e` at `t = 1` | `cylinder (rev e)(edgeCast p, 1) = vertexIncl (src e)(α e p) = cylinder e (p, 0)` | consistent | restated as equations |
| `T₁` total space (§2.3) | vertex point; open-cylinder point | preimages `{x} ∪ ⋃ α_e⁻¹(x)×{0} ∪ …`, `{(p,t)_e, (p,σt)_{rev e}}`, closed for `T₁` pieces | holds | split from the `T₂` clause |
| Cylinder section injective (§5.1) | `t = 0`, `t = 1`, `t ∈ (0, 1)` | `vertexIncl ∘ α_e`, `vertexIncl ∘ ω_e`, homotopic to middle section | holds for every `t` | README widened to Lean's generality |
| Splitting (§3.5) | `X_e = S⁰` into one point; `X_e = ℚ` | split: `S¹`, `π₁ = ℤ`; unsplit `π₁Tree = 1`; ℚ not locally path connected | hypotheses needed and sufficient | none |
| Leary–Stancu locators (§§5.1, 5.4) | arXiv v1 text | Thm 22 = contractible universal cover; Cor 24 = vertex groups embed; Rem 23 = injectivity needed | match | numbering changed |
| Docstring headline list (Lean) | each named result | `exists_vanKampenEquiv`, `injective_map_*`, `isAspherical_*`, `exists_classifyingRealizationEquiv`, `exists_mappingTorusFundamentalGroupEquiv`, `exists_fundamentalGroup*Equiv` | all declared | new wording |

## Ownership, sources and citations

- Ownership: no new construction is added. Pre-graphs of groups and their twisted morphisms over the identity graph map are owned here (Scope and ownership). FreeGroupsAndLimitGroups §4.1's `GraphOfGroups.Hom` covers injective graphs of groups and is cited. A search of main and the open roadmap pull requests for pre-graphs of groups and twisting elements found no other owner. GraphManifolds cites `PreGraphOfGroups` and `PreGraphOfGroups.π₁Tree` from this roadmap's Layer 1, and both remain declared.
- Consumers citing names that are now prose: SurfaceBundlesAndMappingClassGroupsOfSpheres (open) cites `TotalSpace.lift`, `GraphOfSpaces.points` and `mappingTorusFundamentalGroupEquiv`. The sections it cites (§§2.1–2.2, 6.3) keep their content. Its citation of the last name can point to `exists_mappingTorusFundamentalGroupEquiv`. GraphManifolds' `glueAlong` and `selfGlue` remain declared.
- Sources read: Hatcher, *Algebraic Topology*, from the author's page; Leary–Stancu arXiv:math/0701892v1; Kwon arXiv:1807.01572v1. Geoghegan (Springer) is paywalled and uncertified. Scott–Wall (Cambridge University Press) has no legal copy and is now cited without a proposition number. Serre's *Trees* stays cited through Kwon. No `needs-references.toml` is left, because no repair depends on a text that could not be read. The roadmap has no `sources.toml`, and this job may not create one.
- Citation resolver on the revised README: no cross-roadmap citation and no Lean name found nowhere.
- Unchanged, outside the points raised: the auxiliary declarations `π₁TreeCover`, `TotalPre`, `TotalRel`, `continuous_cast_congrArg`, `GlueRel`, `SelfGlueRel`, `glueInl`, `glueGroups`, `glueMaps` and `selfGlueMk` are not mentioned in the README.
