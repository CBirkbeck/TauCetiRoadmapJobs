# Review of BousfieldLocalization (pull request #4667 at d0bfb5b)
Folder: `TauCetiRoadmap/ModelCategoryTheory/BousfieldLocalization/`
**Verdict:** needs changes

**Summary.** Changes are needed: eight findings, all repairable by editing sentences. Layer 3 states Dugger's theorem with a generating category that Dugger uses only for simplicial model categories, and §3.3.1 ends with a false clause; the universal property §2.2.1 is not supported at the generality §3.3.3 needs; the uniqueness in §3.2.2 and the proof route of §2.1.1 each fail on an explicit example; a Tau Ceti declaration cited as a supplier is not at the pin; and Layer 3 of the open roadmap EnrichedLocalization plans the same theorems. There are five small corrections and two format notes, and one question (which of two open roadmaps owns this subject) is left for a human.

## R01 (P1) — The last clause of §3.3.1, that every object is a `λ`-filtered colimit of objects of a category `C` of cofibrant objects, is false

An implementer cannot prove §3.3.1 as written, and §3.3.2 and §3.3.3 are built on it.

Take `M` the simplicial sets with an action of `G = ℤ/2`, with the projective structure (it is combinatorial). Its cofibrant objects are the simplicial sets with free action. A filtered colimit of free `G`-sets is free: if `g` fixes the class of `x`, then `g x = x` already at some stage. So the point with trivial action is not a filtered colimit of cofibrant objects, for any `λ` and any `C`.

What the source proves is the homotopy version: for `λ` large, the canonical map `hocolim(C ↓ X) ⟶ X` is a weak equivalence for every `X`, with `C` the cofibrant `λ`-presentable objects (Dugger, *Combinatorial model categories have presentations*, Prop. 4.7(ii); DuggerPresentations line 393). Props 2.3 and 7.3, which §3.3.1 cites, concern filtered colimits of weak equivalences and factorizations and do not mention `C`. Replace the clause by the statement of Prop. 4.7(ii) and add that locator.

## R02 (P2) — §3.3.2 asserts the derived counit is a weak equivalence for every combinatorial `M` with `C` a subcategory of `M`; the source proves this only when `M` is simplicial

§3.3.2 to §3.3.4 rest on it, so for a combinatorial model category that is not simplicial the plan has no supported route to Dugger's theorem.

Dugger takes `C` to be the cofibrant `λ`-presentable objects of `M`, with the resolution `c ↦ Δ[•] ⊙ c`, only in §5, where `M` is simplicial; the key step (Lemma 5.1) uses the cotensor `X^Δ[n]`. In §6.1 the paper says that this step is not known for general `M` and that the generating category is then not a subcategory of `M` (DuggerPresentations lines 457–464). In §6.2 it uses instead the category of cosimplicial resolutions `A` with every `A(n)` `λ`-presentable, the functor `A ↦ A(0)` to `M`, and the inclusion as its resolution (Lemmas 6.3, 6.4). Prop. 3.3, which §3.3.2 cites, asserts only that some small `C` with a homotopically surjective `U C ⟶ M` exists.

Smallest change: state §3.3.2 in two cases. For `M` simplicial, `C` as in §3.3.1 with the resolution of §3.1.2 (Dugger II, §5). For general `M`, `C` the category of levelwise `λ`-presentable cosimplicial resolutions with `γ` the evaluation at `0` (Dugger II, §6.2). Then "in the situation of §3.3.2" in §3.3.3 covers both.

## R03 (P2) — §2.2.1 is cited for left Quillen functors into an arbitrary model category, which neither its locator nor its *Needs* supports, and §3.3.3 needs exactly that case

In §3.3.3 the functor `L : U C ⥤ M` is not simplicial and `M` is not a simplicial model category, yet `L` must descend to `T⁻¹(U C)` by §2.2.1.

HTT Prop. A.3.7.9 is about a simplicial Quillen adjunction between left proper combinatorial simplicial model categories (HTT line 42389), and its proof identifies `Map(B, G X)` with `Map(F B, X)`, which uses that `F` and `G` are simplicial. The route named in the *Needs* line, §1.1.4, is again for simplicial adjunctions with left proper simplicial target. The first clause of §2.2.1 says only "a left Quillen functor `F : A ⥤ B`", with no hypothesis on `B`.

