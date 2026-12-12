<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31824#issuecomment-7648300450 -->
Review (claude) of 5078658

Verdict: needs_changes

**Source independence:** about 165 passages compared with 1 source (Kerodon) this round, and the whole README and Lean file compared mechanically with 3 (Kerodon, HTT, Cisinski–Nguyen), none copied (longest shared run 16 words, a forced "if and only if" statement); largest share Kerodon, 549 of about 574 locators; contents compared with Kerodon chapter 7: parallel to its subsections inside most layers, not one to one at the level of layers, the common order forced by the *Needs:* lines listed above.

**Research link:** the headline targets are the limit, cofinality and Kan extension theory of Lurie's *Higher Topos Theory* (2009) and *Kerodon*, prerequisites of presentable ∞-categories and of descent in ∞-topoi; Layer 13 is the functorial straightening of Cisinski and Nguyen (2022, Thm 8.16). This rests on the README's sources and its Scope section.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Being a strongly universal colimit diagram does not depend only on `F̄|K`; it does so only among colimit diagrams

   An implementer reading the last clause of the definition in §12.2.1 (lines 2617–2619 of `packages/LimitsColimitsAndKanExtensions/README.md`) would take it as an API fact to prove: "`F̄` is a strongly universal colimit diagram if it is an effective descent diagram for `ev₁`; this holds if and only if a natural transformation `γ : G → F̄` is cartesian exactly when `γ|K` is cartesian and `G` is a colimit diagram, and depends only on `F̄|K`". As stated, for an arbitrary `F̄ : K▷ → C`, the last clause is false. Take `C = 𝒮` and `K = ∅`, so that `F̄` is an object `X` and `F̄|K` is the empty diagram for every `X`. The restriction `Fun^{ACart}_{/C}(K▷, Fun(Δ[1], C)) → Fun^{ACart}_{/C}(∅, Fun(Δ[1], C))` is `𝒮 ×⃗_𝒮 {X} ≃ 𝒮_{/X} → Δ[0]`, an equivalence exactly when `𝒮_{/X} ≃ Fun(X, 𝒮)` is contractible, that is when `X = ∅`. So `X = ∅` is a strongly universal colimit diagram and `X = Δ[0]` is not, with the same restriction to `K`. The criterion in the same sentence gives the same answer: for `F̄ = Δ[0]` and `G = Δ[0]` the transformation `id` is cartesian and `G` is not initial.

   The source says something narrower (Kerodon, Def. 7.7.2.15, tag 05TT, which the label cites; Kerodon line 66789): for a diagram `F : K → C`, whether a chosen colimit diagram extending `F` is strongly universal does not depend on the choice, because the property is invariant under isomorphism of `F̄` (Rem. 7.7.2.6) and colimit diagrams extending `F` are isomorphic. The smallest change is to restrict the clause: "…, and, for colimit diagrams `F̄`, depends only on `F̄|K`". On the instance above the repaired clause no longer compares `∅` with `Δ[0]`, the second not being a colimit diagram of the empty diagram.

**Summary.** All eight remarks of the first review are repaired, and the repaired §12.2.2 now agrees with Kerodon, Cor. 7.7.2.30, on the instances I recomputed. One finding blocks: a clause of §12.2.1 says that being a strongly universal colimit diagram depends only on the restriction `F̄|K`, which is false for an arbitrary `F̄ : K▷ → C` (the empty diagram in `𝒮` has two extensions that differ). `Suggested.lean` elaborates with `sorry` as its only warning, none of its thirteen theorems is padding, the fifteen sampled sections agree with their sources apart from that clause, and every supplier section cited exists at the supplier's head. There are two small corrections and one format note, none blocking.

## C01 — §8.2.2 points to a §13.2.3 that does not exist

The sentence "Its refinement to an equivalence of ∞-categories is §13.2.3" (line 1844) sends the reader to a label the README does not have: §13.2 has only §13.2.1 and §13.2.2. The refinement of `hFun(C, 𝒮) ≃ hLFib(C)` to `Fun(A, 𝒮) ≃ LFib(𝒜)` is stated in §13.3.1, which cites the same theorem of Kerodon (Thm 7.4.2.4). Write §13.3.1.

## C02 — The manifest lists four sections under works those sections do not cite

In `packages/LimitsColimitsAndKanExtensions/sources.toml` the `cited_for` list of HTT names §4.3.2, §9.2.5 and §13.4.2, and that of Kerodon names §13.4.2. None of these labels cites the work: §4.3.2 and §9.2.5 carry only Kerodon locators, and §13.4.2 is marked "no locator". A reader checking the HTT locators against those sections finds nothing. Remove the four entries (every other entry of the four lists matches a label that cites the work; I compared all 148 labels).

## N01 — A pointer to this roadmap's §8.1.5 reads as a section of Part Straightening

