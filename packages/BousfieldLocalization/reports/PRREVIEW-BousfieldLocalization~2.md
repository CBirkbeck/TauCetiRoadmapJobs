# Review of BousfieldLocalization (pull request #4667 at 739db02)
Folder: `TauCetiRoadmap/ModelCategoryTheory/BousfieldLocalization/`
**Verdict:** needs changes

**Summary.** Changes are still needed. The folder is byte-for-byte the one the previous review read (the only change since `d0bfb5b` is in Part AccessibleLimits), so all eight findings stand: §3.3.1 ends with a false clause and §3.3.2 takes Dugger's generating category where the source has it only for simplicial model categories; §2.2.1 is not supported at the generality §3.3.3 uses; the uniqueness of §3.2.2 and the proof route of §2.1.1 each fail on an explicit example; the Tau Ceti supplier is not at the pin; a Check of Layer 2 is false off Kan complexes; and Layer 3 of the open roadmap EnrichedLocalization plans the same theorems. Five small corrections and two format notes are carried as well; which of two open roadmaps owns the subject is left to a human.

## R01 (P1) — The last clause of §3.3.1, that every object is a `λ`-filtered colimit of objects of a category `C` of cofibrant objects, is false

§3.3.1 cannot be proved as written, and §3.3.2 and §3.3.3 are built on it.

Take `M` the simplicial sets with an action of `G = ℤ/2`, projective structure (combinatorial). Its cofibrant objects have free action, and a filtered colimit of free `G`-sets is free: if `g` fixes the class of `x`, then `g x = x` at some stage. So the point with trivial action is not a filtered colimit of cofibrant objects, for any `λ` and any `C`.

The source proves the homotopy version: for `λ` large, `hocolim(C ↓ X) ⟶ X` is a weak equivalence for every `X`, with `C` the cofibrant `λ`-presentable objects (Dugger, *Combinatorial model categories have presentations*, Prop. 4.7(ii); DuggerPresentations line 393). Props 2.3 and 7.3, cited in §3.3.1, do not mention `C`. Replace the clause by the statement of Prop. 4.7(ii) and add that locator.

## R02 (P2) — §3.3.2 asserts the derived counit is a weak equivalence for every combinatorial `M` with `C` a subcategory of `M`; the source proves this only when `M` is simplicial

For a combinatorial model category that is not simplicial, §3.3.2 to §3.3.4 have no supported route.

Dugger takes `C` to be the cofibrant `λ`-presentable objects, with resolution `c ↦ Δ[•] ⊙ c`, only in §5, where `M` is simplicial. §6.1 says the key step (Lemma 5.1) is not known in general and that the generating category is then not a subcategory of `M` (DuggerPresentations lines 457–464); §6.2 uses the category of cosimplicial resolutions `A` with every `A(n)` `λ`-presentable and the functor `A ↦ A(0)` (Lemmas 6.3, 6.4). Prop. 3.3 only asserts that some small `C` with a homotopically surjective `U C ⟶ M` exists.

Smallest change: state §3.3.2 in two cases. For `M` simplicial, `C` as in §3.3.1 with the resolution of §3.1.2 (Dugger II, §5); for general `M`, `C` the levelwise `λ`-presentable cosimplicial resolutions with `γ` the evaluation at `0` (Dugger II, §6.2).

## R03 (P2) — §2.2.1 is cited for left Quillen functors into an arbitrary model category, which neither its locator nor its *Needs* supports, and §3.3.3 needs exactly that case

In §3.3.3 the functor `L : U C ⥤ M` is not simplicial and `M` is not a simplicial model category, yet `L` must descend to `T⁻¹(U C)` by §2.2.1.

HTT Prop. A.3.7.9 is about a simplicial Quillen adjunction between left proper combinatorial simplicial model categories (HTT line 42389), and its proof uses that `F` and `G` are simplicial; the route through §1.1.4 has the same restriction. The first clause of §2.2.1 puts no hypothesis on `B`.

The general statement is true but needs its own step: for a Quillen adjunction `F ⊣ G` from `A` to any model category `B` whose left derived functor inverts `T`, `G` sends fibrant objects to `T`-local objects (for instance: `[K, RMap(Y, G X)]` is `Hom` in the homotopy category of `B` from `LF(K ⊗ Y)` to `X`, and `LF` preserves the homotopy colimit `K ⊗ Y`). Say in §2.2.1 what `B` is in each clause, add this step as a labeled statement with its route and a locator, and cite it from §3.3.3.

## R04 (P2) — The uniqueness in §3.2.2 holds only on cofibrant objects

As stated ("unique up to a zigzag of natural weak equivalences") it is false.

