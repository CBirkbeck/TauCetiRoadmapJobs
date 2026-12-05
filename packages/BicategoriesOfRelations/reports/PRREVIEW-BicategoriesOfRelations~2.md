# Review of BicategoriesOfRelations (pull request #3574 at a9bcf2c)

**Verdict:** accepted

**Summary.** Accepted: this head repairs all four findings of the previous review, and the full adversarial pass over the README and `Suggested.lean` found no false or unsupported statement. The class `CartesianBicategory` is now the whole structure of 1.1; it has a model with a non-trivial hom-preorder, built in Lean with no `sorry`, and the counter-model of the previous review no longer satisfies it. There are one small correction and three format notes, none blocking. Carboni–Walters and Freyd–Scedrov could not be read, so their item numbers and the comparison of wording and arrangement with Carboni–Walters are left to the human reviewers.

## C01 — `nonempty_adjunction_iff` holds by unfolding Mathlib's `Bicategory.Adjunction`, so as a target it asks an implementer for nothing

In `Suggested.lean` (line 73) the statement is closed by one anonymous-constructor term: the forward direction takes the `unit` and `counit` fields, the reverse direction supplies them and discharges both triangle identities with `Subsingleton.elim`. I elaborated exactly this at the pins:

```lean
⟨fun ⟨h⟩ => ⟨⟨h.unit⟩, ⟨h.counit⟩⟩,
 fun ⟨⟨u⟩, ⟨c⟩⟩ => ⟨⟨u, c, Subsingleton.elim _ _, Subsingleton.elim _ _⟩⟩⟩
```

If it is kept as a sanity check that the scoped preorder and local thinness encode adjunctions as 0.2 says, mark it as one in its docstring; the README keeps the statement as the first API item of 0.2 either way.

## N01 — Six theorems of `Suggested.lean` are in neither list of the module docstring

`nonempty_adjunction_iff`, `codiag_diag_le`, `diag_tensor_le`, `RelHom.graph_id_comp`, `RelHom.graph_comp` and `RelHom.graph_injective` are not among the headlines "Stated here", so a reader cannot tell whether they are headlines or supporting statements. One sentence in the docstring naming them as supporting statements would do. (None of them closes with `rfl`, `simp` or `infer_instance`.)

## N02 — "isomorphic to the identity pseudofunctor" (1.4, second API item; 5.2, Check) uses a notion the roadmap does not define

0.4 defines biequivalences but no isomorphism of pseudofunctors. For the identity-on-objects pseudofunctors in question the meaning is presumably `F r ≅ r` for every 1-cell `r`; saying so removes the undefined term.

## N03 — `RelHom` and `IsDiscrete` are also root names in Mathlib

Mathlib has `RelHom` (`Mathlib/Order/RelIso/Basic.lean`, homomorphisms of relations) and `IsDiscrete` (`Mathlib/Topology/Constructions.lean`). Inside the roadmap's namespace there is no clash and the README says the names are illustrative, but a file that opens the namespace gets ambiguous identifiers; `Rel.Hom`-style or `IsDiscreteObject`-style names would avoid it.

## Questions for the author

- 1.2–1.4, 4.1–4.3, 5.1 and 5.2 cite [CW] by section only, and 5.2 is the roadmap's main theorem. Can each carry the item number (the theorem characterising cartesian structures, the definition of functional completeness, the characterisation theorem)? The paper is behind a paywall, so I could neither supply nor check them; the description says the same.

## Verified sound

Previous findings, checked against this head:

- R01 (Lean class too weak): repaired. The class now has `leftUnitor_naturality`, `rightUnitor_naturality`, `pentagon`, `triangle`, both hexagons, `diag_counit_left`, `diag_counit_right`, `diag_comm`, `diag_tensor`. The constant-tensor counter-model fails `leftUnitor_naturality` at `r = False` (`True ∧ True` against `True ∧ False`).
- R02 (absent Tau Ceti biequivalence): repaired. 0.4 now reads "Define a *biequivalence* between locally thin bicategories … (a structure, proposed name `LocallyThinBiequivalence B B'`)", its `*Needs:*` line names only Mathlib, and "From Tau Ceti" says the notion "is the target of 0.4".
- R03 (two owners of Beck–Chevalley): repaired. Scope and ownership: "It also owns two statements about regular categories that other roadmaps use"; LogicFibrations at its open head, README 5.3, says the equality "is BicategoriesOfRelations 4.1" and lists 4.1 and 4.4 in its `*Needs:*` line.
- R04 (missing headline, docstring): repaired. `RelHom.isMap_iff_exists_graph` is stated; the docstring lists the three headlines not stated with the carrier each lacks.
- C01–C03, N01–N04: all repaired (description names the Tau Ceti files; the closing `example` is gone; "no existing roadmap plans them"; `nonempty_*` names; `MapCat` called a proposed name; links removed; Gran locators added).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 local thinness, Checks | `LocallyDiscrete C`; `SingleObj M`; `FreeBicategory` | 2-cells are equalities; centre of commutative `M` has two elements; Mathlib `locally_thin` instance exists | true | none |
| 0.2 adjunction as two inequalities; Galois connections | general; term proof in Lean | `r≫f ≤ s ⇒ r ≤ r f f^* ≤ s f^*`; `f^* r ≤ s ⇒ r ≤ f f^* r ≤ f s`; Lean statement closes by constructors | true | C01 |
| 0.3 category of maps | `LocallyDiscrete C` | maps = isomorphisms, classes trivial: the core of `C` | true | none |
| 0.4 biequivalence, criterion (both directions) | general; `(Bool,&&) → (Prop,∧)`; `Discrete PUnit → Discrete Bool` | `F r ≅ u_X s u_Y⁻¹` with `u_X = F(e_X)⁻¹ e'_{FX}`, so homs essentially surjective without a triangle law; `false` not equivalent to `true` | true | none |
| 1.1 definition; Lean class | Prop model with `r ⊗ s = r ∧ s`, built in Lean; constant tensor | all 32 fields hold; lax cells `r → r∧r`, `r → True`; constant tensor fails unitor naturality | sound, inhabited | none |
| 1.1 preservation of the structure | typing of each law | `Δ_{FX} φ : FX → F(X⊗X)`; `t_{FX} φ_I : FX → F I`; `(φ_I⊗𝟙) φ F λ : I⊗FX → FX` | well-typed | none |
| 1.1 `t_I ≅ 𝟙_I` follows | general | `d = Δ_I λ`, `d t_I ≅ 𝟙`, `End(I)` commutative; lax cell at `d`: `𝟙 ≤ t_I`; at `r`: `r ≤ 𝟙` | true | none |
| 1.2 local meets (`le_localMeet_iff`, `le_localTop`) | general; Prop model; Unit/Bool | `Δ^* ≤ p` from `Δp ≅ 𝟙`; `Δ(r⊗s)Δ^* ≤ Δ(r⊗t)ρ ≅ r`; model: `localMeet r s ↔ r ∧ s` | true | none |
| 1.2 Checks | types, middle object empty or `I` | `⊤⊤ = ∅ < ⊤` through the empty type; `t_I^* t_I ≅ 𝟙` | true | none |
| 1.3 maps and products | general; semilattice | `Δ(f⊗f) ≤ f f^*Δ(f⊗f) ≤ fΔ(f^*f⊗f^*f) ≤ fΔ`; `Δ(r⊗s)p = r⊓s` | true | none |
| 1.4 characterisation, uniqueness | one-object monoid; CKWW §1.1 | on `End(I)`: `r⊗s ≅ λ r s λ⁻¹`, so `r∧s ≅ rs`; CKWW recalls the same three conditions | true | N02 |
| 2.1 Frobenius, automatic half (`codiag_diag_le`) | general; types | `Δ^*Δ(1⊗Δ) ≅ Δ^*Δ(Δ⊗1)α ≤ (Δ⊗1)α`, then Galois; both sides `a=b=c=d` | true as oriented | none |
| 2.2 transport, sub-bicategory | infinite-or-singleton types | class contains `Unit`, closed under `×`; a two-point subset of ℕ has no tabulation there | true | none |
| 2.3 zigzag (`nonempty_zigzag_iso`) | general; types | LHS `≥ q^*Δ^*Δp ≅ 𝟙`, equality with Frobenius; `x ↦ ((a,a),x) ↦ a = x` | true | none |
| 2.4 involution (`conv`, three theorems) | types; Prop model | formula gives `y r° x ⇔ x r y`; model: `conv r ↔ r` proved in Lean | true | none |
| 2.5 transpose (two round trips) | `Y = I`; types | `r̂ ≅ ρ ≫ r` as `ε_I ≅ λ`; `(r≫v)̂` and `(𝟙⊗v°)r̂` both `x r y ∧ y v z` | true | none |
| 3.1 maps (`isLeftAdjoint_iff`, `le_of_le_of_isLeftAdjoint`) | types; semilattice | `Δ(r⊗r) ≤ rΔ` iff single-valued; `g ≤ f f°g ≤ f g°g ≤ f`; semilattice: only map `⊤` | true | none |
| 3.2 sliding, modular law (`diag_tensor_le`, `modular_law`) | types; Bool `r=s=⊤`, `t=𝟙`; `s=𝟙` | LHS `{(y,x): x r y}` ⊆ RHS `{(y,x'): x r y, x' r y}`; LHS `𝟙`, RHS `⊤`; second law with `s=𝟙`: `𝟙 < ⊤` | true | none |
| 3.3 allegory laws, unit | general | `r ≤ u_X u_X° r u_Y u_Y° ≤ u_X u_Y°` since `u_X° r u_Y ≤ 𝟙_U` | true | none |
| 4.1 Beck–Chevalley, composition (`RelHom.comp`, `comp_assoc`) | types; ℕ; semilattice `P` | both sides `{y : ∃x∈a, f x = g y}`; `{(0,1)}≫{(1,2)} = {(0,2)}`, reverse `∅`; in `P`: `r⊓s` | true | none |
| 4.2 graphs and maps (`isMap_iff_exists_graph`) | Gran Lemma 3.1 transcribed | applicative `f°∘f = 1_A` iff mono becomes `graph f ≫ (graph f)† = 𝟙` | true | none |
| 4.3 `Rel(E)` is a bicategory of relations | types | `ε_X` = diagonal; transpose = pullback along `(X⨯Y)⨯⊤ → X⨯Y` | true | none |
| 4.4 relations between types | Bool, Unit; Mathlib `SetRel` | `SetRel.comp`: `∃ b, a~b ∧ b~c`, same order; `⊤` total iff `Y` nonempty or `X` empty; `Δ^*Δ` misses `(true,false)` | true | none |
| 5.1 tabulations | types; general | `t_Z ≤ f i° t` ⇒ `h = f i°` total, `h°h ≤ i i° ≅ 𝟙`, `h i ≤ f` hence `≅` | true | none |
| 5.2 characterisation | `B = Rel(E)` | `⟨a,b⟩ ↦ ⟨graph a, graph b⟩ ↦ (graph a)° ≫ graph b = r`; graph of `[f]` ↦ `𝟙° ≫ f ≅ f` | true | N02 |