In the route of §10.1.4 (line 2240), "the core criteria by Part Straightening §3.1.2 and §8.1.5" puts this roadmap's own §8.1.5 after a Part's name; "by §8.1.5 and Part Straightening §3.1.2" would not be misread.

## The first review's remarks, one by one

- **F01 (P2), repaired.** §12.2.2 now reads "For `C` with pullbacks and a natural transformation `β : F̄′ → F̄` of diagrams `K▷ → C`, the source `F̄′` is a weak colimit diagram if and only if, for every cartesian natural transformation `G → F̄` of diagrams `K▷ → C`, restriction `Hom_{Fun(K▷, C)_{/F̄}}(F̄′, G) → Hom_{Fun(K, C)_{/F̄|K}}(F̄′|K, G|K)` is a homotopy equivalence." This is Kerodon, Cor. 7.7.2.30 (Kerodon line 66961). The route and the *Needs:* line gained §12.1.1 and Part InfinityCategoryFoundations §10.3.9, the first review's instance is a Check, and the route of §12.2.3 now fixes `F̄′` and applies the criterion to it.
- **C01, repaired.** "Mathlib `SSet.Quasicategory`, `CategoryTheory.ihom`, `CategoryTheory.MonoidalClosed.curry`" (§1.1.1), and likewise in §4.1.1, §13.1.2 and "From Mathlib"; the old name occurs nowhere in the README or the Lean file.
- **C02, repaired.** Route of §6.2.3: "equivalent to the relative join of `G` (Part CartesianFibrations §3.2.15, with §3.2.12)".
- **C03, repaired.** The contracts now list Part InfinityCategoryFoundations §1.0.10, §8.3.3, §11.3.8, Part CartesianFibrations §3.2.12, §3.2.15, Part Straightening §6.1.1 and AdjointFunctorsAndLocalizations §8.1.4, each with the supplier's own subject.
- **C04, repaired.** Overview: "a map into an ∞-category is final exactly when restriction along it carries colimit diagrams to colimit diagrams".
- **N01, repaired.** "`CategoryTheory.Bicategory.IsLeftAdjoint`" in the contract line of AdjointFunctorsAndLocalizations §2.2.1.
- **N02, repaired.** Route of §10.3.1 (b): "follows from the characterization in §10.2.2 of categorical colimit diagrams by the categorical limit diagrams `C ↦ Fun(F̄(C), D)`".
- **N03, repaired.** Scope: "It is the InfinityCategoryTheory family's Part on limits and Kan extensions; the roadmap LimitsAndKanExtensions of the HTT-based family, below, is a different text."

The repaired patterns were looked for in the rest of the package: no other statement about weak colimit or descent diagrams confuses source and target; no other library name fails at the pins (below); the one other dangling pointer is C01 above. No maintainer note was left for this review.

## The review, step by step

**Principles.** No route-specific shortcut, no re-planned roadmap of main, no upward or cyclic supply, no algorithm, no sorried data, no `set_option`, no machine path, no pull-request number. `additions.json` is `{"additions": []}` and the text has no gap wording. The README does not say that it follows a source.

**Sources.** The author flags no locator as unverified. For the fifteen sampled sections I read each cited statement of Kerodon beside the README: §1.2 (Def. 7.1.1.14, Var. 7.1.1.15, Rem. 7.1.1.16, Def. 7.1.1.17, Prop. 7.1.1.18), §1.3 (Def. 7.1.2.1 to Prop. 7.1.2.16, Ex. 7.1.2.17, Var. 7.1.2.18), §3.3 (Prop. 7.1.7.1 to Prop. 7.1.7.18), §4.2 (Prop. 7.1.9.1, Lemma 7.1.9.2, Cor. 7.1.9.5, Rem. 7.1.9.6, Prop. 7.1.9.8, 7.1.9.9, Cor. 7.1.9.10), §5.3 (Thm 7.2.3.1, Rem. 7.2.3.2, Cor. 7.2.3.4 to 7.2.3.14), §6.2 (Def. 7.3.2.1 to Cor. 7.3.2.14), §6.6 (Prop. 7.3.6.1 to Cor. 7.3.6.15), §8.1 (Prop. 7.4.1.1 to Rem. 7.4.1.25), §9.2 (Prop. 7.4.5.1 to Cor. 7.4.5.23, Lemma 7.4.6.1, Prop. 7.4.6.2, Lemma 7.4.6.3), §10.1 (Constr. 7.5.1.1 to Prop. 7.5.5.13), §11.1 (Def. 7.6.1.1, 7.6.1.3, Ex. 7.6.1.19, 7.6.1.20, Prop. 7.6.1.23, Cor. 7.6.1.25), §12.1, §12.2 and §12.4 (Def. 7.7.1.1, Prop. 7.7.1.13, Var. 7.7.1.14, Def. 7.7.1.15, Prop. 7.7.1.19, Def. 7.7.2.5, Thm 7.7.2.8, Warning 7.7.2.9, Cor. 7.7.2.12, Def. 7.7.2.13, 7.7.2.15, Cor. 7.7.2.19, 7.7.2.23, Def. 7.7.2.24, Prop. 7.7.2.26, Cor. 7.7.2.28 to 7.7.2.34, Thm 7.7.0.4, Cor. 7.7.0.6, Thm 7.7.6.1, Prop. 7.7.6.2, Lemma 7.7.6.3, Prop. 7.7.6.5 to 7.7.6.7, Cor. 7.7.5.10), and, outside the sample, §8.2.3, §8.3.2, §8.3.3 and §8.3.5 (Prop. 7.4.2.13, Cor. 7.4.2.17, Ex. 7.3.1.9, Prop. 7.4.3.6, Cor. 7.4.3.8, 7.4.3.10, Prop. 7.4.3.11, Cor. 7.4.3.12, 7.4.3.14, 7.4.3.15). Number, tag, hypotheses and conclusion agree in every case except the clause of R01; where the README departs from the source's wording on purpose (Ex. 7.1.2.13, Cor. 7.7.2.30, Cor. 7.6.1.25, Cor. 7.4.3.8) the README is right and the source's slip is under "Source issues". §13.2 cites no source: its two statements are derived from their *Needs:* items, and I followed both derivations (the right adjoint of `Σ_u` by §11.2.3 (b); the two adjoints of base change transported from those of restriction along `u`, which exist by §6.6.3 and §13.4.1). The sections that the first review had not given computed rows were read in full and tested on instances (Layers 1 to 4, §5.1, §5.2, §6.3 to §6.5, Layer 7, §8.2, §8.3, §9.1, §10.2, §10.3, §11.2 to §11.5, §12.3, §13.3, §13.4); the only defects found are R01 and C01. The HTT and Cisinski–Nguyen locators were not read again this round; nothing in their sections changed.