Take `C` the one-object category of `G = ℤ/2` and `γ` the point. `Γ(n) = Δ[n]` gives `L(X) = X/G`. Let `Γ''(n)` be `Δ[n] × EG` with `{v} × EG` collapsed to a point for each vertex `v`: Reedy cofibrant, levelwise contractible, `Γ''(0)` the point. On `Δ[1]` with trivial action the first functor gives `Δ[1]` and the second the unreduced suspension of `BG`, with `H₂ = ℤ/2`; no zigzag of objectwise weak equivalences joins them.

The source's comparison maps are weak equivalences on cofibrant objects, and it asks only that the composite with the Yoneda embedding be naturally weakly equivalent to `γ` (Dugger, *Universal homotopy theories*, Prop. 2.3; DuggerPresentations lines 335–345). Smallest change: "natural transformations that are weak equivalences on cofibrant objects, among left Quillen functors whose composite with the Yoneda embedding is naturally weakly equivalent to `γ`".

## R05 (P2) — The proof route of §2.1.1 applies §1.1.3 to cofibrations whose domains are not cofibrant, where its conclusion fails

§2.1.1 allows any small set `T` of cofibrations; §1.1.3 assumes cofibrant domains. Following the route gives an `L` whose values need not be local.

In `G`-simplicial sets (`G = ℤ/2`, projective) let `T` be the cofibration `∗ ⟶ ∗ ⊔ G`. For `Z = EG × K`, `K` a Kan model of the circle, `Z^G` is empty, so `Z ⟶ ∗` lifts against every pushout-product of `T` with a boundary inclusion; but `RMap(∗, Z) = Z^{hG} ≃ K` and `RMap(∗ ⊔ G, Z) ≃ K × K`, so `Z` is not `T`-local.

Smallest change, one clause at the start of the route: first replace `T` by cofibrations between cofibrant objects with the same image in the homotopy category, which §1.1.1 allows (HTT, Remark A.3.7.5).

## R06 (P2) — `SSet.IsWeakHomotopyEquivalence`, the only declaration under "From Tau Ceti", does not exist at the pinned Tau Ceti

A reader who looks for the supplier finds nothing, and the module docstring of `Suggested.lean` repeats the claim.

`#check @SSet.IsWeakHomotopyEquivalence` with `import TauCeti.AlgebraicTopology.SimplicialSet.WeakEquivalence` gives "Unknown constant". What the pin has is the scoped instance `SSet.modelCategoryQuillen.instCategoryWithWeakEquivalences` in that file, defined through geometric realization. The Lean file uses a definition made in Part KanQuillen's `Suggested.lean`.

Smallest change: either name Part KanQuillen's Conventions as the owner and drop the Tau Ceti line, or cite the pinned instance and state the Lean file with it. The second elaborates at the pin: with that import and `open SSet.modelCategoryQuillen`, `IsLocalObject` with `WeakEquivalence ((MonoidalClosed.pre i).app Z)` in its body type-checks.

## R07 (P2) — The Check of Layer 2 identifies the localization functor with the Postnikov section of Part KanQuillen §5.1.2, which fails for simplicial sets that are not Kan complexes

Part KanQuillen §5.1.2 defines the section for every simplicial set as the image in the coskeleton and proves its properties for Kan complexes only. For `n = 0`, `X = ∂Δ[2]`: simplices of `X` are determined by their vertices, so the section is `∂Δ[2]`, a circle, while the localization of `X` at `∂Δ[2] ⊆ Δ[2]` is contractible. Add "on Kan complexes" (or "applied to a Kan replacement").

## R08 (P2) — Layer 3 of EnrichedLocalization in the open pull request #2269 plans the same theorems

Two open roadmaps would own local objects, the localized model structure, the universal property of simplicial presheaves and Dugger's theorem.

At the head of #2269, `TauCetiRoadmap/ModelCategoryTheory/EnrichedLocalization/README.md` still has "Layer 3: Bousfield localization and Dugger's theorem", §3.1 to §3.4, on the same four subjects. The description says the series "will eventually supersede #2269", but neither README names an owner. Smallest change on this side: say in the description that this roadmap replaces Layer 3 of EnrichedLocalization and that #2269 is to be closed or to drop that layer before this merges; or cite that layer and plan only what it lacks.

## C01 — §3.3.3 localizes `U C` at "a small set `T` of maps", but `T⁻¹A` is defined in §2.1.1 only for cofibrations

Say "a small set `T` of cofibrations" (possible by §1.1.1), or that localization at `T` means the one at such a replacement.

## C02 — Two locators into *Universal homotopy theories* point at the neighbouring statement

§3.1.1 cites Prop. 3.4 for existence and connectedness of cosimplicial resolutions; Prop. 3.4 is the equivalence between factorizations through `U C` and resolutions, and the two facts are quoted from Hirschhorn in the proof of Prop. 2.3. §3.2.2 cites Prop. 2.3 for the coend formula, which is Prop. 3.4 and §9.5. Cite Prop. 3.4 with §9.5 in §3.2.2, and the proof of Prop. 2.3 or the primary source in §3.1.1.

