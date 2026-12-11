# Review of MonoidalModelCategories (pull request #5440 at c25c312)
Folder: `TauCetiRoadmap/ModelCategoryTheory/MonoidalModelCategories/`
**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings and both small corrections of the previous review, and the full pass found no false statement, no unsupported citation and no statable headline missing from `Suggested.lean`. There is one small correction (§4.3.3 applies §4.3.1 to modules over a commutative monoid, where the unit axiom that §4.3.1 assumes is not established) and two format notes, none blocking. Three facts are left for the human reviewers: Hovey's book could not be read, an open roadmap family still cites a Part that does not exist for objects this roadmap owns, and GeneralizedCohomology plans part of §5.1.1 for its own Kan–Quillen structure.

## C01 — §4.3.3 obtains algebras over a commutative monoid `R` from §4.3.1 applied to `R`-modules, but §4.3.1 assumes a monoidal model category with its unit axiom, which §4.2.1 gives `R`-modules only when `R` or the unit is cofibrant

An implementer who follows the *Needs:* line of §4.3.3 (§4.2.1, §4.3.1) has to feed `R`-modules under `⊗_R` into §4.3.1, stated for "a combinatorial monoidal model category `V`", which by the Conventions includes the unit axiom. Under the hypotheses of §4.3.3 (the monoid axiom alone) §4.2.1 gives `R`-modules the pushout-product axiom and the monoid axiom; it gives the unit axiom only "if `A` is cofibrant in `V`, or `V` satisfies the monoid axiom and has a cofibrant unit". The statement of §4.3.3 is true and is what Schwede–Shipley, Thm 4.1 (3) and Hovey 1998, Thm 3.1 prove; Hovey's proof makes the same reduction to `A = S` and says in so many words that `A`-modules satisfy the conditions of the base except the unit half of the definition (Hovey1998 line 553), which the construction does not use.

One sentence repairs it, in §4.3.3 or at the end of the proof route of §4.3.1: the route of §4.3.1 uses the pushout-product axiom and the monoid axiom but not the unit axiom, so it applies to `R`-modules under `⊗_R` by the second part of §4.2.1.

## N01 — The "From Tau Ceti" contract could also name `CategoryTheory.Mod.monoidalClosed`

§4.2.1 concludes that `A`-modules form a monoidal model category, which by the Conventions is closed. The pinned Tau Ceti has that closedness (`TauCeti/CategoryTheory/Monoidal/Mod/Closed.lean`, for a braided closed monoidal category with equalizers and the coequalizer hypotheses of `Mod.monoidalCategory`); the contract lists only `Mod.monoidalCategory` and `Mod.symmetricCategory`.

## N02 — Schwede–Shipley II is "cited by locator only" although an open copy exists

The paper is arXiv:math/0209342; in the journal version posted there, Def. 3.6 (pp. 303–304) is the weak monoidal Quillen pair exactly as §2.1.3 states it (lax monoidal right adjoint, comonoidal maps weak equivalences on cofibrant objects, the unit condition on a cofibrant replacement). The reference entry could give the arXiv link.

## Previous findings

