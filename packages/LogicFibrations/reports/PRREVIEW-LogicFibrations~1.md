# Review of LogicFibrations (pull request #3576 at 73a443f)
**Verdict:** needs changes

**Summary.** Changes are needed on two points, neither of which is an error in the mathematics: every statement, Check and worked example I recomputed is true, and `Suggested.lean` elaborates with `sorry` as its only warning. The two findings are that 4.2 plans the componentwise description of pullback squares in a product category, which the pinned Tau Ceti already proves, and that the supplier citations on the `*Needs:*` lines are written without a section sign, so that `1.1`, `1.2` and `4.1` read as this roadmap's own sections. There are four small corrections and one format note. Jacobs's book and Lawvere's 1970 paper could not be read legally, so no locator into them was checked against the text; that is left to the human reviewers.

## R01 (P2) — 4.2 plans as its own target that pullback squares in a product category are componentwise, which the pinned Tau Ceti already proves

An implementer of 4.2 would prove again what the library has, and the scope section would claim it for this roadmap ("owns everything specified in Layers 0–6"). The API of 4.2 (line 851) lists "`IsPullback` in `B₁ × B₂` is componentwise", and the paragraph before it states it. At the pin, `TauCeti/CategoryTheory/Products/Basic.lean` declares `CategoryTheory.IsPullback.fst`, `CategoryTheory.IsPullback.snd` and `CategoryTheory.IsPullback.prod`: a square in `C × D` is a pullback square exactly when both projected squares are. The `*Needs:*` line of 4.2 names Mathlib's `CategoryTheory/Products/Basic.lean` and not this file.

The smallest change: drop that clause from the API of 4.2, cite the three declarations on its `*Needs:*` line and under "From Tau Ceti" in the supplier contracts, and keep as targets what the library lacks: the `CartesianMonoidalCategory (B₁ × B₂)` instance and the componentwise form of `fst`, `snd`, `lift` and `δ`.

## R02 (P2) — The supplier citations on the `*Needs:*` lines carry no section sign, so their section numbers read as this roadmap's own

The work is scheduled from these lines. In 0.2 (line 193) the line reads "0.1; FunctorOfPoints 1.1 and 1.2": the bare `1.2` is also the number of this roadmap's section on fibred coproducts, and since 1.2 needs 1.1 and 1.1 needs 0.2, reading it as a local section gives the cycle 0.2 → 1.2 → 1.1 → 0.2 and loses the edge to FunctorOfPoints. The same form occurs in 0.1 (line 147, "FunctorOfPoints 1.1"), 0.4 (line 260), 5.3 (line 1014, "BicategoriesOfRelations 4.1 (the Beck–Chevalley equality) and 4.4", where `4.1` is this roadmap's section on the three classes), and in the Dependencies paragraphs of Layer 0 (line 270) and Layer 5 (line 1063).

The smallest change: write `FunctorOfPoints §1.1`, `FunctorOfPoints §§1.1 and 1.2`, and `BicategoriesOfRelations §§4.1 and 4.4` on those six lines, with the explanatory parentheses of line 1014 moved after the citation or into the prose of 5.3.

## C01 — The headline theorems of 2.3 and 2.5 are instances of Mathlib lemmas and are already proved in the Lean file

The Summary lists the mate correspondence (2.3) and Frobenius against exponentials (2.5) among the headline theorems, but `conjugateEquiv_coproduct_bcMap`, `isIso_coproduct_bcMap_iff_isIso_product_bcMap` and `CoproductAlong.isFrobenius_iff_isIso_expComparison` are proved in `Suggested.lean` in two to five lines from `iterated_mateEquiv_conjugateEquiv`, `conjugateEquiv_of_iso`, `frobeniusMorphism_iso_of_expComparison_iso` and `expComparison_iso_of_frobeniusMorphism_iso`. As targets they ask an implementer for nothing. Section 2.5 already says so ("not a second proof"); the Summary would say the same of both, for instance "2.3 and 2.5 package Mathlib's mate and Frobenius lemmas for reindexing functors", or their docstrings would mark them as checks that the definitions of 2.2 and 2.4 meet Mathlib's.

## C02 — `metadata.toml` lacks `core = true`

