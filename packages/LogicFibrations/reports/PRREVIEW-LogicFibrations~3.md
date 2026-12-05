# Review of LogicFibrations (pull request #3576 at 9c9a4cf)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired (Layer 0 now cites FunctorOfPoints 1.1–1.2 for the reindexing functors and their coherence, and Lawvere's theorem of 3.3 is stated in `Suggested.lean`), and every statement, Check and Lean signature I recomputed is true. There is one small correction (two hypotheses of 4.2 (3) follow from the others) and one format note, neither blocking. None of the cited texts could be read from a legal place, so no locator was checked against its source; that, and the licence position of the sources, is left to the human reviewers.

## C01 — In 4.2 (3) the Frobenius and distributivity hypotheses follow from the others, as 4.1 itself says

A consumer of part (3) of the recognition theorem (README line 832, and `isFirstOrderFibration_of_coproductAlong` in `Suggested.lean`) must supply `hF` (every coproduct satisfies Frobenius) and `hD` (the fibres are distributive), although both are consequences of the remaining hypotheses. 4.1 says so in its basic theory ("Distributivity and Frobenius are redundant in the first-order case … by 1.2's first Check and 2.5", line 793). For `hF` the derivation is one line against the file as it stands: with `[PreservesFibredExponentials p]`, the term `c.isFrobenius_iff_isIso_expComparison.2 fun Y => PreservesFibredExponentials.isIso_expComparison u Y` elaborates as a proof of `c.IsFrobenius` for every `c : CoproductAlong p u`. For `hD`, `tensorLeft X` is a left adjoint in a cartesian closed fibre, so it preserves the binary coproducts.

The statement is true as written, so nothing has to change. It would be more usable either with the two hypotheses dropped from (3), or with a sentence after (3) saying that there they follow from fibred exponentials by 4.1, so that a reader does not look for an example that needs them.

## N01 — `Eq(J)` is used for the codomain fibration, where 3.2 does not define it

3.2 defines the equality predicate `Eq(J)` "in a preorder fibration with fibred finite products and equality satisfying Frobenius" (line 665); the first Check of 5.4 (line 1040) speaks of `Eq(J)` in the codomain fibration, which 5.4 itself shows is not a preorder fibration. "The coproduct of `⊤` along `Δ_J`" there would say what is meant.

## Verified sound

