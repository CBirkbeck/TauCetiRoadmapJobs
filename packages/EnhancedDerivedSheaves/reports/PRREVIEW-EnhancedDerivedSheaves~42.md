# Review of EnhancedDerivedSheaves (pull request #5451 at cf1c256)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 57 changed lines since `415a258`. I checked the three added sections (§E0.9, §E5:presentability.7 and §E5:presentability.8) against HTT and HA at every locator they give. I computed each of their Checks, resolved their supplier citations on main, and searched main and the open roadmap pull requests for the same statements. No finding remains: every statement and Check is true, and every locator is right. There are four small corrections: the essential-image half of the complete Segal statement rests on Joyal–Tierney, whom HA only quotes; Layer E0's bookkeeping does not record §E0.9's use of GeneralizedCohomology G2.11; the *Needs:* of §E5:presentability.8 omits the universal property of stabilization; and the description states no order against #1330. There are also three format notes, and nothing is left for a human to decide.

## C01 — The essential-image half of *catInfty_completeSegal* rests on Joyal–Tierney's comparison, which HA states without proof

An implementer looking for a proof that every complete Segal presheaf lies in the image of G finds no locator that leads to one. HA proves only the full faithfulness (Proposition A.7.10, p. 1440). Remark A.7.11 on the same page asserts the essential image and sends the reader to its bibliography item [83], Joyal–Tierney, *Quasi-categories vs Segal spaces* (Contemp. Math. 431, 2007), for the proof. The route of §E0.9 (line 307) says that HA "identifies the essential image … by the comparison of quasicategories with complete Segal spaces to which HA Remark A.7.11 refers", which leaves that comparison unnamed and unowned. The statement is true. The smallest repair is to say in the route that HA proves full faithfulness only, and that the essential-image clause is the ∞-categorical form of the Joyal–Tierney comparison, which this target therefore includes.

## C02 — §E0.9 uses GeneralizedCohomology G2.11, but neither Layer E0's Dependencies nor the supplier table records it

A reader of the layer's bookkeeping cannot see that Layer E0 now depends on GeneralizedCohomology. Both *Needs:* lines of §E0.9 (lines 296 and 309) cite G2.11 for three things: colimits of `Cat∞` as homotopy colimits, generation by `Δ[0]` and `Δ[1]`, and the marked categorical model. On main, G2.11 does state all three. However, the Dependencies of Layer E0 (line 319) name only BordismFormalGroups F6.5, Mathlib, Tau Ceti and DGAInfinity, and the G2.11 row of the supplier table (line 3249) lists only §E5:presentability.5 as its consumer. Two additions would record it, and the rules for a supplier addition allow both: a sentence at the end of the Layer E0 Dependencies paragraph and a new table row for §E0.9.

## C03 — The *Needs:* of §E5:presentability.8 omits the universal property of stabilization, which HA's proof of Proposition 4.8.2.18 rests on

An implementer following the cited source needs an input that no section of the README states. HA proves Proposition 4.8.2.18 (p. 722) from two inputs. The first, Example 4.8.1.23, is stated in the unit. The second is Corollary 1.4.4.5 (p. 157): for presentable C and stable presentable D, composing with `Σ^∞_+ : C → Sp(C)` gives `FunL(Sp(C), D) ≃ FunL(C, D)`. §E5:presentability.2 gives only the adjunction `Σ^∞ ⊣ Ω^∞`. The *Needs:* line (line 1901) also leaves out *stabilization_stable* and *omegaInfinity*. Two clauses use them: "`C ⊗ Sp` is stable", and "a stable C admits an `Sp`-module structure". The repair is to add that corollary as a clause of the unit's statement and to add the two names to its *Needs:*.

## C04 — The description states no order relative to #1330, whose head conflicts with this one in this README

Whoever merges cannot tell from the text which of the two goes first. #1330 is a draft whose README differs from main's throughout. The conflict even includes this roadmap's `Suggested.lean`, which this pull request does not touch. So #1330 has to be rebased on main in any case. One sentence in the merge-order paragraph would state the order, for example: "#1330 is rebased onto main after this pull request merges".

## N01 — §E0.9 writes "anima" (lines 298, 304 and 305), a word used nowhere else in this README, whose Conventions call these objects spaces (`Spaces`); "complete Segal spaces" and "presheaves of discrete spaces" would match.