- R01 of the review at `73d024a` (Part AccessibleLimits §5.2.2 cited for local presentability): repaired. The six *Needs:* lines and the contract now read "Part AccessibleLimits §5.1.3, §6.1.1, §7.1.1, §7.1.3", and the proof routes of §4.2.1 and §4.3.1 say why the monads are accessible ("The monads `A ⊗ −`, `− ⊗ A` and `A ⊗ − ⊗ B` … are left adjoints"; "the free monoid monad `X ↦ ∐ₙ X^{⊗n}` preserves filtered colimits"). On main the four sections state what is used.
- R02 (closed module structure statable but absent): repaired. `exists_monoidalLeftAction_localization` states it in the existential form of `exists_monoidalCategory_localization`, with the four closedness instances, and §3.2.1 names it; the module docstring keeps only the coherence and the enrichment as not statable.
- C01 (description did not say the folder is a new roadmap): repaired. The description lists "Part MonoidalModelCategories (`ModelCategoryTheory/MonoidalModelCategories`), approved in #4665" and the three differences from that folder, each of which the head shows.
- C02 (overview dropped "accessible"): repaired. The overview reads "of an accessible simplicial model category".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 (HTT Def. A.3.1.1; Conventions) | product of sets: `(∅→∗)□(∅→∗)`, `(∅→∗)□(2→∗)`; constant-in-first-variable bifunctor | `∅→∗`; fold `2→1`; every `□` an iso while `F(∗,−)` sends `∅→∗` to `2→1` | Checks true; initial-object condition independent | none |
| §2.1 (Hovey 1998 text after Def. 1.2; HTT A.3.1.2; SS II Def. 3.6) | surjective–injective sets | `i□j` surjective (hit through `A×Y→B×Y`); `∅→∗` not surjective; `Q𝟙=∅`, unit axiom only at `X=∅` | true; sources match | N02 |
| §2.2 (HA Notation 4.1.8.10) | `(Set, ⊔)` as control | pushout of `X⊔Y' ← X⊔Y → X'⊔Y` is `X'⊔Y'`: every `□` an iso, no unit | README's added hypotheses needed | none |
| §2.3, `exists_monoidalCategory_localization` | sets inj–surj; `k`-modules trivial | localization at all maps trivial; `Ho = V`, `T ≅ ⊗` | true | none |
| §2.3 Check `ℤ/2` | `(ℤ →2 ℤ) → ℤ/2` tensored with `ℤ/2` | `(ℤ/2 →0 ℤ/2)`: cohomology in two degrees vs one | not a quasi-iso | none |
| §3.1 (HTT A.3.1.5; Checks) | fold `⋔ p`, `p : 2→1` inj–surj; `Over k` | diagonal `2→4` not surjective; `Hom ≅ Hom(k, M(X,Y)) ∋ 0` but no map `(k,𝟙)→(0,0)` | Checks true | none |
| §3.2, `exists_monoidalLeftAction_localization` | `V = M = k`-modules trivial; sets inj–surj | `DV = V`, `T ≅ ⊗ ≅ A`, action closed; all localizations trivial | true; not closed by one tactic | none |
| §3.3 (HTT para. after A.3.1.8, A.3.1.9, A.3.1.10) | sets, `K = 2` | from `G` enriched: `F(X⊔X) → FX⊔FX`; HTT's `β` runs the other way and uses `Map(X,GY) → Map(FX,FGY)` | README direction correct | none |
| §4.1 (SS arXiv Def. 2.2, Lemma 2.3; HA 4.1.8.11), `MonoidAxiom` | smallest class `S` vs `∃ W`; all objects cofibrant | `S ⊆ W ⊆` w.e.; `X ⊗ f` trivial cofibration | equivalent; true | none |
| §4.2.1, `exists_isMonoidalModelCategory_mod` (Hovey 1998 Prop. 2.8) | generators `A⊗i`; `A` cofibrant; unit cofibrant; `A = 𝟙` | `(A⊗i)□_A(A⊗j) = A⊗(i□j)`; `(A⊗Q𝟙)⊗_A M ≅ Q𝟙⊗M`, `M` cofibrant in `V`; `A = A⊗𝟙` cofibrant module | true; instance is `Mod.monoidalCategory` by `rfl`, unit carrier `A` by `rfl` | N01 |
| §4.2.2–§4.2.4 (HA 4.3.3.15, 4.3.3.16; HKRS 2.2.3) | monad preserving colimits; HKRS Thm 2.2.1 (1)–(3) | pushout of `T(j)` computed in `M`, a trivial cofibration; `ε_N`, `Qf`, `Cyl(𝟙)⊙QN` are (1), (2), (3) | matches | none |
| §4.3.1 (HA 4.1.8.3; Hovey 1998 Thms 3.1, 3.3), last assertion | source `X` cofibrant, `i` cofibration, unit not cofibrant | `n`-th step: pushout of `X ⊗ (i□…□i) ⊗ …`, cofibration since `X` cofibrant; no use of the unit | true without cofibrant unit, as Hovey 3.3 | none |
| §4.3.3 through §4.3.1 | `R`-modules, monoid axiom only | §4.2.1: pushout-product and monoid axiom; unit axiom only if `R` or `𝟙` cofibrant | statement true, route needs one sentence | C01 |
| §4.4 (HA Lemma 4.1.8.13) | hypotheses (A), (B) | every object cofibrant, or symmetric + monoid axiom + left proper + cofibrations generated between cofibrants | matches | none |
| §4.5 (HA Def. 4.5.4.2, Prop. 4.5.4.6; Checks) | sets, `f` injective non-surjective; `𝔽₂` disk `⟨x, dx⟩` | `(y,y)` outside the image, fixed by the transposition; `d(x²)=0`, `d(x·dx)=(dx)²`, `[x²]≠0` | Checks true | none |
| §5.1, `isMonoidalModelCategory_sSet`, `isCofibrant_and_monoidAxiom_sSet` (HTT A.3.1.4, A.3.1.7) | monos, Kan fibrations | `hcof`, `hfib` fix the structure; mono □ anodyne anodyne (Mathlib); `X×f` trivial cofibration | true | none |
| §5.2 (HTT A.2.9.21, A.2.9.28, A.2.9.30, A.2.9.31; Riehl Cor. 5.11, Ex. 5.12, Cor. 9.3 (ii)) | constant `cX`; constant weight at the point | latching maps identities in degrees `≥ 1`, realization `X`; latching at `[1]` the fold `Δ[0]⊔Δ[0]→Δ[0]` | Checks true; sources match | none |
| Overview headlines 1–4 vs layers | each clause | §2.3.1, §3.2.1; §4.2.1, §4.3.1; §4.5.3; §5.1.1, §5.2.2 ("accessible"), §5.2.4 | same hypotheses | none |