**Duplication audit.** Pinned Tau Ceti: I listed the theorems of `TauCeti/AlgebraicTopology/Quasicategory/HasLimits.lean`, `Limit/Basic.lean`, `Limit/MappingSpace.lean`, `Stable.lean` and `RightKanExtension/Comma.lean`. None states a size-class instance for `SSet.spaces`, `SSet.catInfty` or an internal hom, a statement about adjoints, a trivial fibration of Kan extended functors or descent. Pinned Mathlib has no limits of quasicategories. On main, EnhancedDerivedSheaves §E0.4 provides `IsFinal` with Theorem A and the colimit characterization for Tau Ceti's `SSet.IsFinal`; the README declares §5.2.2 and §5.3.1 as variants for the final maps of Part InfinityCategoryFoundations §9.3.1 and `Suggested.lean` does not restate them, which is the right way round. The pinned Tau Ceti has left and right fibrations and anodyne maps but no oriented fiber product, weighted nerve, homotopy colimit, homotopy pullback square of Kan complexes or transport representation, so each reason the module docstring gives for a headline it does not state holds. The overlap facts report no other open pull request changing this roadmap, no id it cites that an open pull request drops, none that only an open revision defines, and no addition shared with another package; I resolved all 918 supplier-section citations against the suppliers' heads and none is missing.

Overlap check: read CartesianFibrations, Straightening and InfinityCategoryFoundations (the Kerodon-based family, new roadmaps of one open pull request), AdjointFunctorsAndLocalizations (open), EnhancedDerivedSheaves, GeneralizedCohomology and ModelCategoryTheory (main), and LimitsAndKanExtensions of the HTT-based family (open); final and initial maps: InfinityCategoryFoundations §9.3 to §9.5; Theorem A and the colimit characterization for `SSet.IsFinal`, limits as cocartesian sections and the relative Kan extension fibration in the forms of §E0.4, §E0.7, §E3.1: EnhancedDerivedSheaves, with §5.3.1, §9.1.2, §6.6.5 here as declared variants; limits, cofinality, Kan extensions, limits and colimits of `𝒮` and `QC` and functorial straightening in Kerodon's formulation: this roadmap, as the four family roadmaps' scopes say ("planned for Part LimitsAndKanExtensions of the family"); the same subject on HTT's foundations: claimed by both texts, for the human reviewers.

**Supplier order.** The dependency check prints

    depcheck: 35 roadmaps, 148 edges, 0 problem(s)

with no UPWARD, CYCLE or `moved:` line. The suppliers are the three Parts of the Kerodon-based family and Part KanQuillen (new roadmaps of open pull requests), AdjointFunctorsAndLocalizations (the line before this roadmap in the merge order) and ModelCategoryTheory, Part ModelCategories (main). Forward references inside the roadmap (§7.1.1 to §7.1.5, §8.2.1 to §8.2.3, §13.2.1 to §13.4.1) are listed in their *Needs:* lines and close no cycle.

