# Review of BousfieldLocalization (pull request #4667 at c8478b9)
Folder: `TauCetiRoadmap/ModelCategoryTheory/BousfieldLocalization/`
**Verdict:** accepted

**Summary.** Accepted: no finding. The seven mathematical findings of the previous review are repaired, and each repaired statement was checked again against HTT §A.3.7 and Dugger's two papers and on the explicit examples; the five sorried theorems of `Suggested.lean` elaborate and none closes in one tactic. Four small corrections and three format notes remain, none blocking. One point is left to a human: Layer 3 of EnrichedLocalization in the open pull request #2269 plans the same subject, and the description says only that this series supersedes #2269.

## C01 — The description says the series "will eventually supersede #2269" but not what in #2269 this roadmap replaces

A reader of either pull request cannot tell that two open texts plan the same theorems. At the head of #2269, `TauCetiRoadmap/ModelCategoryTheory/EnrichedLocalization/README.md` has "Layer 3: Bousfield localization and Dugger's theorem" with §3.1 local objects and local equivalences, §3.2 the localized model structure, §3.3 universality of simplicial presheaves and §3.4 Dugger's presentation theorem: the subjects of Layers 1 to 3 here.

A sentence in the description would do: "This roadmap replaces Layer 3 (§3.1–§3.4) of EnrichedLocalization in #2269; #2269 is closed, or drops that layer, before this merges."

## C02 — The third Check after §3.3.4 points at "the last clause of §3.3.1", which is now the clause on factorizations

The Check (the point with trivial `ℤ/2`-action is not a filtered colimit of cofibrant objects) is about the second clause, the homotopy colimit over `C ↓ X`; the last clause of §3.3.1 is the one on functorial factorizations and `λ`-presentable objects. Write "the second clause of §3.3.1".

## C03 — §3.3.2 and the route of §3.2.2 use inputs that their locators and *Needs* lines do not name

An implementer of §3.3.2 has the locators "Props 3.3, 4.7 and §5 … §6.2, Lemmas 6.3, 6.4", but the step from the homotopy colimit of §3.3.1 to the derived counit is Cor. 4.4 with Prop. 4.2 (the derived counit is the canonical homotopy colimit over `C × Δ ↓ X`) and Prop. 4.6 with its proof in §8 (comparison with the homotopy colimit over `C ↓ X`); both proofs of Prop. 3.3 rest on them (DuggerPresentations lines 448–456 and 557–572). The *Needs* line of §3.3.2 names no section on homotopy colimits, although every step compares homotopy colimits (Part ModelCategories §3.1.1, §3.1.4, §6.2.2 are the ones §3.3.1 uses).

In the route of §3.2.2, the right adjoint preserves fibrations because the copower against `Γ(c)` sends horn inclusions to trivial cofibrations; Part ReedyCategories §4.2.1 (i) gives the cofibrations, and the weak equivalences are cited to Hovey through Dugger. The argument is the induction of §1.1.5 (gluing lemma, Part ModelCategories §3.2.5), which the *Needs* line of §3.2.2 does not list. Add the two locators to §3.3.2 and the sections to the two *Needs* lines.

## C04 — The description's list of suppliers omits Part AccessibleLimits

"Its supplier contracts cite, from this series: EnrichedCategories (#4664), Part WeakFactorizationSystems (#4659), …" has no Part AccessibleLimits, while §2.1.1 needs its §6.2.1 and the contracts have a subsection for it. Add "Part AccessibleLimits (#4658)".

## N01 — `Suggested.lean` imports two other roadmaps' modules

Besides `Mathlib` it imports the `Suggested.lean` of Part KanQuillen and of Part MonoidalModelCategories (both still pull requests), as `public import` in a `module` file; the house form is `import Mathlib` and individual `TauCeti.*` modules only. The three definitions used (`IsWeakHomotopyEquivalence`, `IsModelCategoryOver`, `IsCombinatorialModel`) are short enough to state here.

## N02 — "At Tau Ceti `main` after the pinned revision `2fd255d`" is a statement about a date

It stands in the Conventions, under "From Tau Ceti" and in the module docstring, and stops being true at the next change of pin. The owner of the definition for this family is Part KanQuillen's Conventions; citing that, with the name `SSet.IsWeakHomotopyEquivalence`, says the same without the revision.

