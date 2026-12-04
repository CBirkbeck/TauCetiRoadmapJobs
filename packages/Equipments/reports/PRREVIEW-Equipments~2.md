# Review of Equipments (pull request #3572 at 517dba8)

**Verdict:** needs changes

**Summary.** Changes are needed for one sentence of mathematics: 3.5 asserts that an equivalence of double categories transports the equipment property, and a two-object strict double category equivalent to the terminal one, with no loose arrow between its two objects, shows that it does not; the statement needs the hypothesis that tight isomorphisms have companions. The three findings of the previous review are repaired: `Suggested.lean` now states the characterization of equipments over a class that carries every axiom, it elaborates with four `sorry`, all in theorems, and the supplier contract resolves at the pins. There are three small corrections and three format notes, none blocking, and two points for the human reviewers.

## R01 (P2) — An equivalence of double categories does not transport the equipment property: 3.5 lacks the hypothesis that tight isomorphisms have companions

In 3.5 (line 700) the README states: "An equivalence of double categories transports the equipment property." An implementer is asked to prove a statement with a counterexample, and a consumer who uses it to move companions along an equivalence obtains loose arrows that do not exist.

Let `D` have two objects `a`, `a'`, tight category the contractible groupoid on them (one tight arrow between any two objects), loose arrows only `U_a` and `U_a'` (so `Loose a a'` and `Loose a' a` are empty), and exactly one cell `Cell U_x U_y f f` for each tight `f : x ⟶ y`. Every axiom of 0.1 holds because all cell types are subsingletons and loose composition is strict. The unique strict double functor `F : D ⥤ 1` and the functor `G : 1 ⥤ D` picking `a` and `U_a` satisfy `G ⋙ F = 𝟭`, and `𝟭 ≅ F ⋙ G` by the tight transformation with components the unique arrows `x ⟶ a` and the unique cells `U_x ⟶ U_a`; so `D` is equivalent to the terminal double category in `DblCat` in the sense of 1.4. The terminal double category is an equipment (Check of 3.2, line 614). `D` is not: the tight isomorphism `a ⟶ a'` would need a companion in `Loose a a'`, which is empty. In terms of 3.2, `srcTgt` of `D` lifts arrows only up to isomorphism of the domain, which Mathlib's `Functor.IsFibered` does not accept. This is the example behind the next sentence of 3.5 ("neither implication holds for arbitrary pseudo double categories"): there `D(a, a')` is empty and the hom-category of the terminal double category is not.

The smallest change: state it with the missing hypothesis. "If `D` and `E` are equivalent, `E` is an equipment and every tight isomorphism of `D` has a companion, then `D` is an equipment." The proof is short with what the roadmap has: for `f : a ⟶ b` in `D`, `G` sends a companion of `F f` to a companion of `G (F f)` (2.5), `f = η_a ≫ G (F f) ≫ η_b⁻¹`, and companions compose (2.2); conjoints follow because a companion of an isomorphism `e` is a conjoint of `e⁻¹` (2.2). The hypothesis is condition (a) of [GP04, Theorem 1.5] (horizontal invariance), under which [GP04, Theorem 4.5] proves its characterization of equivalences. The example above is worth adding as a negative Check.

## C01 — The definition in 3.6 is Shulman's Definition C.1, not Wood's 1982 definition, which also asks that `M` be biclosed

"A *proarrow equipment* in the sense of Wood is a pseudofunctor `K ⥤ M` … identity on objects, locally fully faithful, and sends every 1-cell to a 1-cell with a right adjoint" (line 719). In [Wo] the definition has four axioms; Axiom 1 is that the codomain bicategory is biclosed, and Axioms 2–4 are the three conditions quoted. The three-condition definition is [Sh, Definition C.1]. A reader who opens [Wo] to check finds a stronger notion, and the round trip of 3.6 is not a comparison with it. Write "in the sense of [Sh, Definition C.1] (Axioms 2–4 of [Wo]; [Wo] also asks that `M` be biclosed)".

## C02 — In 4.4, `Profunctor.whiskerLeft₂` already whiskers both variables; there is no "companion on the other variable"

"(`Profunctor.whiskerLeft₂` and its companion on the other variable)" (line 837). In `Mathlib/CategoryTheory/Profunctor/Basic.lean` at the pin, `Profunctor.whiskerLeft₂ (P : Profunctor C D) (F : A ⥤ C) (G : B ⥤ D) : Profunctor A B` takes both functors at once, and the file has no second whiskering declaration. Drop "and its companion on the other variable": a cell with frames `(F, G)` from `P` to `Q` is a natural transformation `P ⟶ Q.whiskerLeft₂ F G`.

## C03 — In 3.5 the comparison `F (restrict f n g) ≅ restrict (F f) (F n) (F g)` does not need `F` normal

"A normal lax functor has comparison cells `F (restrict f n g) ≅ restrict (F f) (F n) (F g)`" (line 698). The first sentence of 3.5 says that every lax double functor between equipments preserves cartesian cells ([Sh, Proposition 6.8]); the image of the cartesian cell of `restrict f n g` is then a cartesian cell to `F n` with frames `(F f, F g)`, and uniqueness of restrictions (3.1) gives the isomorphism for every lax `F`. Normality is what 2.5 needs for companions, not what this sentence needs. Drop "normal" here, or say that normality is used only for the compatibility with 2.5.

## N01 — Locator for cospans in 4.3

`Cospan(D)` is defined in [Ni, Example 2.7] and its companions and conjoints are in §3; §§4–5 of [Ni] are about tabulators and the adjunction with `Cospan(D₀)`, not restriction and extension. "[Ni, Example 2.7 and §3]" is the locator a reader needs.

## N02 — Wording of the second Check of 2.4

"For `m = n` a loose identity and `f = g`" (line 522): `m = U_a` and `n = U_c` are different arrows unless `a = c`. "For `m = U_a`, `n = U_c` and `g = f`" says what is meant.

## N03 — `LooseArrow.Hom` and `LooseArrow.Hom.ext'` in `Suggested.lean`

