# Review of ModelCategories (pull request #4660 at 9c28f29)
Folder: `TauCetiRoadmap/ModelCategoryTheory/ModelCategories/`
**Verdict:** needs changes

**Summary.** Changes are needed: seven findings. Two prerequisites have no owner (three Tau Ceti lemmas and a Mathlib instance cited as existing are absent at the pins, and the saturation of weak equivalences is used by four routes and stated nowhere); the definition of a left Quillen bifunctor drops a hypothesis its first consequence needs; one statement on parallel maps in homotopy cocartesian squares is false in one direction; two Checks are false; and `Suggested.lean` omits headline theorems that are statable at the pins. There are six small corrections and three format notes, none blocking. Two points are left for a human: the relation to the open pull request #2269 that adds the same folder, and open roadmaps that cite this Part in #2269's numbering.

## R01 (P1) — Three Tau Ceti lemmas, one Tau Ceti file and Mathlib's model structure on `Under X` are cited as existing and are absent at the pins

An implementer of §1.1.2, §1.3.1, §2.1.2 and §3.3.2 is sent to declarations that are not there, and "Scope and ownership" lists them as "Already in the library, cited and not planned", so nobody owns them.

At the pinned Tau Ceti (`2fd255d`) there is no directory `TauCeti/CategoryTheory/Localization/DerivabilityStructure/` (`TauCeti/CategoryTheory/Localization/` holds only `Triangulated.lean`), and the names `isLeftDerivedFunctor_comp`, `isRightDerivedFunctor_comp` and `isLeftDerivedFunctor₂_comp` occur nowhere in Tau Ceti or Mathlib. `OfFunctorialResolutions.lean` is a Mathlib file (`Mathlib/CategoryTheory/Localization/DerivabilityStructure/OfFunctorialResolutions.lean`), it states the right-resolution form only, and no target here uses it. At the pinned Mathlib (`1b1ccf4`) `Mathlib/AlgebraicTopology/ModelCategory/Over.lean` declares `ModelCategory.over` and nothing for `Under`; no file of `AlgebraicTopology/ModelCategory/` gives `Under X` a model structure. §2.1.2 (*Needs:* `ModelCategory.under`) and the route of §3.3.2 (the Quillen adjunction between under-categories) rest on it.