The general statement is true, but it needs its own step: for a Quillen adjunction `F ⊣ G` from `A` to any model category `B` whose left derived functor inverts `T`, `G` sends fibrant objects to `T`-local objects. One route: `[K, RMap(Y, G X)]` is `Hom` in the homotopy category of `B` from `LF(K ⊗ Y)` to `X`, and `LF` preserves the homotopy colimit `K ⊗ Y` of copies of `Y`. Smallest change: say in §2.2.1 what `B` is in each clause, add this step as a labeled statement with its route and a locator, and cite it from §3.3.3.

## R04 (P2) — The uniqueness in §3.2.2 holds only on cofibrant objects

As stated ("unique up to a zigzag of natural weak equivalences"), the statement is false, so it cannot be proved.

Take `C` the one-object category of `G = ℤ/2`, so `U C` is `G`-simplicial sets, and `γ` the point. `Γ(n) = Δ[n]` gives `L(X) = X/G`. Let `Γ''(n)` be `Δ[n] × EG` with `{v} × EG` collapsed to a point for each vertex `v`; it is Reedy cofibrant, levelwise contractible, and `Γ''(0)` is the point, so both functors have the same composite with the Yoneda embedding. On `Δ[1]` with trivial action the first gives `Δ[1]` and the second the unreduced suspension of `BG`, whose `H₂` is `ℤ/2`. No zigzag of natural transformations that are weak equivalences at every object can join them.

The source asserts contractibility of a category of factorizations whose comparison maps are weak equivalences on cofibrant objects (Dugger, *Universal homotopy theories*, Prop. 2.3; the proof of Cor. 4.3 in Dugger II says so explicitly, DuggerPresentations lines 335–345). It also asks only that the composite with the Yoneda embedding be naturally weakly equivalent to `γ`; with the README's stricter condition the intermediate functors of a zigzag need not satisfy it. Smallest change: "natural transformations that are weak equivalences on cofibrant objects, among left Quillen functors whose composite with the Yoneda embedding is naturally weakly equivalent to `γ`".

## R05 (P2) — The proof route of §2.1.1 applies §1.1.3 to cofibrations whose domains are not cofibrant, where its conclusion fails

§2.1.1 allows any small set `T` of cofibrations; §1.1.3 (correctly) assumes cofibrations between cofibrant objects. An implementer who follows the route gets a functor `L` whose values need not be local.

In `G`-simplicial sets (`G = ℤ/2`, projective structure) let `T` be the single cofibration `∗ ⟶ ∗ ⊔ G`. For `Z = EG × K` with `K` a Kan model of the circle, `Z^G` is empty, so `Z ⟶ ∗` lifts against every pushout-product of `T` with a boundary inclusion. But `RMap(∗, Z)` is `Z^{hG} ≃ K` and `RMap(∗ ⊔ G, Z) ≃ K × K`, so `Z` is not `T`-local. The small object argument for the enlarged set changes `Z` only by a weak equivalence, so `L Z` is not local either. The source's proof has the same gap (see Source issues).

Smallest change, one clause at the start of the route: first replace `T` by a set of cofibrations between cofibrant objects with the same image in the homotopy category, which §1.1.1 allows (the construction is in HTT, Remark A.3.7.5).

## R06 (P2) — `SSet.IsWeakHomotopyEquivalence`, the only declaration under "From Tau Ceti", does not exist at the pinned Tau Ceti

A reader who looks for the supplier finds nothing, and the module docstring of `Suggested.lean` repeats the claim.

At the pin there is no declaration of that name; the only `IsWeakHomotopyEquivalence` is `ContinuousMap.IsWeakHomotopyEquivalence` in `TauCeti/Topology/Homotopy/HomotopyGroup/WeakHomotopyEquivalence.lean`. What the pin has for simplicial sets is the scoped instance `SSet.modelCategoryQuillen.instCategoryWithWeakEquivalences` in `TauCeti/AlgebraicTopology/SimplicialSet/WeakEquivalence.lean`, defined through geometric realization. The Lean file in fact uses a definition made in Part KanQuillen's `Suggested.lean`.

