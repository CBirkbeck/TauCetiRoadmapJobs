# Review of DoubleCategoricalQuantification (pull request #3577 at 24449aa)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons that are not about the double-categorical mathematics, which I recomputed and found correct throughout (including the six places where the README departs from the printed source). First, the README says Mathlib has no modal operators on relations, while the pinned Mathlib has the possibility and necessity operators of a relation with their Galois connection, and extension along a pair of functions with its adjunction to restriction; `Suggested.lean` defines and proves these again. Second, the running example is the source's own data table and shopping list. There are three small corrections and three format notes, none blocking, and three points for the human reviewers (an unpublished single-author main source, the supplier chain, the example data).

## R01 (P2) — The pinned Mathlib already has the relational possibility and necessity operators and two of the three adjunctions that `Suggested.lean` proves, and the README says it has none

An implementer of the model `RelDbl` who trusts the sentence under "From Mathlib" ("no modal operators on relations beyond `Set.image`, `Set.preimage` and `Set.kernImage`", line 1171) will build a second copy of library API, and `Suggested.lean` already does so.

At the pin, `Mathlib/Basic/Rel.lean` declares `SetRel.preimage` (`{a | ∃ b ∈ t, a ~[R] b}`, the README's `◇_r`), `SetRel.image` (`◇_{r°}`), `SetRel.core` (`{a | ∀ b, a ~[R] b → b ∈ t}`, the README's `□_r`), `SetRel.image_subset_iff : image R s ⊆ t ↔ s ⊆ core R t` with `SetRel.image_core_gc`, which is `◇_{r°} ⊣ □_r` and so, with predicates written as sets, the statement of `possibility_flip_le_iff`, and `SetRel.core_comp`, `SetRel.core_inter`, which are the model cases of two API bullets of 2.2. `Mathlib/Logic/Relation.lean` declares `Relation.Map r f g` (the file's `extend`, with the conjuncts reordered) and `Relation.map_le_iff_le_bicompl : Relation.Map r f g ≤ s ↔ r ≤ s.bicompl f g`, which is `extend_le_iff` with `restrict f g n = Function.bicompl n f g`. I checked the second in Lean: after rewriting `extend f g m` as `Relation.Map m f g` by `simp`, `exact Relation.map_le_iff_le_bicompl` closes `extend_le_iff`.

Smallest change: replace the sentence at line 1171 by one that names these declarations and what Mathlib lacks beyond them (the dependent product `∏_{f,g}` on relations, division, and anything double-categorical), add them to the Mathlib contract, and in `Suggested.lean` remove `possibility`, `necessity`, `extend`, `restrict`, `extend_le_iff` and `possibility_flip_le_iff`, or state what remains on Mathlib's carriers (`depProd` against `Function.bicompl`; `division` and the tabulator statement as they are).

## R02 (P2) — The running example is the source's data table, list and query results

The roadmap is published under the project's licence, so its examples have to be its own. The relation `R` of the Conventions (lines 100–106) is the six-row table that the source prints three times (La26 lines 242–249, 277–284, 480–487), with the same three shops and three ingredients under shortened names, and `S` is the source's list (La26 line 489). The Checks of 0.2, 0.3, 1.3 and 2.2 then reproduce the six results of the source's Figure 1 (La26 lines 492–516), and 4.1 adapts its Example 12.5.

Smallest change: replace `R` and `S` by a relation of the roadmap's own on neutral elements (three by three is enough: what the Checks need is one row related to everything, one row related to exactly the list, one row related to a proper part of the list, and one column related to every row), recompute the values in the Checks of 0.2, 0.3, 1.3, 2.2, 4.1 and 5.4, and keep the locators to the figure in [La26, §4] as "compare". Example 7.3 is already stated in the roadmap's own form (a relation `M`, a function `L`, a point `e`) and needs no change.

## C01 — The remaining declarations of `Suggested.lean` mirror README Checks or follow in two library steps, and three are already proved

As an acceptance test the file asks an implementer for almost nothing: `restrict_le_iff`, `division_eq_depProd` and `inf_le_iff_le_pi` carry complete proofs; `exponential_iff` is the first Check of 3.3 and closes by `unfold exponential depProd restrict; aesop`; `box_himp_le` closes by `rw [le_himp_iff, ← gc.u_inf]; exact gc.monotone_u himp_inf_le`. None of the headline theorems (local cartesian closure, `◇_{r°} ⊣ □_r`, local distributivity, the fibration theorems) can be stated at the pins, since neither pinned library has double categories, and the module docstring says so. Would the author mark the model statements as sanity checks of the formulas in the Checks, or leave them to the README, which already has each as a Check? `inf_le_iff_le_pi` is the order-theoretic lemma that 3.3 lists as a target and is the one declaration that tests the theorem's proof.

## C02 — The Summary opens by saying the roadmap formalizes one paper, and the scope section maps the paper's sections to the layers

"Formalize Lambert's *Quantification in double-categorical database schemas*" (line 3) and the paragraph "Correspondence with the numbered items of [La26], by section" (lines 1146–1149) present the plan as that of the source. The layers are in fact the roadmap's own: Section 10 is supplied elsewhere, the fibration corollaries of Sections 7, 10 and 11 are gathered in Layer 5, adjoint modalities move from Section 8 to Layer 0, and the order is the one the `*Needs:*` lines force. The opening would say this better as a statement of what is built (right adjoints to restriction in an equipment, and what they give in a double category of relations), with [La26] cited as the source of the results; the correspondence paragraph could go, since every subsection already carries its locators.

## C03 — The description names three of the five suppliers and describes contracts the README does not have

"It builds on CartesianDoubleCategories (#3573), DoubleCategoriesOfRelations (#3575) and LogicFibrations (#3576)" leaves out Equipments and BicategoriesOfRelations, which the README cites in its `*Needs:*` lines and gives contract sections; the text that would be right adds "Equipments (#3572) and BicategoriesOfRelations (#3574)". Under "Known weaknesses", "The supplier contracts name Tau Ceti files as they stand on current Tau Ceti `main`" does not describe this README: its contracts name only Mathlib files, all present at the pin, and roadmap sections. And of the listed corrections to the source, "The Frobenius reciprocity proof prints `g^*` where `g_!` is meant" is recorded in DoubleCategoriesOfRelations 1.4, not in this folder.

## N01 — Lean file form

`extend_le_iff`, `restrict_le_iff` and `division_eq_depProd` have no docstring; the section comments are not by layer; and the README never names a declaration of the file, so a reader cannot match a Check to its Lean form.

## N02 — The reason given in the second Check of 0.4

"`□ {1} = ∅`, the last because `0 ≤ 1` and `0 ∉ {1}`" excludes only the point 1. The reason for every point `y` is `0 ≤ y` and `0 ∉ {1}`.

## N03 — File of `GaloisConnection`

At the pin `GaloisConnection` is defined in `Mathlib/Order/GaloisConnection/Defs.lean`; the contract names `Basic.lean`, which has `l_sup`.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 0.1 predicate of an arrow | `RelDbl`; `φ : Bool → PUnit`, `ψ = 𝟙` | `φ̂ = range φ`; both ranges `{⋆}`; `(ψ ≫ φ)^ = φ^* ⊙ ψ^* ⊙ !_!` | holds; La26 Construction 5.1 (line 549) |
| 0.2 possibility | running example; spans | `◇_R S` = 3 shops; `∐_{𝟙,!}((𝟙,φ)^* r) = r ⊙ φ^* ⊙ !_! = r ⊙ φ̂` by the formulas alone | holds; Prop. 5.2 (line 618), monic not needed |
| 0.3 one-sided quantification | `h = !_Z` in `RelDbl` | `∃_Z m = {x ∣ ∃ z, m x z}`; `φ ⊙ !^* = {(x,z) ∣ x ∈ φ}`; mirror form types check | holds; Discussion 5.4 (lines 657–734) |
| 0.4 adjoint modalities | `≤` on ℕ | `◇{0} = {0}`, `□{0} = {0}`, `□{1} = ∅`; source prints `□□ ≤ □` (line 1104) | holds; reason in Check reworded (N02) |
| 1.1 right adjoints to restriction | `f : Bool → PUnit`; compact Hausdorff `ℕ ∪ {∞}` | `∏_f{true} = ∏_f{false} = ∅`, `∏_f ⊤ = ⊤`; join of `{n}` is whole space, `e^*` gives `⊤` vs `⊥` | holds; Prop. 6.1 (line 756) |
| 1.2 Beck–Chevalley for `∏` | non-pullback square of the Check; Example 7.3 | `{true ∈ s ∧ false ∈ s}` vs `{true ∈ s}`; both sides `{x ∣ ∃ c, M x c ∧ L c = e}`; conjugate has stated direction | holds; unit-purity needed (HN Lemma 4.1.9, line 2336) |
| 1.3 relational division | running example; `s` empty | `R ÷ φ = {A, E}`; `∏R = {A}`, `∏R° = {wheat}`; empty: `⊤` vs `⊥`; `r ∖ (φ̂)° = (r ⊙ φ^*) ∖ !^*` | holds; eq. (6.1), Example 6.5 (lines 840–861) |
| 1.4 data instances | power functor `X ↦ (Bool → X)` | `∏_{f,g} ⊥ = {(false,⋆)}`; image: `u` constant false (1 of 4); `∏_{Pf,Pg}`: `u` not constant true (3 of 4) | holds; Def. 6.6 (line 862) |
| 2.1 possibility through tabulator | `RelDbl` | `∐_d(c^* φ) = d^* ⊙ c_! ⊙ φ = {x ∣ ∃ y, r x y ∧ y ∈ φ}` | holds; Lemma 8.7 (line 1224) |
| 2.2 necessity, `◇_{r°} ⊣ □_r` | running example; division form | `□_R S = {E, P}`; `□_r φ = φ / r°` types: `r° : y ⇸ x`, `φ : y ⇸ 1` against supplier 4.1 | holds; Def. 8.8, Lemma 8.10 |
| 2.3 modal laws | `≤` on ℕ | `◇{n} = {m ≤ n}`, `□{m ≥ n} = {m ≥ n}`, `□◇{n} = ∅`, so `{n} ≰ □◇{n}` | holds; Remark 8.12 (line 1276) |
| 3.2 identity arrows exponentiable | `RelDbl` | `m̂ = {(x,y) ∣ m x y}`; `∏_Δ ψ = {a = b → a ∈ ψ}`; `U ⊃ ⊥ = {a ≠ b}`; Frobenius step types check | holds; Lemma 11.1 (line 1514) |
| 3.3 exponential through tabulator (headline) | `RelDbl`; `m = U`, `n = ⊤` on `Bool` | `∏_{d,c}(U_T ⊃ (d,c)^* p) = {m x y → p x y}`; without `U_T`: `⊤` vs `U`; four-line chain rechecked | holds; Thm 11.2 (line 1593) |
| 3.4 stability under restriction | `RelDbl` | both sides `{m(f a)(g b) → p(f a)(g b)}`; left adjoints `m ∧ ∐n`, `∐((f,g)^* m ∧ n)` | holds; source says Beck–Chevalley (line 1621) |
| 4.1 negation | running example; chain `0 < h < 1` | `(𝟙,e)^*¬R = {E, P}`; `{E}`; `{A, E}`; `¬h = 0`, `¬¬h = 1` | holds; Def. 12.4 (line 1686) |
| 4.2 global distributivity | `Type`; pointed sets | four identities checked on `inl a`, `inr a`; `δ`: 2 → 4 points; wedge: 11 vs 9 points | holds; Construction 13.1 |
| 4.3 local distributivity (headline) | chain line by line; `x = y = z = PUnit` | step 6 from `Δ ≫ (∇ × 𝟙) = (Δ + Δ) ≫ γ`, `γ_! ⊙ γ^* ≅ U`; printed step: 4 related points vs 2 | holds; printed proof errs (lines 1909–1911) |
| 4.4 restriction and local coproducts | `RelDbl`; square `(f + f, ∇, ∇, f)` | `a + a ≅ a × 2` over `x × 2`: pullback; value `{p(f a)(g b) ∨ q(f a)(g b)}` | holds; Cor. 13.4 (line 1931) |
| 5.1 source–target fibration (headline) | projection and diagonal squares | `u_! ⊙ (U × !^*) ≅ (U × !^*) ⊙ (u_! × U)` by interchange; equality `{x = x' ∧ y = y'}` | holds; Cor. 7.4, 10.5 hypotheses weakened correctly |
| 5.2 FOML ⇒ first-order fibration (headline) | hypotheses against supplier 4.2 (3) | Frobenius, pullback Beck–Chevalley, distributive `∨`, `⊃`, `∏`: each has a provider | holds; Def. 14.1, Cor. 14.2 |
| 5.3 axiom (K) | `r = ⊤` on `Bool` | `□φ ⊃ □ψ = ⊤`, `□(φ ⊃ ψ) = ∅`; `□(φ ∨ ψ) = ⊤`, `□φ ∨ □ψ = ∅` | holds; Prop. 14.3 (line 1968) |
| 5.4 description logic | running example on the disjoint union | `∃` = 3 shops; `∀` = `{E, P}` + 3 ingredients; `◇C ∧ □D ≤ ◇(C ∧ D)` by Frobenius | holds; Defs 14.4, 14.5 |
| Model operators of `Suggested.lean` (R01) | Mathlib at the pin | `SetRel.image_subset_iff`, `Relation.map_le_iff_le_bicompl` state two of the three adjunctions | duplicated: R01 |
| Running example (R02) | La26 lines 242–249, 489, 492–516 | six pairs, list and six results coincide | reused: R02 |

- Source locators checked against the text: all 52 into La26 (arXiv v2, read from Section 5 to Section 15), and Al Propositions 4.3.2 and 5.2.3, HN Definition 4.1.7 and Lemma 4.1.9, Sh Theorem 4.1, Pa Definition A.6 and Lemma A.7, LP §3.
- Library declarations opened at the pin: `SetRel.preimage`, `SetRel.core`, `SetRel.image_subset_iff`, `SetRel.image_core_gc`, `SetRel.core_comp` (`Mathlib/Basic/Rel.lean`); `Relation.Map`, `Relation.map_le_iff_le_bicompl` (`Mathlib/Logic/Relation.lean`); `Set.kernImage`; `mateEquiv`, `conjugateEquiv`; `adjunctionOfCostructuredArrowTerminals`, `isLeftAdjoint_iff_hasTerminal_costructuredArrow`; `IsCartesianDistributive`; `HasStrictInitialObjects`; `GaloisConnection.l_sup`, `u_inf`. No double category in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved at the open heads: Equipments 0.3, 2.2–2.5, 3.2–3.5, 4.1–4.2; CartesianDoubleCategories 0.1–0.3, 1.1–1.4, 2.1–2.3, 3.1–3.3, 4.1; DoubleCategoriesOfRelations 0.1, 0.3, 1.1–1.5, 2.1, 2.3, 4.1, 5.1; BicategoriesOfRelations 2.5, 3.1; LogicFibrations 0.3, 0.4, 1.1–1.3, 2.1–2.6, 3.1, 3.4, 4.1, 4.2, 6.5. All exist with the cited content; the division conventions (`p ⊙ n ≤ q ↔ n ≤ q / p`) agree with 1.1, 1.3 and 2.2.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line. The five suppliers are open pull requests that add new roadmap folders.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (two declarations). Elaborated types of all 15 declarations compared with the README Checks they state: no binder lost, one universe throughout.
- Downstream use: local cartesian closure (3.3), 5 clauses: double category of relations → DoubleCategoriesOfRelations 0.1; strong tabulator → CartesianDoubleCategories 2.2; `∏_{d,c}`, `∏_{Δ_T}` → 1.1; Frobenius → DoubleCategoriesOfRelations 1.4; identity exponential → 3.2.
- Downstream use: `◇_{r°} ⊣ □_r` (2.2), 4 clauses: predicates → 0.1; tabulator legs → CartesianDoubleCategories 2.1–2.2; `∏_d` → 1.1; `r† ≅ r°` → DoubleCategoriesOfRelations 1.2, 2.1.
- Downstream use: an FOML double category of relations is a first-order fibration (5.2), 6 clauses: fibration → Equipments 3.2, LogicFibrations 0.3; pullback Beck–Chevalley → CartesianDoubleCategories 3.2–3.3 with unit-purity; Frobenius → DoubleCategoriesOfRelations 1.4; coproducts → 4.3, 4.4; exponentials → 3.3, 3.4; recognition → LogicFibrations 4.2 (3). Not statable in Lean at the pins (no double categories).

Overlap check: read Equipments, CartesianDoubleCategories, DoubleCategoriesOfRelations, BicategoriesOfRelations, LogicFibrations (open) and MatesDoubleCategories (main), and ModalLogicCompleteness (open, Kripke semantics of propositional modal logic); division is owned by DoubleCategoriesOfRelations Layer 4 and compared here, Frobenius reciprocity by DoubleCategoriesOfRelations 1.4, the mate equivalence for fibrations by LogicFibrations 2.3 and cited in 1.2; nothing is owned twice.

Source independence: 21 passages compared with 6 sources (La26, Al, HN, Sh, Pa, LP), none shared beyond one 12-word name of a 2-category (La26 line 1659); largest share La26, 52 of 84 locators; contents compared with La26: Layer 0 ↔ §5 and 8.1–8.3, Layer 1 ↔ §§6–7, Layer 2 ↔ §8, Layer 3 ↔ §§9, 11, Layer 4 ↔ §§12–13, Layer 5 ↔ §14 with Corollaries 7.4, 10.5, 11.3, not one to one, the order forced by the Needs lines of 2.2, 3.2, 4.1 and 5.1; reuse: the running example (R02).

Research link: the headline targets are the theorems of Lambert 2026 (arXiv:2608.00913), which extends Lambert 2022 (double categories of relations) and Lambert–Patterson 2025 (double-functorial database semantics), using Aleiferi 2018 and Hoshino–Nasu 2025; rests on the README's references and the texts read.

## Not verifiable

- [Ja] Jacobs, *Categorical Logic and Type Theory* (§1.9, §§3.4–3.5, Definition 4.2.1, §4.3, Propositions 9.2.3, 10.5.4): a publisher's book, not opened; the definitions were checked as LogicFibrations restates them.
- [ML] §IV.1 Theorem 2, [CW] Theorem 2.4, [He] §3, [Co], [BCMNP], [Pa23]: not opened; each is cited beside a La26 locator that was read, and no statement rests on them alone.
- [La22]: listed in the references and cited through DoubleCategoriesOfRelations; not opened here.

Automatic checks set aside as false positives: the scan for TeX-only syntax flagged the subscripts of the display in item 2 of 3.2, which stands in a fenced code block indented inside a numbered list.

## Source issues

- **Error** in La26 at Theorem 13.2, proof, pp. 36–37: the source says the interchanger `δ` is invertible and replaces `(∇ × 1)_! ⊙ γ^*` by `δ^*`; it should be the identity `Δ ≫ (∇ × 1) = (Δ + Δ) ≫ γ` with `γ` invertible; affects the proof.
- **Misprint** in La26 at Theorem 13.2, proof, pp. 36–37: the source says `(m × p) + (m + q)` and has a stray `= Δ^*` inside a composite; it should be `(m × p) + (m × q)` and `⊙ Δ^*`; affects nothing.
- **Gap** in La26 at Lemma 7.1, proof, p. 18, and Remark 11.4, p. 31: the source says unit-purity follows from discreteness by HN Lemma 4.1.9; it should be a hypothesis, since that lemma equates "locally posetal" with locally preordered and unit-pure; affects a stated result.
- **Error** in La26 at Corollary 11.3, proof, p. 31: the source says reindexing preserves the closed structure by Beck–Chevalley; it should be by Frobenius reciprocity; affects the proof.
- **Misprint** in La26 at Proposition 8.2 (2), p. 21: the source says `□□ ≤ □` as the comonad axiom; it should be `□ ≤ □□`; affects nothing.
- **Misprint** in La26 at Lemma 7.1, proof, p. 18: the source says Aleiferi's Lemma 5.2.3; it should be Proposition 5.2.3; affects nothing.

## For the human reviewers

- Scope: 52 of 84 locators are to one unpublished single-author preprint (arXiv:2608.00913v2, 2026); the README corrects it in six places, and the description says its author has not confirmed the corrections.
- Scope: all five supplier roadmaps (Equipments, CartesianDoubleCategories, BicategoriesOfRelations, DoubleCategoriesOfRelations, LogicFibrations) are open pull requests of the same author; nothing here can be implemented before they merge.
- Licence: the running example's shop and ingredient names come from the preprint's tables (R02); whether a renamed relation of the same shape suffices is a human's call.
