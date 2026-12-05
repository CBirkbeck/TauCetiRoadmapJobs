# Review of Equipments (pull request #3572 at becbaf8)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 37 lines changed since `517dba8`, and no finding remains. The one finding of the previous review is repaired: 3.5 now states the transport of the equipment property along an equivalence with the hypothesis that every tight isomorphism of `D` has a companion, with a proof from 2.2 and 2.5 that I checked step by step, and the two-object counterexample is recorded as a negative Check. The three small corrections and three format notes of the previous review are also repaired; there is one new format note, not blocking, and two points are left for the human reviewers.

## N01 — One overlong line in the Names paragraph of the Conventions

The line that begins with `srcTgt` (line 92 of the README) is 129 characters after the edit that added `LooseArrow.Hom`; rewrap it at 100 like the rest of the file.

## Previous findings

- R01 — repaired: "If `D` and `E` are equivalent in `DblCat` (1.4), `E` is an equipment and every tight isomorphism of `D` has a companion, then `D` is an equipment", with proof, and the counterexample as first Check of 3.5.
- C01 — repaired: "A *proarrow equipment* in the sense of [Sh, Definition C.1] (Axioms 2–4 of [Wo]; [Wo] also asks that `M` be biclosed)".
- C02 — repaired: "a cell with frames `(F, G)` from `P` to `Q` is a natural transformation `P ⟶ Q.whiskerLeft₂ F G`".
- C03 — repaired: "A lax functor has comparison cells … by uniqueness of restrictions (3.1) …; normality is used only for the compatibility with 2.5."
- N01 — repaired: "*Reference:* Niefield, [Ni, Example 2.7 and §3]".
- N02 — repaired: "For `m = U_a`, `n = U_c` and `g = f`, the second bijection sends `unitCell f` to the unit of `f_! ⊣ f^*` up to unitors."
- N03 — repaired: Conventions name "`LooseArrow` with its morphisms `LooseArrow.Hom`"; `Hom.ext'` has a docstring.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.5 transport along an equivalence (new statement and proof) | naturality of `η` at `f`; frames of the conjoint built from a companion of `e`; `D` of the Check | `η_a ≫ G (F f) = f ≫ η_b`, so `f = η_a ≫ G (F f) ≫ η_b⁻¹`; counit of `e_!` pasted with `unitCell e⁻¹` has frames `(e ≫ e⁻¹, e⁻¹) = (𝟙, e⁻¹)`: a conjoint counit of `e⁻¹` | true | none |
| 3.5 conjoint half of the proof | conjoints of `η_a`, `η_b⁻¹`, `G (F f)` | conjoint of `η_a` is a companion of `η_a⁻¹`, a tight isomorphism, covered by the hypothesis; `G` pseudo, hence normal, so 2.5 applies to conjoints | true | none |
| 3.5 first Check (negative control) | `D`: objects `a`, `a'`, contractible tight groupoid, loose arrows `U_a`, `U_{a'}` | all cell types subsingletons, `U_x ⊙ U_x = U_x` strictly; `G ⋙ F = 𝟭` on `1`, `𝟭 ≅ F ⋙ G` by unique arrows `x ⟶ a`; `Loose a a' = ∅`; hypothesis of the theorem fails | true; excludes the unhypothesised statement | none |
| 3.5 comparison `F (restrict f n g) ≅ restrict (F f) (F n) (F g)` for lax `F` | [Sh, Proposition 6.8]; lax monoidal functor from the terminal monoidal category picking a non-unit monoid `A` | source: lax preserves cartesian, oplax opcartesian; `F (U)` = `A` is the restriction of `F U = A` along `(𝟙, 𝟙)`, not of `U = I`: consistent with the Check of 2.5 | true | none |
| 3.5 next sentence against the new Check | `F : D ⥤ 1` of the Check against [Sh, Theorem 7.8, Corollary 7.9] | `F` full, faithful, essentially surjective (choose `a`, `U_a`), so an equivalence; `D(a, a') = ∅` while `1(∗, ∗)` is not: hom-category criterion fails outside equipments | consistent | none |
| 3.6 attribution | [Sh, Definition C.1] | source has three conditions: identity on objects, right adjoints in `M`, locally full and faithful; README lists the same three | true | none |
| 2.4 second Check (sampled; reworded) | `g = f : a ⟶ c`, `m = U_a`, `n = U_c` | second bijection lands in `Globular U_a (f_! ⊙ U_c ⊙ f^*)`; unit of `f_! ⊣ f^*` is `U_a ⇒ f_! ⊙ f^*`: equal up to unitors | true | none |
| 4.4 cells (sampled; reworded) | Mathlib `Profunctor.whiskerLeft₂` at the pin; `Q : Profunctor C' D'`, `F : C ⥤ C'`, `G : D ⥤ D'` | `whiskerLeft₂ (P : Profunctor C D) (F : A ⥤ C) (G : B ⥤ D) : Profunctor A B`; `Q.whiskerLeft₂ F G : Profunctor C D`, same type as `P` | true | none |
| Lean `LooseArrow.Hom.ext'` (docstring added) | `#check` on a copy | `φ.left = ψ.left → φ.right = ψ.right → φ.cell ≍ ψ.cell → φ = ψ`, with `[Category D] [PseudoDoubleCategoryStruct D]`; docstring says the same | true | none |
| Lean `isEquipment_iff_isFibered_srcTgt` (cited by the 3.5 Check through 3.2) | `#check` on a copy | `∀ (D) [Category D] [PseudoDoubleCategory D], IsEquipment D ↔ (srcTgt D).IsFibered`; unchanged | true | none |

