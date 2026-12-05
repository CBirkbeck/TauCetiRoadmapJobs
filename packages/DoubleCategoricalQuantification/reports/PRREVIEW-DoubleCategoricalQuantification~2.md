# Review of DoubleCategoricalQuantification (pull request #3577 at c072cce)

**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings of the previous review (the Mathlib operators on relations are now cited and no longer restated, and the running example is the roadmap's own), and I found no false statement, missing hypothesis or unowned prerequisite on recomputing every theorem, formula and Check, including the places where the README departs from the printed source. There are four small corrections (three statements of 2.2 and 3.2 that a supplier already has as targets, the dependent product of the model being Mathlib's `Set.kernImage` up to currying, `Suggested.lean` containing only proved lemmas, one sentence of the description) and two format notes, none blocking. Three points are left for the human reviewers: the main source is an unpublished single-author preprint that the roadmap corrects, all five suppliers are open pull requests, and four cited texts could not be opened.

## C01 — Sections 2.2 and 3.2 ask to prove three statements that DoubleCategoriesOfRelations 1.2 and 2.1 already have as targets

An implementer of 2.2 would prove `r† ≅ r°` and the exchange of tabulator legs a second time. In 2.2 (lines 550–553) the text reads "In a double category of relations prove `r† ≅ r°` … and that the tabulator of `r°` is the tabulator of `r` with its legs exchanged". DoubleCategoriesOfRelations 1.2, at its open head, has the target "when `m` has a strong tabulator with legs `l`, `r`, so that `m ≅ l^* ⊙ r_!`, prove `m° ≅ r^* ⊙ l_!`", which is the same statement, and its 2.1 has "`⊤(m°)` is `⊤m` with its two legs exchanged". Likewise 3.2 (line 654 and the first API bullet) asks to prove that `m ↦ m̂` is an equivalence `D(x, y) ≌ Pred (x × y)` compatible with restriction, which is the last API item of DoubleCategoriesOfRelations 1.2 (and `(r ∧ r')^ ≅ r̂ ∧ r̂'`, `⊤̂ ≅ ⊤` are API items of BicategoriesOfRelations 2.5).

The scope section already says this roadmap does not own the converse, so only the verb is wrong. Smallest change: in 2.2, "By DoubleCategoriesOfRelations 1.2, `r† ≅ r°`, and by its 2.1 the tabulator of `r°` is …, so that …"; in 3.2, "By DoubleCategoriesOfRelations 1.2 and BicategoriesOfRelations 2.5, `m ↦ m̂` is an equivalence … preserving `∧` and `⊤` and compatible with restriction", keeping as this roadmap's own only the compatibility with extension and statements (1)–(3).

## C02 — The dependent product of the relation model is Mathlib's `Set.kernImage (Prod.map f g)` once relations are written as subsets of the product

The module docstring of `Suggested.lean` calls `depProd` "the one operator of the model `RelDbl` that Mathlib does not have", the scope section says the model "adds to them only the dependent product", and the Mathlib contract ends "Mathlib has no right adjoint to `Function.bicompl`" (line 1211). That is true of curried relations only, and the README uses the subset form `SetRel` for every other operator of the model. In that form restriction `(f, g)^*` is `Set.preimage (Prod.map f g)`, the dependent product is `Set.kernImage (Prod.map f g)`, and `(f, g)^* ⊣ ∏_{f,g}` is `Set.preimage_kernImage` (`Mathlib/Data/Set/Lattice/Image.lean`), which the README already cites for predicates. I checked in Lean at the pin: `depProd f g s x y ↔ (x, y) ∈ Set.kernImage (Prod.map f g) {p | s p.1 p.2}` closes by `simp [depProd, Set.kernImage]`, and `Function.bicompl n f g a b ↔ (a, b) ∈ Prod.map f g ⁻¹' {p | n p.1 p.2}` by `Iff.rfl`.

Smallest change: in the three sentences say that Mathlib has the dependent product on subsets of the product as `Set.kernImage (Prod.map f g)` with `Set.preimage_kernImage`, and that `depProd` is its curried form, beside `Function.bicompl` and `Relation.Map`; add the two names to the last bullet of the Mathlib contract. Whether `depProd` is then kept as the curried companion or dropped is the author's choice.

## C03 — Every theorem of `Suggested.lean` is proved in the file, so the file sets no target

