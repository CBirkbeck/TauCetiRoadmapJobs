# Review of EnhancedDerivedSheaves (pull request #5451 at cf1c256)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 57 changed lines since `415a258`. I read the three added sections (§E0.9, §E5:presentability.7, §E5:presentability.8) against HTT and HA at each locator they give, computed every Check, resolved their supplier citations on main, and searched main, the open roadmap pull requests and the pinned libraries for the same statements. No finding: every statement and Check is true and every locator is right. There are three small corrections (the essential-image half of the complete Segal statement rests on Joyal–Tierney, whom HA only quotes; Layer E0's bookkeeping does not record §E0.9's use of GeneralizedCohomology G2.11; the *Needs:* of §E5:presentability.8 omits the universal property of stabilization) and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — The essential-image half of *catInfty_completeSegal* rests on Joyal–Tierney's comparison, which HA states without proof

An implementer who looks for a proof that every complete Segal presheaf is in the image of G finds no locator leading to one. HA Proposition A.7.10 (p. 1440) proves only that G is fully faithful; Remark A.7.11 on the same page asserts the essential image and refers for its proof to its bibliography item [83], Joyal–Tierney, *Quasi-categories vs Segal spaces* (2007). The route of §E0.9 (line 307) says HA "identifies the essential image … by the comparison of quasicategories with complete Segal spaces to which HA Remark A.7.11 refers", which leaves that comparison unnamed and owned by no section. The statement is true. The smallest repair is to say in the route that HA proves the full faithfulness only, and that the essential-image clause is the ∞-categorical form of the Joyal–Tierney comparison, which this target therefore includes.

## C02 — §E0.9 uses GeneralizedCohomology G2.11, but neither Layer E0's Dependencies nor the supplier table records it

A reader of the layer's bookkeeping cannot see that Layer E0 now rests on GeneralizedCohomology. Both *Needs:* lines of §E0.9 (lines 296 and 309) cite G2.11, for colimits of `Cat∞` as homotopy colimits, for generation by `Δ[0]` and `Δ[1]`, and for the marked categorical model; G2.11 on main states all three. The Dependencies of Layer E0 (line 319) name BordismFormalGroups F6.5, Mathlib, Tau Ceti and DGAInfinity only, and the G2.11 row of the supplier table (line 3249) gives §E5:presentability.5 as its only consumer. A sentence at the end of the Layer E0 Dependencies paragraph and a new table row for §E0.9 would record it; both are additions the rules for a supplier addition allow.

## C03 — The *Needs:* of §E5:presentability.8 omits the universal property of stabilization, on which HA's proof of Proposition 4.8.2.18 rests

An implementer following the cited source needs an input no section of the README states. HA derives Proposition 4.8.2.18 (p. 722) from Example 4.8.1.23, which the unit states, and from Corollary 1.4.4.5 (p. 157): for presentable C and stable presentable D, composition with `Σ^∞_+ : C → Sp(C)` is an equivalence `FunL(Sp(C), D) ≃ FunL(C, D)`. §E5:presentability.2 gives only the adjunction `Σ^∞ ⊣ Ω^∞`, and the README cites that corollary nowhere. The *Needs:* line (line 1901) also leaves out *stabilization_stable* and *omegaInfinity*, which the clauses "`C ⊗ Sp` is stable" and "a stable C admits an `Sp`-module structure" use. The repair is to state the corollary as a clause of the unit and to add the two names to its *Needs:*.

## N01 — §E0.9 writes "anima" (lines 298, 304, 305), a word used nowhere else in this README, whose Conventions call these objects spaces (`Spaces`); "complete Segal spaces" and "presheaves of discrete spaces" would match.

## N02 — In §E0.9 (line 284, and the name *catInfty_compactlyGenerated*) "compactly generated" means presentable and `ω`-accessible, while the README's *IsCompactlyGenerated* (§E5:presentability.1) is a notion for stable categories; a clause saying which is meant would prevent the confusion.

