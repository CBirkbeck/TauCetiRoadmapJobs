# Review of TannakianCategories (pull request #6890 at 4fc3cfb)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 256 changed lines since `65685a0`. The new Layer 6 was read in full against the pinned Tau Ceti, the roadmaps on main and EGNO; its mathematics is sound (every Check was recomputed), but two of its three sections plan as construction targets what already exists: §6.1 restates the point-representation/comodule equivalence that the pinned Tau Ceti proves and ReductiveGroups Layer 1 owns, and §6.2 restates the pinned finite-stage descent over a directed colimit of coalgebras and the jet groups of JetSchemesAndArcSpaces. Two findings, three small corrections and two format notes; nothing is left for a human to decide beyond the final approval.

## R01 (P2) — §6.1 plans the rational-representation/comodule dictionary as a construction, but the pinned Tau Ceti already proves it and ReductiveGroups Layer 1 owns what remains

An implementer who follows §6.1 builds a second category of natural point actions and a second equivalence with comodules. At the pin, `TauCeti.PointRepresentationCat R H` is exactly the category §6.1 describes (a module with a natural action of every group of algebra-valued points on its scalar extensions), and `TauCeti.pointRepresentationCategoryEquivalence : PointRepresentationCat R H ≌ ComoduleCat R H` is the equivalence, over any commutative ring and with no finiteness or flatness hypothesis; `TauCeti.fgPointRepresentationCategoryEquivalence` is the finite restriction (all three in `TauCeti/Algebra/AlgebraicGroup/Representation/Comodule/Equivalence.lean`; I elaborated `#check` on them against the pin). `Comodule/Monoidal.lean` in the same directory makes the finite equivalence symmetric monoidal and the finite category rigid over a field, `Comodule/TensorProduct.lean` has the diagonal action (`HopfAlgebra.PointRepresentation.ofComodule_tensor`) and `Comodule/Dual.lean` the contragredient formula. The comparison of unit, tensor and dual on arbitrary and on finite-dimensional objects, with morphisms tested on every algebra and not on `k`-points, is the first item of ReductiveGroups Layer 1, and this README's own scope bullet "Known affine group schemes over a field" already gives the dictionary to ReductiveGroups and Tau Ceti. The new supplier paragraph says the comparison in `Tannaka/GroupFunctor.lean` "does not itself supply the all-object rational-action dictionary": true of that file, but the dictionary is in the neighbouring directory. In `Suggested.lean`, `RationalRep` is an alias of `TauCeti.ComoduleCat`, while the README defines a rational representation as a natural action; with that alias the equivalence of §6.1 has the same category on both sides and cannot be stated.

The smallest change: in §6.1 cite the pinned declarations and ReductiveGroups Layer 1 for the category, the equivalence, its finite restriction and the tensor, unit and dual formulas, and keep as targets only what neither has. I found at the pin no monoidal structure on all of `ComoduleCat` and no monoidal form of the all-object equivalence, and no statement that a finite-dimensional representation of `𝔾_a` in characteristic zero is `exp(tN)`; those, and the `ℚ(i)` negative Check, can stay. Remove the two aliases `RationalRep` and `FiniteRationalRep`, or let them name `TauCeti.PointRepresentationCat` and `TauCeti.FGPointRepresentationCat`. Note that the pin writes the action on `A ⊗ V`, the README on `V ⊗ A`.

## R02 (P2) — §6.2 restates the pinned finite-stage descent and Hopf colimit, and re-plans the jet groups that JetSchemesAndArcSpaces owns

The first two paragraphs of §6.2 ask for the Hopf structure on a directed colimit and for descent of finite-dimensional comodules and their morphisms to a stage. Both are at the pin: `DirectLimit.instHopfAlgebra` (`TauCeti/Algebra/HopfAlgebra/DirectLimit.lean`) is the Hopf algebra on the colimit, and `TauCeti/Algebra/Coalgebra/Comodule/DirectLimit.lean` proves, for transition maps that need not be injective, that a finitely presented comodule over the colimit descends to a stage (`TauCeti.Comodule.exists_comoduleFactor_ofCoalgHom`), that two descents agree at a later stage (`exists_lTensor_comp_coact_eq_of_factor`) and that a morphism descends (`Hom.exists_map_lTensor_comp_coact_eq`). The supplier paragraph nevertheless lists the "finite-stage descent theorem" as not supplied. The third paragraph constructs the jet group functor, its finite-presentation coordinate model with the coefficients of the relations, the truncations, the constant-jet map, the limit `A ↦ G(A[[t]])` and lifting under formal smoothness. On main these are JetSchemesAndArcSpaces §1.1 (the jet algebra, its universal property and presentation), §1.4 (truncations and constant jets), §1.5 (the arc algebra as the directed colimit, with points in `T⟦u⟧`), §3.2 (formal smoothness of the truncations) and §§5.1–5.2 (jet group schemes, and exactness of truncation on points for smooth `G`). Two roadmaps would own one object.