Supplier citations of the sections (the roadmap is new, so every section counts as changed):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1.1 | ModelCategories §2.4.1 | yes, main | yes | left Quillen bifunctor with the initial-object condition |
| §1.1.2 | WeakFactorizationSystems §1.2.1 | yes, main | yes | generators suffice for pushout-products |
| §1.1.3 | ModelCategories §1.3.1 | yes, main | yes | left derived bifunctor on cofibrant pairs |
| §1.1.3 | ModelCategories §2.1.3 | yes, main | yes | derived adjunction |
| §1.1.3 | ModelCategories §2.4.1 | yes, main | yes | left Quillen bifunctor with the initial-object condition |
| §2.1.2 | ModelCategories §1.1.1 | yes, main | yes | K. Brown's lemma |
| §2.1.2 | ModelCategories §2.4.1 | yes, main | yes | left Quillen bifunctor with the initial-object condition |
| §2.1.3 | ModelCategories §2.1.1 | yes, main | yes | Quillen adjunctions |
| §3.1.1 | KanQuillen §1.2.1 | yes, this pull request | yes | `SSet.modelCategoryKanQuillen`, monomorphisms as cofibrations |
| §3.1.1 | EnrichedCategories §4.2.1 | yes, this pull request | yes | closed actions = tensored and cotensored `V`-categories |
| §3.1.2 | ModelCategories §2.1.2 | yes, main | yes | composites, `Over`, `Under` |
| §3.1.2 | ModelCategories §6.1.1 | yes, main | yes | products |
| §3.2.1 | EnrichedCategories §4.2.1 | yes, this pull request | yes | closed actions = tensored and cotensored `V`-categories |
| §3.2.2 | ModelCategories §1.1.1 | yes, main | yes | K. Brown's lemma |
| §3.2.2 | ModelCategories §1.1.4 | yes, main | yes | weak equivalences are the maps inverted by the localization |
| §3.3.1 | EnrichedCategories §1.3.1 | yes, this pull request | yes | `V`-adjunctions |
| §3.3.1 | EnrichedCategories §2.2.1 | yes, this pull request | yes | `V`-adjunctions as `V`-natural hom isomorphisms |
| §3.3.1 | EnrichedCategories §4.2.1 | yes, this pull request | yes | closed actions = tensored and cotensored `V`-categories |
| §3.3.1 | EnrichedCategories §4.2.2 | yes, this pull request | yes | comparison maps `K ⊙ F X ⟶ F(K ⊙ X)` of a `V`-functor |
| §3.3.2 | ModelCategories §2.2.1 | yes, main | yes | Quillen equivalences |
| §4.1.1 | ModelCategories §4.1.1 | yes, main | yes | combinatorial, accessible (both locally presentable) |
| §4.1.3 | ModelCategories §3.2.5 | yes, main | yes | gluing lemma, all legs cofibrations |
| §4.2.1 | ModelCategories §5.1.3 | yes, main | yes | right induction, combinatorial when the target is locally presentable |
| §4.2.1 | AccessibleLimits §5.1.3 | yes, main | yes | forgetful functor of algebras creates limits |
| §4.2.1 | AccessibleLimits §6.1.1 | yes, main | yes | algebras for an accessible monad are accessible |
| §4.2.1 | AccessibleLimits §7.1.1 | yes, main | yes | locally presentable base is complete |
| §4.2.1 | AccessibleLimits §7.1.3 | yes, main | yes | complete accessible is cocomplete |
| §4.2.2 | ModelCategories §5.1.3 | yes, main | yes | right induction, combinatorial when the target is locally presentable |
| §4.2.2 | AccessibleLimits §5.1.3 | yes, main | yes | forgetful functor of algebras creates limits |
| §4.2.2 | AccessibleLimits §6.1.1 | yes, main | yes | algebras for an accessible monad are accessible |
| §4.2.2 | AccessibleLimits §7.1.1 | yes, main | yes | locally presentable base is complete |
| §4.2.2 | AccessibleLimits §7.1.3 | yes, main | yes | complete accessible is cocomplete |
| §4.2.3 | ModelCategories §5.1.3 | yes, main | yes | right induction, combinatorial when the target is locally presentable |
| §4.2.3 | AccessibleLimits §5.1.3 | yes, main | yes | forgetful functor of algebras creates limits |
| §4.2.3 | AccessibleLimits §6.1.1 | yes, main | yes | algebras for an accessible monad are accessible |
| §4.2.3 | AccessibleLimits §7.1.1 | yes, main | yes | locally presentable base is complete |
| §4.2.3 | AccessibleLimits §7.1.3 | yes, main | yes | complete accessible is cocomplete |
| §4.2.4 | ModelCategories §1.1.1 | yes, main | yes | K. Brown's lemma |
| §4.2.4 | ModelCategories §5.2.1 | yes, main | yes | cylinder criterion, three hypotheses, `K` locally presentable |
| §4.2.4 | AccessibleLimits §5.1.3 | yes, main | yes | forgetful functor of algebras creates limits |
| §4.2.4 | AccessibleLimits §6.1.1 | yes, main | yes | algebras for an accessible monad are accessible |
| §4.2.4 | AccessibleLimits §7.1.1 | yes, main | yes | locally presentable base is complete |
| §4.2.4 | AccessibleLimits §7.1.3 | yes, main | yes | complete accessible is cocomplete |
| §4.3.1 | ModelCategories §4.1.1 | yes, main | yes | combinatorial, accessible (both locally presentable) |
| §4.3.1 | ModelCategories §5.1.3 | yes, main | yes | right induction, combinatorial when the target is locally presentable |
| §4.3.1 | AccessibleLimits §5.1.3 | yes, main | yes | forgetful functor of algebras creates limits |
| §4.3.1 | AccessibleLimits §6.1.1 | yes, main | yes | algebras for an accessible monad are accessible |
| §4.3.1 | AccessibleLimits §7.1.1 | yes, main | yes | locally presentable base is complete |
| §4.3.1 | AccessibleLimits §7.1.3 | yes, main | yes | complete accessible is cocomplete |
| §4.3.2 | ModelCategories §3.3.1 | yes, main | yes | properness |
| §4.3.3 | ModelCategories §2.2.1 | yes, main | yes | Quillen equivalences |
| §4.4.1 | ModelCategories §3.1.4 | yes, main | yes | homotopy colimits through a Quillen `colim` |
| §4.4.1 | ModelCategories §6.1.2 | yes, main | yes | projective and injective structures, accessible `M` |
| §4.4.1 | ModelCategories §6.2.2 | yes, main | yes | `Lcolim` for accessible `M` |
| §4.5.1 | ModelCategories §6.1.2 | yes, main | yes | projective and injective structures, accessible `M` |
| §4.5.2 | ModelCategories §6.1.3 | yes, main | yes | generators `D(d, −) · i` |
| §4.5.3 | ModelCategories §5.1.3 | yes, main | yes | right induction, combinatorial when the target is locally presentable |
| §4.5.3 | AccessibleLimits §5.1.3 | yes, main | yes | forgetful functor of algebras creates limits |
| §4.5.3 | AccessibleLimits §6.1.1 | yes, main | yes | algebras for an accessible monad are accessible |
| §4.5.3 | AccessibleLimits §7.1.1 | yes, main | yes | locally presentable base is complete |
| §4.5.3 | AccessibleLimits §7.1.3 | yes, main | yes | complete accessible is cocomplete |
| §5.1.1 | KanQuillen §1.2.1 | yes, this pull request | yes | `SSet.modelCategoryKanQuillen`, monomorphisms as cofibrations |
| §5.1.1 | KanQuillen §1.2.2 | yes, this pull request | yes | combinatorial, every object cofibrant |
| §5.1.1 | KanQuillen §2.3.2 | yes, this pull request | yes | fibrations = Kan fibrations, trivial cofibrations = anodyne |
| §5.1.1 | KanQuillen §3.3.2 | yes, this pull request | yes | filtered colimits |
| §5.1.2 | KanQuillen §1.3.2 | yes, this pull request | yes | `π₀` and weak homotopy equivalences |
| §5.1.3 | ModelCategories §3.3.1 | yes, main | yes | properness |
| §5.1.3 | ModelCategories §3.3.5 | yes, main | yes | gluing lemma, one leg |
| §5.1.3 | KanQuillen §2.3.2 | yes, this pull request | yes | fibrations = Kan fibrations, trivial cofibrations = anodyne |
| §5.1.4 | ModelCategories §1.1.4 | yes, main | yes | weak equivalences are the maps inverted by the localization |
| §5.2.1 | ReedyCategories §4.1.3 | yes, this pull request | yes | Reedy model structure |
| §5.2.1 | ReedyCategories §4.2.1 | yes, this pull request | yes | functor tensor product is Leibniz, case (ii) |
| §5.2.1 | ModelCategories §2.4.1 | yes, main | yes | left Quillen bifunctor with the initial-object condition |
| §5.2.2 | ModelCategories §1.1.1 | yes, main | yes | K. Brown's lemma |
| §5.2.2 | ModelCategories §2.4.1 | yes, main | yes | left Quillen bifunctor with the initial-object condition |
| §5.2.2 | ModelCategories §3.1.4 | yes, main | yes | homotopy colimits through a Quillen `colim` |
| §5.2.2 | ModelCategories §6.1.2 | yes, main | yes | projective and injective structures, accessible `M` |
| §5.2.2 | ModelCategories §6.2.2 | yes, main | yes | `Lcolim` for accessible `M` |
| §5.2.2 | ModelCategories §6.2.6 | yes, main | yes | functor tensor product, projective × injective, accessible |
| §5.2.2 | ReedyCategories §4.1.4 | yes, this pull request | yes | Reedy cofibrations are levelwise; projective case |
| §5.2.2 | ReedyCategories §4.2.1 | yes, this pull request | yes | functor tensor product is Leibniz, case (ii) |
| §5.2.3 | KanQuillen §1.4.3 | yes, this pull request | yes | diagonal of levelwise equivalences |
| §5.2.3 | ReedyCategories §4.2.3 | yes, this pull request | yes | Reedy = injective for simplicial objects of presheaves |
| §5.2.4 | ReedyCategories §5.2.2 | yes, this pull request | yes | under `(D→)`, injective Reedy left maps are levelwise in `L` |
| §5.2.4 | ReedyCategories §6.1.3 | yes, this pull request | yes | projective and injective Reedy structures |
| §5.2.4 | ReedyCategories §6.1.4 | yes, this pull request | yes | identity left Quillen from projective to projective Reedy |
| §5.2.4 | ReedyCategories §6.2.3 | yes, this pull request | yes | injective weight, projective Reedy cofibrant diagrams |
| §5.2.4 | ModelCategories §1.1.1 | yes, main | yes | K. Brown's lemma |
| §5.2.4 | ModelCategories §2.4.1 | yes, main | yes | left Quillen bifunctor with the initial-object condition |
| §5.2.4 | ModelCategories §3.1.4 | yes, main | yes | homotopy colimits through a Quillen `colim` |
| §5.2.4 | ModelCategories §6.1.2 | yes, main | yes | projective and injective structures, accessible `M` |
| §5.2.4 | ModelCategories §6.2.2 | yes, main | yes | `Lcolim` for accessible `M` |
| §5.2.4 | ModelCategories §6.2.6 | yes, main | yes | functor tensor product, projective × injective, accessible |
| Scope and ownership | GeneralizedCohomology §G2.1, §G2.4, §G2.11 | yes, main | yes | Kan–Quillen base; ring-spectrum transfers; excellence properties and the HTT Prop. A.3.1.10 criterion |
| Scope and ownership | KanQuillen §6.1.1 | yes, this pull request | yes | the two Kan–Quillen structures have the same weak equivalences |