`Hom.ext'` has no docstring, and neither name is in the list of declared names in the README's Conventions. One clause there ("with its morphisms `LooseArrow.Hom`") and a one-line docstring would do.

## Verified sound

Earlier findings, against this head:

| Earlier remark | Passage at this head | Status |
|---|---|---|
| R01 theorem over a class without laws | `class PseudoDoubleCategory … extends PseudoDoubleCategoryStruct` with 18 `Prop` fields; the four theorems elaborate with `[inst_1 : PseudoDoubleCategory D]` | repaired |
| R02 main theorem not stated | `isEquipment_iff_isFibered_srcTgt`, `isEquipment_iff_isFibered_srcTgt_op`; docstring lists five headlines with the carrier each lacks | repaired |
| R03 Tau Ceti files absent at the pin | contract cites only `TauCeti/CategoryTheory/Bicategory/Strict/Pseudofunctor.lean` (exists); 3.6, 4.2: "a pseudofunctor that is the identity on objects and an isomorphism on each hom-category" | repaired |
| C01 Check of 1.4 on the diagonal | replaced by the Check on `1 ⥤ 1 × 1` | repaired |
| C02 Check of 2.2 | three Checks: associativity coherence, left unitor, `RelDbl` | repaired |
| C03 `PUnit` | `Discrete PUnit` in 0.4, 0.5, 1.3, 3.2 | repaired |
| C04 constructor name | `Functor.IsFibered.of_exists_isStronglyCartesian` (declared, `Fibered.lean`) | repaired |
| C05 description | names the three consumer pull requests and "constructs in 0.5" | repaired |
| N01–N04 | locators added in 1.4, 2.5, 3.5; Names paragraph; `LocallyDiscrete (D × D)ᵒᵖ`; dated narrative gone | repaired |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.3 hom-categories, loose bicategory, flatness | squares of `C`; `RelDbl`; [Sh, §2] | globular `m ⇒ n` iff `m = n`; `Cell` a `Prop`, so thin; `Quiver.IsThin` is `∀ a b, Subsingleton (a ⟶ b)` | true | none |
| 0.4 duals, products, terminal | boundary of `Cell m n f g` in each dual; conjoint via each dual | tight op `(n, m, f, g)`; loose op `(m, n, g, f)`; companion in either dual has the conjoint's two cells | true | none |
| 0.5 strict and monoidal cases | MatesDoubleCategories M1.1 on main; `Discrete PUnit`; [Sh, §2] | M1.1 has both edge categories, strict functors, double isomorphisms; one object: cells are morphisms of `C` | true | none |
| 1.2 tight transformations | [Sh, Definition 6.15]; frames of both sides | both sides `Cell (F m ⊙ F n) (G (m ⊙ n)) (τ a) (τ c)`; unit law `Cell U_{Fa} (G U_a) (τ a) (τ a)` | true | none |
| 1.3 `DblCat` strict, products | [Sh, Proposition 6.17 and after]; one-object case, [Sh, Remark 6.18] | source: `Dblℓ`, `Dbl`, `Dblopℓ` 2-categories; one object gives monoidal functors and transformations | true | none |
| 1.4 unpacked equivalence | `D` of R01; [Sh, Theorem 7.8]; [GP04, 4.1, 4.3, 4.5] | comparison of `G` is globular: frames `ε ≫ ε⁻¹ = 𝟙`, reflected by faithful `F₀` | true | none |
| 1.5 action on loose bicategories | Mathlib `LaxFunctor.mapComp` direction; [Sh, Remark 6.21] | `map f ≫ map g ⟶ map (f ≫ g)`, same as `mapComp m n : F m ⊙ F n ⇒ F (m ⊙ n)` | true | none |
| 2.1 companion, conjoint (README and Lean) | frames of every composite; squares of `C` | `vcomp unit counit` frames `(f, f)`; `hcomp unit counit : U_a ⊙ f_! → f_! ⊙ U_b`; squares: conjoint iff `f^* f = 1`, `f f^* = 1` | true; Lean fields match | none |
| 2.2 uniqueness, functoriality | [Sh, Proposition 4.16]; [GP04, §1.2]; `RelDbl` | source states pseudofunctor without proof; `g (f x) = z ↔ ∃ y, f x = y ∧ g y = z` | true | none |
| 2.3, 2.4 adjunction, sliding | endpoints of all forms; converse construction | `(h^* ⊙ −) ⊣ (h_! ⊙ −) : D(z, y) ⇄ D(w, y)`; `n' ⊙ f^*`, `g^* ⊙ m' : d ⇸ a`; `Cell U_a U_b f g ≃ (g_! ⇒ f_!)` | true | N02 |
| 2.5 preservation | [Sh, after Example 6.4]; [GP04, §1.2]; terminal → monoid `A ≇ I` | companion of `𝟙` in a monoidal category is `≅ I`; image `A` is not | true | none |
| 3.1 cartesian cells (README and Lean `Restriction`) | Mathlib `IsStronglyCartesian`; companion counit | lift of `θ` through `counit` built from `unit`; `lift` quantifies over `h ≫ f = f'`, the strong form | true | none |
| 3.2 main theorem (README and Lean) | [Sh, Theorem 4.1, (4.9)–(4.12)]; squares; `Dᵗᵒᵖ`; empty `D`; Mathlib `IsFibered` | `f_! ⊙ n ⊙ g^* : a ⇸ b`, `f^* ⊙ m ⊙ g_! : c ⇸ d`; restriction of `U_c` along `(f, 𝟙)` is `a ⇸ c`; squares: iff groupoid | true | none |
| 3.3 calculus, inclusions, covers | `RelDbl`, `SpanDbl`; [Sh, Corollary 4.13]; [La22, 2.4]; [HN, 3.1.3] | Rel: `f x = f x'`, `y = y' ∧ y ∈ range f`; Span: kernel pair, `b ← a → b`; unit at `U_a` gives converse of full faithfulness | true | none |
| 3.4 `∐ ⊣ (f, g)^*`, Beck–Chevalley map | `RelDbl`; pullback square in spans; [La26, Discussion 5.4] | both sides `x' ⇸ y'`; `f^* ⊙ h_! = (x' ← a' → a)`, `u_! ⊙ p^* = x' ×_x a`; `k^* ⊙ g_!`, `q_! ⊙ v^* : b ⇸ y'` | true | none |
| 3.5 lax functors, equivalences | `D` of R01 (two isomorphic objects, loose units only) | `D ≃ 1` in `DblCat`; `1` an equipment; `Loose a a' = ∅`, so no companion of `a ≅ a'` | transport sentence false | R01, C03 |
| 3.6 proarrow equipments | [Sh, C.1–C.3]; [Wo, Axioms 1–4]; round trip on 2-cells | `K'(f, g) = M(f_*, g_*) ≅ K(f, g)`; `Cell m n 𝟙 𝟙 ≅ M(m, n)` by unit comparisons; [Wo] has biclosed | true | C01 |
| 4.1 relations | companion, conjoint; Mathlib `RelCat`, `graphFunctor`, `Relation.Comp` | `f_! = (f x = y)`; `f^* ⊙ f_! = ∃ x, f x = y ∧ f x = y'` | true | none |
| 4.2 spans | `PUnit ← Bool → PUnit`; projections span; [Sh, 2.4, 4.15, 5.6(ii), 6.4, 6.20] | four endomorphisms; one; pseudo iff pullbacks preserved (every pullback is a composite of two spans) | true | none |
| 4.3, 4.4 cospans, profunctors | `X ⊔ Y`, `Y ⊔ Z`; monoid `ℕ`; Mathlib `whiskerLeft₂` | pushout `X ⊔ Y ⊔ Z`; endomorphisms of `Profunctor.id` are the centre; `whiskerLeft₂ P F G` takes both functors | true | C02, N01 |
| Lean axioms of `PseudoDoubleCategory` | types of pentagon, triangle, interchange, three naturalities | pentagon ends at `m ⊙ (n ⊙ (p ⊙ q))` both sides; unitor naturality frames `f ≫ 𝟙`, `𝟙 ≫ f` | as README 0.1 | none |

