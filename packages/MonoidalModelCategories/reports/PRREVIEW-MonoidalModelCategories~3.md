# Review of MonoidalModelCategories (pull request #4665 at 1bd8212)
Folder: `TauCetiRoadmap/ModelCategoryTheory/MonoidalModelCategories/`
**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: §5.1.1 and §3.3.2 state again, without citing it, what GeneralizedCohomology §G2.11 on main already plans for the Kan–Quillen base (the monoidal model axiom, stability of weak equivalences under filtered colimits, the enriched Quillen equivalence criterion). The six findings of the previous review are all repaired, and I found no false statement in the mathematics of this head: every Check recomputes, the ten Lean statements elaborate and none closes in one tactic. There are three small corrections and two format notes, none blocking; Hovey's book, which carries the largest share of the locators, could not be read, and that and the older parallel plan in #2269 are left to the human reviewers.

## R01 (P2) — §5.1.1 and §3.3.2 restate targets that GeneralizedCohomology §G2.11 on main already owns, and the README never mentions that roadmap

A reader of main finds two roadmaps that each plan a proof that simplicial sets with the Kan–Quillen structure form a monoidal model category, with nothing saying which one an implementer should prove or how the two relate. GeneralizedCohomology §2.11 (G2.11) on main asks, "for the fixed Cartesian Kan–Quillen base", for "combinatoriality, product stability of monomorphism cofibrations, filtered-colimit stability of weak equivalences and the monoidal model axiom", and further down for "the enriched Quillen-equivalence criterion for Kan–Quillen simplicial model categories" with an enriched right adjoint and every object of the source cofibrant. §5.1.1 here (line 451) states the first, and its Lean form `isMonoidalModelCategory_sSet` is quantified over every model structure with these cofibrations and fibrations, so it is literally the same theorem about GeneralizedCohomology's `kanQuillen_modelCategory`; §3.3.2 (line 265) is the second for a general `V`. The words "GeneralizedCohomology" do not occur in this README, whereas the sibling Parts KanQuillen and ModelCategories each carry a paragraph in their scope sections settling the same question for their own targets.

Smallest change: a paragraph in "Scope and ownership", in the manner of Part KanQuillen's, saying that GeneralizedCohomology §G2.11 states the monoidal model axiom and filtered-colimit stability for its own Kan–Quillen structure and the Quillen equivalence criterion for simplicial model categories; that §5.1.1 is the same statement for the structure of Part KanQuillen §1.2.1, the two structures agreeing by Part KanQuillen §6.1.1; and that §3.3.2 is the form for a general symmetric `V` on homotopy categories. The instances GeneralizedCohomology proves for spectra (pushout-product and monoid axioms, transferred structures on modules and algebras, its stage G2.4) stay its own and deserve the same one sentence that Part ModelCategories gives them.

## C01 — The homotopical hypothesis of §4.4.1 does not say which map is required to be an isomorphism

At line 396 the hypothesis reads "homotopy colimits over `J` in `V` commute with the derived tensor product in each pair of variables". The source (Higher Algebra, Lemma 4.1.8.13) assumes instead that the nerve of `J` is sifted, so this hypothesis is the roadmap's own and an implementer has only this phrase to go on. From the proof route the intended statement seems to be: for diagrams `X, Y : J ⥤ V` with cofibrant values, the canonical map from the homotopy colimit of `j ↦ X(j) ⊗ Y(j)` to the derived tensor product of the two homotopy colimits is an isomorphism in the homotopy category. Writing that sentence in place of the phrase would fix the quantifiers.

## C02 — §4.2.4 needs a compatibility between the action of `V` and the tensor product of `M` that it does not state

The item (line 353) takes "an accessible `V`-model category `M` that is closed monoidal", as HKRS, Thm 2.2.3 does. The proof there builds cylinder objects by letting `V` act on right `A`-modules, which needs natural isomorphisms `K ⊙ (X ⊗ Y) ≅ (K ⊙ X) ⊗ Y` compatible with the associators; the source uses this without stating it (HKRS line 468), and without it `K ⊙ M` has no `A`-module structure. Saying so in the hypothesis (for instance: the action of `V` on `M` is through a monoidal left Quillen functor `V ⥤ M`, or `V = M`) would let the item be implemented as written.

## C03 — The description still omits Part AccessibleLimits among the cited suppliers

"Its supplier contracts cite, from this series: EnrichedCategories (#4664), Part WeakFactorizationSystems (#4659), Part ModelCategories (#4660), Part ReedyCategories (#4661), Part KanQuillen (#4663)." The contracts at this head also list Part AccessibleLimits §5.2.2 (line 614), used by §4.2.1 to §4.2.4, §4.3.1 and §4.5.3; add "Part AccessibleLimits (#4658)" to the sentence. The description also does not say that this head adds §5.2.4 (weighted homotopy colimits over a dualizable Reedy category), which is new since the description was written; one clause in the summary would cover it.