## N02 — In §E0.9 (line 284, and in the name *catInfty_compactlyGenerated*), "compactly generated" means presentable and `ω`-accessible, whereas the README's *IsCompactlyGenerated* (§E5:presentability.1) is defined only for stable categories, by shifts detecting zero; a clause saying which notion is meant would prevent the confusion.

## N03 — In the complete Segal condition (line 298), `Map(u, X)` applies `Map` to the spine inclusion u itself; writing the source of u (the spine) in its place would read correctly.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result |
| --- | --- | --- | --- |
| §E0.9 *catInfty_kappaCompact*, `C = Δ[0]`, `κ = ω` | filtered colimit `colim C_i` of quasicategories | `Map(Δ[0], colim C_i) = core(colim C_i)` / `colim core(C_i)`: an inverse and its two witnessing 2-simplices lie at one stage | Check true |
| same, discrete `ℕ` | `κ = ω₁`; `κ = ω` | `ℵ₀` nondegenerate simplices `< ω₁`, so `ω₁`-compact / identity has infinite image, factors through no finite subset, so not `ω`-compact | Check true |
| same, nerve of the monoid `ℕ` | `Δ[1]/∂Δ[1]`: one vertex, one nondegenerate loop | nondegenerate n-simplices of `N(ℕ)` are `(ℕ∖0)ⁿ ≠ ∅` / graph inclusion into nerve of its free category is inner anodyne; free category on a loop is `ℕ` | Check true |
| converse, `κ` uncountable versus `ω` | HTT 5.4.1.2, (4) ⇔ (5), p. 419 | README: converse only for uncountable `κ` / HTT: `κ` uncountable assumed; `K(∞) = ∪ K(n)` is `κ`-small only for `κ > ω` | matches |
| *catInfty_compactlyGenerated*, `κ`-accessible for every `κ` | `κ = ω₁`, `κ = ℵ_{ω+1}` | `ω ≪ κ`: `τ₀ⁿ < κ` for `τ₀ < κ`, n finite / HTT 5.4.2.9: `κ`-accessible implies `κ′`-accessible when `κ ≪ κ′` | holds |
| generation by `Δ[1]` | `Δ[0]`, `Δ[2]` | `Δ[0] → Δ[1] → Δ[0]` is a retraction / `Δ[1] ⊔_{Δ[0]} Δ[1] → Δ[2]` inner anodyne | holds |
| *catInfty_completeSegal*, walking isomorphism J | `N(J)` as discrete presheaf | 2 objects, 4 invertible edges: Segal (a nerve) but not complete / `L(N J) ≃ Δ[0]`, `G(Δ[0])` terminal | Check true |
| same, `G(Δ[1])` | levels `[0]`, `[1]` | `core Fun(Δ[0], Δ[1])` = 2 points / `Fun(Δ[1], Δ[1])` = nerve of poset `00 ≤ 01 ≤ 11`, core = 3 points | Check true |
| same, locality maps | spines `Sp[n]`, `N(J) → Δ[0]` | `Sp[n]` finite colimit of representables (`ω`-compact) / `N(J)` countable colimit (`ω₁`-compact); countably many maps | holds |
| same, source of the essential image | HA A.7.10, A.7.11, bibliography [83] | A.7.10 proves full faithfulness (proof pp. 1440–1441) / A.7.11 asserts the image, proof referred to Joyal–Tierney | C01 |
| §E0.9 supplier bookkeeping | *Needs:* lines 296, 309; Dependencies line 319; table line 3249 | G2.11 cited twice / absent from Layer E0 Dependencies; table consumer only §E5:presentability.5 | C02 |
| §E5:presentability.7 *presentableInternalHom*, `C = Spaces` | any presentable D | `FunL(Spaces, D) ≃ D` by evaluation at `∗` / adjunction at `E = Spaces` reduces to the identity of `FunL(C, D)` | Check true |
| same, `C = Δ[0]` | `D = Spaces` | `FunL(Δ[0], Spaces)` = initial objects `≃ ∗` / `Fun(Δ[0], Spaces) ≃ Spaces`; `E ⊗ Δ[0] ≃ Δ[0]` as ⊗ preserves the empty colimit | Check true |
| same, `D = Δ[0]` | any presentable C | `Fun(C, Δ[0]) ≃ Δ[0]` / its unique functor preserves colimits, so `FunL(C, Δ[0]) ≃ Δ[0]` | Check true |
| *presentableInternalHom_adjunction*, `E = Δ[0]` | any C, D | `FunL(Δ[0] ⊗ C, D) = FunL(Δ[0], D) ≃ ∗` / `FunL(Δ[0], FunL(C, D)) ≃ ∗` | holds |
| §E5:presentability.8 `C ⊗ Sp ≃ Sp(C_∗)` | `C = Spaces`, `Δ[0]`, `Set` | `Sp(Spaces_∗) = Sp`; `Sp(Δ[0]) = Δ[0]` / `Set_∗`: `ΩX = ∗`, `Sp(Set_∗) ≃ 0`, agreeing with `τ≤0 Sp = 0` (HA 4.8.2.17) | holds |
| *spectraIdempotent* | `Sp ⊗ Sp` | `Sp(Sp_∗) = Sp(Sp)` / `≃ Sp` through `Ω^∞`, Sp being stable | Check true |
| *spectraModules_equiv_stable* | `Spaces`, `Spaces_∗`, `D(ℤ)` | `∅ ≠ ∗` in Spaces; `Spaces_∗ ⊗ Sp ≃ Sp ≄ Spaces_∗` / `D(ℤ)` stable, so an Sp-module | Check true |
| same, inputs | HA proof of 4.8.2.18 | uses Example 4.8.1.23 (stated in the unit) / and Corollary 1.4.4.5, p. 157 (stated nowhere in the README) | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §E0.9 (*catInfty_kappaCompact*, *catInfty_compactlyGenerated*) | GeneralizedCohomology G2.11 | yes, on main, “2.11 Enriched, quasicategorical and monoidal foundations (G2.11)” | yes: `Cat∞` colimits built in the marked categorical model and compared with the core-functor presentation; `Δ[0]`/`Δ[1]` generation by spines, finite cells and filtered unions | not recorded for Layer E0 (C02) |
| §E0.9 (*catInfty_completeSegal*) | GeneralizedCohomology G2.11 | yes, on main | yes: the marked categorical model and its comparisons with the core-functor presentation and the Joyal model | the Joyal–Tierney comparison is not in G2.11 (C01) |
| §E0.9 (all three units) | BordismFormalGroups F6.5 (as conduit) | yes, on main, §6.5 | yes: F6.5 consumes G2.11's quasicategorical foundations and `Cat∞` colimits | — |
| §E5:presentability.7, §E5:presentability.8 | no other roadmap | — | — | internal names resolve to §E0.8, §E5:abstract.2 and §E5:presentability.2 |