## N03 — The first headline theorem calls the set of maps `S`, the rest of the README `T`

One letter throughout would help; the names of the five theorems of `Suggested.lean` appear nowhere in the README either.

## Previous findings

- R01 — repaired: §3.3.1 now reads "the tautological cocone on `C ↓ X ⥤ C ⥤ M` with point `X` exhibits `X` as a homotopy colimit", with Prop. 4.7(ii); DuggerPresentations line 397.
- R02 — repaired: §3.3.2 has a "(simplicial case)" and a "(general case)" with `C` "a small full subcategory of the Reedy cofibrant cosimplicial objects"; DuggerPresentations lines 430–436, 486–492.
- R03 — repaired: §1.1.5 is new and §2.2.1 reads "a Quillen adjunction from `A` to any model category `B` with small colimits", with a route through §1.1.5 and Part ModelCategories §2.1.4; route checked step by step.
- R04 — repaired: §3.2.2 reads "a zigzag of natural transformations that are weak equivalences at cofibrant objects", and the `ℤ/2` example is a Check.
- R05 — repaired: the route of §2.1.1 begins "replace `T` by a small set of cofibrations between cofibrant objects".
- R06 — repaired: the text now says the declaration is on Tau Ceti `main` and "not at the pin", used "through Part KanQuillen's restatement"; the file on `main` was read and has the class with the same body (N02 for the wording).
- R07 — repaired: "on Kan complexes the localization functor is the Postnikov section … Off Kan complexes the two differ".
- R08 — the text is unchanged ("will eventually supersede #2269") and EnrichedLocalization Layer 3 is still at the head of #2269. Weighed again: the sentence does say which plan is meant to remain, and what is left to do is on the other pull request; it is C01 and a question for the human reviewers, not held against this folder.
- C01, C02, C03, C04, N02 of the previous review — repaired. C05 — the contracts are complete; the description is C04. N01 — stands.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, Check on `∂Δ[n+1] ⟶ Δ[0]` | `n ≥ 1`; `n = 0` | fibre of `Map(Sⁿ, Z) ⟶ Z` is `Ωⁿ Z`: `π_m = 0`, `m ≥ n`; `n = 0`: `Z ⟶ Z × Z`, only empty or contractible | true; `n ≥ 1` needed | none |
| §1.1 (1.1.1–1.1.4) | `T = ∅`; HTT A.3.7.1, A.3.7.2 read; `n = 0` in 1.1.3 | `T = ∅`: all local, equivalences = weak equivalences; `∂Δ[0] = ∅` gives the map itself; left proper side is `B` | agree with source | none |
| §1.1.5 | `K = Δ[n]`, skeletal induction; `[K, Map(Y, G X)]` | `= Ho A(K ⊙ Y, G X) = Ho B(F(K ⊙ Y), X)`; `F(K ⊙ t)` weak equivalence by gluing | route sound | none |
| §2.1.1 and route | `T = {∗ ⟶ ∗ ⊔ G}`, `G = ℤ/2`, `Z = EG × K` | before replacement: `Z^G = ∅`, lifts, `K ≄ K × K`; after replacement domains cofibrant, §1.1.3 applies | statement and route sound | none |
| §2.1.2 / `exists_localizedModelCategory` | `S = ∅`; pushout square orientation; `simp` | fibrant = Kan; equivalences = weak homotopy equivalences; `g` is the pushout of `f` along `i`; `simp`: no progress | sound, not padding | none |
| §2.1.3 | injective–surjective structure on sets | (inj, surj) is a weak factorization system, all maps weak equivalences; cofibrations ≠ all maps | Check true | none |
| §2.2.1 | `p` fibration of `A` between fibrant local objects | factor `p = q j` in `T⁻¹A`: `j` local equivalence of local objects, so trivial cofibration of `A`; `p` retract of `q` | route sound | none |
| §2.2.2, §2.2.3 | HTT A.3.7.4, A.3.7.9; `A'` combinatorial | `A' = T⁻¹A`, `T ⊆ W_{A'}`, then §2.2.1; `Ho(T⁻¹A)(Y, Z) = π₀ Map(Y, Z)` | sound; README adds "combinatorial" where HTT omits it | none |
| Layer 2 Check, Postnikov | `n = 0`, `X = ∂Δ[2]`; Part KanQuillen §5.1.2 read | local: `π_k = 0`, `k ≥ n + 1`; section of `∂Δ[2]` is `∂Δ[2]`, localization `π₀ = ∗` | true as now stated | none |
| §3.1.1, §3.1.2 | Dugger I Defs 3.1, 3.2, proof of Prop. 2.3 | definition matches; latching map `∂Δ[n] ⊙ X ⟶ Δ[n] ⊙ X` cofibration for cofibrant `X` | sound | none |
| §3.2.2 | `C = ∗`; `G = ℤ/2`, `Γ = Δ[•]` against collapsed `Δ[•] × EG`, `X = Δ[1]` | `∫ⁿ Δ[0]_n · Γ(n) = Γ(0)`; `X/G = Δ[1]`, `H₂ = 0`; unreduced suspension of `BG`, `H₂ = ℤ/2` | uniqueness right at cofibrant objects only | C03 (route) |
| §3.3.1 | `ℤ/2`-simplicial sets, `X = ∗`; Dugger II 2.3, 4.7, 7.2, 7.3 | filtered colimit of free `G`-sets free; hocolim statement is 4.7(ii) | sound | C02 |
| §3.3.2 | Dugger II §5, §6.2 | simplicial: `C = M_λ^cof`, `Γ = Δ[•] ⊙ c`; general: `C = CR`, `γ = ev₀`, `Γ` inclusion | matches source | C03 |
| §3.3.3 / `exists_isQuillenEquivalence_localization` | `M` terminal; `simp` | `C = ∅`, presheaves terminal; Prop. 3.2 needs `U C` left proper, combinatorial; `simp` leaves the goal | sound, not padding | none |
| §3.3.4 / `…_simplicial`, `…_leftLinear` | `B = M`, `L = 𝟭` as wrong model | fails: `M` need not be left proper; `L X = ∫ᶜ X(c) ⊙ c`, `L(K × X) ≅ K ⊙ L X` | sound, not padding | none |
| §2.1.1 / `exists_leftBousfieldLocalization` | `T = ∅`; which model structure each class refers to | `N = MA`; every class given explicitly by `MA`, `N` or `MS`; `T` restricted to cofibrant domains, said in the docstring | sound; `simp`: no progress | none |
| `IsQuillenEquivalence`, `projectiveCofibrations` | elaborated types | `N` explicit on the source, instance on the target; `monomorphisms.rlp` levelwise, then `llp` | as README §3.2.1, Part ModelCategories §2.2.1 | none |

