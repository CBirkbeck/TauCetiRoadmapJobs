# Review of MonoidalModelCategories (pull request #4665 at 3329780)
Folder: `TauCetiRoadmap/ModelCategoryTheory/MonoidalModelCategories/`
**Verdict:** needs changes

**Summary.** Changes are needed: six findings. The only theorem of `Suggested.lean` is false, because the pushout-product condition alone does not make the partial functors preserve cofibrations (and §1.1.3 inherits the gap); a Check asserts twice that every model category is a model category over sets with the trivial structure, which fails for sets; §3.1.2 (Over and Under categories), §2.2.1 (the unit of the pushout-product) and §4.2.1 (the unit axiom for modules) each lack a hypothesis or a proof in the cited source; and the Lean file states none of the four headline theorems. There are eight small corrections and two format notes; two points are left for the human reviewers (the older open plan of the same objects, and two sources that could not be read).

## R01 (P1) — The pushout-product condition alone does not make `F(A, −)` preserve cofibrations, so `IsLeftQuillenBifunctor.cofibration_map` is false and the first clause of §1.1.3 is unsupported

An implementer is asked to prove a false statement. In `Suggested.lean` (line 26) `IsLeftQuillenBifunctor` has the three pushout-product fields only; both sources its docstring cites ask for more: HTT, Def. A.3.1.1, has a condition (b), that `F` preserves small colimits separately in each variable, and Hovey's definition is for an adjunction of two variables. Without it, take any functor `G : C₂ ⥤ C₃` and the bifunctor constant in the first variable, `F(A, X) = G(X)`. The pushout of `G(X) ⟵ G(X) ⟶ G(Y)` along an identity is `G(Y)`, so every pushout-product map is an isomorphism and all three fields hold. I checked this in Lean at the pins: `IsLeftQuillenBifunctor ((Functor.const C₁).obj G)` is provable for every `G`. The theorem at line 38 then says that every functor between model categories preserves cofibrations. Concretely: on sets with the injective–surjective structure let `G(∅) = ∗ ⊔ ∗` and `G(X) = ∗` for `X` nonempty; `G(∅ ⟶ ∗)` is `∗ ⊔ ∗ ⟶ ∗`, not an injection.

The README is affected in §1.1.3 (line 86): "a left Quillen bifunctor has a left derived bifunctor computed on pairs of cofibrant objects" fails for the same constant bifunctor when `G` does not send weak equivalences between cofibrant objects to weak equivalences. §1.1.1 is fine, since an adjunction of two variables preserves colimits; the definition it imports (Part ModelCategories §2.4.1) has the same omission, which is that Part's to repair.

Smallest change: add to the Lean structure, or to the theorem, that `F(−, X)` and `F(A, −)` preserve initial objects (or state the theorem for the left adjoint of a `ParametrizedAdjunction`), and in §1.1.3 say "a left Quillen bifunctor preserving initial objects in each variable" or "the left adjoint of a Quillen adjunction of two variables".

## R02 (P2) — A model category with coproducts and products is not in general a model category over sets with the trivial structure

The Check of the Conventions on `V`-model categories (line 65) and the first Check of Layer 3 (line 216) assert it; a reader takes it as a source of examples, and it is false. In the trivial structure on sets every map is a cofibration, including the fold map `i : ∗ ⊔ ∗ ⟶ ∗`. Take `M` = sets with the injective–surjective structure and `j : ∅ ⟶ ∗`, a cofibration of `M`. With `S ⊙ X` the `S`-fold coproduct, the pushout-product of `i` and `j` has source the pushout of `∗ ⊙ ∅ = ∅` and `(∗ ⊔ ∗) ⊙ ∗ = ∗ ⊔ ∗` over `∅`, and target `∗ ⊙ ∗ = ∗`: it is `∗ ⊔ ∗ ⟶ ∗`, not an injection, so the tensor is not a Quillen bifunctor. In general the condition forces the codiagonal `Y ⊔_X Y ⟶ Y` of every cofibration to be a cofibration.

