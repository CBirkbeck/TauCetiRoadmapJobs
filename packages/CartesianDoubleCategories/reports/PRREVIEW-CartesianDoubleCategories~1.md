# Review of CartesianDoubleCategories (pull request #3573 at d2ae79c)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: the three admitted theorems of `Suggested.lean` are stated over a structure that carries the operations of a pseudo double category and none of its axioms, and each of them is false as written (a Lean-checked counter-model for each is described below). The mathematics of the README survived the adversarial pass: every sampled statement, Check and source locator was recomputed or read at its locator and found correct, including the README's correction of Aleiferi's Lemma 4.3.11. There are three small corrections and two format notes, none blocking, and two points for the human reviewers.

## R01 (P1) — The three admitted theorems of `Suggested.lean` are false as stated, because `PseudoDoubleCategoryStruct` has no axioms

An acceptance test must consist of statements we are sure of; these three cannot be proved by anyone, and their docstrings say as much ("this signature records only the shape of the target"). `PseudoDoubleCategoryStruct` (line 39) has ten operations and no law, and `Companion` (line 81) drops the second companion equation that the Equipments roadmap's own `Companion` carries, so the hypotheses do not tie the operations together. I built a model refuting each statement in a scratch file elaborated against the built module (no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only):

- `isCommuter_unitCell` (line 248): on `Discrete PUnit` take `Loose := PUnit`, `Cell := Bool`, `cellId := true` and every other operation constantly `false`. Then `Companion (𝟙 a)` is inhabited (`unit_vcomp_counit` is `false = false`), and no globular cell is invertible since `vcomp α β = false ≠ true = cellId`.
- `exists_localProduct_of_looseProduct` (line 158): on `Discrete PUnit` take `Loose := Bool`, `Cell m n _ _ := PLift (m = true → n = true)`, `looseId := true`, `looseComp m _ := m`. For `m = n = false` there is a `LooseProduct` with `loose = false`, the diagonal has a companion and a conjoint with `loose = true`, so the asserted local product has `loose = true`; its first projection would be a cell `true ⟶ false`, which does not exist.
- `isPullback_of_tabulator` (line 223): one object, tight arrows `ℕ → ℕ`, `Loose := Bool` with `looseId := true` and `looseComp := false`; cells `true ⟶ false` with frames `(f, g)` are the `w` with `l ∘ w = f = g`, where `l n = n / 2`, and all other cells are proofs of `f = g`. This model is unit-pure, `𝟙` has a companion and a conjoint, and `(pt, l, l)` is a tabulator of `looseComp true true`, but `IsPullback l l 𝟙 𝟙` fails because `l` is not a monomorphism (the constant maps `0` and `1` have the same composite with `l`).

The smallest repair is one of two. Either make the statements true: add to the class the laws of Equipments 0.1 that the three proofs use (unit, associativity and interchange laws, invertibility of the unitors) and restore the second companion and conjoint equations, so that the file states theorems about pseudo double categories. Or, since neither pinned library has pseudo double categories and the carrier belongs to the Equipments roadmap, state nothing in their place: say in the module docstring that the local-product theorem of 1.2, the pullback theorem of 3.2 and the other headline theorems are not statable at the pins because the pseudo double category of Equipments 0.1 is missing, and remove the three theorems (the definitions then serve no statement and go with them, or the README stops claiming them as declared). The first is more work and duplicates a definition Equipments owns; the second is what the roadmap form asks for.

## C01 — The description attributes to the README two things this README does not contain

"Unit-purity does not follow from being a flat cartesian equipment with discrete objects (a setoid-style example separates them) … both stated in the README": the README never mentions such an example or discrete objects beyond handing them to DoubleCategoriesOfRelations (lines 20 and 956); what it does state is that 3.2 (2) and (3) assume unit-purity. And "The supplier contracts name Tau Ceti files as they stand on current Tau Ceti `main`" describes nothing here: the Tau Ceti contract (line 998) names no file. Text that would be right: "The pullback and Beck–Chevalley statements of 3.2 carry unit-purity as an explicit hypothesis", and drop the Tau Ceti sentence. The third listed weakness can also go: every locator into both of Patterson's papers was read at the text and resolves.