Smallest change: either name Part KanQuillen's Conventions as the owner of the notion and drop the Tau Ceti line, or cite the pinned instance and state the Lean file with it. The second elaborates at the pin: with `import TauCeti.AlgebraicTopology.SimplicialSet.WeakEquivalence` and `open SSet.modelCategoryQuillen`, `WeakEquivalence ((MonoidalClosed.pre i).app Z)` type-checks in the body of `IsLocalObject`.

## R07 (P2) — The Check of Layer 2 identifies the localization functor with the Postnikov section of Part KanQuillen §5.1.2, which fails for simplicial sets that are not Kan complexes

Part KanQuillen §5.1.2 defines the section for every simplicial set, as the image in the coskeleton, and proves its properties for Kan complexes only. For `n = 0` and `X = ∂Δ[2]`, simplices of `X` are determined by their vertices, so the section is `∂Δ[2]` itself, a circle; the localization of `X` at `∂Δ[2] ⊆ Δ[2]` is contractible. Add "on Kan complexes" (or "applied to a Kan replacement").

## R08 (P2) — Layer 3 of EnrichedLocalization in the open pull request #2269 plans the same theorems

Two open roadmaps would own local objects, the localized model structure, the universal property of simplicial presheaves and Dugger's theorem.

At the head of #2269, `TauCetiRoadmap/ModelCategoryTheory/EnrichedLocalization/README.md` has "Layer 3: Bousfield localization and Dugger's theorem" with §3.1 (local objects and local equivalences), §3.2 (the localized model structure), §3.3 (universality of simplicial presheaves) and §3.4 (Dugger's presentation theorem), from the same three sources. The description here says the series "will eventually supersede #2269", but neither README names an owner. Smallest change on this side: say in the description that this roadmap replaces Layer 3 of EnrichedLocalization and that #2269 is to be closed or to drop that layer before this merges; or cite that layer and plan only what it lacks.

## C01 — §3.3.3 localizes `U C` at "a small set `T` of maps", but `T⁻¹A` is defined in §2.1.1 only for cofibrations

Dugger's set consists of maps that are not cofibrations. Say "a small set `T` of cofibrations" (possible by §1.1.1: replace each map by a cofibration between cofibrant objects with the same image in the homotopy category), or say that the localization at `T` means the one at such a replacement.

## C02 — Two locators into *Universal homotopy theories* point at the neighbouring statement

§3.1.1 cites Prop. 3.4 for the existence of cosimplicial resolutions and their connectedness; Prop. 3.4 is the equivalence between factorizations through `U C` and resolutions, and the two facts are quoted from Hirschhorn's book in the proof of Prop. 2.3 that follows it. §3.2.2 cites Prop. 2.3 for the coend formula; the formula is the content of Prop. 3.4 and §9.5. Cite Prop. 3.4 with §9.5 in §3.2.2, and for §3.1.1 the proof of Prop. 2.3 or the primary source.

## C03 — The module docstring of `Suggested.lean` does not say which headline theorems are not stated, or why