The smallest change: cite the pinned declarations for the colimit and the descent, and JetSchemesAndArcSpaces §§1.1, 1.4, 1.5, 3.2, 5.1 and 5.2 for the jet groups (neither it nor its suppliers cite this roadmap, so no cycle arises), list both under the supplier contracts, and keep as targets what is new here: `G_H(A) ≅ lim G_{H_i}(A)`, the equivalence of the stage-wise comparison category with finite `H`-comodules, full faithfulness of corestriction along injective transitions, and the application to `G(A[[t]])`. The `α₂` Check is correct and can stay.

## C01 — The descent statement of §6.2 needs a nonempty index set

"For a small directed preorder" (first sentence of §6.2) admits the empty preorder in Mathlib's sense of directed. Then `H = k`, `G_H` is trivial, a one-dimensional vector space is a finite-dimensional rational representation, and there is no stage for it to descend to. The pinned descent theorem carries `[Nonempty ι]` for this reason. Say "nonempty directed preorder".

## C02 — The four new declarations of `Suggested.lean` state no theorem, though a statement of §6.3 can be written with them

The file gains two aliases and the pair `finiteLocalSystemProperty`, `FiniteLocalSystems`, with no statement that uses them, and its module docstring still lists only the earlier headlines. The definitions of §6.3 do make a statement writable at the pins. This elaborates on a copy of the file:

```lean
open TopologicalSpace in
theorem stalk_faithful (X : TopCat.{u}) [ConnectedSpace X] (x : X) (k : Type u) [Field k] :
    ((finiteLocalSystemProperty (Opens X) (Opens.grothendieckTopology X) k).ι ⋙
      sheafToPresheaf _ _ ⋙ TopCat.Presheaf.stalkFunctor (ModuleCat.{u} k) x).Faithful := sorry
```

Would you either state the stalk theorem of §6.3 (faithfulness on a connected space is the clause that the two-point Check shows can fail) and name it in the docstring, or leave the definitions to the README? The definition is also stated for an arbitrary site, while §6.3 is about a topological space; a clause in its docstring saying which site is meant would match the two.

## C03 — EGNO Examples 2.3.5 and 2.3.13 name the categories; they do not state the theorems of Layer 6

Example 2.3.5 (p. 27) says that the algebraic representations of an affine (pro)algebraic group form monoidal categories, and its footnote gives `G(k[[t]])` as a proalgebraic group; Example 2.3.13 (p. 29) lists locally constant sheaves of finite-dimensional vector spaces among monoidal categories. Neither states the comodule dictionary, the descent to a stage, or the stalk functor, so the targets of §§6.1–6.3 carry no locator for what they assert. For §6.3 the statement is EGNO Example 5.1.4 (p. 91): on a connected space the fibre at a point is a fiber functor; cite it at the stalk paragraph. For §§6.1–6.2 the citations of R01 and R02 supply the statements; the pinned files name their own sources.

## N01 — The overview and the guide to the layers stop at Layer 5

The guide ends "Layer 5 treats first-order deformations", so a reader of the opening does not learn that Layer 6 exists. One sentence there would do.

## N02 — Layer 6 writes its Checks and several sentences in another voice than Layers 0–5

The label is `Checks:` where the earlier layers write `**Checks.**` with bullets, and sentences such as "Specify … as actual equations, not empty predicates" and "Keep this eventual-stage claim separate" address an implementer instead of stating a target.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §6.1 dictionary, action `ρ_A(g)(v⊗a)=Σv₀⊗g(v₁)a` | trivial `H=k`; pin's formula | `H=k`: action trivial, category = vector spaces; pin has same formula on `A⊗V` | true, already at pin | R01 |
| §6.1 flip is a comodule map iff coordinate algebra commutative | `δ(v⊗w)` then flip vs flip then `δ` | `…⊗v₁w₁` vs `…⊗w₁v₁` | true | none |
| §6.1 Check `N²=0` | `ρ(s)ρ(t)` | `1+(s+t)N+stN² = 1+(s+t)N` | true | none |
| §6.1 Check over `ℚ(i)` | additive polynomial `ct` at `1`, `i` | `c=1`; `ci=−i` gives `c=−1` | contradiction, so not rational: true | none |
| §6.1 dual by transpose of `ρ(g⁻¹)` | `𝔾_m`, weight `n` | dual has weight `−n` | true; pin `Comodule/Dual.lean` | R01 |
| §6.2 descent to a stage | empty index; non-injective transitions | empty: `H=k`, no stage; non-injective: equations hold at a later stage | false for empty index; else true, at pin | C01, R02 |
| §6.2 injective transition gives fully faithful corestriction | `(1⊗φ)(δf−(f⊗1)δ)=0`, `φ` injective over a field | `1⊗φ` injective, so `f` is a comodule map | true | none |
| §6.2 Check `α₂` over `𝔽₂`, lifts | `(t+at²)²` in `𝔽₂[t]/t³` | `t² ≠ 0` for `a=0,1` | no lift: true | none |
| §6.2 Check `α₂`, coordinates | `H₁=𝔽₂[x₀,x₁]/(x₀²)`, `H₂=𝔽₂[x₀,x₁,x₂]/(x₀²,x₁²)` | `x₁² ≠ 0` in `H₁`, maps to `0` | not injective: true | none |
| §6.2 jet groups | JetSchemesAndArcSpaces §§1.1, 1.4, 1.5, 3.2, 5.1, 5.2 | same functor `G(A[t]/t^{n+1})`, same presentation, same limit | duplicate | R02 |
| §6.3 kernel and cokernel closure on any space | map of constant sheaves `kⁿ→kᵐ` | a locally constant matrix, constant near each point | true; pin needs Noetherian (kernel), slice colimits (cokernel) as the README says | none |
| §6.3 one stalk faithful, `End(𝟙)=k` on connected nonempty `X` | zero locus of `f` | open and closed, so all of `X`; `End(𝟙)` = locally constant functions = `k` | true | none |
| §6.3 Check two points | `X={a,b}` discrete | objects `(V_a,V_b)`; map `(0,f)` has zero stalk at `a`; `𝟙=(k,0)⊕(0,k)` | true | none |
| §6.3 Check circle over `ℚ` | monodromy `λ`; `[[1,1],[0,1]]` | rank one, pairwise non-isomorphic for distinct `λ`; unipotent block not diagonalisable | infinitely many simples, nonsplit extension: true | none |
| `finiteLocalSystemProperty`, `FiniteLocalSystems` | `#check`; scratch theorem above | real bodies; binders `C J k` and the sheafification instance all kept | elaborate; no theorem uses them | C02 |
| `RationalRep`, `FiniteRationalRep` | `rfl` against `TauCeti.ComoduleCat` | closes by `rfl` | alias of the comodule side | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§6.1–6.3 | no other roadmap (own §1.1, Tau Ceti, Mathlib) | – | – | the owners that should be cited are in R01 and R02 |
| Scope and ownership, "Known affine group schemes" (affected, untouched) | ReductiveGroups Layers 0–1 and 3 | yes, on main | yes: Layer 1 owns the dictionary | contradicted by new §6.1 (R01) |