## N01 — `isCofibrant_and_monoidAxiom_sSet` introduces the model structure with `letI` inside its statement

The companion theorem passes the structure explicitly (`@IsMonoidalModelCategory SSet.{u} _ M _`); the same style here (`@IsCofibrant _ _ M.categoryWithCofibrations …`, or a local instance binder) keeps the signature free of `letI`.

## N02 — Several Lean declarations are not named in the README

`IsCombinatorialModel`, `tensorTrivialCofibrations` and the ten theorem names appear only in the Lean file, so a reader of §4.2.1 or §5.1.1 cannot find the formal statement from the prose. The four definitions that are named ("In `Suggested.lean`, `MonoidAxiom`") show the form.

## Questions for the author

- §2.1.1 cites Hovey, Lemma 4.2.7 for the equivalence of the unit axiom with "`X ⟶ Hom(Q𝟙, X)` is a weak equivalence for fibrant `X`". I could not read the book; I found this equivalence only in Hovey 1998 (the paragraph after Def. 1.2, credited there to Schwede). Is it in Lemma 4.2.7, or should the locator be the 1998 paper?

## Previous findings

- R01 (constant bifunctor) — repaired: the Lean structure now has `isInitial_left` and `isInitial_right`, and §1.1.3 reads "a Quillen adjunction of two variables induces an adjunction of two variables between the homotopy categories".
- R02 (sets with the trivial structure) — repaired: the Conventions now say "a `V`-model category exactly when the codiagonal `Y ⊔_X Y ⟶ Y` of every cofibration `X ⟶ Y` is a cofibration", with the injective–surjective structure as the negative control.
- R03 (Over and Under) — repaired: §3.1.2 reads "For `V` whose unit is terminal and cofibrant, as for simplicial sets, `Over` and `Under` categories …", and the vector-space instance is a Check.
- R04 (unit of the pushout-product) — repaired: "with pushouts and an initial object, both preserved by `⊗` in each variable".
- R05 (unit axiom for `⊗_A`) — repaired: the clause is split, "satisfies the pushout-product axiom and the monoid axiom (Schwede–Shipley, Thm 4.1 (2))" and, with `A` cofibrant or a cofibrant unit, "(Hovey 1998, Prop. 2.8)", which I read and which says this.
- R06 (headlines in Lean) — repaired: ten statements for §2.1.2, §2.3.1, §3.2.1, §4.2.1, §4.3.1 and §5.1.1, and the docstring lists five headlines as not statable with the missing carrier of each.
- C01 to C07, N01, N02 — repaired: the missing Tau Ceti file is no longer cited; every `*Needs:*` citation is in the contracts and conversely; "neither DerivedModuleAlgebra nor DGAInfinity constructs them"; the arXiv numbering of Schwede–Shipley is given; §4.3.3 uses the source's sides and says "symmetric"; §2.1.3 has the unit condition; the HTT locators say what each supports; the structures on sets are defined in the Conventions; the constant bifunctor is a Check.
- C08 (description) — not repaired: the sentence is unchanged; see C03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Left Quillen bifunctor; `cofibration_map` | constant bifunctor `G(∅)=2`, `G(X)=∗`; `∅→A` against `j` | pushout-products isos but `F(∅,Y)=G(Y)` not initial: excluded; with initial values `(∅→A)□j = F(A,j)` | true | none |
| 1.1 Checks, product of sets | `(∅→∗)□(∅→∗)`, `(∅→∗)□(2→∗)` | `∅→∗`; `2→∗`; first not a bijection, so not Quillen into the trivial structure | true | none |
| 2.1 Monoidal model category, unit axiom | surjective–injective sets; Lean form "every `q : Q ⟶ 𝟙`" | cofibrant objects `{∅}`, `Q𝟙=∅`, `∅×∅→∅` iso; any `Q` lifts through `Q𝟙`, Ken Brown | true, forms agree | none |
| 2.1.3 weak monoidal pairs compose | `F'F(X⊗Y) → F'(FX⊗FY) → F'FX⊗F'FY`; unit | first map `F'` of a weak equivalence of cofibrants; `F(Q𝟙)` is a cofibrant replacement of the unit | true | none |
| 2.2 Pushout-product on arrows | `(∅→𝟙)□f` with `∅⊗Y≅∅`; (Set, ⊔) | source `𝟙⊗X ≅ X`, map `f`; disjoint union now excluded by the hypothesis | true | none |
| 2.3 Homotopy category; `exists_monoidalCategory_localization` | ℤ/2 Check; derived bifunctor given as `T` | `ℤ/2 ⊗ (ℤ →2 ℤ)` has `H⁻¹=ℤ/2`, `ℤ/2⊗ℤ/2` has none; statement needs associators, not one tactic | true | none |
| 3.1 `V`-model categories; Over/Under | Set trivial, fold `2→∗`; Vect_k Over `k`; Under: `∅⊙(X→A)`, `𝟙⊙(X→A)` | codiagonal `Y⊔_X Y→Y`; `Hom((k,𝟙),(0,0))=∅`; `X` (initial); `A` | true | none |
| 3.2 Mapping objects, §3.2.2 | `Hom_{Ho V}(𝟙, M(f,Y))` | equals `[B,Y]→[A,Y]`; bijective for all fibrant `Y` gives `f` iso in Ho | true | none |
| 3.3 Enriched Quillen adjunctions | HTT text before Rem. A.3.1.9; Prop. A.3.1.10 | isomorphic `β` gives enriched `F`; source assumes all objects cofibrant, README says "a variant" | supported | R01 (owner) |
| 4.1 Monoid axiom; `MonoidAxiom` | every object cofibrant; smallest class vs. existential | `X⊗f` trivial cofibration, class inside trivial cofibrations; intersection of admissible `W` is the generated class | true | none |
| 4.2 Modules | Hovey 1998 Thm 2.1, Cor. 2.2, Prop. 2.8; HKRS Thm 2.2.3 | hypotheses match; unit: `(A⊗Q𝟙)⊗_A M ≅ Q𝟙⊗M`; HKRS uses unstated `V`-action on modules | true; one gap | C02 |
| 4.3 Monoids | HA Prop. 4.1.8.3; Schwede–Shipley Thm 3.1 (arXiv); Hovey 1998 Thm 3.3 | two cases match; cofibration clause without cofibrant unit is Hovey's last assertion | true | none |
| 4.4 Sifted homotopy colimits | HA Lemma 4.1.8.13 against the README hypothesis | source: nerve sifted; README: `IsSifted` plus two homotopical conditions the proof uses | plausible; wording | C01 |
| 4.5 Commutative monoids; Checks | Sets, `∧²(f)`; `𝔽₂`-complex `x, dx` | complement `(Y∖X)²` contains fixed `(y,y)`; `d(x²)=2x·dx=0`, `x²` not a boundary | true | none |
| 5.1 Simplicial sets; two Lean theorems | all objects cofibrant; cof and fib fix the structure | `W` = trivial cofibrations witnesses the monoid axiom; hypotheses determine Kan–Quillen | true | R01 (owner) |
| 5.2 Realization, weighted homotopy colimits | constant object; constant weight at `[1]`; `colim_Δ Δ[•]` | latching maps identities for `n≥1`; fold `Δ[0]⊔Δ[0]→Δ[0]` not mono; terminal presheaf, realization `X` | true | none |
| §5.2.4 second assertion | route `W⊗X ← W⊗X' → 𝟙⊗X'` | left: Riehl Cor. 9.3 (ii); right: Ken Brown on `W→𝟙` between levelwise cofibrant weights | true | none |