- Previous review (of pull request #5304), its one small correction on finite sets in §E3.5: repaired on main ("For a set I", line 1282; "Let `J ⊆ I` be sets", line 1286). It lies outside this change.
- Source locators checked against the text: all 12 in the changed passages (10 distinct). HTT, author PDF of 9 April 2017: 5.4.1.2, p. 419 (HTT line 19800); 5.5.7.11 and its proof, pp. 504–505 (lines 23663–23694); 5.5.3.8, p. 468 (line 22012). HA: A.7.10–A.7.11, p. 1440 (HA lines 55234–55240); 4.8.1.17 with its proof and 4.8.1.18, p. 714 (lines 27197–27219); 4.8.1.23–4.8.1.24, p. 715 (lines 27241–27252); 4.8.2.18, p. 722 (line 27483). Also read: HTT 5.4.2.9, HA Corollary 1.4.4.5 (line 5922) and HA item [83] (line 60019). Every new locator also appears in the consumer's supplier contracts. The seeded sample (§§0.1–0.4) lies in untouched text that the change does not affect, so it was not re-read against its sources.
- Library declarations opened at the pins: Tau Ceti `SSet.IsCardinalFiltered` (`AlgebraicTopology/SimplicialSet/CardinalFiltered.lean`) and `SSet.catInfty` with `SSet.CatInftyΔ` (`AlgebraicTopology/Quasicategory/CatInfty.lean`). Neither Mathlib nor Tau Ceti at the pins has κ-compact objects of a quasicategory, a complete Segal comparison, `FunL` or *PrL*, so no new statement duplicates the library.
- Cross-roadmap citations resolved: 3 (table above). Consumer uses read in PresentableNCategories: §E0.9 at lines 292, 420, 445, 514, 517, 528, 561 and 1555; §E5:presentability.7 at lines 473, 604 and 1562; §E5:presentability.8 at lines 1044, 1050, 1071 and 1565. Each use is covered by the statements as written: `K^▷` and `Δ[1] × Δ[1]` compact, and `Cat∞` a localization of `Fun(N(Δ)ᵒᵖ, Spaces)` at countably many maps.
- Record and placement: 57 insertions, 0 deletions, no old line changed, no list line added. §E0.9 follows §E0.8, and §§E5:presentability.7–.8 follow .6, each before its layer's Examples. No layer is removed or retitled, there is no gap token, and there is no record line on the new sections. #3923 adds §E5:abstract.6, so no id clashes.
- Dependency check: `depcheck: 29 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged by this pull request): exit 0, ten `sorry` warnings and nothing else. The six declarations suspected of dropped binders keep them in their elaborated types. The new units have no signature in `Suggested.lean`, like the other units of Layers E0 and E5:presentability, and none is statable at the pins. The downstream-use check is not run, since this is a review of the change.

Overlap check: I read QuasicoherentSheavesOnPrestacks and, at #2270, PresentableInfinityCategories, AccessibleInfinityCategories, PresheavesAndCompletions and DerivedInfinityCategories, all open; on main I read DerivedModuleAlgebra, AnalyticStacks and SolidAnalyticRings. Shared with #2270: HTT 5.4.1.2 (AccessibleInfinityCategories), presentability of `Fun^L` (PresentableInfinityCategories §3.1.3) and the complete Segal presentation (its §6.7.1). Their owner is EnhancedDerivedSheaves §§E0.9 and E5:presentability.7: this roadmap is on main, and the roadmaps of #2270 are in no merge order. AnalyticStacks §2.5 treats idempotent algebras of a stable presentably monoidal C, not `Sp` in *PrL*. Nothing else is shared.

Source independence: 10 passages compared (changed passages only) with 2 sources, HTT and HA: the three statements, the two proof routes, the Checks of §E0.9, and the HA-sourced clauses of §§E5:presentability.7–.8. The only shared wording is forced phrasing ("exhibits … as an exponential of D by C", "preserves small colimits separately in each variable", "fully faithful … essential image"). The largest share in the changed passages is HA's, 8 of 12 locators. Contents were not compared, since no layer is added, removed or reordered.

Research link: §§E0.9 and E5:presentability.7–.8 state Lurie's compactness of finite ∞-categories, the complete Segal presentation, the closed structure of *PrL* and stabilization as `− ⊗ Sp` (HTT 2009, HA 2017). PresentableNCategories builds Stefanich's (2020) and Aoki's (2025) presentable (∞, n)-categories on them. This rests on both READMEs' summaries and references.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review (it protects other roadmaps from unreviewed edits) counted, on a rerun, the three changed files of PresentableNCategories as changes outside this folder; but that folder belongs to this same pull request and is reviewed on its own, so nothing outside the pull request's own roadmaps was touched. The first run of the same checks passed.

## Source issues

- **Misprint** in HTT at Proposition 5.4.1.2, condition (1), printed p. 419: the source quantifies over every n ≥ 0 but bounds the homotopy set indexed by i; it should use one index for both; affects nothing.
- **Misprint** in HA at the proof of Proposition 4.8.1.17, p. 714: the source applies Lemma 4.8.1.16 to conclude that the right-adjoint functors from Cᵒᵖ to C form a presentable category; it should say from Cᵒᵖ to D; affects nothing.
- **Misprint** in HA at the paragraph after Proposition 4.8.2.7, p. 718: the source describes the essential image of commutative algebras of LC by the map from A to E ⊗ E being an equivalence; it should be the map from A to E ⊗ A; affects nothing.
- **Misprint** in HA at the proof of Proposition 4.8.2.10, p. 719: the source says the left adjoint of the forgetful functor is tensor product with F; it should be tensor product with A; affects nothing.
- **Misprint** in HA at Proposition 4.8.2.15, p. 721: the source names modules over pointed spaces in the fully faithful embedding; it should be modules over the n-truncated spaces; affects nothing.

## For the human reviewers

- none