The file holds only `topic = "math.CT"`. The roadmap is category theory and logic, and the category-theory roadmaps on main (Equipments, for one) carry `core = true`; without the key the roadmap is passed over when work is chosen. Add the line after the topic.

## C03 — `Set.image` is not in the file the supplier contracts name

"From Mathlib" says `Mathlib/Data/Set/Operations.lean` supplies `Set.image`, `Set.preimage` and `Set.kernImage`. At the pin `Set.preimage` and `Set.kernImage` are there; `Set.image` is defined in `Mathlib/Data/Set/Defs.lean`.

## C04 — The description's line count is of an earlier head

"The README is 1419 lines" under Known weaknesses: the head has 1422. Once R01 is repaired the description would also name Tau Ceti's `CategoryTheory/Products/Basic.lean` among what the roadmap builds on.

## N01 — Some code-font names are proposals that `Suggested.lean` does not declare

`IsFibrewiseDistributive`, `IsEqFibration`, `IsCoherentCategory`, `IsHeytingCategory`, the three `ofIndexedPreorder` constructors and `Structure σ p` are covered only by the general sentence of the Conventions; saying "a class we call …" at each would let a reader tell them from the declared ones.

## Questions for the author

- The table of contents on B. Jacobs's own page for the book numbers the sections of Chapter 4 as 1, 2, 4, 5, …, 10 (nine sections, no 3), which puts the functorial interpretation at 4.4 and the two sections on subobject fibrations at 4.5 and 4.6; the README cites §4.3 for interpretation and soundness and §4.4, §4.5 for subobject fibrations. Which numbering does the printed book carry? I could not read the book, so I could not settle it.
- The description says item numbers other than Definition 4.2.1 were not checked against the text. Was Definition 4.2.1 itself, and were the section contents cited in each `*Reference:*` line, read in the book?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.2 `reindexComp`, `reindexSquare` | types for `r ≫ u = v ≫ s` | `u^* ⋙ r^*` and `s^* ⋙ v^*` both `E_J ⥤ E_K`; Lean body is `comp⁻¹ ≪≫ congr ≪≫ comp` | consistent | none |
| 0.3 thin fibres ↔ faithful | discrete 2 → walking arrow; fibration case | faithful and thin but no cartesian lift; with lifts `f = f' ≫ φ`, `g = g' ≫ φ`, vertical parts equal | true for fibrations | none |
| 0.4 morphisms, change of base | `K = 𝟭`; fibrewise equivalences | ess. surjective by reindexing along an iso; full faithfulness by cartesianness | true | none |
| 1.2 distributivity | `M₃`, `N₅`; cartesian closed fibre | `a ∧ (b ∨ c) = a`, `(a∧b) ∨ (a∧c) = ⊥` in `M₃`; `X × −` left adjoint preserves `⊥`, `+` | true | none |
| 1.3 interior fibration | `Y = {0}`, `Z = ∅` | `interior(Y ⇒ Z) = ℝ \ {0}`; `interior Y ⇒ interior Z = ℝ` | not fibred CCC, as claimed | none |
| 2.1 coproduct ↔ cocartesian lifts | `Empty → Unit` in powerset | `∀_f ∅ = univ`, `∃_f ∅ = ∅`; Mathlib `IsCocartesian` is the weak form, matching hom-bijection over `u` | true | none |
| 2.2 comparisons | `r = v = 𝟙`, `u = s = f` non-injective | comparison is `X ⊆ f⁻¹(f X)`, strict at `{i}`; types `E_L ⥤ E_I`, `E_I ⥤ E_L` | true | none |
| 2.3 mates | adjunction composites | `v^* ⋙ ∐_r ⊣ r^* ⋙ ∏_v`, `∐_s ⋙ u^* ⊣ ∏_u ⋙ s^*`; kernImage form `∀i, u i = s l → i ∈ Y` both sides | true; proved in file | C01 |
| 2.5 Frobenius ↔ exponentials | interior fibration, `X = ℝ`, `Y = {0}` | `interior{0} ∩ ℝ = ∅` against `{0}`; both sides fail together | true; proved in file | C01 |
| 3.1 diagonal squares | sets | pullback of `δ_{I,J}` along `(u×1)×1` is `{(k,j)}` = `K × J` | pullback squares | none |
| 3.2 formula, replacement, products | powerset; one-element frame | `Eq X ≤ b^*X ⇔ X ≤ (δ ≫ b)^*X = X`; `Eq(I⊗J)` from two replacements | true | none |
| 3.3 Lawvere's formula | powerset; `u = 𝟙` | `{j ∣ ∃i, i∈X ∧ u i = j} = u '' X`; adjunction via reindexing along `⟨1,u⟩` and replacement | true | none |
| 3.3 Lean `lawvereFormula` | point `(j,i)` | map `(j,i) ↦ ((⋆,u i),j)` pulls `Eq_{𝟙,J}⊤` back to `{u i = j}`; coproduct along `fst J I` | agrees with README's exchanged form | none |
| 3.4 Eq-fibration Checks | `WithTop ℤ`, diagonal of `Bool` | left adjoint at `(true,false)` would be a least element; none | true | none |
| 4.1 classes; `N₅` Check | `Bool → Unit` | Frobenius is `y ⊓ (a ⊔ b) = (y⊓a) ⊔ (y⊓b)`: `c ⊓ ⊤ = c` against `a` in `N₅` | true | none |
| 4.2 recognition (1)–(3) | projection, diagonal, transposed squares | all are pullback squares; (3) gets Frobenius from 2.5, product Beck–Chevalley from 2.3 | true; componentwise pullbacks already in Tau Ceti | R01 |
| 4.2 examples | Klein four-group; `[0,1]` | subgroup lattice `M₃`; closed sets `[1/n,1]` disjoint from `{0}`, join `[0,1]` | true | none |
| 5.1 indexed preorders | constant `P` | `∫ P ≅ B × H` over `B`; Mathlib instance has fibre `F.obj ⟨op S⟩` | true | none |
| 5.2 family fibrations | `Opens ℝ`, `X = (0,1) ∪ (1,2)` | `¬X = (−∞,0) ∪ (2,∞)`, `¬¬X = (0,2)` | true | none |
| 5.3 subobject fibrations | square `IsPullback r v u s` | supplier's `f = s`, `g = u`, `f' = v`, `g' = r` gives `v ≫ s = r ≫ u` | citation matches | R02 |
| 6.1 syntax | `∃x. x = x`, `∀x. ⊤` | first regular; second neither regular nor coherent by the Lean recursion | true | none |
| 6.4 substitution | `∃ψ` under weakening | Beck–Chevalley of the `snd` projection square | true | none |
| 6.5 soundness | empty sort; `Opens ℝ`, `R = (0,1)` | `⟦∀⊤⟧ = univ`, `⟦∃⊤⟧ = ∅`; `R ∨ ¬R` omits `0`, `1` | Checks true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FunctorOfPoints 1.1 | yes, on main | yes: pullback functors of a choice of lifts, independence of the choice | sign missing (R02) |
| 0.2 | FunctorOfPoints 1.1 | yes, on main | yes: identity and composition isomorphisms with coherence laws | sign missing (R02) |
| 0.2 | FunctorOfPoints 1.2 | yes, on main | yes: pseudofunctor of a choice of lifts, equivalence over the base with `CoGrothendieck` | bare `1.2` (R02) |
| 0.4 | FunctorOfPoints 1.1 | yes, on main | yes: cartesian functors over the base | sign missing (R02) |
| 5.3 | BicategoriesOfRelations 4.1 | yes, at its open head | yes: the equality for `IsPullback f' g' f g` in a regular category | sign missing (R02) |
| 5.3 | BicategoriesOfRelations 4.4 | yes, at its open head | yes: `Regular (Type u)` | bare `4.4` (R02) |