- Downstream use: Hovey Thm 4.3.2 (§2.3.1; overview headline 1), 6 clauses: monoidal model `V` → §2.1.1 `IsMonoidalModelCategory`; closedness → instances `(tensorLeft X).IsLeftAdjoint`, `(tensorRight X).IsLeftAdjoint`; localization → Mathlib `Functor.IsLocalization`; derived tensor → §1.1.3, Part ModelCategories §1.3.1, Mathlib `Functor.IsLeftDerivedFunctor₂`; monoidal structure and unit → `exists_monoidalCategory_localization`; closedness of the result → §1.1.3.
- Downstream use: `Ho(M)` a closed module over `Ho(V)` (§3.2.1; headline 1), 5 clauses: `V`-model `M` → `IsModelCategoryOver`; derived action → `hasLeftDerivedFunctor₂_action`; monoidal structure on `Ho(V)` → §2.3.1; module structure and its closedness → `exists_monoidalLeftAction_localization`; enrichment for symmetric `V` → EnrichedCategories §4.2.1 (named in the docstring as not statable).
- Downstream use: Schwede–Shipley Thm 4.1 (1)–(3), Hovey 1998 Prop. 2.8 (§4.2.1, §4.3.1; headline 2), 8 clauses: combinatorial → `IsCombinatorialModel`, Part ModelCategories §4.1.1; monoidal model → §2.1.1; monoid axiom → `MonoidAxiom`; `Mod V A`, `Mon V` → Mathlib; `⊗_A` → Tau Ceti `Mod.monoidalCategory`; right induction → Part ModelCategories §5.1.3; local presentability → Part AccessibleLimits §5.1.3, §6.1.1, §7.1.1, §7.1.3; acyclicity → §4.1.1.
- Source locators read against the text this round: 12 of HTT, 9 of Higher Algebra, 6 of Hovey 1998, 5 of Schwede–Shipley (arXiv v1, numbering as the README maps it), 3 of Riehl, 1 of HKRS (with Thm 2.2.1), 1 of Schwede–Shipley II.
- Library declarations opened at the pins: Tau Ceti `Mod.monoidalCategory` (`CategoryTheory/Monoidal/Mod/Tensor.lean`), `Mod.symmetricCategory` (`Symmetric.lean`), `Mod.monoidalClosed` (`Closed.lean`), `SimplicialObject.diag` (`AlgebraicTopology/SimplicialObject/Bisimplicial.lean`); Mathlib `Functor.LeftLinear`, `MonoidalLeftAction.curriedAction`, `ParametrizedAdjunction.hasLiftingProperty_iff`, `llp_rlp_of_hasSmallObjectArgument`, `SSet.anodyneExtensions_pushoutObjObjι`, `SSet.fibration_pullbackObjObjπ`. Neither library states a monoidal model category, a left Quillen bifunctor or the monoid axiom.
- Cross-roadmap citations resolved: the 93 rows above and the two of the scope section, each section opened on main or at this head; GeneralizedCohomology §G2.11 reads the same on main and at the head of its open revision.
- Elaboration: `lake env lean` on `Suggested.lean` gives `sorry` as the only warning (12 theorems); the elaborated types of all declarations keep every `Category`, `ModelCategory`, `MonoidalCategory` and closedness binder; no `set_option`, no sorry'd data; on a copy of the file no theorem closes with `simp`, `infer_instance`, `rfl` or `trivial`.
- Automatic checks: all passed (the bare `import Mathlib` is a note, not a remark). Dependency check: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`, no UPWARD or CYCLE line. No change outside the pull request's own folders.
- Overlap check: read ModelCategories, WeakFactorizationSystems, ModelCategoryTheory (index), AccessibleLimits, GeneralizedCohomology (main and its open revision); InfinityCategoryFoundations, Straightening, AdjunctionsAndLocalizations, CartesianFibrations (open). Left Quillen bifunctors and the gluing lemmas: owner Part ModelCategories, cited. Monoidal, enriched and simplicial model categories: owned here (Part ModelCategories names this Part for them; the open revision of InfinityCategoryFoundations and CartesianFibrations cites §1.1.1, §2.1.1, §3.1.1, §5.1.1 here). Kan–Quillen monoidal axiom and filtered colimits: GeneralizedCohomology §G2.11 for its structure, §5.1.1 here, related through Part KanQuillen §6.1.1 as "Scope and ownership" says. Ring-spectrum transfers: GeneralizedCohomology §G2.4, general form here.
- Source independence: 37 passages compared with 7 sources (HTT, Higher Algebra, Hovey 1998, Schwede–Shipley, Schwede–Shipley II, HKRS, Riehl), none shared beyond what the mathematics forces; largest share Hovey, *Model Categories*, about 25 of 86 locators, text not readable; contents compared only through the numbering the README cites (§4.1–§4.3): Layers 1–3 each draw on both §4.2 and §4.3, Layers 4–5 on other sources, and the order of Layers 1–3 is forced by §2.1.1 → §1.1.1 and §3.1.2, §3.2.1 → §2.1.3, §2.3.1: independent as far as checked.
- Research link: Layer 4 states the model structures of Schwede–Shipley (2000), Hovey (1998) and Lurie, Higher Algebra (2017) §4.1.8, §4.5.4, the inputs to rectification of algebras; §4.2.4 is Hess–Kędziorek–Riehl–Shipley (2017), Thm 2.2.3; §5.2.4 extends Riehl (2017), Cor. 9.3. Rests on the sources read and the README.

## Not verifiable

- Hovey, *Model Categories* (1999): no legal copy; its locators (§4.1–§4.3, about 25) were not checked against the text.
- Schwede–Shipley, journal numbering (Def. 3.3, Lemma 3.5, Thms 4.1, 4.3): the journal text is paywalled; the arXiv v1 statements were read and match the mapping the README gives.
- HKRS: the arXiv version (v2) was read; the journal's pagination was not checked.

Automatic checks set aside as false positives: the lead that fifteen declarations lost a section binder (their elaborated types keep every instance); two phantom declarations read from the words "whose" and "holds," at the start of docstring lines; the lead that `IsLeftQuillenBifunctor.cofibration_map` is found nowhere (this `Suggested.lean` declares it).

## Source issues

- **Error** in HTT at §A.3.1, the paragraph after Rem. A.3.1.8, p. 854: the source says the comparison `S⊗FX → F(S⊗X)` is built through a map `Map(X, GY) → Map(FX, FGY)`; it should use only the enrichment of `G`, which gives a comparison `F(S⊗X) → S⊗FX`; affects a stated result.
- **Error** in Higher Algebra at Notation 4.1.8.10, p. 495: the source says the pushout product makes arrows of any monoidal category with pushouts monoidal; it should assume `⊗` preserves pushouts and initial objects in each variable (for `(Set, ⊔)` every pushout product is invertible, so there is no unit); affects a stated result.
- **Misprint** in HKRS at the proof of Thm 2.2.3, arXiv v2 p. 9: the source says the cylinder object proves condition (2) of Thm 2.2.1, with only (1) holding by hypothesis; it should be condition (3), with (1) and (2) holding by hypothesis (Terminology 2.2.2); affects nothing.

## For the human reviewers

- Not tested: Hovey, *Model Categories* (1999) carries the largest share of the locators (about 25 of 86) and could not be read legally; wording and arrangement were not compared with its text.
- InfinityCategoryTheory (#2270, open) still cites "ModelCategoryTheory, Part SimplicialCategories" §1.2–§1.3 for monoidal and simplicial model categories (CartesianFibrations README lines 228, 1043); that Part is neither on main nor open, and Layers 2, 3 and 5 here state those objects.
- GeneralizedCohomology §G2.11 (main) plans the monoidal model axiom and filtered-colimit stability for its Kan–Quillen structure; §5.1.1 states them for every model structure with those cofibrations and fibrations; "Scope and ownership" explains why both are kept.
