# Review of ModelCategories (pull request #4660 at 81bf7a9)
Folder: `TauCetiRoadmap/ModelCategoryTheory/ModelCategories/`
**Verdict:** needs changes

**Summary.** Changes are needed: this head leaves the folder exactly as the previous review read it (the new commits change only Part AccessibleLimits, on which this pull request is stacked), so the seven findings of that review stand, each checked again at this head and at the pins. Two prerequisites have no owner (three Tau Ceti lemmas and a Mathlib instance on `Under X` cited as existing are absent; the saturation of weak equivalences is used by five routes and stated nowhere), the definition of a left Quillen bifunctor lacks a hypothesis its first consequence needs, one statement on parallel maps is false in one direction, two Checks are false, and `Suggested.lean` omits statable headline theorems. Six small corrections and three format notes are carried, none blocking; the relation to pull request #2269 remains for a human.

## R01 (P1) — Three Tau Ceti lemmas, one Tau Ceti file and Mathlib's model structure on `Under X` are cited as existing and are absent at the pins

An implementer of §1.1.2, §1.3.1, §2.1.2 and §3.3.2 is sent to declarations that are not there, and "Scope and ownership" lists them as "Already in the library, cited and not planned", so nobody owns them.

Checked again at the pinned Tau Ceti (`2fd255d`) and Mathlib (`1b1ccf4`): `TauCeti/CategoryTheory/Localization/` holds only `Triangulated.lean`; the names `isLeftDerivedFunctor_comp`, `isRightDerivedFunctor_comp` and `isLeftDerivedFunctor₂_comp` occur in neither library. `Mathlib/AlgebraicTopology/ModelCategory/Over.lean` declares `ModelCategory.over`; `#check @HomotopicalAlgebra.ModelCategory.under` fails with "Unknown constant", and no file of `AlgebraicTopology/ModelCategory/` gives `Under X` a model structure. §2.1.2 (*Needs:* `ModelCategory.under`, line 172) and the route of §3.3.2 (line 351) rest on it.