- Source locators checked against the text: 0 of 28 `*Reference:*` lines (Jacobs and Lawvere 1970 not readable); the section titles of Jacobs's Chapters 1, 3, 4 and 9 were compared with the contents list on the author's page.
- Library declarations opened at the pin: the Mathlib names and files of the supplier contracts for fibered categories, mates, Frobenius and exponentials, subobjects, regular categories, `Over`, sets and frames (all found where stated except `Set.image`, in `Mathlib/Data/Set/Defs.lean`, C03); the four names of `TauCeti/CategoryTheory/Adjunction/Mates.lean`; `CategoryTheory.IsPullback.fst`, `.snd`, `.prod` in `TauCeti/CategoryTheory/Products/Basic.lean` (R01). Mathlib has no `Regular (Type u)`, no `CartesianMonoidalCategory` on a product category, no reindexing functor and no `ReflectsIsomorphisms` for fibre inclusions, as the README says.
- Cross-roadmap citations resolved: 6 of 6 (table above); the consumer DoubleCategoricalQuantification cites only sections this README has.
- Dependency check: `depcheck: 150 roadmaps, 775 edges, 0 problem(s)`; no UPWARD or CYCLE line. The section check is unavailable in this checkout.
- Elaboration of `Suggested.lean`: seven `sorry` warnings, nothing else. `#check @name` on the sorried theorems: every needed binder (`IsFibered`, `HasFibers`, the chosen products of base and fibres, `MonoidalClosed`) is in the elaborated types. One-tactic probe (`infer_instance`, `simp`, `rfl`, anonymous constructor) on the seven sorried theorems: none closes.
- Overlap check: read DoubleCategoricalQuantification, BicategoriesOfRelations, DoubleCategoriesOfRelations, CartesianDoubleCategories, Equipments, SequentCalculusAndCutElimination; the Beck–Chevalley equality for subobjects and `Regular (Type u)` are owned by BicategoriesOfRelations and cited here; nothing else shared (SequentCalculusAndCutElimination is classical and single-sorted on Mathlib's syntax; Equipments's Beck–Chevalley comparison is for equipments).
- Downstream use: recognition of a regular fibration over a product base (DoubleCategoricalQuantification), 7 clauses: preorder fibration → 0.3; chosen products on `B₁ × B₂` → 4.2; fibred finite products → 1.1; coproducts along all maps → 2.1; Frobenius → 2.4; Beck–Chevalley for pullback squares → 2.2 with Tau Ceti's componentwise pullbacks; conclusion → 4.1, `isRegularFibration_of_coproductAlong`.
- Downstream use: soundness in a regular fibration (6.5), 5 clauses: signature and formulas → 6.1; derivability → 6.2; structure and interpretation → 6.3; regular fibration → 4.1; validity of a sequent → 6.3. Not statable at the pins, as the module docstring says (no derivability relation, no interpretation).
- Filed text: none found.

