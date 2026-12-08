# Review of ModelCategories (pull request #4660 at fb3fc5e)
Folder: `TauCetiRoadmap/ModelCategoryTheory/ModelCategories/`
**Verdict:** needs changes

**Summary.** Changes are needed, for one statement: §6.2.2 asserts that every diagram in an accessible model category has a cocone exhibiting a homotopy colimit, which is false (a cocone on the span `Δ[0] ⟵ ∂Δ[1] ⟶ Δ[0]` is a vertex, and the homotopy pushout is a circle); four later Parts cite that section. The seven findings of the previous review are all repaired at this head, and every locator that could be read (Cisinski, HTT, HKRS, GKR, Rosický, Beke, Simpson, Joyal–Tierney, Berger–Moerdijk, Muro) supports its statement. Five small corrections and two format notes are attached, none blocking; the relation to pull request #2269 and the Tau Ceti pin are left for a human.

## R01 (P1) — §6.2.2 is false: a diagram in an accessible model category need not have any cocone exhibiting a homotopy colimit

Parts KanQuillen, MonoidalModelCategories, EnrichedHomotopyTheory and BousfieldLocalization are listed as using §6.2.2, and the last clause of §6.2.5 speaks of "the diagram on `J` of homotopy colimits over `J'`"; an implementer of "every diagram has a cocone exhibiting a homotopy colimit and a cone exhibiting a homotopy limit" (lines 665–667) is asked to prove something that fails.

Take simplicial sets with the Kan–Quillen structure (combinatorial, hence accessible) and the span `F = (Δ[0] ⟵ ∂Δ[1] ⟶ Δ[0])`. A cocone on `F` with point `Y` is a map `colim F = Δ[0] ⟶ Y`, a vertex. By §3.2.1 the span `F' = (Δ[1] ⟵ ∂Δ[1] ⟶ Δ[1])` is projectively cofibrant, and `F' ⟶ F` is a levelwise weak equivalence; `colim F'` is the circle with two edges, with `H₁ = ℤ`. By §3.1.4 the cocone exhibits a homotopy colimit exactly when `colim F' ⟶ Y` is a weak equivalence; that map factors through `Δ[0]`, so it is zero on `H₁` and is never one. Dually, a cone on a cospan with point `X` is a map `X ⟶ lim F`. The second Check of §3.3 is the same phenomenon (`0 ⟵ S ⟶ 0` has colimit `0` and homotopy pushout the shift of `S`), and HTT, Rem. A.2.8.8, which §6.2.3 cites, says exactly this for Kan extensions and gives the true statement: such a map exists after replacing the diagram by a weakly equivalent one.

Smallest change: "for an accessible model category `M` and every small category `J`, `colim` composed with the localization has a left derived functor for the levelwise weak equivalences, left adjoint to `Ho(const)` (so the hypothesis of §3.1.3 holds); every diagram `F` receives a levelwise weak equivalence `F' ⟶ F` from a diagram with a cocone exhibiting a homotopy colimit (the colimit cocone of a projectively cofibrant `F'`), and maps by a levelwise weak equivalence `F ⟶ F''` to a diagram with a cone exhibiting a homotopy limit (the limit cone of an injectively fibrant `F''`)." The three simplicial-set values above would make a negative-control Check.

## C01 — The three Tau Ceti lemmas are cited at "Tau Ceti `main` (after `2fd255d`)", not at the pin

The *Needs:* lines of §1.1.2 and §1.3.1 (lines 105, 153–154), "Scope and ownership" (line 741) and "From Tau Ceti" (line 793) cite `CategoryTheory.LocalizerMorphism.Derives.isLeftDerivedFunctor_comp`, `isRightDerivedFunctor_comp` and `isLeftDerivedFunctor₂_comp`. I read `TauCeti/CategoryTheory/Localization/DerivabilityStructure/Derives.lean` on Tau Ceti's main branch: the three lemmas are there with the cited names and the statements §1.1.2 and §1.3.1 use. At the pinned revision the file is absent, as the README says. No statement is unowned (the absoluteness clause is a "Prove" target of §1.1.2 and is stated in `Suggested.lean`), but "after `2fd255d`" describes a moment, and "already in the library" is not yet true of the library the roadmap is built against. Once the pin includes the file, cite the declarations by name and file alone; until then, would you say "in Tau Ceti, not yet at the pin" once, in "From Tau Ceti", and drop the revision from the *Needs:* lines?