Smallest change: state the three composition statements as targets of Layer 1 (for the one-variable form: in the situation of §1.1.2, `LF ⋙ G` with the whiskered counit is a left derived functor of `F ⋙ L_D ⋙ G`; it follows from Mathlib's `Derives.isLeftDerivedFunctor_iff_isIso`), and state "for `X` in a model category, `Under X` is a model category with the classes created by the forgetful functor" as a target of §2.1 (from `ModelCategory.over` on `Cᵒᵖ` and `ModelCategory.transport`); delete the "From Tau Ceti" subsection and the two clauses of "Scope and ownership" ("Under X", "Tau Ceti's absoluteness of derived functors"). If a later Tau Ceti has the lemmas, they can be cited once the pin has them. Since `Under X` then becomes a target here, the scope should say in one clause that GeneralizedCohomology G2 on main owns the instance on `Under Δ[0]` for simplicial sets.

## R02 (P1) — The saturation of the weak equivalences is used by four routes and is neither a target, a supplier section nor a pinned declaration

Without "a map of a model category whose image in the homotopy category is invertible is a weak equivalence" (Cisinski, Cor. 2.2.19), §3.1.4 cannot pass from "the induced map `Lcolim F ⟶ L X` is an isomorphism" (§3.1.3) to "`colim F' ⟶ X` is a weak equivalence"; the same step is needed in §2.1.4 (Joyal–Tierney's proof of Prop. 7.15 uses it), in the weak-equivalence criterion of §2.2.1, in §3.2.4 and in Cisinski's proof of Prop. 2.3.27, which §3.3.2 follows.

I searched the pinned Mathlib: `AlgebraicTopology/ModelCategory/` has `weakEquivalence_toHoCat_map_iff` for the quotient categories of cofibrant and of fibrant objects and the inversion of weak equivalences by `toHoCat` in `BifibrantObjectHomotopy.lean`, and no statement that a map of `C` inverted by a localization at `weakEquivalences C` is a weak equivalence; the pinned Tau Ceti has none either. No `*Needs:*` line here names it.

Smallest change: add it as a target of Layer 1 or §2.3 ("for a model category `C` and `L : C ⥤ H` with `L.IsLocalization (weakEquivalences C)`, `f` is a weak equivalence exactly when `L.map f` is an isomorphism"; Cisinski, Cor. 2.2.19), with *Needs:* Mathlib `bijective_leftHomotopyClassToHom` and the bifibrant homotopy category, and list it in the *Needs:* lines of §2.1.4, §2.2.1, §3.1.4, §3.2.4 and §3.3.2.

## R03 (P2) — The definition of a left Quillen bifunctor in §2.4.1 omits the hypothesis on colimits, and without it "for cofibrant `X` the functor `F(X, −)` is left Quillen" is false

§2.4.1 (lines 222–226) asks only for the pushout-product condition. Take any functor `G : C₂ ⥤ C₃` and `F(X, Y) = G(Y)`. For `i : A ⟶ B` and `j : K ⟶ L` the pushout-product is `G(L) ⊔_{G(K)} G(K) ⟶ G(L)`, an isomorphism, so `F` satisfies the definition for every `G`. With `C₂ = C₃` the injective–surjective structure on sets and `G(∅)` a two-point set, `G(Y)` a point for `Y ≠ ∅`, the cofibration `∅ ⟶ ∗` goes to the non-injective map from two points to one, so `F(X, −) = G` does not preserve cofibrations. The clause "`F` satisfies the hypothesis of §1.3.1" fails the same way, and the route of §6.2.6 uses "the right adjoint in the first variable", which the definition does not provide.

HTT, Def. A.3.1.1, has a second condition (b): `F` preserves small colimits separately in each variable. Smallest change: add to the definition that `F(∅, Y)` and `F(X, ∅)` are initial for all `X`, `Y` (enough for the two "Prove" clauses: the pushout-product of `∅ ⟶ X` with `j` is then `F(X, j)`), or HTT's condition (b); and in §6.2.6 assume the adjunction of two variables that its route uses. Part MonoidalModelCategories, which cites §2.4.1 for the notion, inherits whichever is chosen.

## R04 (P2) — In §3.2.4 and §3.2.7, "one of two parallel maps is a weak equivalence if the other is" is false in one direction

Read as written (line 312) the sentence asserts both implications; only one holds. In sets with the trivial structure a square is homotopy cocartesian exactly when it is a pushout (first Check of §3.1). The square with initial corner a two-point set `X`, with `X' = Y = Y' = ∗`, is a pushout; `Y ⟶ Y'` is a bijection and `X ⟶ X'` is not. What holds (and what §3.3 and the consumers use) is the cobase-change direction.

Smallest change: "in a homotopy cocartesian square with initial corner `X`, if `X ⟶ X'` is a weak equivalence then so is the parallel map `Y ⟶ Y'`", and dually in §3.2.7 for the maps into the terminal corner of a homotopy cartesian square.

## R05 (P2) — The first Check of Layer 2 is false: the identity adjunction between the trivial and the injective–surjective structures on sets is not Quillen in either direction

Lines 232–233. From the trivial structure the identity sends the cofibration `∗ ⊔ ∗ ⟶ ∗` (every map is a cofibration there) to a map that is not injective; from the injective–surjective structure it sends the trivial cofibration `∅ ⟶ ∗` (every injection is one there) to a map that is not a bijection. So neither identity functor is left Quillen.

A Check with the intended content: "the identity adjunction from the trivial structure on sets to the structure with all maps weak equivalences and all maps cofibrations (the second structure of the Check of §1.2.1) is Quillen and not a Quillen equivalence: the derived functor is the functor from sets to a point." (Left Quillen: all maps go to cofibrations, bijections to trivial cofibrations; the homotopy categories are sets and a point.)

## R06 (P2) — In the first Check of §3.3 the map `D ⟶ S` does not exist: with `S` in degree `n + 1` the only chain map is zero

Lines 369–372, for cochain complexes (the differential of `D` is the identity from degree `n` to degree `n + 1`). A chain map `p : D ⟶ S` with `S = ℤ` in degree `n + 1` satisfies `p^{n+1} ∘ d = d_S ∘ p^n = 0`, so `p = 0`, and the pushout of `D ⟶ 0` along the zero map is the identity of `S`, a weak equivalence. The quotient of `D` is `ℤ` in degree `n` (the subcomplex is the one in degree `n + 1`).

Smallest change: "`S` the complex `ℤ` in degree `n`". Then `D ⟶ S` is the projection, an epimorphism and not a monomorphism, and the pushout of `D ⟶ 0` along it is `S ⟶ 0`, not a quasi-isomorphism. The second Check holds for `S` in any degree.

## R07 (P2) — `Suggested.lean` leaves out headline theorems that are statable at the pins, and its docstring names none as not statable

The Lean file is the acceptance test, and the README's own list of headline theorems includes the acyclicity theorem (§5.1.2) and the existence of the projective and injective structures (§6.1.2), on which Parts ReedyCategories, MonoidalModelCategories and BousfieldLocalization are said to build. Neither is stated, and the module docstring says only that the file "states some of its theorems".

§6.1.2 is statable with one simple definition on native carriers; this elaborates at the pins, appended to the file (`sorry` the only warning):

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

§4.3.1 (line 483) needs Part AccessibleLimits §5.2.2, which holds under that Part's standing hypothesis `(κ, λ)` with `λ < κ` infinite, hence for uncountable κ only; its Layer 7 example draws from it that countable categories are ℵ₁-presentable. Finite presentability of finite categories needs another argument (a finite category has a finite presentation by generators and relations). §4.3.2 calls the structure combinatorial, which needs the category of small categories to be locally presentable; that is an example in Part AccessibleLimits, not a target, and §4.3.2 does not list it. Would you state it in §4.3.1 and correct the two *Needs:* lines?

## C02 — The supplier contracts and the *Needs:* lines list different sections

"From … Part AccessibleLimits" lists §6.2.1, §6.2.2, §7.1.1, §7.1.2, §7.1.4; the *Needs:* lines use §3.2.1 (§4.3.2), §5.2.1 and §5.2.2 (§4.3.1, §5.3.1) and §7.1.3 (§5.3.1), which the contract lacks, and never use §6.2.2 or §7.1.2. "From … Part WeakFactorizationSystems" lacks §3.3.2 (used by §4.1.3) and lists §2.1.3, which no *Needs:* line uses. One list for each.

## C03 — The properness clause of §6.1.4 is HTT, Rem. A.2.8.4, which is not cited

The locators given (Rems A.2.8.5, A.2.8.6) cover the comparison of cofibrations and the Quillen equivalence; left and right properness of the diagram structures is Rem. A.2.8.4.

## C04 — §3.3.2 states the homotopy cocartesian conclusion only for "such a pushout square", the headline and the source for every map between cofibrant objects

Line 347 reads as restricted to pushouts of a weak equivalence. Cisinski, Cor. 2.3.28, and the headline (lines 22–23) have it for every pushout of a map between cofibrant objects along a cofibration; Part KanQuillen cites §3.3.2. Suggested wording: "and every pushout square of a map between cofibrant objects along a cofibration is homotopy cocartesian".

## C05 — "Scope and ownership" does not say how §6.1.2 and the under-category statements differ from the instances roadmaps on main own

GeneralizedCohomology on main constructs the pointed model structure on `Under Δ[0]` (its §2.1), level and stable projective structures on symmetric spectra (§2.3) and uses Kan-valued projective diagrams. These are instances, so there is no second owner, but a kept general form says in one clause how it differs: "GeneralizedCohomology G2 owns these instances; §6.1.2 is the statement for every accessible model category." The same point was raised on the earlier text of this folder.

## C06 — The description says the index gains only this Part's entry; it also gains a section

"it touches only `TauCetiRoadmap/ModelCategoryTheory/README.md` (this Part's entry in the family index)": the change to that file also adds the section "Scope and boundaries". Text that would be right: "(this Part's entry in the family index and the section 'Scope and boundaries')".

## N01 — §3.3.1 writes `ModelCategory.IsLeftProper`; the Lean file declares `IsLeftProper` in the roadmap's namespace, not under `ModelCategory`.

## N02 — Joyal–Tierney (*Strong stacks*), Rezk and Crans are "cited by locator only" in the References with no theorem or section given in §4.3.2 and §5.1.3; a number, or "the main theorem", would let a reader find the statement.

## N03 — §1.1.1 asks that `W_D` contain the isomorphisms; the Lean statement asks for `ContainsIdentities` only. The Lean form is the more general and is true; the two could say the same.

## Questions for the author

- §3.1.5: with `F` only levelwise cofibrant, the route needs `G F' ⟶ G F` to be a levelwise weak equivalence for an `M_J`-cofibrant replacement `F' ⟶ F`, which follows from Brown's lemma when `F'` is levelwise cofibrant. The hypotheses "as in §3.1.4" do not say that `M_J`-cofibrant diagrams are levelwise cofibrant (true for the projective structure). Is that an intended hypothesis? I found neither a proof without it nor a counterexample.

## Previous findings

The previous review read the text of this folder in pull request #2269; this head is a new text with new numbering.

- R01 (ownership against GeneralizedCohomology and BordismFormalGroups): not repaired in the text ("Scope and ownership", lines 677–689, names no roadmap on main). The under-category construction and the Reedy layers it concerned are no longer targets of this folder; what remains is the clause on §6.1.2, now C05, and the under-category target that R01 above asks for.
- R02 (a Check of the saturation target that showed no failure): the passage is gone, because the saturation target itself was dropped; its absence is R02 above.
- R03 (former-numbering note incomplete): the note is gone and the folder is not on main; open roadmaps citing the earlier numbering are listed for the human reviewers.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1.1 Brown (Lean `map_mem_of_weakEquivalence_of_isCofibrant`) | `W_D` with identities only; Cisinski Prop. 2.2.7 | Proof: `F(p)F(j) = id ∈ W`, `F(j) ∈ W`, so `F(p) ∈ W`; identities suffice. Source hypotheses match. | holds | N03 |
| §1.1.2, §1.1.3 | Cisinski Props 2.3.3, 2.3.6, Cor. 2.3.4 | README hypothesis "trivial cofibrations between cofibrant objects" weaker than 2.3.6's, still enough by Brown. Tau Ceti lemma cited: absent at pin. | statements hold; supplier absent | R01 |
| §1.2.1 and its Check | Sets, `W` all maps, cofibrations injections / all maps | Second structure: (all, isos) is a weak factorization system twice; both derived functors are the Kan extension along sets ⟶ point. | holds | none |
| §1.3.1 Check | `Hom(ℤ/2, −)` on `ℤ ⟶ (ℚ ⟶ ℚ/ℤ)` | Left side 0; right side `0 ⟶ ℤ/2`, `H¹ = ℤ/2`. Not a quasi-isomorphism. | Check true | none |
| Conventions, derived-functor Check | `F(∅) = ∅`, else point; `W` all maps | `lim F = F(∅) = ∅` (initial object), `colim F = F(∗) = ∗` (terminal object). | Check true | none |
| §2.1.1 (Lean `isLeftQuillen_iff_isRightQuillen`), §2.1.3 | Cisinski Def. 2.3.7, Rem. 2.3.8, Thm 2.3.9 | Three equivalent forms as in Rem. 2.3.8; one-tactic probes (`simp`, `rfl`, instance search) fail. | holds, not padding | none |
| §2.1.4 | Joyal–Tierney Prop. 7.15 read | Statement matches; its proof uses "invertible in the homotopy category implies acyclic". | holds; needs saturation | R02 |
| Layer 2 Check 1 | identity, trivial ⇄ injective–surjective | `∗⊔∗ ⟶ ∗` cofibration ↦ non-injection; `∅ ⟶ ∗` trivial cofibration ↦ non-bijection. | false | R05 |
| §2.4.1 | `F(X,Y) = G(Y)`, `G(∅) = 2`, `G(Y≠∅) = 1` | Pushout-product `G(L) ⊔_{G(K)} G(K) ⟶ G(L)` iso; `G(∅ ⟶ ∗)` is `2 ⟶ 1`, not injective. HTT A.3.1.1 has condition (b). | clause false | R03 |
| §3.1.1 (Lean `IsHomotopyColimit`) and Checks | trivial structure; empty `J` with point homotopy category; finite sets, infinite discrete `J` | Colimit iff bijection; singleton hom-sets; `Y^J` infinite for `|Y| ≥ 2` against finite `Hom(X,Y)`. | Checks true | none |
| §3.1.3, §3.1.4 | Cisinski 2.3.14, Def. 2.3.20, Ex. 2.3.21 | Source has "there exists"; "every" follows from Brown in `M_J`. Passing from iso to weak equivalence needs saturation. | holds; prerequisite unowned | R02 |
| §3.2.1–§3.2.6 | Cisinski Props 2.3.11–2.3.13, Cors 2.3.17–2.3.19, 2.3.29, Rem. 2.3.24, Props 2.3.25, 2.3.26 | Each statement found at its number with the README's hypotheses (well-ordered `I` with least element, small colimits). | locators right | none |
| §3.2.4 parallel maps | Sets, trivial structure: `X = 2`, `X' = Y = Y' = 1` | Pushout, hence homotopy cocartesian; `Y ⟶ Y'` bijection, `X ⟶ X'` not. | one direction false | R04 |
| §3.3.1 (Lean `IsLeftProper`, `IsRightProper`) | HTT Def. A.2.4.1; directions of the Lean squares | `IsPushout f i j g`, `i` cofibration, `f` weak equivalence ⟹ `g`; pullback of `g` along fibration `j` is `f`. | match | N01 |
| §3.3.2, §3.3.3 (Lean `isLeftProper_of_isCofibrant`) | Cisinski Prop. 2.3.27, Cor. 2.3.28; HTT A.2.4.2, A.2.4.4 | 2.3.28 has no weak-equivalence hypothesis; route uses `Under X`, absent in Mathlib. | holds; wording narrower | R01, C04 |
| §3.3 Check 1 | cochain `D`: `d = id`, degrees `n → n+1`; `S` in degree `n+1` vs `n` | Degree `n+1`: only zero map, pushout is `id_S`. Degree `n`: projection, pushout `S ⟶ 0`. | false as written | R06 |
| §4.1.1, §4.1.3 | HKRS Def. 3.1.6, Cor. 3.1.7; Rosický Def. 5.1, Rem. 5.2 (2); HTT A.2.6.1, A.2.6.8 | Definitions agree; A.2.6.8 gives `W`, `F`, `F ∩ W` for combinatorial, as stated. | holds | none |
| §4.1 Checks | `I = {∅⟶∗, ∗⊔∗⟶∗}`, `J = ∅`; `I = J = {∅⟶∗}` | `I.rlp` bijections, `I.rlp.llp` all, `J.rlp.llp` isos; second: surjections, injections. | Checks true | none |
| §4.2.1, §4.2.2 Smith (Lean `SolutionSetCondition`, `exists_modelCategory_of_smith`) | Beke Def. 1.5, Thm 1.7 (c0–c3), Prop. 1.15; Checks with `W` bijections / all maps | Hypotheses c0–c3 each present in README and Lean; with `I = {∅⟶∗}`, `I.rlp` = surjections ⊄ bijections. | holds | none |
| §4.2.3 | Simpson (arXiv) Thm 9.9.7 | Source also lists "contains `inj(I)`": automatic, the identity square has horizontal maps in `cell(K)`. | holds | none |
| §4.2.4 | HTT Def. A.2.6.12, Prop. A.2.6.15 | Conditions (1)–(3) match the README's three hypotheses; conclusion left proper combinatorial. | holds | none |
| §4.3.1, §4.3.2 | Part AccessibleLimits §5.2.2 under `(κ, λ)`, `λ ≥ ℵ₀` | `κ > ℵ₀`, so only ℵ₁-presentability results; Mathlib has `HasColimits Cat`, no local presentability. | statement true, Needs wrong | C01 |
| §5.1.1, §5.1.2 | HKRS Prop. 2.1.4, Cor. 3.3.4; GKR Prop. 2.3, Cor. 2.7 | Source: bicomplete `C`, `K`; README: finite limits and colimits, enough for Mathlib's `ModelCategory`. | holds | none |
| §5.2.1, §5.2.2 | HKRS Thm 2.2.1 (1)–(3) | Replacement, lifts of maps, cylinder factorization: all three in the README. | holds | none |
| §5.3.1 | HKRS Cor. 2.3.5 | Distributive law `TK ⇒ KT`, comonad over monad; both induced structures assumed, as in source. | holds | none |
| Layer 5 Checks | groups over injective–surjective sets; diagonal `Set ⟶ Set × Set` | Induced `W` bijections, fibrations surjections; llp(surjections) = injections ⊄ bijections; rlp(bijections) = all ≠ surjections. | Checks true | none |
| §6.1.2 | HKRS Thm 3.4.1; HTT A.2.8.2; route | Right Kan extension from objects is a levelwise product, preserving fibrations; scratch Lean statement elaborates. | holds; absent from Lean | R07 |
| §6.1.4, §6.2.1, §6.2.3, §6.2.4 | HTT Rems A.2.8.4–A.2.8.6, Prop. A.2.8.7, text after it, Rem. A.2.8.8, Prop. A.2.8.9 | Properness is A.2.8.4; source is combinatorial, README's route (discrete fibration, levelwise products) works for accessible. | holds; one locator | C03 |
| §6.2.5 | `u` right adjoint | `j ↓ u` has an initial object, so `u` is final. | holds | none |
| §6.2.6 | HTT Rem. A.2.9.27 | Projective on one side, injective on the other, as in source; route uses a right adjoint the definition lacks. | depends on §2.4.1 | R03 |
| Layer 6 Checks | `BG`-sets; arrow category in simplicial sets | llp(equivariant surjections) = injections with free complement; `Δ[0]⊔Δ[0] ⟶ Δ[0]` not a cofibration. | Checks true | none |

Downstream use: Smith's theorem (§4.2.2; README headline list), 7 clauses: locally presentable → Mathlib `IsLocallyPresentable`; two out of three, retracts → Mathlib; `I` small → Mathlib `MorphismProperty.IsSmall`; `I.rlp ≤ W` → Mathlib `rlp`; stability → Mathlib `IsStableUnderCobaseChange`, `IsStableUnderTransfiniteComposition`; solution-set condition → §4.2.1; model structure → Mathlib `ModelCategory`. In Lean.

Downstream use: projective and injective structures (§6.1.2; "Downstream consumers", Part ReedyCategories), 5 clauses: accessible model category → §4.1.1 with Part WeakFactorizationSystems §3.2.1; small `D` → Mathlib; levelwise classes → Mathlib `MorphismProperty.functorCategory`; existence → Mathlib `ModelCategory`; accessibility of the result → §4.1.1. Not in Lean (R07); the scratch statement needed only the instance of the accessibility class.

Downstream use: acyclicity theorem (§5.1.2; README headline list), 5 clauses: accessible `M` → §4.1.1; adjunctions → Mathlib; `C`, `K` locally presentable → Mathlib; lifted weak factorization systems → Part WeakFactorizationSystems §4.2.3; acyclicity condition → §5.1.1. Not in Lean (R07).

- Source locators read at the text: 61 (Cisinski 24, HTT 18, HKRS 8, GKR 2, Rosický 2, Beke 3, Simpson 1, Joyal–Tierney Prop. 7.15, Berger–Moerdijk §2.5 and §2.6 by heading only); all 15 sampled sections covered.
- Library declarations opened at the pins: 24 names searched; files read: Mathlib `Localization/DerivabilityStructure/Derives.lean`, `OfFunctorialResolutions.lean`, `AlgebraicTopology/ModelCategory/Over.lean`, `Opposite.lean`, `Transport.lean`, `BrownLemma.lean`, `DerivabilityStructureCofibrant.lean`, `CofibrantObjectHomotopy.lean`, `BifibrantObjectHomotopy.lean`, `MorphismProperty/Factorization.lean`, `Presentable/Basic.lean`, `LocallyPresentable.lean`, `Category/Cat/Colimit.lean`; Tau Ceti `CategoryTheory/Localization/`.
- Cross-roadmap citations resolved: 21 section ids of Parts AccessibleLimits and WeakFactorizationSystems, each opened at this head; all exist; mismatches in C01, C02.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else; each elaborated type compared with its README statement (no binder lost: the reported losses are renamed universe levels). One-tactic probes (`simp`, `rfl`, instance search, `aesop`) on four theorems: none closes.
- Automatic checks: all pass except the dependency check, whose one line is set aside below. Its output: `CYCLE through open pull requests: ModelCategories (#4660) cites WeakFactorizationSystems; WeakFactorizationSystems (#4659) cites ModelCategoryTheory (no merge order exists while all of these stand)`; `depcheck: 50 roadmaps, 218 edges, 1 problem(s)`; no UPWARD line.
- Changes outside the folder: the family index only (12 lines), which is this pull request's own.
- Ownership against open pull requests: the sibling Parts ReedyCategories, CylinderModelStructures, KanQuillen and MonoidalModelCategories cite §2.1.1, §2.2.1, §2.3.2, §2.4.1, §3.1.4, §3.2.1, §3.2.3–§3.2.6, §3.3.2, §4.1.1, §4.2.3, §5.1.3, §5.2.1, §6.1.2, §6.1.3, §6.2.2, all present at this head; no declaration of `Suggested.lean` shares a fully qualified name with another readable roadmap except the same folder in #2269.

Overlap check: read MonoidalModelCategories, CylinderModelStructures, ReedyCategories, WeakFactorizationSystems (open), SimplicialCategories and the ModelCategories folder of #2269 (open), GeneralizedCohomology, DerivedModuleAlgebra, StableHomotopyKTheory, BordismFormalGroups (main). Left Quillen bifunctors: owner this Part §2.4.1, cited by MonoidalModelCategories §1.1.1. Instances on `Under Δ[0]`, symmetric spectra and Bergner's model: owner GeneralizedCohomology (C05). The whole folder is also added by #2269 (for the human reviewers). Nothing else shared.

Source independence: 24 passages compared with 7 sources (Cisinski, HTT, HKRS, GKR, Rosický, Beke, Simpson), none shared beyond forced phrases of at most five words; largest share Cisinski, first-named in 12 of 32 parenthetical citations; contents compared with Cisinski (Layers 1–3 all fall inside its §2.3, Layers 4–6 draw on HTT §A.2.6 and §A.2.8, HKRS and Beke; no one-to-one run of sections; the order derived functors, Quillen adjunctions, homotopy colimits is forced by the *Needs:* lines of §2.1.3 and §3.1.4) and with HTT §A.2 (properness precedes Quillen adjunctions there, follows here): independent. Hovey and Hirschhorn could not be read.

Research link: The headlines are Smith's recognition theorem (Beke 2000), the acyclicity theorem for induced model structures (Hess–Kędziorek–Riehl–Shipley 2017; Garner–Kędziorek–Riehl 2020) and accessible model categories (Rosický 2017), prerequisites of the model-categorical foundations of higher category theory (Lurie 2009; Cisinski 2019). Rests on the README's references and the texts read.

## Not verifiable

- Hovey, *Model Categories* (Lemma 1.1.12, §1.3 items, Def. 2.1.17, Thm 2.1.19, Def. 4.2.1, Prop. 4.3.1, Thm 5.1.3): no legal copy found by the sources service.
- Hirschhorn (Prop. 8.5.4, Thm 11.6.1), Crans, Joyal–Tierney *Strong stacks*, Kahn–Maltsiniotis: paywalled or no legal copy; cited by locator only.
- Joyal, Prop. E.1.10 (lecture notes) and Rezk's note: not fetched; the statements of §2.3.2 and §4.3.2 were checked as mathematics only.
- Whether a Tau Ceti later than the pin has the three lemmas of R01: only the pin was read.

Automatic checks set aside as false positives: the dependency check reported a circle because it read the family name in Part WeakFactorizationSystems' heading "From TauCetiRoadmap.ModelCategoryTheory, Part AccessibleLimits" as a citation of a roadmap called ModelCategoryTheory; that Part cites only Part AccessibleLimits as a supplier and names this Part as a consumer. The report that all twelve declarations lost a section binder compares universe names (`v` against `u_1`), not binders; none is lost.

## Source issues

- none

## For the human reviewers

- **Scope.** Open pull request #2269 adds the same folder and conflicts with this one in three files; the description says this series "will eventually supersede #2269". Which of the two texts merges is not decided in either.
- **Scope.** Open roadmaps cite this Part in #2269's numbering, for example LocalizationOfDGCategories (#3788, README line 314: "Part ModelCategories §3.5" for homotopy pushouts); at this head that subject is §3.2.
- **Licence.** Cisinski and HTT were read from their authors' pages; Rezk's note and Joyal's CRM notes are unpublished and are cited for §4.3.2 and §2.3.2.
- **Not tested.** Hovey (14 locators) and Hirschhorn could not be read: wording and arrangement were not compared with them.