Previous findings at this head. R01 (reindexing functors, their coherence and the pseudofunctor of fibres owned by FunctorOfPoints 1.1–1.2): repaired. 0.1 opens "The pullback functors of a fibration … are targets of FunctorOfPoints 1.1 and are cited from it"; 0.2 and 0.4 likewise; the scope section lists them under "It does not own" (lines 1283–1286); a `### From FunctorOfPoints` contract is present; the description names the supplier. FunctorOfPoints 1.1 and 1.2 on main state what is cited (`TauCetiRoadmap/FunctorOfPoints/README.md`, the sections "Fibred categories and cartesian pullback" and "Pseudofunctors and the Grothendieck construction"). R02 (Lawvere's theorem statable): repaired. `nonempty_coproductAlong`, `isFrobenius_coproductAlong`, `lawvereFormula` (with a body) and `nonempty_lawvereFormula_adj` are in the file, and the docstring no longer lists 3.3 as not stated. N01 repaired ("as the mate of the inverse of `reindexSquare`", 2.2). N02 repaired (`Comma/Over/Basic.lean` supplies `Over.map`). N03 repaired ("and the implication from regular to coherent").

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 reindexing functors | `u = 𝟙 I`; `Prod.fst : B × C ⥤ B` | lift of `𝟙` is an iso (`isIso_of_base_isIso`); fibre ≃ `C`, every `u^*` ≅ `𝟭 C` | true; owner cited | none |
| 0.2 pseudofunctoriality | square `r = v = 𝟙`, `u = s` | `reindexSquare = (comp).symm ≪≫ congr rfl ≪≫ comp = 𝟙`; types `u^* ⋙ r^*`, `s^* ⋙ v^*` both `E_J ⥤ E_K` | true; owner cited | none |
| 0.3 thin fibres ↔ faithful | discrete 2 → walking arrow; two parallel arrows over the walking arrow | first: faithful, not fibred; second: thin fibres, not faithful, not fibred. Lean statement keeps `[p.IsFibered]` | true | none |
| 0.4 morphisms of fibrations | `K = 𝟭 B`; `K`, all `H_I` equivalences | fixed-base case is a cartesian functor (FunctorOfPoints 1.1); comparison `H_J ⋙ (K u)^* ≅ u^* ⋙ H_I` both `E_J ⥤ E'_{K I}` | true | none |
| 1.1 fibred finite products | `B × C ⥤ B`, `B = ∅`; `Fam(H)` | `B` empty: vacuous, so "nonempty" needed; `(X ⊠ Y)(i, j) = X i ⊓ Y j`; `Δ^*(X ⊠ Y) = X ⊓ Y` | true | none |
| 1.2, 1.3 | `N₅` with `0 < a < c < 1`, `b`; interior fibration `Y = {0}`, `Z = ∅` | `c ⊓ (a ⊔ b) = c`, `(c ⊓ a) ⊔ (c ⊓ b) = a`; `interior(ℝ∖{0}) = ℝ∖{0}` against `∅ ⇒ ∅ = ℝ` | Checks true | none |
| 2.1 coproducts and products | `f : Empty → Unit`; `u` iso | `kernImage f ∅ = univ`, `f '' ∅ = ∅`; `(u⁻¹)^*` is both adjoints | true | none |
| 2.2 comparisons | `r = v = 𝟙`, `u = s = f`, `X = {i}`, `f i = f i'` | `X ⊊ f⁻¹(f '' X)`; `mateEquiv cs.adj cr.adj` has `G = v^*`, `H = u^*`: `v^* ⋙ ∐_r ⟶ ∐_s ⋙ u^*` | true | none |
| 2.3 mates (headline) | pullback square of types | `l ∈ s⁻¹(kernImage u Y)` ⇔ `∀ i, u i = s l → i ∈ Y` ⇔ `∀ k, v k = l → r k ∈ Y`; proved in the file | true | none |
| 2.4, 2.5 Frobenius ↔ exponentials (headline) | `Bool → Unit`; interior fibration `X = ℝ`, `Y = {0}` | `f''({t} ∩ {f}) = ∅` against `univ`; `interior{0} ∩ ℝ = ∅` against `{0}`; `frobeniusMorphism : tensorLeft (F A) ⋙ L ⟶ L ⋙ tensorLeft A` | true | none |
| 2.6 simple quantification | `(projectionSquare u J).symm`; `J = Empty` | product comparison `∏_{fst I J} ⋙ u^* ⟶ (u ▷ J)^* ⋙ ∏_{fst K J}`; `∀_{(I,Empty)} ∅ = univ` | README = Lean | none |
| 3.1, 3.2 equality | powerset; diagonal square | pullback of `δ_{I,J}` along `(u⊗𝟙)⊗𝟙` is `K ⊗ J`; `δ^* Eq X ≤ δ^* a^* X = X`; replacement from `X ≤ δ^* b^* X` | true | none |
| 3.3 Lawvere's formula (headline) | powerset; both directions; Lean `lawvereFormula` | map `(j, i) ↦ ((⋆, u i), j)` pulls `{((⋆,j),j') ∣ j = j'}` back to `{(j,i) ∣ u i = j}`; result `{j ∣ ∃ i ∈ X, u i = j} = u '' X` | true; in Lean | none |
| 3.4 Eq-fibrations | `WithTop ℤ`, diagonal of `Bool` | adjoint's value at `(true, false)` lies below every `Y(true, false)`: no least element | Check true | none |
| 4.1 the three classes | `Fam(N₅)`, `Bool → Unit`; `∀_u` in powerset | Frobenius is `y ⊓ (a ⊔ b) = (y ⊓ a) ⊔ (y ⊓ b)`, fails; `{j ∣ ∀ i, u i = j → i ∈ X} = kernImage u X` | true | none |
| 4.2 recognition (headline) | `Type × Type` via `×`; transposed projection square | product of pullbacks is a pullback; product Beck–Chevalley there ⇔ coproduct Beck–Chevalley along `u ▷ J`, `u` (2.3) | true | C01 |
| Layer 4 Examples | Klein four-group; closed subsets of `[0,1]` | `Sub(V₄) = M₃`; every `[1/n, 1]` misses `{0}`, their closed join `[0,1]` does not | true | none |
| 5.1 indexed preorders | `P` constant at `H` | `∫ P ≅ B × H` over `B`; reindexing `P.map` is the identity | true | none |
| 5.2 family and powerset fibrations | pullback square; `H = N₅`; `Empty → Unit` | `⨆_{l : s l = u i} X l = ⨆_{k : r k = i} X (v k)`; Frobenius fails; `(∀_u X)() = ⊤` | true | none |
| 5.3 citation of BicategoriesOfRelations 4.1 | `f = s`, `g = u`, `f' = v`, `g' = r` | their `IsPullback f' g' f g` is `IsPullback v r s u`, the flip of `IsPullback r v u s`; the two equalities agree | resolves | none |
| 5.4 codomain fibration | `Type`, `u : I → J` | both sides of Frobenius are `Σ i, Y (u i) × X i` over `J`; fibre over `PUnit` is `Type` | true | N01 |
| Layer 5 Examples | `X = Ioo 0 1 ∪ Ioo 1 2` | `¬X = (−∞,0) ∪ (2,∞)`, `¬¬X = Ioo 0 2 ≠ X` | true | none |
| 6.2 deduction | `Γ = []`, `Γ = [s]` | `[]`: fails with sort `Empty`; `[s]`: `∀φ ⊢ φ[x] ⊢ ∃φ` derivable | Checks true | none |
| 6.3 interpretation | `⟦s :: Γ⟧ = M s ⊗ ⟦Γ⟧`; `x = x` | bound variable at the head matches `∐` along `snd (M s) ⟦Γ⟧`; `Eq(t, t) ≈ ⊤` by reflexivity | consistent | none |
| 6.5 soundness (headline) | sort ↦ `Empty`; `R ↦ Ioo 0 1` in `Fam(Opens ℝ)` | `⟦∀⊤⟧ = univ`, `⟦∃⊤⟧ = ∅`; `Ioo 0 1 ∪ (−∞,0) ∪ (1,∞)` omits `0`, `1` | Checks true; not in Lean, reason stands | none |