## N03 — In the complete Segal condition (line 298) `Map(u, X)` applies `Map` to the spine inclusion u itself; the source of u (the spine) is meant.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result |
| --- | --- | --- | --- |
| §E0.9 *catInfty_kappaCompact*, `Δ[0]`, `κ = ω` | filtered colimit `colim C_i` | `Map(Δ[0], colim C_i)` = core of the colimit / `colim core(C_i)`: an inverse and its two 2-simplices lie at one stage | Check true |
| same, discrete `ℕ` | `κ = ω₁`, `κ = ω` | `ℵ₀ < ω₁` nondegenerate simplices: `ω₁`-compact / identity has infinite image, factors through no finite subset: not `ω`-compact | Check true |
| same, nerve of the monoid `ℕ` | `Δ[1]/∂Δ[1]` | nondegenerate n-simplices `(ℕ∖0)ⁿ`, nonempty for all n / 1 vertex, 1 nondegenerate edge; free category on a loop is `ℕ` | Check true |
| converse, uncountable `κ` only | HTT 5.4.1.2 (4)⇔(5) | README restricts to uncountable `κ` / HTT hypothesis "uncountable regular"; at `ω` compact objects are retracts of finite ones | matches |
| "these are …" at `κ = ω` | scope of the claim | describes the quasicategories with a finite model / does not claim every `ω`-compact object has one | no overclaim |
| *catInfty_compactlyGenerated*, every `κ` | `κ = ω₁` | `ω ≪ κ`: `τⁿ = τ < κ` for infinite `τ < κ`, n finite / HTT 5.4.2.9: `κ`-accessible implies `κ′`-accessible for `κ′ ≫ κ` | holds |
| generation by `Δ[1]` | `Δ[0]`, `Δ[2]` | `Δ[0] → Δ[1] → Δ[0]` composes to the identity / `Δ[1] ⊔_{Δ[0]} Δ[1] → Δ[2]` inner anodyne | holds |
| *catInfty_completeSegal*, walking isomorphism J | discrete presheaf `N(J)` | 2 objects, 4 invertible edges, `2 ≠ 4`: not complete; a nerve, so spine-local / its reflection is `Δ[0]`, `G(Δ[0])` terminal | Check true |
| same, `G(Δ[1])` | levels `[0]`, `[1]` | 2 points / `Fun(Δ[1], Δ[1])` is the nerve of `00 ≤ 01 ≤ 11`, core 3 points | Check true |
| same, locality maps | spines, `N(J) → Δ[0]` | spines: finite colimits of representables / `N(J)`: countably many simplices, `ω₁`-compact; countably many maps | holds |
| same, source of the essential image | HA A.7.10, A.7.11, item [83] | A.7.10: fully faithful, proved / A.7.11: image asserted, proof referred to Joyal–Tierney | C01 |
| §E0.9 bookkeeping | lines 296, 309, 319, 3249 | G2.11 cited twice in *Needs:* / absent from Layer E0 Dependencies; table consumer §E5:presentability.5 only | C02 |
| §E5:presentability.7, `C = Spaces` | any presentable D | `FunL(Spaces, D) ≃ D` at the point / adjunction at `E = Spaces`: both sides `FunL(C, D)` | Check true |
| same, `C = Δ[0]` | `D = Spaces` | `FunL(Δ[0], Spaces)` = initial objects, contractible / `Fun(Δ[0], Spaces) ≃ Spaces`; `E ⊗ Δ[0] ≃ RFun(Eᵒᵖ, Δ[0]) = Δ[0]` | Check true |
| same, `D = Δ[0]` | any C | `Fun(C, Δ[0]) = Δ[0]` / its one functor preserves colimits | Check true |
| *presentableInternalHom_adjunction*, `E = Δ[0]` | any C, D | `FunL(Δ[0] ⊗ C, D) ≃ ∗` / `FunL(Δ[0], FunL(C, D)) ≃ ∗` | holds |
| evaluation is bilinear | `(c, F) ↦ F(c)` | in c: F preserves colimits / in F: colimits of `FunL` pointwise (HTT 5.5.3.8 proof) | holds |
| §E5:presentability.8, `C ⊗ Sp ≃ Sp(C_∗)` | `Spaces`, `Δ[0]`, a stable C | `Sp(Spaces_∗) = Sp`; `Sp(Δ[0]) = Δ[0]` / stable C: `Sp(C) ≃ C`, agreeing with the Check `Sp ⊗ C ≃ C` of §E5:presentability.2 | holds |
| *spectraIdempotent* | `Sp ⊗ Sp` | `Sp(Sp) ≃ Sp` through `Ω^∞` / HA 4.8.2.18: `(Sp, S)` idempotent | Check true |
| *spectraModules_equiv_stable* | `Spaces` | `∅ ≠ ∗`: no zero object, not stable / `Spaces ⊗ Sp ≃ Sp ≄ Spaces` | Check true |
| same, inputs | HA proof of 4.8.2.18 | Example 4.8.1.23 (in the unit) / Corollary 1.4.4.5 (nowhere in the README) | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §E0.9 (*catInfty_kappaCompact*, *catInfty_compactlyGenerated*) | GeneralizedCohomology G2.11 | yes, on main, "2.11 Enriched, quasicategorical and monoidal foundations (G2.11)" | yes: `Cat∞` colimits through the marked categorical model and HTT 4.2.4.1; generation by `Δ[0]`/`Δ[1]` by spines, finite cells and filtered unions | not recorded for Layer E0 (C02) |
| §E0.9 (*catInfty_completeSegal*) | GeneralizedCohomology G2.11 | yes, on main | yes: the marked categorical model and its comparison with the core-functor presentation and the Joyal model | Joyal–Tierney's comparison is not there (C01) |
| §E0.9 | BordismFormalGroups F6.5 (as conduit) | yes, on main | yes: the sub-lanes Layer E0 already consumes | — |
| §E5:presentability.7, §E5:presentability.8 | no other roadmap | — | — | internal names resolve to §E0.8, §E5:abstract and §E5:presentability.2 |