Source independence: 0 passages compared with the sources' texts (neither Jacobs nor Lawvere 1970 could be read); largest share Jacobs, 28 of 28 reference lines; contents compared with Jacobs's table of contents from the author's page: independent (Layers 0, 5 and 6 draw on scattered sections; the order of Layers 1–4 is forced by the needs 2.4 → 1.1, 3.1 → 2.2 and 2.4, 4.1 → Layers 1–3).

Research link: regular, coherent and first-order fibrations are the fibred semantics of predicate logic of Jacobs (1999, Ch. 4), after Lawvere's hyperdoctrines (1969, 1970); the roadmap DoubleCategoricalQuantification applies 4.2 and 6.5 to double categories of relations. Rests on the README.

Scope: mainstream mathematics — B. Jacobs, Categorical Logic and Type Theory, Studies in Logic 141, North-Holland/Elsevier 1999 (verified on the author's page); Lawvere, Proc. Sympos. Pure Math. 17, AMS 1970 (its DOI resolves to the AMS). No cited author matches the pull request's author. Lowest rung is Mathlib's fibered categories.

## Filed text

Filed text: none found.

## Not verifiable

- Every locator into Jacobs's book (all fifteen sampled targets, and Definition 4.2.1): no legal copy found; only the contents list on the author's page was read.
- Lawvere 1970 as the source of the formula of 3.3 and of equality as an adjoint: the publisher's page refused access and no open copy was found.
- The section check: unavailable in this checkout.

## Source issues

- none

## For the human reviewers

- Not tested: Jacobs's book carries all 28 reference lines and could not be read; wording and locators were not compared with it, only its table of contents (from the author's page).
- Whether the section numbers §4.3–§4.5 are the printed book's: the author's web contents list skips number 3 in Chapter 4 (see the question to the author).