## C03 — The module docstring of `Suggested.lean` does not say which headline theorems are not stated, or why

The file states §2.1.2 only. §2.1.1 for a general simplicial model category and Dugger's theorem (§3.3.3, §3.3.4) are absent; the pinned Mathlib has `SimplicialCategory` and `ModelCategory` but no simplicial model category, Quillen adjunction or Quillen equivalence. Name the two theorems and the missing carriers in the docstring.

## C04 — The Conventions give `HomotopicalAlgebra.IsLocalObject` as a Lean name, which is declared nowhere

The Lean file declares `TauCetiRoadmap.ModelCategoryTheory.BousfieldLocalization.IsLocalObject`, which includes being a Kan complex, while "`T`-local" in the README does not include fibrancy. Say that the `HomotopicalAlgebra` name is a proposed library name, and either rename the Lean predicate or say in §2.1.2 that it is the fibrant local objects.

## C05 — The supplier contracts and the description omit three sections the layers use

§2.1.1 needs Part AccessibleLimits §6.2.1 (present at this head, and Part AccessibleLimits now lists this roadmap as its consumer), §2.1.3 needs Part ModelCategories §2.3.2, and the Check of Layer 2 uses Part KanQuillen §5.1.2; none is under "From TauCetiRoadmap.ModelCategoryTheory". The description's sentence "Its supplier contracts cite, from this series: …" omits Part AccessibleLimits. Add the three sections to the contracts and AccessibleLimits to that sentence.

## N01 — `Suggested.lean` imports another roadmap's module

The second import is Part KanQuillen's `Suggested.lean`, a roadmap still in a pull request; the file should import `Mathlib` and individual `TauCeti.*` modules only. The second option of R06 removes the import.

## N02 — Four statements have no locator

§1.1.3 (first step of the proof of HTT Prop. A.3.7.3, under the cofibrancy hypothesis), §2.1.2, §2.2.3 and §3.1.2 (Dugger, *Universal homotopy theories*, the paragraph before Def. 3.1 and the remark after Def. 3.2).

## Previous findings

- R01 — not repaired: §3.3.1 still ends "and every object is a `λ`-filtered colimit of objects of `C`", citing Props 2.3, 7.3.
- R02 — not repaired: §3.3.2 still reads "for `M`, `C` as in §3.3.1 … the derived counit `L(Q(R X)) ⟶ X` is a weak equivalence for every fibrant `X`".
- R03 — not repaired: §2.2.1 still begins "a left Quillen functor `F : A ⥤ B` is left Quillen from `T⁻¹A` exactly when…", `B` unconstrained; *Needs* §2.1.1, §1.1.4.
- R04 — not repaired: §3.2.2 still says "unique up to a zigzag of natural weak equivalences among left Quillen functors with this property".
- R05 — not repaired: the route of §2.1.1 still begins "enlarge `T` by the pushout-products of §1.1.3" for any small set of cofibrations.
- R06 — not repaired: "From Tau Ceti" still lists only `SSet.IsWeakHomotopyEquivalence`; the docstring still calls it Tau Ceti's.
- R07 — not repaired: the Check still says "the localization functor is the Postnikov section of Part KanQuillen §5.1.2 up to weak equivalence".
- R08 — not repaired: the description still says only "will eventually supersede #2269"; #2269's EnrichedLocalization still has Layer 3, §3.1–§3.4.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.3.1 | `ℤ/2`-simplicial sets, `X = ∗` | filtered colimit of free `G`-sets is free; `∗` not free; Dugger II Prop. 4.7 reread: hocolim statement | false | R01 |
| §3.3.2 | Dugger II §6.1 reread | `C ⊂ M` only for simplicial `M`; general case: generators not a subcategory | overclaim | R02 |
| §2.2.1 | HTT A.3.7.9 reread; `B = M` of §3.3.3 | source: simplicial Quillen adjunction; README: any left Quillen `F`, any `B` | unsupported as used | R03 |
| §3.2.2 | `G = ℤ/2`, `Γ = Δ[•]` vs collapsed `Δ[•] × EG`, `X = Δ[1]` | `Δ[1]` (H₂ = 0) vs `ΣBG` (H₂ = ℤ/2) | uniqueness false | R04 |
| §2.1.1 route | `T = {∗ ⟶ ∗ ⊔ G}`, `Z = EG × K` | `Z^G = ∅` so lifting holds; `Z^{hG} ≃ K`, `K × K ≄ K` | statement true, route false | R05 |
| Layer 2 Check, Postnikov | `n = 0`, `X = ∂Δ[2]`; KanQuillen §5.1.2 reread | section = `∂Δ[2]` (π₁ = ℤ); localization contractible | false off Kan complexes | R07 |
| `IsLocalObject` / supplier | `#check @SSet.IsWeakHomotopyEquivalence` at the pin; probe with pinned instance | unknown constant; `IsLocalObject' : MorphismProperty SSet → SSet → Prop` elaborates | supplier absent | R06 |
| §2.1.1 *Needs* Part AccessibleLimits §6.2.1 (the only text the change outside the folder bears on) | section at this head | preimage of an accessible, accessibly embedded replete full subcategory under an accessible functor: accessible, accessibly embedded; as the route uses it | citation resolves | C05 |