- Source locators checked against the text: 3 (EGNO Examples 2.3.5, 2.3.13, 5.1.4; EGNO lines 1742, 1841–1856, 4771) and Stacks Project Section 59.64 (title and Lemma 59.64.6).
- Library declarations opened at the pin: 14 (`PointRepresentationCat`, the two category equivalences, the finite monoidal, symmetric and rigid instances, `ofComodule_tensor`, `DirectLimit.instHopfAlgebra`, the three descent theorems, `Sheaf.IsLocallyConstantIn`, `constantSheafTensorIso`, `IsLocallyConstantIn.tensor`, `.kernel`, `.cokernel`, `ComoduleCat` abelian under flatness).
- Cross-roadmap sections resolved on main: ReductiveGroups Layer 1 and §1.1; JetSchemesAndArcSpaces §§1.1, 1.4, 1.5, 3.2, 5.1, 5.2; NonsymmetricTannakaReconstruction Layer 0.
- Record: the README at the merge base has 6 layers and 22 numbered sections; the head keeps all of them and adds Layer 6. Nothing removed or renumbered; no change outside the folder.
- Dependency check: `depcheck: 43 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the targeted build passes. Scratch elaboration of a copy with the `#check`s and the stalk theorem: `sorry` the only warning. The Tau Ceti pin is `f98bd9c`, as the description says.
- Downstream use: not repeated (a review of the change); the statements the roadmap exists for are untouched.
- Overlap check: read NonsymmetricTannakaReconstruction, TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories, HopfBraidingAndDoubles; nothing shared with Layer 6. Shared objects found by object search: the point-representation/comodule dictionary (owner ReductiveGroups Layer 1 and Tau Ceti), jet groups (owner JetSchemesAndArcSpaces). TannakaDualityForStacks and DeligneInterpolationCategories are open pull requests whose files were not available: ownership against them was not checked.

Source independence: changed passages only; 6 passages compared with 1 source (EGNO), none shared; largest share of the new locators EGNO, 2 of 4; arrangement not compared (one layer added, of the roadmap's own shape).

Research link: The roadmap is the general Tannakian theory of Deligne, *Catégories tannakiennes* (1990) and Deligne–Milne (1982), with Deligne's and Coulembier–Etingof–Ostrik's (2023) internal characterisations; Layer 6 adds the standard examples of EGNO (2015), Examples 2.3.5, 2.3.13 and 5.1.4. Rests on the README's summary and references and on EGNO as read.

Scope: mainstream mathematics — the added section states textbook examples: Etingof–Gelaki–Nikshych–Ostrik, *Tensor Categories*, American Mathematical Society, 2015 (publisher verified from the authors' final version, which carries the AMS notice), Examples 2.3.5, 2.3.13, 5.1.4. No source is the pull request author's own.

## Not verifiable

- SGA 4, Exposé IX, §2 (cited beside the Stacks Project for locally constant sheaves): not opened; the Stacks Project section was read instead.

## Source issues

- **Error** in EGNO at Example 5.1.4, p. 91: the source says that for a Hausdorff space the fibre functor on local systems is identified with the forgetful functor on representations of the fundamental group; it should be assumed that the space is locally path-connected and semilocally simply connected; affects nothing.

## For the human reviewers

- none