Smallest change: state the three composition statements as targets of Layer 1 (one-variable form: in the situation of §1.1.2, `LF ⋙ G` with the whiskered counit is a left derived functor of `F ⋙ L_D ⋙ G`; it follows from Mathlib's `Derives.isLeftDerivedFunctor_iff_isIso`), and state "for `X` in a model category, `Under X` is a model category with the classes created by the forgetful functor" as a target of §2.1 (from `ModelCategory.over` on `Cᵒᵖ` and `ModelCategory.transport`); delete the "From Tau Ceti" subsection and the two clauses of "Scope and ownership" ("`Under X`", "Tau Ceti's absoluteness of derived functors"). With `Under X` a target here, the scope should say in one clause that GeneralizedCohomology on main owns the instance on `Under Δ[0]` for simplicial sets.

## R02 (P1) — The saturation of the weak equivalences is used by five routes and is neither a target, a supplier section nor a pinned declaration

Without "a map of a model category whose image in the homotopy category is invertible is a weak equivalence" (Cisinski, Cor. 2.2.19), §3.1.4 cannot pass from "the induced map `Lcolim F ⟶ L X` is an isomorphism" (§3.1.3) to "`colim F' ⟶ X` is a weak equivalence"; the same step is needed in §2.1.4, in the weak-equivalence criterion of §2.2.1, in §3.2.4 and in the route of §3.3.2.

Searched again at the pins: Mathlib's `AlgebraicTopology/ModelCategory/` uses `Localization.inverts` (weak equivalences become isomorphisms) throughout and has no statement of the converse for a localization of `C` at `weakEquivalences C`; Tau Ceti mentions `weakEquivalences` only in its files on topological spaces and simplicial sets. No *Needs:* line of this README names the statement.

Smallest change: add it as a target of Layer 1 or §2.3 ("for a model category `C` and `L : C ⥤ H` with `L.IsLocalization (weakEquivalences C)`, `f` is a weak equivalence exactly when `L.map f` is an isomorphism"; Cisinski, Cor. 2.2.19), with *Needs:* Mathlib `bijective_leftHomotopyClassToHom` and the bifibrant homotopy category, and list it in the *Needs:* lines of §2.1.4, §2.2.1, §3.1.4, §3.2.4 and §3.3.2.

## R03 (P2) — The definition of a left Quillen bifunctor in §2.4.1 omits the hypothesis on colimits, and without it "for cofibrant `X` the functor `F(X, −)` is left Quillen" is false

§2.4.1 (lines 222–226) asks only for the pushout-product condition. Take any functor `G : C₂ ⥤ C₃` and `F(X, Y) = G(Y)`. For `i : A ⟶ B` and `j : K ⟶ L` the pushout-product is `G(L) ⊔_{G(K)} G(K) ⟶ G(L)`, an isomorphism, so `F` satisfies the definition for every `G`. With `C₂ = C₃` the injective–surjective structure on sets, `G(∅)` a two-point set and `G(Y)` a point for `Y ≠ ∅`, the cofibration `∅ ⟶ ∗` goes to the map from two points to one, which is not injective: `F(X, −) = G` does not preserve cofibrations. The clause "`F` satisfies the hypothesis of §1.3.1" fails the same way, and the route of §6.2.6 uses "the right adjoint in the first variable", which the definition does not provide.

HTT, Def. A.3.1.1, has a second condition: `F` preserves small colimits separately in each variable. Smallest change: add to the definition that `F(∅, Y)` and `F(X, ∅)` are initial for all `X`, `Y` (enough for the two "Prove" clauses: the pushout-product of `∅ ⟶ X` with `j` is then `F(X, j)`), or HTT's condition; and in §6.2.6 assume the adjunction of two variables that its route uses. Part MonoidalModelCategories, which cites §2.4.1 for the notion, inherits whichever is chosen.

## R04 (P2) — In §3.2.4 and §3.2.7, "one of two parallel maps is a weak equivalence if the other is" is false in one direction

Read as written (lines 311–312, 333–334) the sentence asserts both implications; only one holds. In sets with the trivial structure a square is homotopy cocartesian exactly when it is a pushout (first Check of §3.1). The square with initial corner a two-point set `X` and `X' = Y = Y' = ∗` is a pushout; `Y ⟶ Y'` is a bijection and `X ⟶ X'` is not. What holds, and what §3.3 and the consumers use, is the cobase-change direction.

Smallest change: "in a homotopy cocartesian square with initial corner `X`, if `X ⟶ X'` is a weak equivalence then so is the parallel map `Y ⟶ Y'`", and dually in §3.2.7 for the maps into the terminal corner of a homotopy cartesian square.

## R05 (P2) — The first Check of Layer 2 is false: the identity adjunction between the trivial and the injective–surjective structures on sets is not Quillen in either direction

Lines 232–233. From the trivial structure the identity sends the cofibration `∗ ⊔ ∗ ⟶ ∗` (every map is a cofibration there) to a map that is not injective; from the injective–surjective structure it sends the trivial cofibration `∅ ⟶ ∗` (every injection is one there) to a map that is not a bijection. Neither identity functor is left Quillen.

A Check with the intended content: "the identity adjunction from the trivial structure on sets to the structure with all maps weak equivalences and all maps cofibrations (the second structure of the Check of §1.2.1) is Quillen and not a Quillen equivalence: the derived functor is the functor from sets to a point."

## R06 (P2) — In the first Check of §3.3 the map `D ⟶ S` does not exist: with `S` in degree `n + 1` the only chain map is zero

Lines 369–372, for cochain complexes (the differential of `D` is the identity from degree `n` to degree `n + 1`). A chain map `p : D ⟶ S` with `S = ℤ` in degree `n + 1` satisfies `p^{n+1} ∘ d = d_S ∘ p^n = 0`, so `p = 0`, and the pushout of `D ⟶ 0` along the zero map is the identity of `S`, a weak equivalence. The quotient of `D` is `ℤ` in degree `n`.

Smallest change: "`S` the complex `ℤ` in degree `n`". Then `D ⟶ S` is the projection, an epimorphism and not a monomorphism, and the pushout of `D ⟶ 0` along it is `S ⟶ 0`, not a quasi-isomorphism. The second Check holds for `S` in any degree.

## R07 (P2) — `Suggested.lean` leaves out headline theorems that are statable at the pins, and its docstring names none as not statable

The README's list of headline theorems (lines 19–30) includes the acyclicity theorem (§5.1.2) and the existence of the projective and injective structures (§6.1.2), on which Parts ReedyCategories, MonoidalModelCategories and BousfieldLocalization are said to build. Neither is stated, and the module docstring says only that the file "states some of its theorems".

§6.1.2 is statable with one simple definition on native carriers; this elaborates at the pins again at this head (`sorry` the only warning):

```lean
class IsAccessibleModel (C : Type u) [Category.{v} C] [ModelCategory C] : Prop where
  presentable : IsLocallyPresentable.{w} C
  cof : ∃ fd : (cofibrations C).FunctorialFactorizationData (trivialFibrations C),
    fd.Z.IsAccessible.{w}
  triv : ∃ fd : (trivialCofibrations C).FunctorialFactorizationData (fibrations C),
    fd.Z.IsAccessible.{w}

theorem exists_projective [IsAccessibleModel.{w} C] (J : Type w) [SmallCategory J] :
    ∃ M : ModelCategory (J ⥤ C),
      @weakEquivalences _ _ M.categoryWithWeakEquivalences =
        (weakEquivalences C).functorCategory J ∧
      @fibrations _ _ M.categoryWithFibrations = (fibrations C).functorCategory J := by
  sorry
```

Smallest change: state §6.1.2 (projective and injective) and §5.1.2 with the definition of an accessible model category of §4.1.1, and for each remaining headline of the README's list that is not stated (the accessibility of the weak equivalences, §4.1.3; the derived adjunction, §2.1.3; homotopy cocartesian pushouts, §3.3.2) either state it or say in the module docstring which carrier it lacks.

## C01 — The *Needs:* line of §4.3.1 cites a statement that cannot give finite presentability, and the local presentability of the category of small categories is in no *Needs:* line

§4.3.1 (line 483) needs Part AccessibleLimits §5.2.2, which holds under that Part's standing hypothesis `(κ, λ)` with `λ < κ`, hence for uncountable κ only; its Layer 7 example (unchanged at this head) draws from it that countable categories are ℵ₁-presentable. Finite presentability of finite categories needs another argument. §4.3.2 calls the structure combinatorial, which needs the category of small categories to be locally presentable; that is an example in Part AccessibleLimits, not a target, and §4.3.2 does not list it. Would you state it in §4.3.1 and correct the two *Needs:* lines?

## C02 — The supplier contracts and the *Needs:* lines list different sections

"From … Part AccessibleLimits" lists §6.2.1, §6.2.2, §7.1.1, §7.1.2, §7.1.4; the *Needs:* lines use §3.2.1 (§4.3.2), §5.2.1 and §5.2.2 (§4.3.1, §5.3.1) and §7.1.3 (§5.3.1), which the contract lacks, and never use §6.2.2 or §7.1.2. Part AccessibleLimits at this head now lists, under its downstream consumers, exactly the sections the *Needs:* lines use (§3.2.1, §5.2.1, §5.2.2, §6.2.1, §7.1.1, §7.1.3, §7.1.4), so only this contract is out of step. "From … Part WeakFactorizationSystems" lacks §3.3.2 (used by §4.1.3) and lists §2.1.3, which no *Needs:* line uses. One list for each.

## C03 — The properness clause of §6.1.4 is HTT, Rem. A.2.8.4, which is not cited

The locators given (Rems A.2.8.5, A.2.8.6) cover the comparison of cofibrations and the Quillen equivalence; left and right properness of the diagram structures is Rem. A.2.8.4.

## C04 — §3.3.2 states the homotopy cocartesian conclusion only for "such a pushout square", the headline and the source for every map between cofibrant objects

Line 347 reads as restricted to pushouts of a weak equivalence. Cisinski, Cor. 2.3.28, and the headline (lines 22–23) have it for every pushout of a map between cofibrant objects along a cofibration; Part KanQuillen cites §3.3.2. Suggested wording: "and every pushout square of a map between cofibrant objects along a cofibration is homotopy cocartesian".

## C05 — "Scope and ownership" does not say how §6.1.2 and the under-category statements differ from the instances roadmaps on main own

GeneralizedCohomology on main constructs the pointed model structure on `Under Δ[0]`, level and stable projective structures on symmetric spectra, and uses Kan-valued projective diagrams. These are instances, so there is no second owner, but a kept general form says in one clause how it differs: "GeneralizedCohomology owns these instances; §6.1.2 is the statement for every accessible model category."

## C06 — The description says the index gains only this Part's entry; it also gains a section

"it touches only `TauCetiRoadmap/ModelCategoryTheory/README.md` (this Part's entry in the family index)": the change to that file also adds the section "Scope and boundaries" (seven lines). Text that would be right: "(this Part's entry in the family index and the section 'Scope and boundaries')".

## N01 — §3.3.1 writes `ModelCategory.IsLeftProper`; the Lean file declares `IsLeftProper` in the roadmap's namespace, not under `ModelCategory`.

## N02 — Joyal–Tierney (*Strong stacks*), Rezk and Crans are "cited by locator only" in the References with no theorem or section given in §4.3.2 and §5.1.3; a number, or "the main theorem", would let a reader find the statement.

## N03 — §1.1.1 asks that `W_D` contain the isomorphisms; the Lean statement asks for `ContainsIdentities` only. The Lean form is the more general and is true; the two could say the same.

## Questions for the author

- §3.1.5: with `F` only levelwise cofibrant, the route needs `G F' ⟶ G F` to be a levelwise weak equivalence for an `M_J`-cofibrant replacement `F' ⟶ F`, which follows from Brown's lemma when `F'` is levelwise cofibrant. The hypotheses "as in §3.1.4" do not say that `M_J`-cofibrant diagrams are levelwise cofibrant (true for the projective structure). Is that an intended hypothesis? I found neither a proof without it nor a counterexample.

## Previous findings

The folder is identical at this head and at `9c28f29` (no line changed in `README.md` or `Suggested.lean`); the pins are the same.

- R01 — not repaired: "Tau Ceti `Derives.isLeftDerivedFunctor_comp`" (line 104), "Mathlib `ModelCategory.over`, `ModelCategory.under`" (line 172) and the "From Tau Ceti" subsection stand; the declarations are absent at the pins. Raised again as R01.
- R02 — not repaired: no target or *Needs:* line states that a map inverted by the localization is a weak equivalence; §3.1.4 still has "*Needs:* §2.1.3, §3.1.3". Raised again as R02.
- R03 — not repaired: §2.4.1 still defines a left Quillen bifunctor by the pushout-product condition alone and asks to prove "`F(X, −)` is left Quillen". Raised again as R03.
- R04 — not repaired: "in a homotopy cocartesian square one of two parallel maps is a weak equivalence if the other is" (lines 311–312; dual at 333–334). Raised again as R04.
- R05 — not repaired: "The identity adjunction from the trivial structure on sets to the injective–surjective one is Quillen and not a Quillen equivalence" (lines 232–233). Raised again as R05.
- R06 — not repaired: "`S` the complex `ℤ` in degree `n + 1`, the pushout of the quasi-isomorphism `D ⟶ 0` along the projection `D ⟶ S`" (lines 370–371). Raised again as R06.
- R07 — not repaired: the docstring still says the file "states some of its theorems"; the twelve declarations are the same and include neither §5.1.2 nor §6.1.2. Raised again as R07.

The six small corrections, three format notes and the question of the previous report concern unchanged text and are carried above under the same numbers; C02 now notes that Part AccessibleLimits lists the sections actually used.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1.2, §1.3.1, §2.1.2 suppliers | names searched in pinned Mathlib and Tau Ceti; `#check` of `ModelCategory.over`, `.under` | three `_comp` names: 0 occurrences; `over`: elaborates; `under`: "Unknown constant" | suppliers absent | R01 |
| §3.1.4, §2.1.4, §2.2.1, §3.2.4, §3.3.2 (saturation) | search of `AlgebraicTopology/ModelCategory/` and Tau Ceti | only `Localization.inverts` (weak equivalence ⟹ iso); no converse for a localization of `C` | prerequisite unowned | R02 |
| §2.4.1 | `F(X,Y) = G(Y)`, `G(∅) = 2`, `G(Y≠∅) = 1`, injective–surjective sets | pushout-product `G(L) ⊔_{G(K)} G(K) ⟶ G(L)` iso; `G(∅ ⟶ ∗)` is `2 ⟶ 1`, not injective | clause false | R03 |
| §3.2.4, §3.2.7 parallel maps | sets, trivial structure: `X = 2`, `X' = Y = Y' = 1` | pushout of `1 ⟵ 2 ⟶ 1` is `1`; `Y ⟶ Y'` bijection, `X ⟶ X'` not | one direction false | R04 |
| Layer 2 Check 1 | identity, trivial ⇄ injective–surjective | `∗⊔∗ ⟶ ∗` cofibration ↦ non-injection; `∅ ⟶ ∗` trivial cofibration ↦ non-bijection | false | R05 |
| §3.3 Check 1 | cochain `D`, `d = id` from degree `n` to `n+1`; `S` in degree `n+1` and in degree `n` | degree `n+1`: `p^{n+1}∘d = 0`, so `p = 0`, pushout `id_S`; degree `n`: projection, pushout `S ⟶ 0` | false as written | R06 |
| §6.1.2 in Lean | scratch class and theorem appended against the pins | elaborates, `sorry` the only warning; needs only the accessibility instance and `J : Type w` | statable, absent | R07 |
| Citations of Part AccessibleLimits (the one file set changed since `9c28f29`) | §3.2.1, §5.2.1, §5.2.2, §6.2.1, §6.2.2, §7.1.1–§7.1.4 opened at this head | all nine ids present with the same subjects; the change removed §6.1.2 only, which this README does not cite | citations resolve | none (C02 updated) |

The rows for the untouched statements stand as in the previous review, of `9c28f29`.

- Changed lines in the folder since `9c28f29`: 0; changed outside it: `AccessibleLimits/README.md` and `AccessibleLimits/Suggested.lean`, which belong to the pull request this one is stacked on. Against its base this pull request changes only its folder and the family index (12 lines), its own.
- Library declarations checked at the pins (Tau Ceti `2fd255d`, Mathlib `1b1ccf4`): 5 names searched (three `_comp` lemmas, `ModelCategory.under`, a saturation statement), `Over.lean` read, `ModelCategory.over` elaborated.
- Cross-roadmap citations resolved at this head: 9 section ids of Part AccessibleLimits (after its revision), and Part WeakFactorizationSystems is unchanged since the previous review.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else. No declaration changed, so the comparison of elaborated types with the README statements stands (no binder lost).
- Dependency check output: `CYCLE through open pull requests: ModelCategories (#4660) cites WeakFactorizationSystems; WeakFactorizationSystems (#4659) cites ModelCategoryTheory (no merge order exists while all of these stand)`; `depcheck: 47 roadmaps, 200 edges, 1 problem(s)`; no UPWARD line. Set aside below.
- Seeded sample: no sampled section falls in a changed passage (none changed); the locators stand as verified in the previous review.

Overlap check: read Part AccessibleLimits at this head (revised) and, as in the previous review, MonoidalModelCategories, CylinderModelStructures, ReedyCategories, WeakFactorizationSystems, SimplicialCategories and the ModelCategories folder of #2269 (open), GeneralizedCohomology, DerivedModuleAlgebra, StableHomotopyKTheory (main). Left Quillen bifunctors: owner this Part §2.4.1, cited by MonoidalModelCategories. Instances on `Under Δ[0]` and symmetric spectra: owner GeneralizedCohomology (C05). The whole folder is also added by #2269 (for the human reviewers). Nothing else shared.

Source independence: changed passages only: none changed, so 0 passages compared at this head; the previous comparison stands (24 passages compared with 7 sources, none shared; largest share Cisinski, first-named in 12 of 32 parenthetical citations; contents compared with Cisinski and HTT §A.2: independent). No layer was added, removed or reordered. Hovey and Hirschhorn could not be read.

Research link: The headlines are Smith's recognition theorem (Beke 2000), the acyclicity theorem for induced model structures (Hess–Kędziorek–Riehl–Shipley 2017; Garner–Kędziorek–Riehl 2020) and accessible model categories (Rosický 2017), prerequisites of the model-categorical foundations of higher category theory (Lurie 2009; Cisinski 2019). Rests on the README's references and the texts read.

## Not verifiable

- Hovey, *Model Categories* (Lemma 1.1.12, §1.3 items, Def. 2.1.17, Thm 2.1.19, Def. 4.2.1, Prop. 4.3.1, Thm 5.1.3): no legal copy found.
- Hirschhorn (Prop. 8.5.4, Thm 11.6.1), Crans, Joyal–Tierney *Strong stacks*, Kahn–Maltsiniotis: paywalled or no legal copy; cited by locator only.
- Joyal, Prop. E.1.10 (lecture notes) and Rezk's note: not fetched; the statements of §2.3.2 and §4.3.2 were checked as mathematics only.
- Whether a Tau Ceti later than the pin has the three lemmas of R01: only the pin was read.

Automatic checks set aside as false positives: the dependency check reported a circle because it read the family name in Part WeakFactorizationSystems' heading "From TauCetiRoadmap.ModelCategoryTheory, Part AccessibleLimits" as a citation of a roadmap called ModelCategoryTheory; that Part cites only Part AccessibleLimits as a supplier and names this Part as a consumer. The report that all twelve declarations lost a section binder compares universe names (`v` against `u_1`), not binders; none is lost.

## Source issues

- none

## For the human reviewers

- **Scope.** Open pull request #2269 adds the same folder and conflicts with this one in three files; the description says this series "will eventually supersede #2269". Which of the two texts merges is not decided in either.
- **Scope.** Open roadmaps cite this Part in #2269's numbering, for example LocalizationOfDGCategories (#3788: "Part ModelCategories §3.5" for homotopy pushouts); at this head that subject is §3.2.
- **Licence.** Cisinski and HTT were read from their authors' pages; Rezk's note and Joyal's CRM notes are unpublished and are cited for §4.3.2 and §2.3.2.
- **Not tested.** Hovey (14 locators) and Hirschhorn could not be read: wording and arrangement were not compared with them.