- Downstream use: characterization of equipments (README 3.2; from the summary and CartesianDoubleCategories Layer 1), 5 clauses: pseudo double category → 0.1 and `PseudoDoubleCategory`; `D₁`, `srcTgt` → 0.2 and `LooseArrow`, `srcTgt`; fibration → Mathlib `Functor.IsFibered`; opfibration → `IsFibered` of `.op`; companions and conjoints → 2.1 and `IsEquipment`. In Lean: stated; elaborates.
- Downstream use: `∐_{f,g} ⊣ (f, g)^*` (README 3.4; from DoubleCategoricalQuantification's citations of 3.4), 4 clauses: equipment → 3.2; `D(a, b)` → 0.3; the two functors → 3.2 formulas and 3.4; adjunction → Mathlib `CategoryTheory.Adjunction`. In Lean: named in the docstring as lacking the hom-categories of 0.3.
- Downstream use: `DblCat` is a strict 2-category with finite products (README 1.3; from CartesianDoubleCategories 0.1), 4 clauses: functors → 1.1; transformations → 1.2; `Bicategory.Strict` → Mathlib; products → 0.4, 1.3. In Lean: named in the docstring as lacking 1.1 and 1.2.
- Source locators checked against the text: 26 in Sh (arXiv v2), 4 in GP04, 2 in GP99, 4 axioms in Wo, 1 each in HN, La22, La26, 2 in Ni.
- Library files and declarations opened at the pin: the 22 Mathlib files of the contract (all present) and every Mathlib name the README cites, among them `Quiver.IsThin`, `Relation.Comp`, `MonoidalSingleObj`; 1 Tau Ceti file, present, with the four pasting lemmas for `Pseudofunctor.isoMapOfCommSq`.
- Cross-roadmap citations resolved: MatesDoubleCategories M1.1 (main); CartesianDoubleCategories 2.3 and Layer 3 (open head); the sections of this roadmap that the three consumers cite (0.1–4.4, Layers 2–4), all present.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/Equipments/Suggested.lean`: four warnings, each `declaration uses sorry`, at the four theorems; no `set_option`, single `import Mathlib`, no sorried data.
- `#check @name` on the four theorems, `srcTgt`, `IsEquipment`, `Hom.ext'`: every type carries `[Category D]` and the class it needs; nothing changed.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`, `constructor` with `infer_instance`) on a copy: none of the four theorems closes.
- No change outside `TauCetiRoadmap/Equipments/`.

Overlap check: read CartesianDoubleCategories, DoubleCategoriesOfRelations, DoubleCategoricalQuantification, MatesDoubleCategories; nothing shared (the first three name Equipments as owner of pseudo double categories, companions, restriction, extension and the four example double categories; MatesDoubleCategories owns strict double categories, consumed in 0.5, and states that no equipment construction is its prerequisite). No other roadmap, open or on main, declares these objects.

Source independence: 14 passages compared with 8 sources, none shared beyond what the mathematics forces (the three conditions of the main theorem, the three conditions of a proarrow equipment); largest share Sh, 26 of 37 locators; contents compared with Sh: independent (Layer 0 draws on Sh §2, Layer 1 on §§6–8, Layer 2 on §§4–5, Layer 3 on §§4, 6, 7 and Appendix C; the order differs and no layer is one section).

Research link: Layers 2–3 are Theorem 4.1 and Appendix C of Shulman (2008) with Wood's proarrow equipments (1982) and Grandis–Paré's companions and adjoints (2004); they are prerequisites of the double categories of relations of Lambert (2022) and Hoshino–Nasu (2025); rests on the README's references and the texts read.

## Not verifiable

- The numbering of the Theory and Applications of Categories version of [Sh] (the README's four notes on it): the journal's host is not one the sources service reads; the arXiv v2 numbering the README uses was verified.
- The description's "It does not overlap #2269 or #2270": the files of those pull requests were not among those given; a search of all open roadmap folders for pseudo double categories, equipments and their Lean names found only this pull request's family.

## Source issues

- **Misprint** in Sh at Definition 2.1, printed page 5: the source says the right frame of a composite `M ⊙ N` is that of `M`; it should be that of `N`; affects nothing.
- **Misprint** in Sh at Examples 4.15, second item, printed page 18: the source says the conjoint span of `f : A → B` ends at `B` with right leg the identity of `A`; it should end at `A`; affects nothing.

## For the human reviewers

- Licence: [La26] (arXiv:2608.00913v2), cited for 3.4 only, is a preprint with no journal reference in the README; no target depends on it alone.
- Not tested: the journal numbering of [Sh] was not read; wording and arrangement were compared with the arXiv v2 text.