- Source locators checked against the text: 0 of 44 (Jacobs 38, Lawvere 1970 5, Gran 1). Indirectly, the cached arXiv:2608.00913v2 cites Jacobs for the same items: Definition 4.2.1 (lines 1463, 1933, 1958), §1.9 (lines 820–829, 916), §§3.4–3.5 (lines 1067–1069), §4.3 (line 1962), §1.8 (line 1618).
- Library declarations opened at the pin: `frobeniusMorphism`, `iterated_mateEquiv_conjugateEquiv`, `IsCartesianDistributive` (`Distributive/Cartesian.lean`, an abbreviation of `IsMonoidalDistrib`, needs `HasBinaryCoproducts`), `Regular.exists_inf_pullback_eq_exists_inf`, `ExponentiableMorphism` (over `ChosenPullbacksAlong`), `Over.map` (`Comma/Over/Basic.lean`), `Over.pullback`, `Over.mapPullbackAdj` (`Comma/Over/Pullback.lean`), `Subobject.exists_iso_map`, `Set.image_preimage_inter`, `Set.kernImage`, `Set.preimage_kernImage`, `Order.Frame`, `inf_iSup_eq`, `prodMonoidal`, `HasFibers.inducedMap_comp`. Mathlib's `CategoryTheory/FiberedCategory/` has no reindexing functor and no `ReflectsIsomorphisms` instance for a fibre inclusion; Mathlib has no `Regular (Type u)` and no `CartesianMonoidalCategory` instance on a product category. Tau Ceti `CategoryTheory/Adjunction/Mates.lean` has the four cited theorems; Tau Ceti has no `CategoryTheory/FiberedCategory/` directory and no many-sorted signature.
- Cross-roadmap citations resolved: FunctorOfPoints 1.1, 1.2 (main); BicategoriesOfRelations 4.1, 4.4 (open, a new roadmap; both state what 5.3 cites); DoubleCategoricalQuantification (open, consumer; every section of this roadmap it cites exists).
- Dependency check: `depcheck: 52 roadmaps, 231 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder. The worker's automatic checks all passed.
- Elaboration of `Suggested.lean`: succeeds; seven `sorry` warnings (lines 175, 351, 361, 373, 388, 393, 411), all theorems, nothing else. Elaborated types compared with the README for all 52 declarations: every theorem and class carries `[p.IsFibered]`, the chosen products of the fibres and of the base where its statement uses them; `IsPreorderFibration` alone omits `[p.IsFibered]`, which its definition does not need; nothing changed.
- One-tactic probe: none of the seven sorried theorems closes by `infer_instance`, `simp`, `rfl`, `constructor <;> simp_all` or an anonymous constructor. 2.3 and 2.5 are proved in the file from Mathlib, as its docstring and the README say.
- Downstream use: recognition theorem 4.2 (3), as DoubleCategoricalQuantification applies it, 10 clauses: preorder fibration → 0.3; chosen finite products on `B₁ × B₂` → 4.2; fibred finite products → 1.1; coproducts along every map → 2.1; Frobenius → 2.4; Beck–Chevalley for pullback squares → 2.2; distributive fibred coproducts → 1.2; fibred exponentials → 1.3; products along every map → 2.1; first-order fibration → 4.1. Stated in Lean (C01 on two of the clauses).
- Downstream use: soundness 6.5, 5 clauses: signature → 6.1; derivable sequent → 6.2; structure and `⟦−⟧` → 6.3; the three classes → 4.1; "holds" → 6.3. Not in Lean; the docstring's reason (a derivability relation with substitution and a recursive interpretation) stands. Downstream use: Lawvere 3.3, 4 clauses: regular fibration → 4.1; equality predicate → 3.1 (as `Eq_{𝟙, J} ⊤`, reindexed); simple coproduct → 2.6; adjunction → 2.1. Stated in Lean.

Overlap check: read DoubleCategoricalQuantification, BicategoriesOfRelations, DoubleCategoriesOfRelations, Equipments, CartesianDoubleCategories, SequentCalculusAndCutElimination, MatesDoubleCategories and FunctorOfPoints. Reindexing functors, their coherence and the pseudofunctor of fibres: owner FunctorOfPoints 1.1–1.2, cited here. The Beck–Chevalley equality for `Subobject.exists` and `Regular (Type u)`: owner BicategoriesOfRelations 4.1, 4.4, cited here. Nothing else shared: no other roadmap, open or on main, states regular, coherent or first-order fibrations, coherent or Heyting categories, or a `CartesianMonoidalCategory` instance on a product category.

Source independence: 0 passages compared with 0 sources (no cited text could be read legally); largest share Jacobs 1999, 38 of 44 locators; contents not opened. By the README's own locators the layers do not follow a run of its sections (Layer 0 ↔ §§1.3–1.5, 1.7, 1.10; Layer 1 ↔ §§1.8, 9.2, 4.2; Layer 5 ↔ §§1.1, 1.2, 1.10, 4.4, 4.5; Layer 6 ↔ §§4.1–4.3, after §4.2 in Layer 4), and the order of Layers 1–4 is forced by the Needs lines of 2.4, 3.1 and 4.1.

Research link: the classes of 4.1 and soundness (6.5) are the fibred semantics of predicate logic of Jacobs 1999 after Lawvere 1969, 1970; Lambert (arXiv:2608.00913) proves that double categories of relations are regular, coherent and first-order fibrations in the sense of Jacobs's Definition 4.2.1. Rests on the README and that preprint.

## Not verifiable

- Jacobs, *Categorical Logic and Type Theory* (1999): all 38 locators, including every sampled target; the DOI belongs to a paywalled publisher and no other legal copy was found.
- Lawvere, *Equality in hyperdoctrines* (1970): 5 locators (2.4, 2.5, 3.2, 3.3, 5.2); the publisher's landing page refused access (HTTP 403).
- Lawvere, *Adjointness in foundations* (reprint): background reference only; the reprint's host is in no licence class of the sources service.
- Gran 2021: cited only as the reference of Mathlib's `Regular`; the text was not read.

## Source issues

- none

## For the human reviewers

- Not tested: Jacobs 1999 carries 38 of 44 locators and could not be read legally; wording and arrangement were not compared with it. The description says item numbers after Definition 4.2.1 were not checked by the author either.
- Licence: the folder has no source manifest; Jacobs 1999 and Lawvere 1970 are behind paywalls, and the reprint of Lawvere 1969 is on a journal host the sources service does not classify.
- Scope: the subject is categorical logic (fibrations for first-order logic); the README's sources are a 1999 monograph and papers of 1969–1970, and its one named consumer is an open roadmap by the same author.