The file states §2.1.2 only. The two headline theorems of the Summary (§2.1.1 for a general simplicial model category, and Dugger's theorem §3.3.3 and §3.3.4) are absent, and "not exhaustive" does not tell a reader that. The pinned Mathlib has `SimplicialCategory` and `ModelCategory` but no simplicial model category, no Quillen adjunction and no Quillen equivalence. Name the two theorems and these missing carriers in the docstring.

## C04 — The Conventions give `HomotopicalAlgebra.IsLocalObject` as a Lean name, which is declared nowhere

The Lean file declares `TauCetiRoadmap.ModelCategoryTheory.BousfieldLocalization.IsLocalObject`, and that predicate includes being a Kan complex, while "`T`-local" in the README does not include fibrancy. Say that `HomotopicalAlgebra.IsLocalObject` is a proposed library name, and either rename the Lean predicate (for instance to a name saying "fibrant local") or say in §2.1.2 that the Lean predicate is the fibrant local objects.

## C05 — The supplier contracts and the description omit three sections the layers use

§2.1.1 needs Part AccessibleLimits §6.2.1, §2.1.3 needs Part ModelCategories §2.3.2, and the Check of Layer 2 uses Part KanQuillen §5.1.2; none is listed under "From TauCetiRoadmap.ModelCategoryTheory", and the Dependencies line of Layer 2 is the only place AccessibleLimits appears. The description's sentence "Its supplier contracts cite, from this series: …" likewise omits Part AccessibleLimits. Add the three sections to the contracts and AccessibleLimits to that sentence.

## N01 — `Suggested.lean` imports another roadmap's module

The second import is Part KanQuillen's `Suggested.lean`, a roadmap that is still a pull request; the file should import `Mathlib` and individual `TauCeti.*` modules only. The second option of R06 removes the import.

## N02 — Four statements have no locator

§1.1.3 (it is the first step of the proof of HTT Prop. A.3.7.3, under the cofibrancy hypothesis), §2.1.2, §2.2.3 and §3.1.2 (Dugger, *Universal homotopy theories*, the paragraph before Def. 3.1 and the remark after Def. 3.2).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, Check `∂Δ[n+1] ⟶ Δ[0]` | `n ≥ 1`, fibre of `Map(S^n, Z) ⟶ Z` | fibre over `z` is `Ω^n(Z, z)`, `π_k = π_{n+k}(Z, z)`; contractible iff `π_m = 0`, `m ≥ n` | true | none |
| Conventions, Check `T` empty | `T = ∅` | every object local; local equivalences = maps inverted by all `RMap(−, Z)` = weak equivalences | true | none |
| Conventions, Check on sets | trivial structure vs injections/surjections with all maps weak equivalences | cofibrations: all maps vs injections | true | none |
| §1.1.1 | local equivalence between local objects | `π₀ RMap` gives bijection of `Hom` in the full subcategory of local objects; Yoneda gives isomorphism | true | none |
| §1.1.2 (sampled 1.1) | HTT Lemma A.3.7.1 read | left proper, cofibration, fibrant local `Z`, trivial Kan fibration: same hypotheses | matches | none |
| §1.1.3 | cofibrant domains; non-cofibrant `∗ ⟶ ∗ ⊔ G` | cofibrant case: `Map(i, Z)` is a Kan fibration computing `RMap`; non-cofibrant: `Z^G = ∅` lifts, `Z^{hG} ≃ K`, `K × K ≄ K` | true as stated; hypothesis needed | N02 |
| §1.1.4 | HTT Cor. A.3.7.2 read | source: target `B` of `F` left proper; README "left proper target" | matches | none |
| §2.1.1 (sampled 2.1) | HTT Prop. A.3.7.3 read; `T = ∅`; `T = {∗ ⟶ ∗ ⊔ G}` | statement matches (1)–(3); `T = ∅` gives `A`; route fails on third instance | statement true, route false | R05 |
| §2.1.3 | fibrant in `A'` vs `A` | trivial cofibrations of `A` ⊂ those of `A'`, so `A'`-fibrant ⇒ `A`-fibrant | true | C05 |
| §2.2.1 (sampled 2.2) | HTT Prop. A.3.7.9 read; `B` non-simplicial as in §3.3.3 | source: simplicial adjunction, both sides left proper combinatorial simplicial; README first clause: any `B` | unsupported at generality used | R03 |
| §2.2.2 (sampled 2.2) | HTT Prop. A.3.7.4 read | (1) combinatorial localizations are `S⁻¹A`; (2) equality iff same local objects in `hA` | matches | none |
| Layer 2 Check, Postnikov | `∂Δ[n+2] ≃ S^{n+1}`; `X = ∂Δ[2]`, `n = 0` | local iff `π_m = 0`, `m > n`; section of `∂Δ[2]` is `∂Δ[2]`, localization contractible | false off Kan complexes | R07 |
| §3.1.1 (sampled 3.1) | Dugger I Def. 3.2, Prop. 3.4 read | Def. 3.2 matches; Prop. 3.4 is `Fact(γ) ≃ coRes(γ)`, existence quoted from Hirschhorn | statement true, locator off | C02 |
| §3.1.2 | `X` cofibrant vs not | latching map `∂Δ[n] ⊙ X ⟶ Δ[n] ⊙ X` cofibration needs `X` cofibrant; hypothesis present | true | N02 |
| §3.2.1 | Dugger I §2 read | projective structure, representables cofibrant: stated there | matches | none |
| §3.2.2 (sampled 3.2) | `G = ℤ/2`, `Γ = Δ[•]` vs collapsed `Δ[•] × EG`; `X = rep c` | `L(rep c) = Γ(c)(0)` by co-Yoneda; at `Δ[1]`: `Δ[1]` vs `ΣBG`, `H₂ = ℤ/2` | uniqueness false as stated | R04 |
| §3.3.1 (sampled 3.3) | `G`-simplicial sets, `X = ∗` | filtered colimit of free `G`-sets is free; `∗` is not free | false | R01 |
| §3.3.2 (sampled 3.3) | Dugger II Prop. 3.3, §5, §6 read | `C ⊂ M` only for simplicial `M`; general case uses cosimplicial resolutions | overclaim | R02 |
| §3.3.3, §3.3.4 (sampled 3.3) | Dugger II Def. 3.1, Prop. 3.2, Thm 1.1, Cor. 1.2; HTT proof of A.3.7.6 | Prop. 3.2: `M` left proper combinatorial, set `S` of maps; Cor. 1.2 simplicial, left proper; HTT says simplicial case from Dugger's proof | match, given R02, R03 | C01 |
| Layer 3 Check, point | `C` terminal, `γ = ∗` | `Δ[n] ⊙ ∗ = Δ[n]`; coend `∫ X_n · Δ[n] ≅ X` | true | none |
| `IsLocalObject`, `localEquivalences` | `S = ⊥`; `S = {∅ ⟶ Δ[0]}`; `S = {∂Δ[1] ⟶ Δ[1]}` | Kan complexes, weak equivalences; contractible Kan, all maps; `∅` or contractible, maps with `X = ∅ ⟺ Y = ∅` | intended objects | C04 |
| `exists_localizedModelCategory` | same three `S`; pushout direction; SM7 disjunction | Kan–Quillen; structure with all maps weak equivalences, `J` = boundary inclusions; `g` is the pushout of `f` along `i`; `i` trivial or `j` trivial | true in each | R06, C03 |
| Kan–Quillen weak equivalences in Lean | pinned Tau Ceti searched | no `SSet.IsWeakHomotopyEquivalence`; realization-based instance present | supplier absent | R06 |

- Source locators checked against the text: 19 (HTT §A.3.7 definitions, A.3.7.1, A.3.7.2, A.3.7.3, A.3.7.4, A.3.7.5, A.3.7.6 proof, A.3.7.9; Dugger I §2, Prop. 2.3, Def. 3.2, Prop. 3.4; Dugger II Thm 1.1, Cor. 1.2, Props 2.3, 3.2, 3.3, 4.7, 7.3 and Def. 3.1).
- Library declarations opened at the pin: `ObjectProperty.isLocal` (`Mathlib/CategoryTheory/Localization/Bousfield.lean`), `MorphismProperty.isLocal` (`Mathlib/CategoryTheory/ObjectProperty/Local.lean`), `MorphismProperty.isRightAdjoint_ι_isLocal`, `MorphismProperty.IsSmall`, `IsLocallyPresentable`, `Limits.coend`, `MonoidalClosed.pre`, `SimplicialCategory`, `SSet.KanComplex`; Tau Ceti `SimplicialSet/WeakEquivalence.lean`.
- Cross-roadmap citations resolved at the open heads: 34 section labels in 8 Parts and EnrichedCategories, all present; three used sections missing from the contracts (C05).
- Dependency check output: three lines `CYCLE through open pull requests` (BousfieldLocalization cites EnrichedCategories, EnrichedHomotopyTheory, KanQuillen; each "cites ModelCategoryTheory"); `depcheck: 45 roadmaps, 191 edges, 3 problem(s)`. No UPWARD line. See the set-aside line below.
- Elaboration: the targeted build succeeds, `sorry` the only warning. `#check` of the three declarations: no binder lost; the theorem keeps `[S.IsSmall]` and `S ≤ monomorphisms`. One-tactic probe (`rfl`, `infer_instance`, `simp`, one `exact`) does not close the theorem: not padding.
- Downstream use: §2.1.1 (README Summary), 7 clauses: left proper → Part ModelCategories §3.3.1; combinatorial → Part ModelCategories §4.1.1 and Mathlib `IsLocallyPresentable`; simplicial model category → Part MonoidalModelCategories §3.1.1; small set of cofibrations → Mathlib `MorphismProperty.IsSmall`; local equivalences → §1.1.1; model structure → Mathlib `ModelCategory`; fibrant objects → §1.1.1.
- Downstream use: Dugger's theorem §3.3.3 (README Summary; the README names no consumer), 6 clauses: combinatorial `M` → Part ModelCategories §4.1.1; `U C` → §3.2.1; the category `C` → none for non-simplicial `M` (R01, R02); `L ⊣ R` → §3.2.2; descent of `L` to `T⁻¹(U C)` → none at this generality (R03); Quillen equivalence → Part ModelCategories §2.2.1. In Lean: not stated; carriers missing at the pin (C03).
- Overlap check: read EnrichedLocalization (#2269), ModelCategoryTheory family index (#4666), EnrichedHomotopyTheory, MonoidalModelCategories, PresentableInfinityCategories (#2270, headings), GeneralizedCohomology and EtaleHomotopyTypes (main); shared: local objects, localized model structure, universality of simplicial presheaves, Dugger's theorem with EnrichedLocalization Layer 3, no single owner (R08); nothing shared with the others (main has only Bousfield localization of spectra, BordismFormalGroups §F6.1).
- Source independence: 12 passages compared with 3 sources, none shared; largest share HTT, 9 of 21 locators; contents compared with HTT §A.3.7: independent (Layers 1 and 2 reorder its items and Layer 3 is from other sources; the order lemma, corollary, existence is forced by the *Needs* lines of §1.1.4, §2.1.1, §2.2.1).
- Research link: Layer 3 is Dugger's presentation theorem (Dugger 2001, two papers), which Lurie (HTT, 2017 version, proof of Prop. A.3.7.6) uses to identify presentable ∞-categories with combinatorial simplicial model categories; Layer 2 is HTT §A.3.7. Rests on the sources read; the README names no consumer.

## Not verifiable

- The published versions of Dugger's two papers: the arXiv versions (v1) were read; their numbering was not compared with the journal's.
- Hirschhorn's book, which Dugger quotes for the existence and connectedness of cosimplicial resolutions: not read (no legal copy looked for; the README does not cite it).
- LeanSearch near-matches for the three declarations: the service did not answer; Loogle returned no hit and the pinned sources were searched by hand.

Automatic checks set aside as false positives: the three reported cycles through open pull requests. The check treats the family index ModelCategoryTheory as one roadmap containing this folder; the citations it follows are of Part AccessibleLimits (EnrichedCategories §7.2.1, §7.2.2) and of earlier Parts, and the third goes through the family copy in #2269. The siblings name this roadmap only as a consumer.

## Source issues

- **Gap** in HTT at the proof of Proposition A.3.7.3, printed page 909: the source says that after enlarging S an object is fibrant and S-local exactly when it extends along every map of S; it should first replace S by cofibrations between cofibrant objects, as in Remark A.3.7.5, since the claim fails for `∗ ⟶ ∗ ⊔ G` in `ℤ/2`-simplicial sets; affects the proof.
- **Gap** in HTT at Proposition A.3.7.9, printed pages 912–913: the source states the result for any Bousfield localization A′ and reduces to A′ = S⁻¹A by Proposition A.3.7.4; it should assume A′ combinatorial or argue directly, since A.3.7.4 covers combinatorial localizations only; affects the proof.
- **Misprint** in HTT at the proof of Lemma A.3.7.1, printed page 908: the source says a trivial cofibration is chosen out of the pushout of A′ and Y over A; it should be the pushout of A and Y over A′; affects nothing.

## For the human reviewers

- Two open pull requests by different authors plan the same subject: this folder and Layer 3 of `TauCetiRoadmap/ModelCategoryTheory/EnrichedLocalization/README.md` in #2269, which also carries its own ModelCategoryTheory family. Which is kept is not stated in either README.
- HTT is cited in the author's PDF of 9 April 2017, read from the author's page, not in the published book; the README says so under References.