The file elaborates with no `sorry`: its seven theorems carry proofs of one to three lines (`gc_bicompl_depProd` also closes after unfolding by `grind`; `l_inf_u_le` is `le_inf` of two monotonicity steps). None of the headline theorems can be stated at the pins, and the docstring says so correctly, theorem by theorem; I confirmed that neither pinned library has pseudo double categories. So the file is right to state no headline, but its title "target signatures" and the sentence "These are suggested forms" describe open targets that are not there. Would the author say in the module docstring that the declarations are proved sanity lemmas, the order-theoretic cores of README 0.4, 3.3, 3.4 and 5.3, and that the file leaves no statement open? `inf_le_iff_le_pi` and `map_himp_of_frobenius` are the two that test a proof route of the README and are worth keeping as they are.

## C04 — The description says Lemma 7.1 of the source has no written proof

"Proposition 5.2 and Lemma 7.1 have no written proof in the source" is right for Proposition 5.2, which the source leaves as an exercise, and not for Lemma 7.1, whose printed proof is the argument by reference that README 1.2 discusses and corrects. The text that would be right: "Proposition 5.2 is left as an exercise in the source and Lemma 7.1 is proved there by reference; the README supplies the arguments to be formalized."

## N01 — Two slips of notation in 5.3

"for predicates `φ`, `ψ` on `y`" (line 1045) also governs `◇ (φ ∧ □ ψ) ≤ ◇ φ ∧ ψ` (line 1052), where `φ` has to be a predicate on `x`; and `≤` is used for a locally cartesian closed cartesian equipment that is not assumed flat, while the Conventions define `≤` for thin hom-categories only.

## N02 — Two `*Needs:*` lines omit what the section uses