## C02 — `exists_modelCategory_of_smith` leaves out the combinatoriality that §4.2.2 states, and the clause is statable

The docstring says "its combinatoriality (README §4.2.2) is not stated here". The existence of a small set generating the trivial cofibrations is the content of Smith's argument, and it needs no new definition: adding to the conclusion

```lean
        ∧ ∃ J : MorphismProperty C, J.IsSmall.{w} ∧ J.rlp.llp = I.rlp.llp ⊓ W
```

elaborates at the pins (`sorry` the only warning). Would you add it, or the fibrations `(I.rlp.llp ⊓ W).rlp`?

## C03 — The last clause of §6.2.5 refers to "the diagram on `J` of homotopy colimits over `J'`", which is not a diagram in `M`

Lines 690–691. Homotopy colimits over `J'` are defined up to isomorphism in the homotopy category and, by R01, need not be points of cocones on the given diagram, so a reader cannot tell which diagram on `J` is meant. With §6.2.3 the statement can be written exactly: if `F ⟶ pr^* G` exhibits `G : J ⥤ M` as a homotopy left Kan extension of `F : J × J' ⥤ M` along the projection, then a cocone on `G` exhibits a homotopy colimit exactly when the composite cocone on `F` does.

## C04 — The proof route of §6.2.6 reduces to "a generating projective cofibration", which §6.1.3 provides only for cofibrantly generated `L`

The statement is for accessible model categories; the *Needs:* line cites §6.1.3, whose generators `D(d, −) · j` exist for combinatorial or cofibrantly generated `M`. The adjunction of two variables, now a hypothesis, gives the accessible case without generators: the pushout-product of `i` and `j` lifts against a fibration `p` of `M` exactly when `j` lifts against the pullback-hom of `i` and `p`, which is levelwise the pullback-hom of `i(d)` and `p`, a fibration by §2.4.1 since injective cofibrations are levelwise, trivial if `i` or `p` is. One sentence saying which route covers the accessible case would do.

## C05 — The description says the index gains only this Part's entry; it also gains a section

"Besides its own directory it touches only `TauCetiRoadmap/ModelCategoryTheory/README.md` (this Part's entry in the family index)." The change to that file also adds the section "Scope and boundaries". Text that would be right: "(this Part's entry in the family index and the section 'Scope and boundaries')".

## N01 — The route of §2.3.2 passes from "bijections on homotopy classes into every fibrant object" to "weak equivalence", which is §1.1.4; its *Needs:* line (line 239) does not list §1.1.4.

## N02 — `SolutionSetCondition` (§4.2.1) has the short name of Mathlib's `CategoryTheory.SolutionSetCondition`, the condition on a functor that the *Needs:* line of §4.2.1 uses, and the file opens `CategoryTheory`; a name of its own (for instance one that says it is a condition on a class at a set of maps) would keep the two apart.

## Previous findings