- Downstream use: "the loose bicategory of a double category of relations is a bicategory of relations" (DoubleCategoriesOfRelations 1.1, from Downstream consumers), 4 clauses: locally thin → 0.1 (`IsLocallyThin`); cartesian structure → 1.1 (`CartesianBicategory`); every object discrete → 2.1 (`IsDiscrete`); the class → 2.2 (`IsBicategoryOfRelations`). A test instance on the Prop model needed exactly the binders `[Bicategory B] [IsLocallyThin B] [CartesianBicategory B]`.
- Downstream use: characterisation of `Rel(E)` (5.2, the Summary's last headline), 6 clauses: functional completeness → 5.1; `Map(B)` → 0.3; regular category → Mathlib `Regular`; `Rel(E)` → 4.1–4.3; biequivalence → 0.4; preservation of the cartesian structure → 1.1. Not statable in Lean: `Map(B)` and the instances on `Rel(E)` are targets, as the docstring says.
- Source locators checked against the text: 3 (Gran Theorem 2.3 at Gra20 line 690; Gran Lemma 3.1 at Gra20 line 770; CKWW §1.1 at CKW+07 line 12); 16 [CW] and 2 [FS] reference lines not checkable.
- Library declarations opened at the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`): `Regular` and its two fields, `Regular.hasStrongEpiMonoFactorisations`, `Regular.frobeniusMorphism`, `Regular.exists_inf_pullback_eq_exists_inf`; `Subobject.pullback`, `Subobject.exists`, `existsPullbackAdj`, `exists_comp`, `pullback_top`, `Types.subobjectEquivSet`, `MonoOver.exists`, `MonoOver.pullback`; `Bicategory.Adjunction`, `Adjunction.id`, `Adjunction.comp`, `Equivalence`, `IsLeftAdjoint`, `rightAdjoint`, `Adjunction.ofIsLeftAdjoint`; `FreeBicategory.locally_thin`; bicategory `Product.lean` (`fst`, `snd`, `swap`); `RelCat`, `RelCat.Hom.rel`, `graphFunctor`, `opEquivalence`; `SetRel.inv`, `SetRel.comp`; `Quiver.IsThin`, `Preorder.smallCategory`; Tau Ceti `instIsThinInducedCategory`, `Subobject.factors_iff_existsUnique`. No `Regular` instance, no Beck–Chevalley equality for `Subobject.exists`, no biequivalence, no locally thin class and no allegory at either pin, as the README says.
- Cross-roadmap citations resolved: the roadmap names no supplier roadmap; the two consumers it names are open pull requests (DoubleCategoriesOfRelations, DoubleCategoricalQuantification) and cite sections 0.3–5.1 that exist here; LogicFibrations cites 4.1 and 4.4, which exist.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with 21 `sorry` warnings and nothing else; single `import Mathlib`, no `set_option`, no sorried data. Each of the 35 elaborated signatures keeps its instance binders (`IsLocallyThin`, `CartesianBicategory`, `IsBicategoryOfRelations` on the eleven theorems of Layers 2–3, `Regular` on the nine declarations of Layer 4).
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `Subsingleton.elim`) on all 21 sorried theorems: none closes; `nonempty_adjunction_iff` closes by the term of C01.
- Overlap check: read DoubleCategoriesOfRelations, Equipments, LogicFibrations, DoubleCategoricalQuantification, CartesianDoubleCategories, MatesDoubleCategories, GeometricRepresentationCategories; Beck–Chevalley for `Subobject.exists` and `Regular (Type u)`: owner this roadmap (4.1, 4.4), cited by LogicFibrations 5.3 and DoubleCategoriesOfRelations; bicategory `Rel(E)`, involution, modular law: owner this roadmap, cited by DoubleCategoriesOfRelations and DoubleCategoricalQuantification; general biequivalences: no owner on main or in an open pull request (GeometricRepresentationCategories and CategoricalOperatorAlgebras name them as not statable), and this roadmap owns only the locally thin notion.
- Source independence: 5 passages compared with 2 sources (Gran, CKWW), none shared; largest share CW, 16 of 20 reference lines; contents of CW not readable, so wording and arrangement were not compared with it.
- Research link: the headline is the Carboni–Walters (1987) characterisation of relations in a regular category, with the allegory laws of Freyd–Scedrov (1990); it is the prerequisite of the double categories of relations of DoubleCategoriesOfRelations (its source La22). Rests on the README and that roadmap's README.

## Not verifiable

- [CW] Carboni–Walters 1987: the DOI resolves only to a paywalled page; Definition 2.1, Theorem 2.4, Lemma 2.5 and the §1, §2, §3 citations (the sampled targets of Layers 1–3 and 5) were checked as mathematics, not against the text.
- [FS] Freyd–Scedrov 1990, Chapter 2: no legal copy found; the allegory axioms and the unit of 3.3 were checked as mathematics only.

Automatic checks set aside as false positives: the lead that 32 declarations lost a section binder (every elaborated type shows its instance binders; the comparison is between the source spelling `[Bicategory.{w, v} B]` and the printed one).

## Source issues

- none

## For the human reviewers

- Not tested: Carboni–Walters, the source of 16 of 20 reference lines, could not be read; wording and arrangement were not compared with it. The README's reference entry assigns §1 to Layer 1, §2 to Layers 2–3, §3 to Layers 4–5.
- Licence: [CW] is behind a publisher paywall and [FS] is a book with no open copy; both are cited by locator only.