## C02 — 3.3 and Equipments 3.4 both claim the identification of the comparison `β_m` with the composite of the two square comparisons

Equipments 3.4 constructs `β` and says it expresses it "through the comparison cells `f^* ⊙ h_! ⇒ u_! ⊙ p^*` and `k^* ⊙ g_! ⇒ q_! ⊙ v^*`", leaving only invertibility to this roadmap; 3.3 here states the same identification as its Theorem and asks for the proof to be written out (lines 656–674). An implementer cannot tell which roadmap proves it. In 3.3, cite Equipments 3.4 for the identification and keep as this roadmap's own target the consequence (invertibility when the two comparison cells are invertible, hence the external condition).

## C03 — `isCommuter_unitCell` mirrors the first Check of 4.1 and is not a headline

Whatever becomes of R01, this declaration restates the Check "`unitCell f` is a commuter" (line 768); with the axioms present it asks an implementer for one unitor computation. It would be better left in the README as the Check it already is, or replaced by the theorem of 4.1 it illustrates (an invertible cell whose frames have companions is a commuter).

## N01 — Two locator labels

In 5.2, "[Al, Examples 4.2.7 …]": 4.2.7 is a Proposition. In 2.2, strong tabulators are cited to "[Al, Definition 5.1.1]"; that definition is of tabulators, and strongness is defined in the unnumbered paragraph that follows it (printed p. 96).

## N02 — Names in code font that `Suggested.lean` does not declare