- R01 (three Tau Ceti lemmas and `ModelCategory.under` absent) — repaired for `Under X`: "for an object `X` of a model category `C`, `Under X` is a model category" is now a target of §2.1.2 with a route through `ModelCategory.over`, `ModelCategory.transport` and `Over.opEquivOpUnder`, all present at the pin. Partly for the lemmas: they are now cited "at Tau Ceti `main` after the pinned revision", where I found them; see C01.
- R02 (saturation unowned) — repaired: §1.1.4 "a map `f` of `C` is a weak equivalence exactly when `L.map f` is an isomorphism", listed in the *Needs:* lines of §2.1.4, §2.2.1, §3.1.4, §3.2.4, §3.3.2 and stated in `Suggested.lean`.
- R03 (left Quillen bifunctor) — repaired: "it preserves initial objects in each variable"; the earlier counterexample `F(X, Y) = G(Y)` now forces `G` constant at the initial object. §6.2.6 assumes the adjunction of two variables.
- R04 (parallel maps) — repaired: "if a map out of the initial corner is a weak equivalence, so is the parallel map into the terminal corner", and dually in §3.2.7.
- R05 (first Check of Layer 2) — repaired: the target is now the structure with all maps weak equivalences and cofibrations; the two non-examples are a separate Check.
- R06 (first Check of §3.3) — repaired: "`S` the complex `ℤ` in degree `n`".
- R07 (headlines absent from `Suggested.lean`) — repaired: §1.1.2, §2.1.3, §3.3.2, §4.1.3, §5.1.2 and §6.1.2 are stated; see C02 for one clause of §4.2.2.
- C01–C04 and N01–N03 of the previous review are repaired (§4.3.1 has its own route; the supplier contracts list exactly the sections the *Needs:* lines use; Rem. A.2.8.4 is cited; §3.3.2 reads "every pushout square of a map between cofibrant objects"). C05 is repaired by the paragraph on GeneralizedCohomology. C06 is carried as C05 above. The question on §3.1.5 is answered by the added hypothesis "whose cofibrant diagrams are levelwise cofibrant".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.2.2 | sSet, span `Δ[0] ⟵ ∂Δ[1] ⟶ Δ[0]` | cocone = vertex of `Y`; `colim F'` circle, `H₁ = ℤ`; induced map zero on `H₁` | false | R01 |
| §1.1 (1.1.1–1.1.4) | Cisinski 2.2.7, 2.2.19, 2.3.3, 2.3.4, 2.3.6 read; identities needed for `F(p)F(s) = id` | hypotheses agree; Lean has `ContainsIdentities` and two out of three | sound | none |
| §1.2.1 | two structures on sets with all maps weak equivalences | derived functor = Kan extension along `Set ⟶ pt` for both: limit `∅`, colimit `pt` | sound | none |
| §1.3.1 | `Derives.isLeftDerivedFunctor₂_comp` read on Tau Ceti main; Mathlib `Product.lean`, `LeftDerivedTwo.lean` present | lemma has the cited name; absent at pin | sound, pin | C01 |
| §2.1 (2.1.1–2.1.4) | Cisinski 2.3.7–2.3.9; Joyal–Tierney 7.15; `Over.opEquivOpUnder : Over (op X) ≌ (Under X)ᵒᵖ` | locators match; 7.15 has "fibration between fibrant objects" | sound | none |
| §2.2 | HTT A.2.5.1; identity trivial ⟶ (all, all, isos) on sets | every map ↦ cofibration, bijection ↦ trivial cofibration; `Ho`: `Set ⟶ pt`, not an equivalence | sound | none |
| §2.3 | HTT A.2.3.1; Muro §1 cites Joyal E.1.10 | statements match; route of 2.3.2 uses §1.1.4 | sound | N01 |
| §2.4.1 | `∅ ⟶ X` with `j : K ⟶ L`; `F(X, Y) = G(Y)` | source `F(X,K) ⊔_{F(∅,K)} F(∅,L) = F(X,K)`; `G(Y)` initial for all `Y` | sound | none |
| §3.1 | trivial sets; `J = ∅`; finite sets, infinite discrete `J` | colimit cocones; singleton ↔ singleton; `|Y|^|X|` finite against `Y^J` infinite | sound | none |
| §3.2 | Cisinski 2.3.11–2.3.13, 2.3.17–2.3.19, 2.3.22–2.3.26, 2.3.29; sets `2 ⟶ 1` square | locators match; stated direction holds, converse instance not asserted | sound | none |
| §3.3 | `D = (ℤ = ℤ)`, `S = ℤ` in degree `n`; `0 ⟵ S ⟶ 0` | projection is a chain map; pushout `S ⟶ 0`, not a quasi-isomorphism; homotopy pushout `S[1] ≠ 0` | sound | none |
| §3.3.2 in Lean | `IsPushout f i j g`, `f` weak equivalence, `i` cofibration | conclusion on `g : B ⟶ Y`, the cobase change of `f`; Cisinski 2.3.27, 2.3.28 | sound | none |
| §4.1 | HKRS 3.1.6, 3.1.7; Rosický 5.1, 5.2 (2); HTT A.2.6.1, A.2.6.8; sets with `I = J = {∅ ⟶ ∗}` | `I.rlp` surjections, `I.rlp.llp` injections | sound | none |
| §4.2.2 | Beke 1.5, 1.7, 1.15; HTT A.2.6.10; `W` bijections, `I` two maps; `W` all, `I = {∅ ⟶ ∗}` | `I.rlp` bijections ≤ `W`; surjections ≰ bijections; injective–surjective structure | sound | C02 |
| §4.2.3, §4.2.4 | Simpson 9.9.7 (arXiv); HTT A.2.6.12, A.2.6.15 | hypotheses agree clause by clause | sound | none |
| §4.3 | monomorphism of `Cat` through which all `[1] ⟶ B` factor | bijective on morphisms, hence on objects; `I.rlp` = surjective on objects, full, faithful | sound | none |
| §5.1 | HKRS 2.1.3, 2.1.4, 3.3.4; GKR 2.3, 2.7; diagonal `Set ⟶ Set × Set` | induced `W` bijections, fibrations surjections; `llp` = injections ≰ bijections | sound | none |
| §5.2, §5.3 | HKRS 2.2.1, 2.3.5; Berger–Moerdijk 2.5, 2.6 | hypotheses agree; path-object argument recomputed with two out of six | sound | none |
| §6.1 | HKRS 3.4.1; HTT A.2.8.2, A.2.8.4–A.2.8.6; `G`-sets | right adjoint of `ev_d` is a product, preserves trivial fibrations; free `G`-sets projective | sound | none |
| §6.2.1, §6.2.3–§6.2.6 | HTT A.2.8.7–A.2.8.9, A.2.9.27; comma projection a discrete fibration | right Kan extension along it is a product over the fibre; adjoint form of 6.2.6 computed | sound | C03, C04 |
| Lean headlines (17 theorems) | one tactic each: `rfl`, `infer_instance`, `simp`, `exact?` | none closes; left properness follows by one `exact` from the sibling pushout theorem | no padding | none |

