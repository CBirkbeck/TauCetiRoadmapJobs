# Review of DoubleCategoricalQuantification (pull request #3577 at b212ee3)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 89 lines changed since `c072cce` found that every small correction and format note of the previous review is repaired, and that no repair introduced a false statement, a missing hypothesis or a broken citation. The new Lean statement `depProd_iff_mem_kernImage` is true and elaborates, and the sentences that now cite DoubleCategoriesOfRelations 1.2, 2.1 and BicategoriesOfRelations 2.5 match those sections at their open heads. There is one small correction (the description's line count and its account of Equipments, which is now on main) and one format note, neither blocking. The three points for the human reviewers stand, with Equipments now on main.

## C01 — The description still counts Equipments among the open suppliers and gives the README's length before the last change

"All five supplier roadmaps are open pull requests; nothing here can be implemented before they merge" and "It builds on Equipments (#3572), … Merge order: #3572, #3573, …" describe an earlier state: Equipments is on the main branch (`TauCetiRoadmap/Equipments/README.md`, with every section this roadmap cites: 0.3, 0.4, 1.2, 1.4, 2.3, 3.1–3.5, 4.1), and the description's own dependency list ticks it. "The README is 1287 lines" is also out of date: the file has 1295 lines at this head.

The text that would be right: "It builds on Equipments (on main) and on CartesianDoubleCategories (#3573), BicategoriesOfRelations (#3574), DoubleCategoriesOfRelations (#3575) and LogicFibrations (#3576) … Merge order: #3573, #3574, #3575, #3576, then this pull request"; "Four of the five supplier roadmaps are open pull requests"; "The README is 1295 lines".

## N01 — The module docstring of `Suggested.lean` keeps one sentence from its earlier form

"These are suggested forms, not an exhaustive checklist" (line 10) stands directly above the new paragraph saying that every declaration is proved and the file leaves no statement open. Dropping "These are suggested forms, not an exhaustive checklist." would leave the docstring saying one thing.

## Previous findings

- none — the previous report (of `c072cce`, accepted) had no finding R01, R02, …; its small corrections and format notes are accounted for here.
- previous C01 — repaired: 2.2 now reads "`r† ≅ r°` by DoubleCategoriesOfRelations 1.2, and by its 2.1 the tabulator of `r°` is the tabulator of `r` with its legs exchanged"; 3.2 cites the transpose equivalence and keeps only extension-compatibility as its own.
- previous C02 — repaired: 1.1, the scope section, the Mathlib contract and the module docstring say the dependent product on subsets is `Set.kernImage (Prod.map f g)` with `Set.preimage_kernImage`, and `depProd` its curried form.
- previous C03 — repaired: the module title is "proved sanity lemmas" and the docstring says "Every declaration below is proved: the file has no `sorry` and leaves no statement open"; residue is N01.
- previous C04 — repaired: the description reads "Proposition 5.2 is left as an exercise in the source and Lemma 7.1 is proved there by reference".
- previous N01 — repaired: 5.3 gives `◇ : Pred x ⥤ Pred y` with `φ` on `x`, `ψ` on `y`; the Conventions say `m ≤ n` "still asserts only that a globular cell `m ⇒ n` exists" where thinness is not assumed.
- previous N02 — repaired: 4.1 has "*Needs:* 3.1, 3.4; 4.4, which does not use 4.1; …"; 5.4 has "*Needs:* 5.2, 5.3, 4.1, 2.2, 1.1, 0.1; DoubleCategoriesOfRelations 1.4".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| `depProd_iff_mem_kernImage` (new) | unfolding at the pin; `f : Bool → PUnit`, `g = id` on `PUnit`, `s = {true}` | `kernImage (Prod.map f g) S = {(x,y) ∣ ∀ a b, f a = x → g b = y → (a,b) ∈ S}`; both sides false at `(⋆,⋆)`; with `s = ⊤` both true | holds; closes by `simp`, a proved sanity lemma as the docstring says |
| 1.1 Check, subset form (changed) | `Set.preimage_kernImage` at `Prod.map f g` | `Prod.map f g ⁻¹' N ⊆ S ↔ N ⊆ kernImage (Prod.map f g) S`; restriction `{(a,b) ∣ n (f a) (g b)}` = `Function.bicompl n f g` uncurried | holds |
| 2.2, `r† ≅ r°` by citation (changed) | supplier's formula with legs `l = d`, `r = c` | supplier: `m ≅ l^* ⊙ r_!` ⇒ `m° ≅ r^* ⊙ l_!`; here `r† := c^* ⊙ d_!`: same composite; in `RelDbl` both `Function.swap r` | holds; DoubleCategoriesOfRelations 1.2 last target, 2.1 fourth bullet |
| 3.2, transpose equivalence by citation (changed) | `RelDbl` | `m̂ = {(x,y) ∣ m x y}`; `((f,g)^* n)^ = {(a,b) ∣ n (f a)(g b)} = (f × g)^* n̂`; supplier 1.2 API: equivalence `D(a,b) ≃ D(a × b, 1)` compatible with restriction; BicategoriesOfRelations 2.5: `(r ∧ r')̂ ≅ r̂ ∧ r̂'`, `⊤̂ ≅ ⊤` | holds |
| 5.3 dual statements with types (changed) | `RelDbl`, `r = {(true,true)}` on `Bool`; `r = ⊤` | `φ = {true}`, `ψ = {true}`: `◇(φ ∧ □ψ) = {true} ≤ {true}`; `r = ⊤`, `ψ = {true}`: `□ψ = ∅`, left side `∅`; `◇(φ ∨ ψ) = ◇φ ∪ ◇ψ` | holds; `φ` on `x`, `ψ` on `y` typecheck against `◇ : Pred x ⥤ Pred y`, `□ : Pred y ⥤ Pred x` |
| 4.1 `*Needs:*` (changed) | the `*Needs:*` lines of 3.4 and 4.4 | 3.4 needs 3.1 and suppliers; 4.4 needs 4.2, 1.1 and suppliers; neither lists 4.1 | no cycle |
| Mathlib contract, last sentence (changed) | pinned Mathlib | `Set.kernImage` (`Mathlib/Data/Set/Operations.lean`), `Set.preimage_kernImage` (`Mathlib/Data/Set/Lattice/Image.lean`), `Relation.map_le_iff_le_bicompl` (`Mathlib/Logic/Relation.lean`), `gc_map_bicompl` (`Mathlib/Order/GaloisConnection/Basic.lean`): the only Galois connection on `Function.bicompl` has it as upper adjoint | "no curried form of the dependent product" true at the pin |