`IsCartesian`, `IsPrecartesian`, `IsCocartesian`, `HasStrongTabulators`, `IsFunctionallyComplete`, `HasExternalBeckChevalley`, `HasLocalFiniteProducts`, `LocalCoproduct`, `HasLocalFiniteCoproducts`, `prodFunctor`, `terminalFunctor` appear in code font but are declared nowhere, so a reader cannot tell a proposed name from an existing one. Say once that they are proposed names, or write them in prose.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 0.1 Check, monoidal category on `PUnit` | abelian groups with ⊗; cartesian monoidal | unit ℤ not terminal, so `U_1 ⟶ I` not invertible; × preserves products, unit terminal | true |
| 0.1 main theorem (1), isofibration clause | compared with [LP, Prop. 4.2] | LP states it with no chosen-cone or isofibration clause; README's form is the careful one | sound |
| 0.2 cartesian lax functors | [LP, Def. 5.1] | mates of `Δ ⋙ (F × F) = F ⋙ Δ`; same definition | matches |
| 0.3 cocartesian | `Dᵗᵒᵖ`; monoidal Check | tight op reverses 2-cells of `DblCat`, so `+ ⊣ Δ` becomes `Δ ⊣ +`; `(A+A')⊗(B+B') ≅ A⊗B + A'⊗B'` | true; [La26, Def. 12.1, Rem. 12.2] |
| 1.1 four isomorphisms and projections | spans of sets | `(m × U_b) ⊙ π₁'_!` and `π₁_! ⊙ m` both have apex `s × b`; third iso from universal properties alone | true; [Al, Lemmas 4.3.1, 4.3.5] |
| 1.2 local products, arbitrary frames | spans; relations; `U_a ∧ U_a` | chain `Cell p (m∧n) f g ≃ Cell p (m×n) (f≫Δ)(g≫Δ) ≃ product`; `a ×_{a×a} a = a` | true |
| 1.2 converse | `(π₁,π₁)^* m ∧ (π₂,π₂)^* m'` | cells into it with frames `⟨f,f'⟩,⟨g,g'⟩` = pairs, as `(h,k)^*` is a right adjoint | true; [Al, Props 3.4.13, 4.1.2, Cor. 4.3.3] |
| 1.3 local coproducts | relations; cospans | `Cell (m∨n) p f g ≃ Cell (m+n) p (∇≫f)(∇≫g)`; union; coslice coproduct | true; [La26, Lemma 12.3] (cocartesian case) |
| 1.4 Frobenius cell | relations | both sides `∃ x y, f x = z ∧ g y = w ∧ m x y ∧ p z w` | true; direction as [La26, Constr. 10.3] |
| 2.2 strong tabulators | cospan `∅ → 1 ← ∅` | tabulator `∅`; `l^* ⊙ r_!` has apex `∅ ⊔_∅ ∅ = ∅ ≠ 1` | Check true |
| 2.3 unit-purity, three forms | monoidal `PUnit` case | cells `U ⟶ U` = `End(𝟙)`; slide gives `g_! ⟶ f_!` | true; [Al, Def. 4.3.7, Rem. 4.3.8] |
| 2.3 middle projection vs [Al, Lemma 4.3.11] | spans of sets, `a` two points | `∐_{π₂,π₂} M` has apex `a × s × x`; map to `s` not bijective | README's correction is right |
| 2.4 inclusions and covers | spans, cospans | cospans: unit has apex map `f` (iso iff `f` iso); counit `b ⊔_a b ⟶ b` iso iff epi | true; [La22, Lemma 4.6], [HN, 4.1.4, 4.1.5] |
| 3.1 comparison cell and Lean `beckChevalleyCell` | frames | `Cell p^* f_! 𝟙 (p≫f)` and `Cell q_! g^* (q≫g) 𝟙`; middle frames agree by `p≫f = q≫g` | README = Lean |
| 3.2 pullbacks from tabulators | relations, profunctors; counter-model without axioms | README true with axioms ([Al, Prop. 5.2.3]); Lean statement fails in the `ℕ → ℕ` model | R01 |
| 3.3 external condition | relations; index bookkeeping | first square: 3.1 with `(p,q,f,g) := (f,h,u,p)`, `f≫u = h≫p`; second `(k,g,q,v)`; both sides `∃ s t, p s = u z ∧ q t = v w ∧ m s t` | true; [La26, Lemma 7.1] |
| 3.4 span comparison | `l₁ = 𝟙`, `r₂ = 𝟙` | oplax comparison reduces to `bc`, so pseudo iff internal condition | true; [Al, 5.2.5, 5.2.6], [Ni, Cor. 5.4] |
| 4.1 sliding, commuters, Lean `slide` | spans, relations | `s ⟶ a ×_c t` iso iff left square pullback; `f_!⊙n ≤ m⊙g_!` | true; [Pa, A.3–A.7] |
| 4.3 comonoid homomorphisms | relations; spans of sets | single-valued and total; `s ⟶ s ×_a s` and `s ⟶ a` iso iff left leg bijective | true; [Pa, Def. 4.2, Prop. 4.3] |
| 5.2 spans | flatness | spans `1 ← s → 1`, `1 ← t → 1`: globular-frame cells are all maps `s ⟶ t` | flat iff thin |
| 5.3 cospans | `m : ∅ ⇸ ∅`, apex 1; square `∅,∅,∅,1` | apexes 2 and 4; `p^*⊙q_!` apex `∅`, `f_!⊙g^*` apex 1 | Checks true |
| 5.4 profunctors | [Al, Example 4.3.10] | cells between units with frames `F`, `G` are natural transformations | not unit-pure |
| 1.2 Lean `exists_localProduct_of_looseProduct` | Bool model, `looseComp m _ := m` | asserted `loose = true`, needs cell `true ⟶ false` | false: R01 |
| 4.1 Lean `isCommuter_unitCell` | constant-`vcomp` model | `vcomp α β = false ≠ true = cellId` | false: R01 |