The third inclusion of 5.4 (3), `∃ R.C ⊓ ∀ R.D ⊑ ∃ R.(C ⊓ D)`, needs Frobenius reciprocity for `∐_d` (DoubleCategoriesOfRelations 1.4) and the counit of `d^* ⊣ ∏_d`; the `*Needs:*` line of 5.4 lists neither 1.4 nor 1.1. The second Check and the last API bullet of 4.1 use 3.4 and 4.4, which its `*Needs:*` line does not list (a forward reference used by the Check only would be marked as such).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Previous R01 (Mathlib operators restated) | Mathlib contract; `Suggested.lean` | `SetRel.preimage`, `image`, `core`, `image_core_gc`, `Relation.Map`, `map_le_iff_le_bicompl` cited; six declarations gone | repaired; residue is C02 |
| Previous R02 (source's example data) | Conventions, lines 105–114 | divisibility on `{1,2,3,5}` × `{4,6,9}`, 7 pairs, one empty row; source table is 3 × 3, 6 pairs | repaired |
| 0.1–0.3 predicates, possibility, one-sided quantification | `RelDbl`; spans; running example | `φ̂ = range φ`; `◇_R S = {1,2,3}`; `∃R = {1,2,3}`, `∃R° = Y₀`; span apex `{(e,s) ∣ tgt e = φ s}` | holds; La26 5.1–5.4 |
| 0.4 adjoint modalities | `≤` on ℕ | `◇{0} = {0}`, `□{0} = {0}`, `□{1} = ∅`; source prints `□□ ≤ □` (La26 line 1104) | holds |
| 1.1 right adjoints to restriction | `f : Bool → PUnit`; `ℕ ∪ {∞}` | `∏_f{true} = ∏_f{false} = ∅`, `∏_f ⊤ = ⊤`; join of `{n}` is whole space, `e^*`: `⊤` vs `⊥` | holds; Prop. 6.1 |
| 1.2 Beck–Chevalley for `∏` | non-pullback square; Example 7.3 | `{true ∈ s ∧ false ∈ s}` vs `{true ∈ s}`; both sides `{x ∣ ∃ c, M x c ∧ L c = e}`; conjugate direction `∐_{h,k}(f,g)^* → (p,q)^*∐_{u,v}` | holds; unit-purity needed (HN line 2336) |
| 1.3 relational division | running example; `s` empty | `R ÷ φ = {1,2}`; `∏R = {1}`, `∏R° = ∅`; empty: `⊤` vs `⊥`; `p ≤ r∖(φ̂)° ↔ p ⊙ !^* ≤ r ⊙ φ^*` | holds; (6.1), Example 6.5 |
| 1.4 data instances | power functor `X ↦ (Bool → X)` | `∏_{f,g}⊥ = {(false,⋆)}`; image: `u` constant false (1 of 4); `∏_{Pf,Pg}(Ps)`: 3 of 4 | holds; Def. 6.6 |
| 2.1 possibility through tabulator | `RelDbl` | `∐_d(c^*φ) = d^* ⊙ c_! ⊙ φ = {x ∣ ∃ y, r x y ∧ y ∈ φ}` | holds; Lemma 8.7 |
| 2.2 necessity, `◇_{r°} ⊣ □_r` (headline) | running example; `r = f_!`, `f^*` | `□_R S = {2,5}`; `□_{f_!} = f^*`, `□_{f^*} = ∏_f`; `□_r φ = φ / r°` against supplier's `p ⊙ n ≤ q ↔ n ≤ q / p` | holds; C01 on two sentences |
| 2.3 modal laws | `≤` on ℕ | `◇{n} = {m ≤ n}`, `□{m ≥ n} = {m ≥ n}`, `□◇{n} = ∅` | holds; Remark 8.12 |
| 3.1 exponentiable loose arrows | `RelDbl` | `m ⊃ p = {m x y → p x y}`; `(m ∧ m') ⊃ p = m ⊃ (m' ⊃ p)` | holds; Def. 9.1 |
| 3.2 identity arrows exponentiable | `RelDbl` | `m̂ = {(x,y) ∣ m x y}`; `∏_Δ ψ = {a = b → a ∈ ψ}`; `U ⊃ ⊥ = {a ≠ b}`; source's composite `{a = b ∧ p a a}` | holds; Lemma 11.1 |
| 3.3 exponential through tabulator (headline) | `RelDbl`; `m = U`, `n = ⊤` on `Bool` | `∏_{d,c}(U_T ⊃ (d,c)^*p) = {m x y → p x y}`; without `U_T`: `⊤` vs `U` | holds; Thm 11.2 |
| 3.4 stability under restriction | `RelDbl`; order form | both sides `{m(f a)(g b) → p(f a)(g b)}`; `n ≤ re(m ⇨ p) ↔ ex(n ⊓ re m) ≤ p` | holds; source says Beck–Chevalley (line 1621) |
| 4.1 negation | running example; chain `0 < h < 1` | `(𝟙,e)^*¬R = {2,5}`; `◇_R(¬ê) = {1,2,3}`; `{2}`; `{1,2,3}`; `¬h = 0`, `¬¬h = 1` | holds; Def. 12.4 |
| 4.2 global distributivity | `Type`; pointed sets | four identities on `inl a`: `(a, inl a)` both sides etc.; `δ`: 2 → 4 points; wedge: 11 vs 9 | holds; Constr. 13.1, Pa A.6, A.7 |
| 4.3 local distributivity (headline) | chain step by step; `x = y = z = PUnit` | step 6: `Δ_!(∇×𝟙)_!γ^* ≅ (Δ+Δ)_!γ_!γ^*`; printed step: total function 4 → 2 vs 2 related points | holds; printed proof errs (lines 1907–1911) |
| 4.4 restriction and local coproducts | `RelDbl`; square `(f+f, ∇, ∇, f)` | `a + a ≅ a × 2` over `x × 2`: pullback; `{p(f a)(g b) ∨ q(f a)(g b)}` | holds; Cor. 13.4 |
| 5.1 source–target fibration (headline) | projection and diagonal squares | `u_! ⊙ (U × !^*) ≅ u_! × !^* ≅ (U × !^*) ⊙ (u_! × U)`; `(u_!×U)(U×Δ^*) ≅ (U×Δ^*)(u_!×U)` | holds against LogicFibrations 2.6, 3.1, 4.1 |
| 5.2 FOML ⇒ first-order fibration (headline) | clauses of LogicFibrations 4.2 (3) | Frobenius, pullback Beck–Chevalley, distributive `∨`, `⊃`, `∏`: each provided | holds; Def. 14.1, Cor. 14.2 |
| 5.3 axiom (K) | `r = ⊤` on `Bool` | `□φ ⊃ □ψ = ⊤`, `□(φ ⊃ ψ) = ∅`; `□(φ ∨ ψ) = ⊤`, `□φ ∨ □ψ = ∅` | holds; Prop. 14.3; N01 |
| 5.4 description logic | running example on `X₀ ⊔ Y₀` | `∃ρ.Listed = {1,2,3}`; `∀ρ.Listed = {2,5} ∪ Y₀`; meet `{2}`; third inclusion by Frobenius and counit | holds; N02 |
| `depProd`, `gc_bicompl_depProd` (C02) | Lean at the pin | equals `Set.kernImage (Prod.map f g)` by `simp`; restriction is preimage by `Iff.rfl` | true; duplicated up to currying |
| Six order lemmas of `Suggested.lean` (C03) | elaboration | all proved in the file; no `sorry` | true; no open target |

- Source locators checked against the text: all 47 citations of La26 (arXiv v2; §§2, 4–14 read), HN Definition 4.1.7 and Lemma 4.1.9, Pa Definition A.6 and Lemma A.7, Sh Theorem 4.1.
- Library declarations opened at the pin: `SetRel.inv`, `comp`, `image`, `preimage`, `core`, `preimage_union`, `preimage_comp`, `core_inter`, `core_univ`, `core_comp`, `image_subset_iff`, `image_core_gc` (`Mathlib/Basic/Rel.lean`); `Relation.Map`, `Relation.map_le_iff_le_bicompl`; `Function.bicompl`; `Set.kernImage`, `Set.image_preimage`, `Set.preimage_kernImage`; `mateEquiv`, `conjugateEquiv`; `adjunctionOfCostructuredArrowTerminals`, `isLeftAdjoint_iff_hasTerminal_costructuredArrow`; `IsCartesianDistributive`; `HasStrictInitialObjects`; `IsPullback`; `GaloisConnection`, `compose`, `monotone_u`, `l_sup`, `u_inf`; `ClosureOperator`; `HeytingAlgebra`. No double category in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved at the open heads: every cited section of Equipments, CartesianDoubleCategories, DoubleCategoriesOfRelations, BicategoriesOfRelations and LogicFibrations exists with the cited content; the conventions for division, covers, the Beck–Chevalley comparison and the three classes of fibrations agree with their use here.
- Dependency check: `depcheck: 53 roadmaps, 240 edges, 0 problem(s)`; no UPWARD or CYCLE line. The five suppliers are open pull requests that add new roadmap folders. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with no warning and no `sorry`; the elaborated types of all 8 declarations were compared with README 0.4, 1.1, 3.3, 3.4 and 5.3: same generality, no binder lost. The automatic checks otherwise passed.
- Previous small corrections and format notes: the Summary no longer presents the plan as the source's and the correspondence paragraph is gone; the description names all five suppliers; docstrings, layer comments and the reason in the Check of 0.4 are repaired.
- Downstream use: local cartesian closure (3.3), 5 clauses: double category of relations → DoubleCategoriesOfRelations 0.1; strong tabulator → CartesianDoubleCategories 2.2; `∏_{d,c}`, `∏_{Δ_T}` → 1.1; Frobenius → DoubleCategoriesOfRelations 1.4; identity exponential → 3.2.
- Downstream use: an FOML double category of relations is a first-order fibration (5.2), 6 clauses: preorder fibration over a product base → Equipments 3.4, LogicFibrations 0.3, 4.2; pullback Beck–Chevalley → CartesianDoubleCategories 3.2–3.3 with unit-purity; Frobenius → DoubleCategoriesOfRelations 1.4; distributive coproducts → 4.3, 4.4; exponentials → 3.3, 3.4; recognition → LogicFibrations 4.2 (3). Downstream use: `◇_{r°} ⊣ □_r` (2.2), 4 clauses: predicates → 0.1; tabulator legs → CartesianDoubleCategories 2.1–2.2; `∏_d` → 1.1; `r† ≅ r°` → DoubleCategoriesOfRelations 1.2. None is statable in Lean at the pins (no double categories), as the module docstring says.

Overlap check: read Equipments, CartesianDoubleCategories, DoubleCategoriesOfRelations, BicategoriesOfRelations, LogicFibrations (open), MatesDoubleCategories (main) and ModalLogicCompleteness (open); the reverse, its tabulator formula and the transpose equivalence are owned by DoubleCategoriesOfRelations 1.2 and 2.1 (C01); division by DoubleCategoriesOfRelations Layer 4 and compared here; the mate equivalence for fibrations by LogicFibrations 2.3 and cited in 1.2; syntax and Kripke semantics of propositional modal logic by ModalLogicCompleteness, of which only the algebraic laws of `□` appear here; right adjoints to restriction are owned here and handed to this roadmap by DoubleCategoriesOfRelations.

Source independence: 20 passages compared with 4 sources (La26, HN, Pa, Sh), none shared beyond the 12-word name of a 2-category (La26 line 1659) and three property names of at most five words in the list of 5.2 (2) (La26 lines 1948–1950); largest share La26, 47 of 67 citations; contents compared with La26: Layer 0 ↔ §5 and 8.1–8.3, Layer 1 ↔ §§6–7, Layer 2 ↔ 8.4–8.12, Layer 3 ↔ §§9, 11, Layer 4 ↔ §§12–13, Layer 5 ↔ §14 with Corollaries 7.4, 10.5, 11.3, 13.4, §10 supplied elsewhere: not one to one, the order forced by the Needs lines of 2.2, 3.2, 3.3, 4.1 and 5.1: independent. The running example is the roadmap's own. Al, LP, Pa23, La22, Ja, ML, CW, He, Co, BCMNP were not opened.

Research link: the headline targets are the theorems of Lambert 2026 (arXiv:2608.00913), which builds on Lambert 2022 (double categories of relations), Lambert–Patterson 2025 (double-functorial database semantics), Aleiferi 2018, Hoshino–Nasu 2025 and Jacobs 1999; rests on the README's references and on La26 and HN as read.

## Not verifiable

- [Al] Aleiferi's thesis (§5.2, Propositions 4.3.2 and 5.2.3): requested from arXiv through the sources service; the download did not complete. Its two locators stand beside La26 and CartesianDoubleCategories citations that were read.
- [LP] §3, [Pa23], [La22]: not opened this round; each is cited beside a La26 locator that was read, and no statement rests on them alone.
- [Ja] Jacobs (§1.9, §§3.4–3.5, Definition 4.2.1, §4.3, Propositions 9.2.3 and 10.5.4): a publisher's book, not opened; the definitions were checked as LogicFibrations states them.
- [ML] §IV.1 Theorem 2, [CW] Theorem 2.4, [He] §3, [Co], [BCMNP]: not opened; standard references beside La26 locators.

Automatic checks set aside as false positives: the scan for TeX-only syntax flagged the subscripts of the display in item 2 of 3.2, which stands in a fenced code block indented inside a numbered list.

## Source issues

- **Error** in La26 at Theorem 13.2, proof, pp. 36–37: the source says the interchanger `δ` is invertible and replaces `(∇ × 1)_! ⊙ γ^*` by `δ^*`; it should be the identity `Δ ≫ (∇ × 1) = (Δ + Δ) ≫ γ` with only `γ` invertible; affects the proof.
- **Misprint** in La26 at Theorem 13.2, proof, pp. 36–37: the source says `(m × p) + (m + q)` and has a stray `= Δ^*` inside a composite; it should be `(m × p) + (m × q)` and `⊙ Δ^*`; affects nothing.
- **Gap** in La26 at Lemma 7.1, proof, p. 18, and Remark 11.4, p. 31: the source says discreteness of objects gives unit-purity by HN Lemma 4.1.9; it should be assumed, or "locally posetal" read in Hoshino–Nasu's sense, since that lemma equates locally posetal with locally preordered and unit-pure; affects a stated result.
- **Error** in La26 at Corollary 11.3, proof, p. 31: the source says reindexing preserves the closed structure by Beck–Chevalley; it should be by Frobenius reciprocity for the left adjoints of reindexing; affects the proof.
- **Misprint** in La26 at Proposition 8.2 (2), p. 21: the source says `□□ ≤ □` as the second comonad axiom; it should be `□ ≤ □□`; affects nothing.

## For the human reviewers

- Scope: 47 of 67 citations are to one unpublished single-author preprint (arXiv:2608.00913v2, 2026); the README corrects it in five places (1.2, 3.4, 4.3, 0.4, 5.1), and the description says its author has not confirmed the corrections.
- Scope: all five supplier roadmaps (Equipments, CartesianDoubleCategories, BicategoriesOfRelations, DoubleCategoriesOfRelations, LogicFibrations) are open pull requests of the same author; nothing here can be implemented before they merge.
- Not tested: Al, LP, Pa23, La22 (arXiv, not opened this round) and Ja, ML, CW, He, Co, BCMNP (not open access) were not compared for wording; the source with the largest share, La26, was read in full.