The rows for the untouched statements stand as in the previous review, of `c072cce`.

- Source locators: the diff adds or changes no source locator; the seeded sample falls in changed text at 2.2, 3.2, 4.1 and 5.3 only through supplier citations, `*Needs:*` lines and variable typing, checked above.
- Library declarations opened at the pin: `Set.kernImage`, `Set.preimage_kernImage`, `Relation.map_le_iff_le_bicompl`, `gc_map_bicompl`.
- Cross-roadmap citations resolved: DoubleCategoriesOfRelations 1.1, 1.2, 1.4, 2.1 and BicategoriesOfRelations 2.5 at their open heads; Equipments on main (every cited section present).
- Dependency check: `depcheck: 50 roadmaps, 218 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with no warning and no `sorry`; the elaborated types of all 9 declarations were compared with README 0.4, 1.1, 3.3, 3.4 and 5.3: same generality, no binder lost. No `set_option`, a single `import Mathlib`.
- Headlines: unchanged; none is statable at the pins (no pseudo double categories in the pinned Mathlib or Tau Ceti), as the module docstring says theorem by theorem.
- Every backticked name of the roadmap's own in the README, including the new `depProd_iff_mem_kernImage`, is declared in `Suggested.lean`.

Overlap check: read DoubleCategoriesOfRelations, CartesianDoubleCategories, LogicFibrations, BicategoriesOfRelations (open), Equipments and MatesDoubleCategories (main), ModalLogicCompleteness (open; as in the previous review); the reverse, its tabulator formula and the transpose equivalence are owned by DoubleCategoriesOfRelations 1.2, 2.1 and BicategoriesOfRelations 2.5 and are now cited, not restated; nothing else shared beyond what the previous review records.

Source independence: changed passages only: 7 changed passages read; they add no source locator and are supplier citations, Mathlib names and typing of variables in the roadmap's own words, so none was set beside a source text this round; largest share La26, 47 of 67 citations, and the comparison of contents stands as in the previous review (independent), since the diff adds, removes or reorders no layer.

Research link: the headline targets are the theorems of Lambert 2026 (arXiv:2608.00913), which builds on Lambert 2022 (double categories of relations), Lambert–Patterson 2025 (double-functorial database semantics), Aleiferi 2018, Hoshino–Nasu 2025 and Jacobs 1999; rests on the README's references and on La26 and HN as read in the previous review.

## Not verifiable

- [Al], [LP], [Pa23], [La22], [Ja], [ML], [CW], [He], [Co], [BCMNP]: not opened, as in the previous review; the change touches none of their locators.

Automatic checks set aside as false positives: the scan for TeX-only syntax flagged the subscripts of the display in item 2 of 3.2, which stands in a fenced code block indented inside a numbered list.

## Source issues

- none (none new this round; the five recorded in the previous review of `c072cce` stand)

## For the human reviewers

- Scope: 47 of 67 citations are to one unpublished single-author preprint (arXiv:2608.00913v2, 2026); the README corrects it in five places (1.2, 3.4, 4.3, 0.4, 5.1), and the description says its author has not confirmed the corrections.
- Scope: four of the five supplier roadmaps (CartesianDoubleCategories, BicategoriesOfRelations, DoubleCategoriesOfRelations, LogicFibrations) are open pull requests of the same author; Equipments is now on main. Nothing here can be implemented before the four merge.
- Not tested: Al, LP, Pa23, La22 (arXiv, not opened) and Ja, ML, CW, He, Co, BCMNP (not open access) were not compared for wording; the source with the largest share, La26, was read in full in the previous review.