- Downstream use: "in a unit-pure equipment with strong tabulators, `D₀` has pullbacks and they are Beck–Chevalley" (DoubleCategoriesOfRelations, DoubleCategoricalQuantification 1.2), 5 clauses: equipment → Equipments 3.2; unit-pure → 2.3; strong tabulators → 2.1, 2.2; pullback → Mathlib `IsPullback`; Beck–Chevalley → 3.1; conclusion → 3.2 (2), (3).
- Downstream use: "with the internal condition, `β` is invertible for every pair of pullback squares" (DoubleCategoricalQuantification), 4 clauses: `∐_{f,g}`, `(h,k)^*` → Equipments 3.2–3.4; `β` → Equipments 3.4; internal condition → 3.1; conclusion → 3.3. In Lean neither is statable truthfully: no pseudo double category at the pins (R01).
- Source citations read at the text: 46 (Al 13, La26 8, HN 7, La22 7, LP 4, Pa 4, Pa2 1, GP99 1, Ni 1), every item number resolving; two labels in N01.
- Library declarations checked at the pin: the 17 Mathlib files of the Mathlib contract exist; `Profunctor` is `Mathlib/CategoryTheory/Profunctor/Basic.lean`; no double category in pinned Mathlib or Tau Ceti (only mentions in `Adjunction/Mates.lean`, `Functor/TwoSquare.lean`, `Bicategory/Adjunction/Mate.lean`).
- Cross-roadmap citations resolved: every cited Equipments section (0.1–0.5, 1.1–1.5, 2.1–2.5, 3.1–3.6, 4.1–4.4) exists at that roadmap's head; contents spot-checked for 1.3, 1.4, 3.3, 3.4, 3.6.
- Dependency check output: `depcheck: 2 roadmaps, 0 edges, 0 problem(s)`; no UPWARD or CYCLE line. The only supplier, Equipments, is a new roadmap in an open pull request, not yet in the merge order.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else. `#check` pass: the elaborated types keep the `Category` and `PseudoDoubleCategoryStruct` instances; no binder lost.
- One-tactic probe: not applicable, the three theorems are refuted rather than closed.
- Overlap check: read Equipments, DoubleCategoriesOfRelations, DoubleCategoricalQuantification, BicategoriesOfRelations, MatesDoubleCategories; shared: the identification of `β_m` (Equipments 3.4 and 3.3 here, C02); everything else has one owner as the scope sections state.
- Source independence: 9 passages compared with 6 sources, none shared; largest share Al, 13 of 46 locators; contents compared with Al (Chs. 4–5): independent (Layer 0 adds functors and the cocartesian case, Layer 2 joins unit-purity from Al 4.3 with tabulators, Layer 4 is from Pa; the order 0 → 1 → 2 → 3 is forced by the `*Needs:*` lines of 1.2, 2.1 and 3.2).
- Research link: Layers 0–3 are the cartesian-equipment framework of Aleiferi 2018 used by Lambert 2022 and Hoshino–Nasu 2025 to characterise double categories of relations and by Lambert–Patterson 2024 for cartesian double theories; Layer 4 is Patterson 2026. Rests on the README's references and the texts read.

## Not verifiable

- Nothing in the sample. Whether the description's "setoid-style example" is correct was not examined: it is not in this folder.

Automatic checks set aside as false positives: the signature report's "16 declarations look to have lost a section binder" (the instances it names are present in each elaborated type).

## Source issues

- **Error** in Al at Lemma 4.3.11, printed p. 92: the source says the middle projection cell of `U_A × F × U_X` is op-cartesian in every cartesian, fibrant, unit-pure double category; it should be assumed flat as well, since in spans of sets the extension has apex `A × S × X`; affects a stated result.
- **Gap** in La22 at Lemma 7.2, arXiv v2 p. 21: the source says an equipment with strong tabulators has Beck–Chevalley pullbacks, proved by reference to Aleiferi's Proposition 5.2.3; it should carry the unit-purity hypothesis which that proposition assumes; affects a stated result.

## For the human reviewers

- Scope: the only supplier, Equipments, is itself an open pull request by the same author; this roadmap cannot merge before it (README line 14, description "Relation to existing roadmaps").
- Scope: [La26] (arXiv:2608.00913v2) is an unpublished preprint and [Al] a PhD thesis; they carry 21 of the 46 source citations. The other sources are refereed (TAC, Adv. Math., JPAA, Appl. Categ. Structures).