Downstream use: left Bousfield localization exists (§2.1.1), 6 clauses: simplicial model category → Part MonoidalModelCategories §3.1.1, `IsModelCategoryOver`; combinatorial → Part ModelCategories §4.1.1, `IsCombinatorialModel`; left proper → Part ModelCategories §3.3.1, `IsLeftProperModel`; small set of cofibrations → Mathlib `MorphismProperty.IsSmall`; local objects and equivalences → §1.1.1, `IsFibrantLocal`, `mapSpaceMap`; model structure → Mathlib `ModelCategory`. Taken from the first headline theorem.

Downstream use: Dugger's theorem (§3.3.3, §3.3.4), 5 clauses: combinatorial `M` → `IsCombinatorialModel`; small `C` → Mathlib `SmallCategory`; projective structure on simplicial presheaves → §3.2.1, `projectiveCofibrations`, `levelwiseWeakEquivalences`; localization → §2.1.1, §2.2.2; Quillen equivalence → Part ModelCategories §2.2.1, `IsQuillenEquivalence`. Taken from the second headline theorem; the description names a rework of #2270 as the consumer.

- Source locators checked against the text: 27 (HTT §A.3.7: 13; Dugger I: 7; Dugger II: 7), all at the stated numbers.
- Library declarations opened at the pin: Mathlib `ObjectProperty/Local.lean`, `Localization/Bousfield.lean` (`isLocal`), `Presentable/OrthogonalReflection.lean` (`isRightAdjoint_ι_isLocal`), `Monoidal/Action/LinearFunctor.lean` (`LeftLinear`), `SimplicialSet/CategoryWithFibrations.lean` (`J`); pinned Tau Ceti has no `SSet.IsWeakHomotopyEquivalence`, Tau Ceti `main` has it.
- Cross-roadmap citations resolved at this head, whose supplier folders equal the current heads of the earlier Parts: 42 sections in 8 roadmaps, all present with the cited subject; each supplier lists this roadmap as consumer.
- Dependency check: `depcheck: 46 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: targeted build succeeds, `sorry` the only warning (5 theorems); `#check` of the definitions compared with the README; `simp` in place of each `sorry` closes none.
- Overlap check: read EnrichedLocalization (#2269), MonoidalModelCategories (#4665), EnrichedHomotopyTheory (#4666), the ModelCategoryTheory index (main and #2269), AccessibleLimits and GeneralizedCohomology (main), PresentableInfinityCategories (#2270); shared: local objects, the localized model structure, universality of simplicial presheaves and Dugger's theorem with EnrichedLocalization Layer 3, declared superseded by this series (C01, human reviewers); nothing shared with the others.
- Source independence: 32 passages compared with 3 sources, none shared; largest share HTT, 13 of 27 locators; contents compared with HTT §A.3.7: independent (1.1.3, 1.1.5, 2.1.2, 2.2.3 are not statements of the section, A.3.7.9 is placed before A.3.7.4, and the order kept is forced by §1.1.2 → §2.1.1 → §2.2.1).
- Research link: Layer 3 is Dugger's presentation theorem (Dugger 2001, both papers); Lurie (HTT, proof of Prop. A.3.7.6) uses it with §A.3.7, here Layers 1–2, to identify presentable ∞-categories with combinatorial simplicial model categories. Rests on the sources read; the README names no consumer.

## Not verifiable

- The published versions of Dugger's two papers: the arXiv versions were read, as the README says it cites.
- Hovey's and Hirschhorn's books, quoted by Dugger for cosimplicial resolutions: not read; the README cites them only through Dugger.

Automatic checks set aside as false positives: the report that the pull request changes fifteen files in other roadmap folders. This head sits on the earlier Parts of the stacked series as they were before the base branch was rewritten; those folders are the base's own, and they differ from the base as it is now in one line of Part WeakFactorizationSystems' Lean file. A rebase on the present base removes them from the diff.

## Source issues

- **Gap** in HTT at the proof of Proposition A.3.7.3, printed page 909: the source says that after enlarging S an object is fibrant and S-local exactly when it extends along every map of S; it should first replace S by cofibrations between cofibrant objects, as in Remark A.3.7.5; affects the proof.
- **Gap** in HTT at Proposition A.3.7.9, printed pages 912–913: the source states the result for any Bousfield localization A′ and reduces to S⁻¹A by Proposition A.3.7.4; it should assume A′ combinatorial, since A.3.7.4 covers combinatorial localizations only; affects the proof.
- **Misprint** in HTT at the proof of Lemma A.3.7.1, printed page 908: the source says a trivial cofibration is chosen out of the pushout of A′ and Y over A; it should be the pushout of A and Y over A′; affects nothing.
- **Misprint** in DuggerPresentations at the proof of Lemma 6.3, printed page 11: the source says latching maps are factored as cofibrations followed by trivial cofibrations; it should be cofibrations followed by trivial fibrations; affects nothing.
- **Misprint** in DuggerPresentations at the end of the proof of Lemma 6.3, printed page 12: the source says the map f∗ goes from the homotopy colimit over C ↓ X to that over CR ↓ X; it should be the reverse, as in the statement; affects nothing.

## For the human reviewers

- Two open pull requests by different authors plan the same subject: this folder and Layer 3 of `TauCetiRoadmap/ModelCategoryTheory/EnrichedLocalization/README.md` in #2269. The description here says the series will supersede #2269; nothing in #2269 says so.
- HTT is cited in the author's PDF of 9 April 2017, from the author's page, not the published book; the README says so under References.
- `Suggested.lean` imports the `Suggested.lean` modules of two sibling roadmaps that are still pull requests (line 4, line 5); whether the family may do so is a rule of the repository.