The rows for the untouched statements stand as in the previous review, of `d0bfb5b`.

- The folder's diff since `d0bfb5b` is empty; outside it only Part AccessibleLimits' README and `Suggested.lean` changed (its §6.1.2 dropped, §6.2.1 kept; this roadmap cites only §6.2.1).
- Source locators reread: 3 (Dugger II Prop. 4.7, §6.1; HTT Prop. A.3.7.9).
- Library declarations opened at the pin: Tau Ceti `AlgebraicTopology/SimplicialSet/WeakEquivalence.lean` (no `SSet.IsWeakHomotopyEquivalence`).
- Cross-roadmap citations resolved again: Part AccessibleLimits §6.2.1, Part KanQuillen §5.1.2, EnrichedLocalization Layer 3 at the head of #2269.
- Dependency check output: `CYCLE through open pull requests: BousfieldLocalization (#4667) cites EnrichedCategories; EnrichedCategories (#4664) cites ModelCategoryTheory`; the same for EnrichedHomotopyTheory (#4666); `BousfieldLocalization (#4667) cites KanQuillen; EnrichedLocalization (#2269) cites ModelCategoryTheory`; `depcheck: 45 roadmaps, 153 edges, 3 problem(s)`. No UPWARD line.
- Elaboration of `Suggested.lean`: succeeds, `sorry` the only warning; the import of Part KanQuillen's module remains (N01).
- Overlap check: read EnrichedLocalization (#2269), ModelCategoryTheory family index and EnrichedHomotopyTheory (#4666), MonoidalModelCategories (#4665), PresentableInfinityCategories (#2270), GeneralizedCohomology and EtaleHomotopyTypes (main, as in the previous review); shared: local objects, the localized model structure, universality of simplicial presheaves and Dugger's theorem with EnrichedLocalization Layer 3, no single owner (R08); nothing shared with the others.
- Source independence: changed passages only: none changed, 0 passages compared; as in the previous review, largest share HTT, 9 of 21 locators; contents compared with HTT §A.3.7: independent.
- Research link: Layer 3 is Dugger's presentation theorem (Dugger 2001, two papers), which Lurie (HTT, 2017 version, proof of Prop. A.3.7.6) uses to identify presentable ∞-categories with combinatorial simplicial model categories; Layer 2 is HTT §A.3.7. Rests on the sources read; the README names no consumer.

## Not verifiable

- The published versions of Dugger's two papers: the arXiv versions were read; their numbering was not compared with the journal's.
- Hirschhorn's book, which Dugger quotes for cosimplicial resolutions: not read (the README does not cite it).
- Near-matches by docstring search for the three declarations: the service did not answer; the name search returned no hit.

Automatic checks set aside as false positives: the three reported cycles through open pull requests. The check treats the family index ModelCategoryTheory as one roadmap containing this folder; the citations it follows are of earlier Parts of the same stacked series, and the third goes through the family copy in #2269. The sibling Parts name this roadmap only as a consumer.

## Source issues

- **Gap** in HTT at the proof of Proposition A.3.7.3, printed page 909: the source says that after enlarging S an object is fibrant and S-local exactly when it extends along every map of S; it should first replace S by cofibrations between cofibrant objects, as in Remark A.3.7.5, since the claim fails for `∗ ⟶ ∗ ⊔ G` in `ℤ/2`-simplicial sets; affects the proof.
- **Gap** in HTT at Proposition A.3.7.9, printed pages 912–913: the source states the result for any Bousfield localization A′ and reduces to A′ = S⁻¹A by Proposition A.3.7.4; it should assume A′ combinatorial or argue directly, since A.3.7.4 covers combinatorial localizations only; affects the proof.
- **Misprint** in HTT at the proof of Lemma A.3.7.1, printed page 908: the source says a trivial cofibration is chosen out of the pushout of A′ and Y over A; it should be the pushout of A and Y over A′; affects nothing.

## For the human reviewers

- Two open pull requests by different authors plan the same subject: this folder and Layer 3 of `TauCetiRoadmap/ModelCategoryTheory/EnrichedLocalization/README.md` in #2269, which also carries its own ModelCategoryTheory family. Which is kept is not stated in either README.
- HTT is cited in the author's PDF of 9 April 2017, read from the author's page, not in the published book; the README says so under References.