The rows for the statements the change does not touch stand as in the previous review, of `517dba8`.

- Source locators checked against the text this round: 4 in Sh (arXiv v2): Proposition 6.8, Theorem 7.8, Corollary 7.9, Definition C.1 (Sh lines 1526, 1991, 2003, 4271).
- Library declarations opened at the pin: `Profunctor.whiskerLeft₂`, `Functor.toProfunctor`, `Functor.toProfunctorRev` in `Mathlib/CategoryTheory/Profunctor/Basic.lean`.
- Cross-roadmap citations in the changed passages: none added or removed; the internal references of the new text (1.4, 2.2, 2.5, 3.1, 3.3) each contain what is cited (companions compose and a companion of `e` is a conjoint of `e⁻¹` in 2.2; normal lax functors preserve companions and conjoints in 2.5; uniqueness of restrictions in 3.1).
- Automatic checks at this head: all passed. Dependency check: `depcheck: 53 roadmaps, 240 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/Equipments/Suggested.lean`: four warnings, each `declaration uses sorry`, at the four theorems; single `import Mathlib`, no `set_option`, no sorried data. The diff changes no statement (one docstring added), so the one-tactic probe of the previous review stands.
- Pull request text against this head: no sentence contradicted; the description does not describe 3.5 in detail and "4 `sorry`, all in theorems" still holds.
- No change outside `TauCetiRoadmap/Equipments/`.

Overlap check: read CartesianDoubleCategories, DoubleCategoriesOfRelations, DoubleCategoricalQuantification, MatesDoubleCategories; nothing shared (as in the previous review; the change adds no object and no layer, and no open pull request changes this roadmap or drops an id it cites).

Source independence: changed passages only; 3 passages (the new statement and proof of 3.5, its Check, the attribution in 3.6) compared with 1 source (Sh), none shared beyond the three conditions of Definition C.1, which the mathematics forces; largest share Sh, 26 of 37 locators; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 2–3 are Theorem 4.1 and Appendix C of Shulman (2008) with Wood's proarrow equipments (1982) and Grandis–Paré's companions and adjoints (2004); they are prerequisites of the double categories of relations of Lambert (2022) and Hoshino–Nasu (2025); rests on the README's references and the texts read.

## Not verifiable

- The axioms of [Wo] named in the new wording of 3.6 ("Axioms 2–4", biclosed): not reread this round; the wording is the one the previous review proposed after reading them.
- The numbering of the Theory and Applications of Categories version of [Sh]: the journal's host is not one the sources service reads; the arXiv v2 numbering the README uses was verified.
- The description's "It does not overlap #2269 or #2270": the files of those pull requests were not among those given; the overlap listing for this roadmap shows no other open pull request touching it.

## Source issues

- none

## For the human reviewers

- Licence: [La26] (arXiv:2608.00913v2), cited for 3.4 only, is a preprint with no journal reference in the README; no target depends on it alone.
- Not tested: the journal numbering of [Sh] was not read; wording and arrangement were compared with the arXiv v2 text.