- Previous review (same head): no finding to repair; its corrections C01–C03 and notes N01–N03 are rechecked and kept. Its fourth correction (no order against the conflicting draft that also changes this folder) is not kept: the description's shared-folders paragraph states the rule for it (the second to merge is rebased onto the first).
- Source locators checked against the text, 10 distinct: HTT 5.4.1.2, printed p. 419 (HTT line 19800); 5.5.7.11 and proof, pp. 504–505 (lines 23663–23694); 5.5.3.8, p. 468 (line 22012); HA A.7.10–A.7.11, p. 1440 (HA lines 55234–55240); 4.8.1.17 with proof and 4.8.1.18, p. 714 (lines 27197–27219); 4.8.1.23–4.8.1.24, p. 715 (lines 27241–27252); 4.8.2.18, p. 722 (line 27483). Also read: HTT 5.4.2.9 (HTT line 20093), HA Corollary 1.4.4.5 (line 5922), item [83] (line 60019). Each new locator is also given by the consumer's supplier contracts. The seeded sample (§§0.1–0.4) lies in untouched text the change does not affect.
- Library at the pins: Tau Ceti has `SSet.IsCardinalFiltered` (`AlgebraicTopology/SimplicialSet/CardinalFiltered.lean`) and `Cat∞` (`AlgebraicTopology/Quasicategory/CatInfty.lean`); neither library has compact objects of a quasicategory, complete Segal spaces, `FunL` or *PrL* (Mathlib's `CategoryTheory/Presentable` is for ordinary categories), so nothing added duplicates the library.
- Cross-roadmap citations resolved: 3 (table above). No other roadmap on main states the complete Segal presentation, HA 4.8.1.18 or HA 4.8.2.18's module statement; §E5:presentability.2 already cites 4.8.2.18 for the unit of the stable tensor product only, which the new unit refers to rather than restates.
- Record and placement: 57 insertions, 0 deletions; §E0.9 follows §E0.8 and §§E5:presentability.7–.8 follow .6, each before its layer's Examples; no layer removed or retitled, no gap wording, no record line, no list line added. Nothing changes outside the two folders of the pull request.
- Dependency check: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. EnhancedDerivedSheaves already consumes GeneralizedCohomology G2.11 on main, so §E0.9 adds no edge.
- Elaboration of `Suggested.lean` (unchanged by this pull request): exit 0, ten `sorry` warnings and nothing else. The new units have no signature there, like the other units of Layers E0 and E5:presentability; none is statable at the pins. The pull request's text names the three added sections and says nothing else in the folder changes, which the head confirms. The downstream-use check is not run in a review of a change.

Overlap check: read QuasicoherentSheavesOnPrestacks, DerivedInfinityCategories, PresheavesAndCompletions and PresentableInfinityCategories (open), DerivedModuleAlgebra, AnalyticStacks and MotivesAndAlgebraicCyclesPartII (main); the open ∞-category roadmaps also state HTT 5.4.1.2, the presentability of `FunL` and the complete Segal presentation; the owner is EnhancedDerivedSheaves (§§E0.9, E5:presentability.7), which is on main and so earlier than every open roadmap; nothing else shared.

Source independence: 9 passages compared (changed passages only) with 2 sources, HTT and HA: the three statements, the two proof routes, and the HA-sourced clauses of §§E5:presentability.7–.8; none shared beyond forced phrases ("exhibits … as an exponential of D by C", "preserves small colimits separately in each variable"); largest share in the changed passages HA, 8 of 12 locators; contents not compared, no layer being added, removed or reordered.

Research link: the added sections state Lurie's results on compact objects of `Cat∞`, the complete Segal presentation (with Joyal–Tierney 2007), the closed structure of *PrL* and stabilization as `− ⊗ Sp` (HTT 2009, HA 2017); PresentableNCategories builds Stefanich's and Aoki's presentable (∞, n)-categories on them. Rests on both READMEs and on HTT and HA as read.

## Not verifiable

- none

## Source issues

- **Misprint** in HTT at Proposition 5.4.1.2, condition (1), printed p. 419: the source quantifies over every n ≥ 0 but indexes the homotopy set by i; it should use one index for both; affects nothing.
- **Misprint** in HA at the proof of Proposition 4.8.1.17, p. 714: the source concludes from Lemma 4.8.1.16 that the right-adjoint functors from Cᵒᵖ to C form a presentable category; it should say from Cᵒᵖ to D; affects nothing.

## For the human reviewers

- none