- Source locators checked against the text: 62 (Cisinski 25, HTT 19, HKRS 8, GKR 2, Rosický 2, Beke 3, Simpson 1, Joyal–Tierney 1, Berger–Moerdijk 2, Muro 1); all support their statements.
- Library declarations opened at the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`): 34 names or files of "From Mathlib", all present; the three Tau Ceti lemmas absent at the pin and present on Tau Ceti main.
- Cross-roadmap citations resolved at this head: 11 sections of Part WeakFactorizationSystems and 7 of Part AccessibleLimits; every one exists with the subject the contract gives, and the two contract lists equal the sections the *Needs:* lines use.
- Elaboration: `Suggested.lean` elaborates with 17 `sorry` warnings and nothing else. `#check @name` for all 26 declarations compared with the README: no binder lost, generality equal.
- Dependency check output: `depcheck: 46 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. The other automatic checks passed.
- Against its base the pull request changes its folder and the family index (12 lines) only.
- Downstream use: projective and injective structures (§6.1.2, used by four later Parts), 5 clauses: accessible model category → §4.1.1 and `IsAccessibleModel`; small `J` → Mathlib; levelwise classes → Mathlib `MorphismProperty.functorCategory`; model structure as a term → Mathlib `ModelCategory`; accessibility of the result → §4.1.1.
- Downstream use: acyclicity theorem (§5.1.2), 5 clauses: accessible `M` → §4.1.1; locally presentable `C` → Mathlib `IsLocallyPresentable`; right adjoint → Mathlib; created classes → `inverseImage`; acyclicity → Mathlib `llp`. Derived adjunction (§2.1.3), 3 clauses: left Quillen → §2.1.1; localizations → Mathlib; derived functors and adjunction → Mathlib.

Overlap check: read MonoidalModelCategories, ReedyCategories, WeakFactorizationSystems, EnrichedHomotopyTheory, SimplicialCategories and the ModelCategories folder of #2269 (open), AccessibleLimits and GeneralizedCohomology (main). Left Quillen bifunctors: owner this Part §2.4.1, cited by MonoidalModelCategories. Model structures on `Under Δ[0]` and symmetric spectra: owner GeneralizedCohomology, as "Scope and ownership" says. The whole folder is also added by #2269, with the same declaration names (for the human reviewers). Main has no ModelCategories folder: no second copy. Nothing else shared.

Source independence: 44 passages compared with 10 sources, none shared beyond formulas and standard names; largest share HTT, 18 of 67 parenthetical citations (Cisinski 17, Hovey 14); contents compared with HTT §A.2 and Cisinski §2.3: independent (HTT's order A.2.3, A.2.4, A.2.5, A.2.6, A.2.8 appears here as §2.3, §3.3, §2.2, Layer 4, Layer 6, with Layer 5 from HKRS; Layers 1–3 follow the dependency derived functors → Quillen adjunctions → homotopy colimits). Hovey and Hirschhorn could not be read.

Research link: The headlines are Smith's recognition theorem (Beke 2000), the acyclicity theorem for induced model structures (Hess–Kędziorek–Riehl–Shipley 2017; Garner–Kędziorek–Riehl 2020) and accessible model categories (Rosický 2017), prerequisites of the model-categorical foundations of higher category theory (Lurie 2009; Cisinski 2019). Rests on the README's references and the texts read.

## Not verifiable

- Hovey, *Model Categories* (Lemma 1.1.12, Prop. 1.2.8, Thm 1.2.10, §1.3 items, Def. 2.1.17, Thm 2.1.19, Def. 4.2.1, Prop. 4.3.1, Thm 5.1.3): no legal copy found.
- Hirschhorn (Prop. 8.5.4, Thm 11.6.1): no legal copy found.
- Crans; Joyal–Tierney, *Strong stacks*; Kahn–Maltsiniotis; Rezk's note; Joyal's CRM notes (Prop. E.1.10, confirmed only as cited by Muro, §1): not read; the statements of §2.3.2, §4.3.2 and §5.1.3 were checked as mathematics.

Automatic checks set aside as false positives: the report that 25 of the 26 declarations lost a section binder; the elaborated types carry every instance their README statements need, and the difference is in universe names only.

## Source issues

- none

## For the human reviewers

- **Scope.** Open pull request #2269 adds the same folder with the same declaration names and conflicts with this one; the description says this series "will eventually supersede #2269". Which text merges is decided in neither.
- **Scope.** LocalizationOfDGCategories (#3788) cites this Part in #2269's numbering ("Part ModelCategories §3.5" for homotopy pushouts); at this head that subject is §3.2.
- **Scope.** §1.1.2 and §1.3.1 use three lemmas that Tau Ceti's main has and the pinned revision `2fd255d` lacks (C01); whether to move the pin before merging is the operators' decision.
- **Licence.** Cisinski and HTT were read from their authors' pages; Rezk's note and Joyal's CRM notes are unpublished and are cited for §4.3.2 and §2.3.2.
- **Not tested.** Hovey (14 citations) and Hirschhorn could not be read: wording and arrangement were not compared with them.