**Completeness and Lean form.** Every label has hypotheses, a locator or the words "no locator; proved here from its *Needs:* items", and a *Needs:* line. `lake env lean` on `packages/LimitsColimitsAndKanExtensions/Suggested.lean` gives thirteen `declaration uses 'sorry'` warnings and nothing else. I elaborated `#check @name` for the 23 declarations on a scratch copy and compared each type with its README statement: no binder is lost (the file has no `variable` block), and the generality agrees (`isLeftAdjoint_restriction` carries `[Quasicategory C] [Quasicategory D]`; the theorem of §6.6.5 carries the three quasicategory instances and `[CategoricalFibration U]`, which at the pin is an inner fibration with lifting of equivalences, Kerodon's isofibration). All 87 library names the README writes in code font resolve at the pins: 67 under the file's own imports and 20 after importing the modules that define them. Every backticked name the README gives as its own is declared.

**Headline theorems and padding.** The README names nineteen headlines. Stated: §1.1.2 (c), §2.2.1 (two forms), §4.1.1 (three), §6.6.3 (existence of the right adjoint), §6.6.5, §8.1.3, §8.3.1, §9.1.2, §9.2.1, §12.4.3. Named in the docstring as not statable, with the carrier: §1.1.2 (a), (b), §5.2.2, §5.3.1, the value clause of §6.6.3, the descriptions in §8.1.3 to §9.2.1, §10.1.2, §10.1.4, §10.2.1, §10.2.2, §11.2.1, §12.4.3 in `𝒮_{<λ}`, §13.1.3, §13.4.1. One-tactic probe on a scratch copy with every `sorry` replaced by `first | infer_instance | rfl | (simp; done) | trivial | assumption | exact?`: all thirteen fail to close. Nothing is padding.

**Copyright, licences and scope.** Wording: about 165 statements of Kerodon were set beside the README's sentences this round, and the README and the Lean file were compared mechanically with the three cached texts. Ten runs of twelve or more words are shared with Kerodon, all of the shape "… if and only if …" that a statement forces (the longest, 16 words, is the copower criterion of §1.3.3); none with Cisinski–Nguyen; none over ten tokens with HTT. The new passage of §12.2.2 is the README's own sentence. Arrangement: Kerodon has 549 of about 574 locators. By number, 1.1 ↔ 7.1.1 and 7.1.3; 1.2 ↔ end of 7.1.1; 1.3 ↔ 7.1.2; Layer 2 ↔ 7.1.4; 3.1–3.3 ↔ 7.1.5–7.1.7; 4.1–4.3 ↔ 7.1.8–7.1.10; 5.1–5.3 ↔ 7.2.1–7.2.3; 6.1–6.6 ↔ 7.3.1–7.3.6; 7.1 ↔ 7.3.8; 7.2 ↔ 7.3.7; 7.3 ↔ 7.3.9; 8.1–8.3 ↔ 7.4.1–7.4.3; 9.1 ↔ 7.4.4 and 8.6.8; 9.2 ↔ 7.4.5, 7.4.6; Layer 10 ↔ 7.5 with §10.3 the README's own; Layer 11 ↔ 7.6; Layer 12 ↔ 7.7; Layer 13 ↔ nothing in Kerodon. The order is forced where it coincides: §2.1.1 needs §1.1.2; §3.2.1 needs §3.1.1 and §3.3.1 needs §3.1.4, §3.2.1; §4.1.2 needs §3.3.1; §5.2.1 needs §5.1.1 and §5.3.1 needs §5.2.1; §6.2.1 needs §6.1.1, §6.3.1 needs §6.2.1, §6.4.1 needs §6.2.3 and §6.3.1, §6.5.1 needs §6.4.2, §6.6.3 needs §6.5.2; §7.1.1 needs §6.6.1; §8.2.1 needs §8.1.3 and §8.3.1 needs §8.2.3; §9.1.1 needs §8.1.4; §10.1.2 needs §8.1.3, §9.1.2; §11.2.1 needs §10.1.4; §12.1.1 needs §11.2.2; §13.2.1 needs §10.1.4, §11.2.3. Only Layers 4 and 5, and §4.2 and §4.3, could be exchanged. The layers are thirteen against the source's seven sections, with 7.1.1 split, 7.3.7 after 7.3.8, most of 7.2.1 left to another Part, and §10.3 and Layer 13 added; I raise no finding, as the first review did not, and put the facts to the human reviewers. Reuse: no table, figure or list of exercises is taken over; the Checks are the README's own instances.

Source independence: about 165 passages compared with 1 source (Kerodon) this round, and the whole README and Lean file compared mechanically with 3 (Kerodon, HTT, Cisinski–Nguyen), none copied (longest shared run 16 words, a forced "if and only if" statement); largest share Kerodon, 549 of about 574 locators; contents compared with Kerodon chapter 7: parallel to its subsections inside most layers, not one to one at the level of layers, the common order forced by the *Needs:* lines listed above.

Research link: the headline targets are the limit, cofinality and Kan extension theory of Lurie's *Higher Topos Theory* (2009) and *Kerodon*, prerequisites of presentable ∞-categories and of descent in ∞-topoi; Layer 13 is the functorial straightening of Cisinski and Nguyen (2022, Thm 8.16). This rests on the README's sources and its Scope section.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §12.2.1, "depends only on `F̄|K`" | `C = 𝒮`, `K = ∅`, `F̄ = ∅` and `F̄ = Δ[0]` | restriction is `𝒮_{/X} → Δ[0]`; `𝒮_{/∅} ≃ Δ[0]`, `𝒮_{/Δ[0]} ≃ 𝒮` not contractible; same `F̄|K` | false as written | R01 |
| §12.2.2, criterion on `F̄′` (repaired) | `N(Set)`, `K = ∅`, `β : A → B` | `Hom_{Set_{/B}}(A, D) → pt` bijective for all `D → B` iff `A = ∅` (for `A ≠ ∅`: `D = ∅` gives 0 maps); `id_A` initial in `Set_{/A}` iff `A = ∅` | both sides agree | none |
| §12.2.2, first statements | `C = ∂Δ[1]`, `K = ∅`, vertex `0` | `C_{/0} = pt`, so weak colimit diagram; `Hom(0, 1) = ∅`, not initial; `C` has no final object and no products | converse needs its hypothesis | none |
| §12.1.1, cone-point criterion | `K = ∅`; `K = Δ[0]` | `K▷ = Δ[0]`: every `γ` cartesian and the square is constant; `K▷ = Δ[1]`: one square, levelwise pullback at `0` is that square, at `1` two identities | true | none |
| §12.1.2 | `N(Set)`, `N(Set)ᵒᵖ`, `K = ∅` | `C′ → ∅` forces `C′ = ∅`; in the opposite, `∗ → {a, b}` is no bijection | universal, not universal | none |
| §12.4.3 and `isColimitDiagram_iff_isCartesianTransformation_spaces` | `K = ∅`; `ℤ/2` on `{a, b}` over a point, in sets and in `𝒮` | `K = ∅`: `G → ∅` forces `G = ∅`; sets: `|{a, b}| = 2`, `|pt ×_{pt} pt| = 1`, both cocones colimits and `γ|K` cartesian; `𝒮`: fiber of `Δ[0] → B(ℤ/2)` is `ℤ/2` | strongly universal in `𝒮`, not in sets | none |
| §12.4.1 (b), §12.4.2 | `C = ∅` | `C▷ = Δ[0]`, `E = E′ = ∅`, `ι` a weak equivalence iff `Ē = ∅`; then `Ē′ = ∅` and both sides hold | consistent | none |
| §1.1.2 (c), `exists_exhibitsLimit_iff_exists_isLimit` | `K = ∅`; `C = Δ[1]` | target `Hom_{Fun(∅, C)} = pt`: left side says `Hom(X, Y)` contractible for all `X`; right side: `Y` terminal in `C_{/∅} ≅ C`; in `Δ[1]`: `Y = 1` both true, `Y = 0` both false (`Hom(1, 0) = ∅`) | true | none |
| §1.1.6 | `n = −2, −1`; (b) `n = 0, 1` | `Λ[1, 0] = Δ[0]`: final; `X ≃ X × X` in `𝒮` iff empty or contractible; `n = 0`: `f ∘ Q = f`, limit iff `f` invertible; `n = 1`: square `X, X, X, Y` a pullback iff `X → X ×_Y X` invertible | indices right | none |
| §1.2.2 | `K = ∅`, `C = Δ[1]`, `C = N(Fin 2)` | `δ : Δ[1] → Δ[0]` has right adjoint `1`, left adjoint `0`; two points: no final object, no right adjoint | true | none |
| §1.3.2, §1.3.3 | `QC`: `K = Δ[1]`, `C = D = Δ[0]`; `𝒮`: `K = ∂Δ[2]`, `Y = Δ[0]` | `K × C = Δ[1] ≄ Δ[0]` but `Fun(Δ[1], M) ≃ M` for Kan `M`; `∂Δ[2] → Δ[0]` has `π₁ = ℤ → 0`, not a copower; `Δ[0] → Fun(∂Δ[2], Δ[0]) = Δ[0]` a power | Kan hypothesis needed; copower and power differ | none |
| §1.3.4 | nerve of `ℤ/2` | `π₀ Hom(X, X)` has 2 elements, `Fun(S, Hom(X, X))` has `2^κ` | (3) fails for a non-poset | none |
| §2.2.1, both Lean forms | ceiling `ℝ → ℤ` | `sup ⌈−1/n⌉ = 0 = ⌈0⌉`; `inf ⌈1/n⌉ = 1 ≠ 0` | left adjoint keeps colimits only | none |
| §3.3.4, §3.1.5 (e) | `{x<y, z<w, x<w, y<w} → [1]` | transport of `x` is `w`; `Hom(x, z) = ∅`, `Hom(0, 1) = pt`: `x` initial in fiber, not `U`-initial | fiberwise ≠ relative | none |
| §4.1.1 (b), (c), three Lean forms | `B = ∅` | `Fun(∅, C) = Δ[0]`: hypothesis vacuous, every cocone a colimit, right side an empty conjunction; `(∅ ⟹ C)` has all colimits | true | none |
| §4.2.1 | `C₀ = C₁ = C`, identities; `K = ∅` | `Fun(Δ[1], C)` pointwise; morphism space out of `(∅₀, ∅₁, α)` contractible iff `Hom(F₀∅₀, F₁c₁)` is, that is `F₀` keeps the initial object | hypothesis on `F₀` only, as stated | none |
| §4.2.2 (c) | tower `{1} ⊆ Δ[1]` | limit `{1}` has initial object `1`, whose image in `Δ[1]` is not initial; transition does not preserve it | "componentwise" needs preservation | none |
| §5.3.1, §5.3.5 (4) | `{0}, {1} → Δ[1]` | `{0} ×_{Δ[1]} Δ[1]_{1/} = ∅`; `{1} ×_{Δ[1]} Δ[1]_{X/} = pt` | `{1}` right cofinal only | none |
| §5.2.1 | `{0}, {1} → Δ[1]` | pushout `Δ[1] ⊔_{0} Δ[1] = Λ[2, 1] ⊆ Δ[2]` inner anodyne; for `{1}`: `Λ[2, 2]`, not an equivalence | left cofinal ↔ left cone | none |
| §5.3.7 (a), §7.3.2 | `A = Δ[0]`; `D = Δ[1] ⊔ {x} → Δ[1]`, `x ↦ 0` | edge is a limit diagram iff invertible; `1` is `U`-initial, `0` is not (`Hom(0, x) = ∅`, `Hom(0, 0) = pt`) | converse of §7.3.2 needs the isomorphism | none |
| §6.2.2, §6.3.2 | `C = Δ[1]`, `C₀ = {0}` | `C₀ ×_C C_{/1} = pt`: left Kan extended iff `F(0 → 1)` invertible | agree | none |
| §6.6.1 | `D = Δ[1]`, `F = (0 → 1)`, `G = id_0` | `Hom(F, G) = ∅` (no `1 → 0`), `Hom(F(0), G(0)) = pt`; `F` not left, `G` not right Kan extended from `{0}` (`G(1) = 0` not final) | hypothesis needed | none |
| §6.6.3, `isLeftAdjoint_restriction` | `δ : {0} → Δ[1]`; `D = Δ[0] ⊔ Δ[0]`; `D = N{y<z₁, y<z₂}` | `K_{0/} = pt`, `K_{1/} = ∅`: hypothesis is "`D` has a final object"; two points: `ev₀` an isomorphism without it; poset: adjoint at `y` needs `B ≥ z₁, z₂` | sufficient, not necessary | none |
| §6.6.5, Lean form | `P` false everywhere, `E = Δ[0]` | `Fun′` = functors with final values; `B = Δ[0]` if `D` has a final object, else `∅`; `Fun(C, D^fin)` contractible Kan or empty | trivial fibration in both cases | none |
| §7.1.1, last statement | `K = Δ[0] ⊔ Δ[0]`, values initial | `∅ ⊔ ∅ = ∅`: colimit diagram iff cone point initial | true | none |
| §8.1.3, §8.1.4 (b) | `∂Δ[1]`; `Λ[2, 2]`; `K = ∅` | sections `X × Y`; paths `x ⇝ x`, `π₀ = ℤ` for a circle against strict pullback `pt`; `E_c` contractible iff `c` lifts to a `U`-final object | true | none |
| §8.3.1, §8.3.5 | constant diagram on `∂Δ[2]`, `Δ[n]`; `{0} → Δ[1]`, `h^1` | circle, point; `{0} ×_{Δ[1]} Δ[1]_{1/} = ∅`, colimit empty, not contractible | true | none |
| §9.1.2, §9.2.1 | cospan `Δ[0] → D ← Δ[0]`; `Δ[0] ← ∂Δ[1] → Δ[1]`; constant diagram on `Δ[1]` | isomorphisms `x ≅ y`; homotopy category the monoid `ℕ`; localization of `Δ[1]` is `Δ[0]` | true | none |
| §10.1.3, §10.1.4 | `𝒞 = [1]`; cospan at a point of a circle | initial object: `holim← = F(0)`; `π₀ Ω = ℤ` against `pt` | true | none |
| §11.1.1 | `K = Δ[0] ⊔ Δ[1]`; empty family | limit `X × Y₀`; `Δ[0]` and `∅` in `𝒮` | true | none |
| §11.2.3 | `N(Set)`: `g : ∅ → ∗`, `f = id`; `X = {0} → Y = {0, 1}`, `g : {p, q} → Y` | pullback square, `ev₀(u) = g` not invertible; `X ×_Y Y′ = {(0, p)}` | handedness right | none |
| §13.2.2 and the Example of Layer 13 | `u : Δ[1] → Δ[0]`; `Δ[0] → BG` | colimit of the constant diagram at `Δ[0]` over `Δ[1]` is `Δ[0]`; `Δ[0] ×_{BG} BG_{/∗} = G` discrete, value `⊔_G X` | true | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §12.2.2 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | `C_{/X} → C ×⃗_C {X}` is an equivalence |
| §12.2.3 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | same statement, for the slices of `Fun(K, C)` |
| §6.2.3 | Part CartesianFibrations §3.2.15 | yes | yes | zigzag `C ⋆_D D ← (C × Δ[1]) ⊔_{C × {1}} D → M` over `Δ[1]` |
| §6.2.3 | Part CartesianFibrations §3.2.12 | yes | yes | the relative join is a model of the mapping cylinder |
| §6.2.3 | Part CartesianFibrations §3.1, §3.2 | yes | yes | transport; relative joins |
| contracts (§4.1.1 Check) | Part InfinityCategoryFoundations §1.0.10 | yes | yes | `N(Fun(C, D)) ≅ Fun(N(C), N(D))` |
| contracts (§11.4.1) | Part InfinityCategoryFoundations §8.3.3 | yes | yes | a tower is isofibrant iff its maps are isofibrations |
| contracts (§3.2.4 Check) | Part InfinityCategoryFoundations §11.3.8 | yes | yes | final objects span an empty or contractible Kan complex |
| §10.2.3 | ModelCategoryTheory, Part ModelCategories §6.1.2 | yes (on main) | yes | the projective structure on `D ⥤ M` exists for an accessible `M`, with levelwise weak equivalences and fibrations, so the lifting definition of "projectively cofibrant" in §10.2.3 is its cofibrancy |
| §10.2.3 | ModelCategoryTheory, Part ModelCategories §6.1.4 | yes (on main) | yes | projective cofibrations are levelwise cofibrations; the colimit statement then follows since the constant functor preserves levelwise (trivial) fibrations |
| §10.3.1 | ModelCategoryTheory, Part ModelCategories §3.1.1 | yes (on main) | yes | defines "a cocone exhibits `X` as a homotopy colimit of `F`" for a category with weak equivalences, and the dual for cones |
| §10.3.1 | ModelCategoryTheory, Part ModelCategories §3.1.4 | yes (on main) | yes | with a levelwise model structure making `colim ⊣ const` Quillen, the homotopy colimit is detected by `colim F′ → X` for one, equivalently every, cofibrant replacement `F′ → F` |
| §10.3.1 | ModelCategoryTheory, Part ModelCategories §6.1.2 | yes (on main) | yes | projective and injective structures, used for colimits and limits respectively |
| §10.3.1 | ModelCategoryTheory, Part ModelCategories §6.1.4 | yes (on main) | yes | projective cofibrations are levelwise cofibrations, injective fibrations levelwise fibrations |
| contracts (Layer 13) | Part Straightening §6.1.1 | yes | yes | maps with small fibers |
| contracts (§9.2.1 Check) | AdjointFunctorsAndLocalizations §8.1.4 | yes | yes | localization at all edges ⇔ Kan target and weak homotopy equivalence |

## Verified sound

- The eight repairs, each quoted above.
- Fifteen sampled sections and four further ones against about 165 statements of Kerodon; the remaining sections read in full, with the instances of the table.
- Elaboration: thirteen `sorry` warnings only; 23 elaborated types compared; 13 of 13 theorems survive the one-tactic probe; 87 of 87 library names resolve at the pins.
- 918 supplier-section citations resolved at the suppliers' heads; ModelCategoryTheory, Part ModelCategories §3.1.1, §3.1.4, §6.1.2, §6.1.4 on main and Part KanQuillen §1.2.1, §1.2.2, §2.3.1, §2.3.3, §3.5.2, §3.5.3 at its open head; EnhancedDerivedSheaves §E0.4, §E0.7, §E3.1 on main.
- Downstream use: the Kan extension adjunction (§6.6.3, named by Downstream consumers for the planned Part YonedaEmbedding), 8 clauses: ∞-categories `C`, `D` → Mathlib `SSet.Quasicategory`; `δ : K → C` → a map of simplicial sets; `K_{C/}` → Tau Ceti `SSet.comma`; "`D` admits `K_{C/}`-indexed limits" → `SSet.slice.IsLimit` (§1.2.1); restriction → `CategoryTheory.MonoidalClosed.pre`; `Fun(C, D)` as an object → `SSet.QCat`; "has a right adjoint" → `CategoryTheory.Bicategory.IsLeftAdjoint`, AdjointFunctorsAndLocalizations §2.2.1; "its values are Kan extensions" → §6.1.1, not at the pins, named in the docstring. Stated as `isLeftAdjoint_restriction`.
- Downstream use: strong universality of colimits of spaces (§12.4.3, the overview's descent statement), 6 clauses: small `K` → `SSet.uliftFunctor`; diagrams `K▷ → 𝒮` → `SSet.join`, `SSet.spaces`; `γ : G → F` → a map `Δ[1] ⊗ K▷ → 𝒮` with `atVertex`; "`F` a colimit diagram" → `IsColimitDiagram` on `SSet.coslice.IsColimit`; "`γ|K` cartesian" and "`γ` cartesian" → `IsCartesianTransformation` on `SSet.IsPullbackSquare` (§12.1.1). Stated.
- Downstream use: functorial straightening (§13.1.3; Cisinski–Nguyen, Thm 8.16), 6 clauses: small ∞-category `A` → `SSet.Quasicategory`, `SSet.uliftFunctor`; `𝒬` and `q_univ` → Part Straightening Layer 6 (§6.2.2); `coCart(𝒜)` → §13.1.1 on Part Straightening §6.4.6; `Φ_A` → §13.1.2; "equivalence of ∞-categories" → Part InfinityCategoryFoundations §12.3.1; compatibility with base change → §13.2.1. Not in Lean: `𝒬` exists only in a roadmap that is still a pull request, as the docstring says.

## Not verifiable

- Nothing was unreadable: the four cached texts were available. HTT and Cisinski–Nguyen were not opened again at their locators this round (the first review checked the seventeen HTT pages and the seven Cisinski–Nguyen statements, and no sentence citing them changed).
- Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in Kerodon at Ex. 7.1.2.13 (tag 03F9), printed p. 1440: the source says its second bullet exhibits the first ∞-category as a copower of the second; it should be the second as a copower of the first, the map being `K × C → D`; affects a stated result.
- **Misprint** in Kerodon at Ex. 7.1.2.9 (tag 03F7), printed p. 1439: the source says the power criterion with the words "and only the"; it should be "if and only if the"; affects nothing.
- **Misprint** in Kerodon at Prop. 7.1.7.6 (tag 069R): the source says the conclusion is a relative colimit diagram for the lower fibration `U` in the pulled-back ∞-category; it should be for the pulled-back fibration `U′`; affects a stated result.
- **Misprint** in Kerodon at Prop. 7.1.9.1 (tag 06AA): the source says the base ∞-category of the square admits the colimits; it should be the corner `C₀₁` of the categorical pullback square; affects a stated result.
- **Misprint** in Kerodon at Prop. 7.1.9.8 (tag 06AJ): the source says the diagram and its extension take values in the base ∞-category; it should be in the corner `C₀₁`; affects a stated result.
- **Misprint** in Kerodon at Rem. 7.3.2.2 (tag 02YR): the source says the opposite functor is left Kan extended from the subcategory itself; it should be from the opposite subcategory; affects nothing.
- **Misprint** in Kerodon at Cor. 7.4.3.8 (tag 05RT): the source says the cardinal is regular and then takes its cofinality; it should drop "regular", the regular case being Cor. 7.4.3.10; affects a stated result.
- **Misprint** in Kerodon at Ex. 7.6.1.20 (tag 03EP): the source says the coproduct is formed in the ∞-category named as the simplicial category `QCat`; it should be `QC`; affects nothing.
- **Misprint** in Kerodon at Cor. 7.6.1.25 (tag 03EU), printed p. 1689: the source says the functor preserves colimits indexed by the summands; it should be limits indexed by the summands; affects a stated result.
- **Misprint** in Kerodon at Def. 7.7.1.1 (tag 05SM): the source says both horizontal arrows of the square are the image of the edge under the source diagram; the lower one should be its image under the target diagram; affects nothing.
- **Misprint** in Kerodon at Cor. 7.7.2.30 (tag 05U8): the source says the cartesian transformation of its condition lives among diagrams indexed by `K`; it should be among diagrams indexed by the cone `K▷`; affects a stated result.

## For the human reviewers

- Scope: LimitsAndKanExtensions of the HTT-based family (open) plans the same subject on other foundations; the README's Scope says this roadmap owns the common results. Which family merges decides it.
- Scope: two open pull requests each add folders named InfinityCategoryFoundations, CartesianFibrations and Straightening; this roadmap's citations are of the Kerodon-based ones.
- Scope: Kerodon has 549 of about 574 locators and the sections inside most layers run parallel to its chapter 7; the list of pairs and the forcing *Needs:* lines are under "Copyright, licences and scope".
- Licence: Kerodon is cited from its author's site as the PDF of 25 June 2026, an online text and not a refereed publication; HTT (2009) is cited beside it for seventeen statements.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5078658fd8ae353d460bc45737785aaa79787fbd", "job": "REV-PKG-LimitsColimitsAndKanExtensions~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