Smallest change: replace both Checks by a true one, for instance "for `V` sets with the trivial structure, a model category with coproducts and products is a `V`-model category exactly when the codiagonal of every cofibration is a cofibration; sets with the injective–surjective structure are not one, by the fold map `∗ ⊔ ∗ ⟶ ∗`", which also serves as a negative control.

## R03 (P2) — §3.1.2: Over and Under categories of a `V`-model category are not `V`-model categories unless the unit of `V` is terminal

The statement at line 178 is for every monoidal model category `V`. Take `V = M` = vector spaces over a field `k` with the trivial structure (a monoidal model category by the README's own Conventions Check) and the Over category of `k`. In a category tensored and cotensored over `V`, every hom set is the set of maps from `𝟙 = k` to the hom object, hence a nonempty set (it contains zero). But in the Over category of `k` there is no map from `(k, id)` to `(0, 0)`. So this category carries no enrichment over `V` at all. The construction that works, `K ⊙ (X ⟶ Z) = (K ⊙ X ⟶ K ⊙ Z ⟶ 𝟙 ⊙ Z)`, needs a map `K ⟶ 𝟙` natural in `K`.

Smallest change: restrict the Over and Under clause to `V` whose unit is terminal (Cartesian `V`, in particular simplicial sets), and add the vector-space instance as a negative-control Check. The item also has no source locator.

## R04 (P2) — §2.2.1: the pushout-product has unit `∅ ⟶ 𝟙` only if tensoring preserves the initial object

The hypothesis at line 129 is "pushouts preserved by `⊗` in each variable". Sets under disjoint union satisfy it (`X ⊔ −` preserves connected colimits), with unit `∅`, so the proposed unit is `id_∅`. For `f : X ⟶ Y` the pushout-product `id_∅ □ f` has source the pushout of `X ⟵ X ⟶ Y`, that is `Y`, and is `id_Y`, not `f`. The unit law fails. Mathlib's instance in `CategoryTheory/Monoidal/Arrow.lean` assumes `HasInitial`, `CartesianMonoidalCategory` and `MonoidalClosed`, and closedness is what gives `∅ ⊗ Y ≅ ∅`.

Smallest change: "in a monoidal category with pushouts and an initial object, both preserved by `⊗` in each variable" (true for every closed monoidal category with these colimits, which is the case the roadmap uses).

## R05 (P2) — §4.2.1: the cited theorem does not give the unit axiom for `A`-modules

Line 253 concludes that modules over a commutative monoid form "a monoidal model category under `⊗_A`", and the Conventions define that with Hovey's unit axiom. The source cited, Schwede–Shipley Thm 4.1 (2), uses a definition without a unit axiom: in the linked arXiv version, Def. 2.1 asks for a closed symmetric monoidal structure and the pushout-product axiom only (SchwedeShipley line 53). The unit of the module category is `A`, which need not be cofibrant as a module when `𝟙` is not cofibrant in `V`, and neither the source nor the proof route addresses `QA ⊗_A M ⟶ M`.

Smallest change: either add "if the unit of `V` is cofibrant" to that clause (then `A = A ⊗ 𝟙` is cofibrant as a module and the unit axiom is automatic), or state the conclusion as "satisfies the pushout-product axiom and the monoid axiom" and make the unit axiom a separate item with its own hypothesis and source.

## R06 (P2) — `Suggested.lean` states none of the roadmap's headline theorems and does not say which are not statable

The file is the acceptance test, and its one theorem belongs to a supplier (it is the statement of Part ModelCategories §2.4.1). The README's four headlines (§2.3.1 and §3.2.1; §4.2.1 and §4.3.1; §4.5.3; §5.1.1 and §5.2.2) are absent, and the module docstring (line 8) says only that the file "is not exhaustive". At least part of the first is statable at the pins with the file's own definition: the following elaborates (with `open CategoryTheory HomotopicalAlgebra MonoidalCategory`), the second being the existence of the derived tensor product of §2.3.1.

```lean
variable (V : Type u) [Category.{v} V] [ModelCategory V] [MonoidalCategory V] [MonoidalClosed V]
theorem isCofibrant_tensor (h : IsLeftQuillenBifunctor (curriedTensor V)) (X Y : V)
    [IsCofibrant X] [IsCofibrant Y] : IsCofibrant (X ⊗ Y) := sorry
theorem hasLeftDerivedFunctor₂_tensor (h : IsLeftQuillenBifunctor (curriedTensor V))
    {D : Type*} [Category D] (L : V ⥤ D) [L.IsLocalization (weakEquivalences V)] :
    (curriedTensor V ⋙ (Functor.whiskeringRight V V D).obj L).HasLeftDerivedFunctor₂
      (weakEquivalences V) (weakEquivalences V) := sorry
```

Others are not statable, and the docstring should say so with the missing carrier: §5.1.1 and §5.2.2 need a `ModelCategory SSet` instance, which the pinned Mathlib does not have (its instances are for `CochainComplex.Plus`, opposites and `Over`); §4.2.1, §4.3.1 and §4.5.3 need the combinatorial model categories of Part ModelCategories §4.1.1.

Smallest change: state the headlines that are statable (after R01, with the corrected definition), and list the others in the module docstring, each with the carrier it lacks.

## C01 — The Tau Ceti file cited in the supplier contracts is not at the pin

Under "From Tau Ceti" (line 456) the README cites `TauCeti/CategoryTheory/Localization/DerivabilityStructure/Derives.lean` with `isLeftDerivedFunctor₂_comp`. The pinned Tau Ceti has no such file (its `CategoryTheory/Localization/` holds `Triangulated.lean` only) and neither it nor the pinned Mathlib declares that name. No `*Needs:*` line of this README uses it. Drop the line, or name the declaration that exists at the pin.

## C02 — The supplier contracts and the `*Needs:*` lines disagree

Used by a `*Needs:*` line and absent from the contracts: Part AccessibleLimits §5.2.2 (§4.2.3, §4.3.1, §4.5.3; the Part is not listed at all), Part ModelCategories §5.2.1 (§4.2.4) and §6.2.2 (§4.4.1), Part ReedyCategories §4.2.3 (§5.2.3), Part KanQuillen §1.3.2 (§5.1.2). Listed in the contracts and used nowhere: Part ModelCategories §5.1.2, Part KanQuillen §1.3.1 and §2.3.1, EnrichedCategories §4.1.1 and §8.1.2. Make the two lists agree.

## C03 — DerivedModuleAlgebra and DGAInfinity do not own model structures on chain complexes

"Scope and ownership" (line 432) says these are "instances of Layer 4 owned by DerivedModuleAlgebra and DGAInfinity", and "Downstream consumers" says both apply §4.2.1, §4.3.1 and §4.5.3. Neither README on main mentions a model structure or a Quillen functor. Say that these model structures are outside this roadmap and not planned by any roadmap yet, and what such a roadmap would take from Layer 4.

## C04 — The Schwede–Shipley locators are the journal's, and the linked arXiv version numbers differently

A reader who follows the arXiv link finds the monoid axiom at Def. 2.2, the generators lemma at Lemma 2.3 and the theorems at 3.1 and 3.3, not Def. 3.3, Lemma 3.5, Thms 4.1 and 4.3. Add a note on the numbering, or cite both. In that version part (3) of the theorem also assumes the unit cofibrant for the clause on cofibrations of algebras, which §4.3.1 states without it; say which version carries the stronger form.

## C05 — §4.3.3 exchanges left and right in the hypothesis of the cited theorem

The source (arXiv Thm 3.3) assumes that `− ⊗_A N` preserves weak equivalences of right modules for cofibrant left `N`, and concludes for left modules. Line 299 assumes the mirror image and concludes for "module categories", after §4.2.1 built left modules. As written the hypothesis gives the equivalence for right modules. Use the source's sides, or say "right module categories". The same item takes a commutative monoid `R` "for `V` as in §4.3.1", which includes non-symmetric `V`; say symmetric.

## C06 — §2.1.3 omits the unit condition of the cited definition of a weak monoidal Quillen pair

Schwede–Shipley II, Def. 3.6, has two conditions: the comonoidal maps are weak equivalences on cofibrant objects, and `F(Q𝟙) ⟶ F(𝟙) ⟶ 𝟙` is a weak equivalence. Line 122 keeps the first; the unit is not a cofibrant object in general, so "on cofibrant objects" does not cover the second. The two definitions differ: the constant functor at the initial object, left adjoint to the constant functor at the terminal object, satisfies the first and not the second. Add the unit condition.

## C07 — Four HTT locators support less than the sentence they close

§3.3.1 cites Rem. A.3.1.9 for the criterion on the comparison maps; that remark says the maps are automatically weak equivalences for simplicial sets, and the criterion is in the unnumbered paragraph before it. §3.3.2 cites Prop. A.3.1.10, which assumes every object of the source cofibrant and concludes on fibrant-cofibrant objects; the README's form drops the hypothesis and is stated on homotopy categories, so say that it is a variant. §5.1.2 (second clause) and §5.1.4 (homotopy equivalences) cite Rem. A.3.1.8, which states only that the mapping space is a Kan complex with the expected `π₀`. §4.3.1 cites Higher Algebra, Prop. 4.1.8.3 (2), which says the forgetful functor is right Quillen, not the clause on cofibrations.

## C08 — The description omits Part AccessibleLimits among the cited suppliers

"Its supplier contracts cite, from this series: EnrichedCategories (#4664), Part WeakFactorizationSystems (#4659), Part ModelCategories (#4660), Part ReedyCategories (#4661), Part KanQuillen (#4663)." The README also needs Part AccessibleLimits §5.2.2 (see C02); once the contracts list it, add "Part AccessibleLimits (#4658)" here.

## N01 — The three structure names on sets are used without definition

"Injective–surjective" and "trivial structure" are defined in Part ModelCategories' Conventions; a pointer in this README's Conventions would let it be read alone.

## N02 — A Check for the Lean definition

After R01, a Check that the constant bifunctor satisfies the pushout-product condition and is excluded by the added hypothesis would pin the definition against its evident wrong variant.

## Questions for the author

- §4.4.1 replaces the hypothesis of Higher Algebra, Lemma 4.1.8.13 (the nerve of `J` is sifted) by a homotopical one. The source's proof starts from a strict isomorphism between the colimit of the underlying diagram and the underlying object of the colimit of monoids, which uses that `J` is sifted as a category. Does the route intended here need that as well? I found no counterexample, so this is a question.
- §4.2.1, second clause: is the unit axiom for `A`-modules intended to hold without a cofibrant unit, and by what argument? (R05 asks for a hypothesis or a source; a proof would settle it the other way.)

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `IsLeftQuillenBifunctor.cofibration_map` (§1.1) | `F(A,X)=G(X)`; sets, `G(∅)=2`, `G(X≠∅)=∗` | pushout-product = iso (Lean-proved); `G(∅→∗)=2→∗` not injective | false | R01 |
| §1.1.3 first clause | same constant bifunctor | `F(X,−)=G` need not preserve weak equivalences of cofibrants | unsupported | R01 |
| Conventions Check, pushout-product | `(∅→∗)□(∅→∗)`, `(∅→∗)□(2→∗)` on sets | `∅→∗`; `2→∗` | true | none |
| §1.1 Checks | product of sets, three structures | injections □ injections injective; target trivial: `∅→∗` not bijective | true | none |
| Conventions, surjections structure | sets, cof = surjections, W = all | `B×X→B×Y` surjective; `Q𝟙=∅`; cofibrant = `∅` only | true | none |
| `V`-model Check over sets (Conventions, §3.3) | `M` = sets inj–surj, `i=2→∗`, `j=∅→∗` | pushout-product `2→∗`, not injective | false | R02 |
| §2.1 (2.1.1–2.1.3) | HTT A.3.1.2, HA §4.1.7, Ex. 4.1.7.6, SS II Def. 3.6 read | cofibrant unit in both Lurie definitions; SS II has unit condition (ii) | 2.1.1, 2.1.2 agree | C06 |
| §2.2.1 | (Set, ⊔), unit `∅` | `id_∅ □ f = id_Y ≠ f` | hypothesis missing | R04 |
| §2.3 Check, complexes | `ℤ/2 ⊗ (ℤ →2 ℤ)` | homology `ℤ/2` in two degrees against `ℤ/2 ⊗ ℤ/2 = ℤ/2` in one | true | none |
| §2.3.1, §2.3.2 | `W` stable under tensoring | `γ(QX⊗QY) → γ(X⊗Y)` iso | consistent; Hovey not read | none |
| §3.1.1 | HTT A.3.1.5, A.3.1.6 | three equivalent forms match (2), (2′), (2″) | true | none |
| §3.1.2 Over/Under | `V=M=Vect_k` trivial, Over `k` | `Hom((k,id),(0,0)) = ∅`, but enriched hom sets contain 0 | false for this `V` | R03 |
| §3.2.1, §3.2.2 | `[𝟙, RHom(X,Y)]` | `= [𝟙 ⊗ᴸ X, Y] = [X,Y]`; Yoneda in `Ho M` | true | none |
| §3.3.1, §3.3.2 | HTT text before A.3.1.9; A.3.1.10 | source assumes all objects of source cofibrant | variant | C07 |
| §4.1.1 | every object cofibrant; SS Def. 2.2, Lemma 2.3 (arXiv) | `X⊗f` trivial cofibration; retract argument for generators | true | C04 |
| §4.1.2, §4.1.3 | HA Lemmas 4.1.8.11, 4.1.8.12 | `f∧g=(f₀∧g₀)⊗id`; all objects of the squares cofibrant | match | none |
| §4.2.1 | SS Thm 3.1 (arXiv), Def. 2.1 | source definition has no unit axiom | unit clause unsupported | R05 |
| §4.2.2–§4.2.4 | HA 4.3.3.15, 4.3.3.16; HKRS 2.2.3 | cofibrant `A`, `B`; left Quillen monad; cofibrant unit, underlying-cofibrant replacements | match | none |
| §4.3.1, §4.3.2 | HA 4.1.8.3 (1), (4); filtration with `A` cofibrant | steps `A^{⊗(n+1)} ⊗ □ⁿ(i)`, `n ≥ 1`: cofibrations | true; locator partial | C04, C07 |
| §4.3.3 | SS Thm 3.3 (arXiv) | source: cofibrant left `N`, `−⊗_A N` on right modules | sides exchanged | C05 |
| §4.4.1 | HA 4.1.8.13 and its proof | source: sifted nerve, strict commutation used | not settled | question |
| §4.5.1–§4.5.3 | HA 4.5.4.1–4.5.4.6, 4.5.4.10, 4.5.4.11 | (F1)–(F3) = README's three clauses; `n>0` kept | match | none |
| §4.5 Checks | sets, `∧²(f)`; `F₂`, complex `x, dx` | complement `(Y∖X)²` has fixed `(y,y)`; `d(x²)=0`, `x²` not a boundary | true | none |
| §5.1.1–§5.1.4 | HTT A.3.1.4, A.3.1.7, A.3.1.8 | A.3.1.7 hypotheses and conditions (2), (3) match | true | C07 |
| §5.2.1–§5.2.3 | HTT A.2.9.21, A.2.9.28–A.2.9.31 | `Δ[•]` Reedy cofibrant; `γ` iso on Reedy cofibrant; diagonal | match (source combinatorial in A.2.9.30) | none |
| Headlines in Lean | probe at the pins | two statements elaborate; no `ModelCategory SSet` in Mathlib | absent | R06 |

- Downstream use: §4.3.1 (monoids), 6 clauses: combinatorial → Part ModelCategories §4.1.1; monoidal model → §2.1.1; monoid axiom → §4.1.1; monoids → Mathlib `Mon`; right-induced → Part ModelCategories §5.1.3; presentability of monoids → Part AccessibleLimits §5.2.2.
- Downstream use: §5.1.1 (Kan–Quillen is symmetric monoidal), 5 clauses: model structure → Part KanQuillen §1.2.1; Quillen bifunctor → Mathlib `SSet.anodyneExtensions_pushoutObjObjι`, Part KanQuillen §2.3.2; all cofibrant → §1.2.2; filtered colimits → §3.3.2; monoid axiom → §4.1.1.
- Downstream use: §2.3.1 (homotopy category closed monoidal), 4 clauses: derived tensor → §1.1.3 (see R01); cofibrant objects closed under `⊗` → §2.1.2; unit isomorphisms → unit axiom of §2.1.1; internal homs → §1.1.3 (derived adjunction of two variables).
- Source locators checked against the text: 38 (HTT 17, Higher Algebra 15, Schwede–Shipley 4 in the arXiv numbering, HKRS 1, Schwede–Shipley II 1); not readable: Hovey 12, Riehl 1.
- Library declarations opened at the pins: 17 (the files of "From Mathlib", `Monoidal/Arrow.lean` instance hypotheses, `Functor.PushoutObjObj`, `HasLeftDerivedFunctor₂`, `IsCofibrant`, `SimplicialObject.diag` in Tau Ceti); 1 cited file missing (C01).
- Cross-roadmap citations resolved: 31 section ids in EnrichedCategories, Parts AccessibleLimits, WeakFactorizationSystems, ModelCategories, ReedyCategories, KanQuillen, all present at their heads.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; no `set_option`, no sorry'd data; the elaborated types of the two declarations, read against the README, keep all six instance binders. One-tactic probe (`infer_instance`, `simp`) does not close the theorem.
- Dependency check output: three `CYCLE through open pull requests` lines (below); no UPWARD line.
- Changes outside the folder: the family index `TauCetiRoadmap/ModelCategoryTheory/README.md` only (7 lines), which is the pull request's own.
- Overlap check: read EnrichedHomotopyTheory, ModelCategories, ReedyCategories (open, same series), SimplicialCategories (open, the older plan), GeneralizedCohomology, StableHomotopyKTheory, EnhancedDerivedSheaves (main); left Quillen bifunctors: defined in Part ModelCategories §2.4.1 and cited here; monoidal, enriched and simplicial model categories: this roadmap, and also Layer 1 of SimplicialCategories in the older open pull request, which the description says this series supersedes; GeneralizedCohomology proves instances for spectra only.
- Source independence: 17 passages compared with 5 sources, none shared beyond forced hypothesis lists; largest share HTT, 12 of 39 locators in the layers (Hovey and Higher Algebra 10 each); contents compared with HTT (A.3.1 feeds Layers 1, 2, 3 and 5, A.2.9 feeds §5.2): independent; Hovey's text and contents could not be read.
- Research link: Layer 4 states the model structures of Schwede–Shipley (2000) and Lurie, Higher Algebra §4.1.8 and §4.5.4, the inputs to rectification of algebras; §4.2.4 is Hess–Kędziorek–Riehl–Shipley (2017). Rests on the sources read and the README's downstream consumers.

## Not verifiable

- Hovey, *Model Categories*: no legal copy found; its 12 locators (Def. 4.2.1 through Thm 4.3.4) were not checked, so §2.3.1 and the Hovey half of §1.1, §2.1, §3.1, §3.2 rest on the other sources and on computation.
- Riehl, *Inductive presentations of generalized Reedy categories*, Ex. 5.12 (§5.2.1): no legal copy found.
- Schwede–Shipley in the journal's numbering: only the arXiv version was read; the journal wording of Thm 4.1 (3) was not seen.

Automatic checks set aside as false positives: the three reported cycles through open pull requests. The first arises because EnrichedCategories cites Part AccessibleLimits, an earlier member of the same family, and the family name is treated as one roadmap; the other two go through the older open pull request that this series supersedes. Also the lead that the two Lean declarations lost their section binders: the elaborated types show all six instance binders.

## Source issues

- **Error** in Higher Algebra at Notation 4.1.8.10 (and Notation 4.5.4.1): the source says the pushout-product makes the arrow category of any monoidal category with pushouts monoidal; it should be assumed that tensoring preserves pushouts and the initial object in each variable; affects nothing.

## For the human reviewers

- Scope overlap: the older open pull request #2269 plans the same objects in `ModelCategoryTheory/SimplicialCategories` Layer 1 (monoidal, enriched and simplicial model categories). The description says this series supersedes it; which plan stands is yours to decide.
- Not tested: Hovey's book (10 of 39 locators) and Riehl's preprint could not be read legally; wording and arrangement were not compared with Hovey.
