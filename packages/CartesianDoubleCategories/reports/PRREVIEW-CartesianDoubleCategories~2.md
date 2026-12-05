# Review of CartesianDoubleCategories (pull request #3573 at f18aaa2)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review, and the full re-review found no new one. The six theorems of `Suggested.lean` are now stated over a class carrying every law of a pseudo double category, with both companion and conjoint equations, and each was re-derived by hand from those laws; every statement, Check and sampled source locator of the README was recomputed or read at its locator. There are one small correction and two format notes, none blocking, and three points for the human reviewers.

## C01 — In 3.3, "The source proves the statement by citation" misdescribes the proof of [La26, Lemma 7.1]

A reader who goes to the source for the argument is told to expect a reference and finds none for this statement. The proof of Lemma 7.1 disposes of the external condition in one sentence, as immediate from the construction of restrictions and extensions through companions and conjoints together with the internal condition; the only citation in that proof (to Aleiferi's Proposition 5.2.3) is for the lemma's last clause, about double categories of relations with strong tabulators, which 3.3 does not state. In the sentence after the Theorem of 3.3 (line 707), "The source asserts the statement in one sentence, without the identification" would be accurate.

## N01 — The "Names" paragraph of the Conventions omits eleven declarations of `Suggested.lean`

The paragraph lists what the Lean file declares, but `Globular.IsInvertible`, `Tabulator.strongCell`, `Tabulator.IsStrong`, `beckChevalleyCell`, `slide` and the six theorem names appear nowhere in the README, so the prose statements of 1.2, 1.3, 2.4, 3.2 and 4.1 cannot be matched to their formal ones by name. Adding them to that list, or naming each theorem at its statement, would close the gap.

## N02 — "Monic" tabulators in 2.1 and 2.4 are not the condition of [La22, Definition 4.8] that the Reference line of 2.4 points to

2.1 calls a tabulator monic when its legs are jointly monic; Lambert's definition asks that `(l_! ⊙ l^*) ∧ (r_! ⊙ r^*) ≅ U_T`, that is, that `⟨l, r⟩` be an inclusion. By 2.4 the two agree in a unit-pure equipment with strong tabulators. One clause in the API of 2.4 saying so would spare a reader the comparison (DoubleCategoriesOfRelations 2.1 already records it).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Previous R01: class without laws | `PseudoDoubleCategory`, lines 109–179; `Companion`, `Conjoint`, lines 196–223 | 19 law fields (category laws, unit functor, interchange, naturality, inverses, pentagon, triangle); second equations `unit_hcomp_counit`, `counit_hcomp_unit` present | repaired |
| Previous C01, C02, C03, N01, N02 | description; 3.3 lines 697–698; Lean line 469; 2.2 line 479; 5.2 line 919; Conventions line 66 | unit-purity sentence replaced; identification "cited here and not proved again"; `isCommuter_unitCell` gone; "paragraph after Definition 5.1.1, printed p. 96" read there; names paragraph added | all repaired |
| Lean `exists_localProduct_of_looseProduct` | derivation; commutative squares | `Δ_! ⊙ P ⊙ Δ^*` is a restriction of `P` along `(Δ, Δ)`; `Cell p L f g ≃ Cell p P (f≫Δ) (g≫Δ) ≃` pairs, `f ≫ diag = prod.lift f f` | true |
| Lean `exists_localCoproduct_of_looseCoproduct` | dual derivation | `∇^* ⊙ P ⊙ ∇_!` is an extension; `Cell L p f g ≃ Cell P p (∇≫f) (∇≫g)`, `codiag ≫ f = coprod.desc f f` | true |
| Lean `mono_of_isInclusion` | `u ≫ f = v ≫ f` | `unitCell (u≫f)` factors through cartesian `f_!⊙f^* → U_b`; composed with inverse unit gives `Cell U_h U_a u v`, so `u = v` by `frame_eq` | true |
| Lean `isPullback_of_tabulator` | commutative squares with `g` invertible | `Cell U_h (f_!⊙g^*) u v ≃ Cell U_h U_C (u≫f) (v≫g)`, a subsingleton, nonempty iff `u≫f = v≫g`; model gives `IsPullback 𝟙 (f≫g⁻¹) f g` | true |
| Lean `isInvertible_beckChevalleyCell_of_isStrong` | derivation | globular cells `l^*⊙r_! ⟶ f_!⊙g^*` ≃ `Cell U_T (f_!⊙g^*) l r`, one element; so `bc = strongCell` | true |
| Lean `isCommuter_of_isInvertible` | `f = g = 𝟙`, `α = cellId` | inverse of `α_!` is `β^* : f_!⊙n ⟶ m⊙g_!` with `f_!` as conjoint of `f⁻¹` (counit frames `(𝟙, f⁻¹)`); identity case: unitors | true; [Pa, Lemma A.7] |
| 0.1 definition and independence | empty double category; squares without products | `Δ : ∅ → ∅` invertible, no functor `1 → ∅`; identity of terminal object terminal in arrow category | true; [Al, 4.1.1, 4.2.1], [LP, 4.1] |
| 0.1 main theorem, monoidal Check | abelian groups with ⊗; cartesian monoidal | unit ℤ not terminal; `(m×m')×(n×n') ≅ (m×n)×(m'×n')`; `1⊗1 → 1` iso from preservation | true; [LP, Prop. 4.2] |
| 0.2 cartesian functors | `SpanDbl (Type u) ⥤ RelDbl` | image of product span is product relation; definition by mates as [LP, Def. 5.1] | true |
| 0.3 cocartesian | monoidal case | `(A+A')⊗(B+B') ≅ A⊗B + A'⊗B'`, unit initial | true; [La26, Def. 12.1, Rem. 12.2] |
| 1.1 four isomorphisms, projections | spans of sets | `(m×U_b)⊙π₁'_!` and `π₁_!⊙m` both apex `s×b`; `π₁^*⊙(m×U_b)` and `m⊙π₁'^*` both apex `s×b` | true; [Al, 4.3.1, 4.3.5], [LP, 4.13(v)] |
| 1.2 local products and converse | spans; `U_a ∧ U_a` | `a ×_{a×a} a = a`; `s → s ×_{a×b} s` iso iff legs jointly monic | true; [Al, 3.4.13, 4.1.2, 4.3.2, 4.3.3], [Pa2, 6.10] |
| 1.3 local coproducts | relations; cospans | `∇^*: a ⇸ a+a`, `∇_!: b+b ⇸ b`; coslice coproduct `s ⊔_{a+b} s'` | true; source states cocartesian case [La26, 12.3] |
| 1.4 Frobenius cell | relations | LHS `∃x y, f x=z ∧ g y=w ∧ m x y ∧ p (f x) (g y)`; RHS `(∃x y, …m x y) ∧ p z w`; equal | true; direction as [La26, 10.3] |
| 2.3 unit-purity | monoidal `PUnit`; cospans | cells `U ⟶ U` = `End(𝟙)`; cospan cell forces `k = f = g`; slide `U⊙g_! ⟶ f_!⊙U` | true; [Al, 4.3.7, 4.3.8], [La22, 4.3], [HN, 4.1.1] |
| 2.3 middle projection | spans of sets, `a` two points, `s` nonempty | `∐_{π₂,π₂} M` apex `a×s×x`; projection to `s` not bijective; section `(l, 𝟙, r)` | README's restriction to flat is right |
| 2.4 inclusions, covers | spans; cospans | cospans: unit apex map `f`, counit `b ⊔_a b ⟶ b` iso iff epi | true; [La22, 4.6], [HN, 4.1.4, 4.1.5] |
| 3.1 comparison cell | relations; `p`, `g` invertible | `∃z, p z=a ∧ q z=b` against `f a = g b`; both sides companions of `p⁻¹≫q = f≫g⁻¹` | true |
| 3.2 pullbacks from tabulators | relations; profunctors | 2-cell direction `(v≫g)_! ⟶ (u≫f)_!` agrees with Equipments 3.6; comma category in `ProfDbl` | true; [Al, 5.2.3], [HN, 4.1.3] |
| 3.3 external condition | index bookkeeping; relations | squares `(f,h,u,p)`: `f≫u = h≫p`; `(k,g,q,v)`: `k≫q = g≫v`; both sides `∃s t, p s=u z ∧ q t=v w ∧ m s t` | true; C01 |
| 3.4 span comparison | spans `(𝟙, f)`, `(g, 𝟙)` | comparison reduces to `p^*⊙q_! ⟶ f_!⊙g^*`, so pseudo iff internal condition | true; [Al, 5.2.5, 5.2.6], [Ni, Cor. 5.4] |
| 4.1 sliding and commuters | relations; spans | `m⊙g_! = {∃y, m x y ∧ g y = w}`, `f_!⊙n = {n (f x) w}`; `s ⟶ a ×_c t` | true; [Pa, A.3–A.7] |
| 4.2 functoriality | types of each composite | `m⊙m'⊙h_! ⟶ m⊙g_!⊙n' ⟶ f_!⊙n⊙n'`; `m⊙g_!⊙g'_! ⟶ f_!⊙m'⊙g'_! ⟶ f_!⊙f'_!⊙m''` | true; [Pa, A.8–A.12, 2.11] |
| 4.3 comonoid homomorphisms | spans of sets; relations | `s ⟶ s ×_a s` and `s ⟶ a` iso iff left leg bijective; single-valued and total | true; [Pa, 4.2, 4.3] |
| 5.1 relations | sums | `(m⊙n)+(m'⊙n') = (m+m')⊙(n+n')`; `m ∧ (n ∨ p)` distributes | true |
| 5.3 cospans | `m : ∅ ⇸ ∅` apex 1; square `∅,∅,∅,1` | apexes 2 and 4; `∅` against 1 | Checks true |
| 5.4 profunctors | product of coends | `∫^{(b,b')} P×P'×Q×Q' ≅ (∫^b P×Q) × (∫^{b'} P'×Q')`; cells `U_1 ⟶ U_C` are morphisms | true; [Al, 4.3.10] |

- Downstream use: "a unit-pure equipment with strong tabulators has pullbacks and they are Beck–Chevalley" (DoubleCategoricalQuantification 1.2, DoubleCategoriesOfRelations 2.4), 5 clauses: equipment → Equipments 3.2; unit-pure → 2.3; strong tabulators → 2.1, 2.2; pullback → Mathlib `IsPullback`; Beck–Chevalley → 3.1; conclusion → 3.2 (2), (3). In Lean: `isPullback_of_tabulator` and `isInvertible_beckChevalleyCell_of_isStrong`, with `[IsUnitPure D]` in both elaborated types.
- Downstream use: "with the internal condition, `β` is invertible for every pair of pullback squares" (DoubleCategoricalQuantification 1.2, 4.4), 4 clauses: `∐_{f,g}`, `(h,k)^*` → Equipments 3.4; `β` and its identification → Equipments 3.4; internal condition → 3.1; conclusion → 3.3. Not statable: the functors of Equipments 3.4 are in neither pinned library; the module docstring says so.
- Downstream use: "`m ∧ n ≅ Δ_! ⊙ (m × n) ⊙ Δ^*` with the universal property for arbitrary frames" (DoubleCategoricalQuantification 3.1, DoubleCategoriesOfRelations 1.1), 3 clauses: product of loose arrows → 0.1; companion and conjoint of `Δ` → Equipments 2.1; conclusion → 1.2. In Lean: `exists_localProduct_of_looseProduct`.
- Source locators read at the text this round: 71, in Al (24), La26 (9), LP (5), Pa (14), Pa2 (1), La22 (8), HN (9), Ni (1); all resolve. Citation brackets in the README: 63.
- Library and supplier declarations opened: no double category in the pinned Mathlib or Tau Ceti (grep for `DoubleCategory`, `PseudoDouble` and "double categor": no file); the Equipments roadmap's Lean file at its head, whose `PseudoDoubleCategory`, `Companion` and `Conjoint` have the same fields and conventions and whose `exists_restriction_of_companion_of_conjoint` and `exists_extension_of_conjoint_of_companion` are the two facts the derivations above use.
- Cross-roadmap citations resolved: Equipments 0.1–0.5, 1.1–1.5, 2.1–2.5, 3.1–3.6, 4.1–4.4 exist at that roadmap's head; contents read for 0.5, 1.3, 1.4, 2.4, 3.3, 3.4, 3.6.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: six `sorry` warnings, nothing else. One-tactic probe on a copy (`rfl`, `simp`, `infer_instance`, `constructor <;> simp`): none of the six closes. `#check` of the six theorems: no binder lost.
- Overlap check: read Equipments, DoubleCategoriesOfRelations, DoubleCategoricalQuantification, BicategoriesOfRelations, LogicFibrations, MatesDoubleCategories; nothing shared (pseudo double categories and the identification of `β`: Equipments; discreteness, modular law, invertibility of the Frobenius cell: DoubleCategoriesOfRelations; dependent products: DoubleCategoricalQuantification; each scope section agrees with the others).
- Source independence: 11 passages compared with 6 sources, none shared (the longest common run is the eleven-word description of the 2-category of double categories, a standard name); largest share Al, 16 of 63 citation brackets; contents compared with Al, Chapters 4 and 5: independent (Layer 0 adds functors and the cocartesian dual, Layer 2 joins Al 4.3 with 5.1, Layer 4 comes from Pa, Layer 5 has no counterpart).
- Research link: Layers 0–3 are the cartesian-equipment framework of Aleiferi 2018 that Lambert 2022 and Hoshino–Nasu 2025 use to characterise double categories of relations and Lambert–Patterson 2024 use for cartesian double theories; Layer 4 is the commuter calculus of Patterson 2026. Rests on the README's references and the texts read.

## Not verifiable

- [GP99, §5.3], cited in 2.1 for tabulators: outside the sample and not re-read this round; the definition was checked against [Al, Definition 5.1.1], [La22, Definition 4.1], [HN, Definition 2.1.14] and [La26, Definition 8.4] instead.
- The description's statement that `PseudoDoubleCategory` was checked to be inhabited: the check is not in the folder. The commutative-squares model was verified by hand only as far as the instances used in the table.

Automatic checks set aside as false positives: the report that 24 declarations of the Lean file lost a section binder (the elaborated type of each of the six theorems keeps the category instance, the double category class and, where stated, unit-purity; the definitions keep the two instances their types mention).

## Source issues

- **Error** in Al at Lemma 4.3.11, printed p. 92: the source says the middle projection cell of the triple product is op-cartesian in every cartesian, fibrant, unit-pure double category; it should also assume flatness, since for spans of sets the extension has apex `A × S × X`; affects a stated result.
- **Gap** in La22 at Lemma 7.2: the source says an equipment with strong tabulators has Beck–Chevalley pullbacks, proved by reference to Aleiferi's Proposition 5.2.3; it should carry the unit-purity hypothesis which that proposition assumes; affects a stated result.

## For the human reviewers

- Scope: the only supplier, Equipments, is itself an open pull request by the same author and is not yet in the merge order; this roadmap cannot merge before it (README line 14, description "Relation to existing roadmaps").
- Scope: [La26] (arXiv:2608.00913v2) is an unpublished preprint and [Al] a PhD thesis; they carry 26 of the 63 source citations. [Pa2] is cited by its arXiv number only. The other sources are refereed.
- Form: `TauCetiRoadmap/CartesianDoubleCategories/Suggested.lean` lines 67–223 carry a copy of the pseudo double category, companions and conjoints that the Equipments roadmap's Lean file also declares (another namespace); whether an acceptance test may carry a carrier of this length is yours to decide.