- Downstream use: monoids in a symmetric monoidal model category with the monoid axiom carry the right-induced structure (§4.3.1; Part EnrichedHomotopyTheory), 7 clauses: combinatorial → `IsCombinatorialModel` (Part ModelCategories §4.1.1); monoidal model → `IsMonoidalModelCategory` (§2.1.1); symmetric, closed → Mathlib `SymmetricCategory`, `MonoidalClosed`; monoid axiom → `MonoidAxiom` (§4.1.1); monoids → Mathlib `Mon`; right-induced → inverse images along `Mon.forget` (Part ModelCategories §5.1.3); combinatorial conclusion → Part AccessibleLimits §5.2.2.
- Downstream use: a simplicial model category (§3.1.1, §5.1.1; Part BousfieldLocalization), 4 clauses: Kan–Quillen structure → a term of `ModelCategory SSet` with the two class equalities (Part KanQuillen §1.2.1); action → Mathlib `MonoidalLeftAction SSet M`; Quillen bifunctor → `IsModelCategoryOver`; closedness → `IsLeftAdjoint` instances. A scratch statement with the structure passed as a term elaborates; so does `IsModelCategoryOver V V` for the self-action.
- Downstream use: the homotopy category of `V` is closed monoidal (§2.3.1), 4 clauses: localization → Mathlib `Functor.IsLocalization`; derived tensor → `Functor.IsLeftDerivedFunctor₂`; unit → `L.obj (𝟙_ V)`; closedness → `IsLeftAdjoint`; coherence with the constraints of `V` named in the docstring as not statable.
- Source locators checked against the text: 47 (HTT 17, Higher Algebra 17, Hovey 1998 5, Schwede–Shipley 4, Riehl 3, HKRS 1); Hovey's book: 0 of 22.
- Library declarations opened at the pin: 24 (among them `Functor.PushoutObjObj`, `ParametrizedAdjunction.hasLiftingProperty_iff`, `MonoidalLeftAction.curriedAction`, `Functor.LeftLinear`, `MorphismProperty.IsMonoidal`, `LocalizedMonoidal`, `MorphismProperty.IsStableUnderTransfiniteComposition`, `IsLocallyPresentable`, `Mod`, `Mod.forget`, `Bimod.tensorBimod`, `SSet.modelCategoryQuillen.J`, `ModelCategory.over`, the pushout-product instance of `CategoryTheory/Monoidal/Arrow.lean`, Tau Ceti `SimplicialObject.diag`); no Reedy structure, no monoidal structure on `Mod`, no combinatorial class at the pins, as the docstring says.
- Cross-roadmap citations resolved at this head: 41 sections (Part ModelCategories 19, ReedyCategories 8, KanQuillen 6, EnrichedCategories 4, AccessibleLimits 1, WeakFactorizationSystems 1, and both directions of contracts against `*Needs:*`); none unresolved.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (10 theorems); no `set_option`, no sorry'd data; `#check` of the declarations shows every instance binder kept; one-tactic probe (`infer_instance`, `rfl`, `simp`, `simp_all`, `trivial`) closes none of the ten.
- Dependency check output: `depcheck: 46 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlap check: read GeneralizedCohomology (main), ModelCategories, ReedyCategories, KanQuillen, EnrichedCategories (this series, at this head), SimplicialCategories (#2269); the monoidal model axiom for simplicial sets and the enriched Quillen equivalence criterion: GeneralizedCohomology §G2.11, uncited here (R01); left Quillen bifunctors: Part ModelCategories §2.4.1, cited; weighted colimits over Reedy categories: Part ReedyCategories §6.2.3, cited; monoidal, enriched and simplicial model categories in general: this roadmap, and Layer 1 of SimplicialCategories in #2269, which the description says this series supersedes. Ownership against Parts EnrichedHomotopyTheory and BousfieldLocalization was not checked: their files were not available.
- Source independence: 47 passages compared with 6 sources, none shared beyond forced hypothesis lists; largest share Hovey's book, 22 of 77 locators, not readable; contents compared with HTT §A.3.1 and Higher Algebra §4.1.8: independent.
- Research link: Layer 4 states the model structures of Schwede–Shipley (2000), Hovey (1998) and Lurie, Higher Algebra §4.1.8, §4.5.4, the inputs to rectification of algebras; §4.2.4 is Hess–Kędziorek–Riehl–Shipley (2017); §5.2.4 extends Riehl (2017). Rests on the sources read.

## Not verifiable

- Hovey, *Model Categories* (1999): no legal copy found; its 22 locators (Defs 4.1.6, 4.1.12, 4.2.1, 4.2.6, 4.2.16, 4.2.18, Lemmas 4.2.2, 4.2.7, Rem. 4.2.3, Cor. 4.2.5, Props 4.2.8, 4.2.19, 4.3.1, Thms 4.3.2 to 4.3.4) were not checked against the text.
- Schwede–Shipley in the journal's numbering: only the arXiv version was read; the README's note on the two numberings agrees with that version.
- The uses that "Downstream consumers" attributes to Parts EnrichedHomotopyTheory and BousfieldLocalization: their files were not available.

Automatic checks set aside as false positives: the list of eleven files changed outside the folder (they belong to the Parts below in the stack; this pull request's own two commits touch only this folder and the family index); the lead that thirteen declarations lost a section binder (the elaborated types keep every instance); two phantom declarations read from the words "whose" and "on" at the start of docstring lines.

## Source issues

- **Error** in Higher Algebra at Notation 4.1.8.10 (and Notation 4.5.4.1): the source says the pushout-product makes the arrow category of any monoidal category with pushouts monoidal; it should be assumed that tensoring preserves pushouts and the initial object in each variable; affects nothing.
- **Gap** in HKRS at Theorem 2.2.3 (proof): the source says the tensoring of `M` over `V` lifts to right `A`-modules; it should be assumed that the action of `V` commutes with the tensor product of `M`; affects the proof.

## For the human reviewers

- Scope overlap: the older open pull request #2269 plans monoidal, enriched and simplicial model categories in `ModelCategoryTheory/SimplicialCategories` Layer 1. The description says this series supersedes it; which plan stands is yours to decide.
- Not tested: Hovey's book carries the largest share of the locators (22 of 77) and could not be read legally; wording and arrangement were not compared with it.
