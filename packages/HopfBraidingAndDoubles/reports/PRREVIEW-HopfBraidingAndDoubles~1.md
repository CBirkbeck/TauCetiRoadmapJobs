# Review of HopfBraidingAndDoubles (pull request #4747 at a0ecaf0)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings. The ribbon dictionary of 2.2 is stated for "a ribbon structure on all modules", which does not exist because the category of all modules is never rigid; the Yetter–Drinfeld comparison of 3.2 cites a supplier section that only has the bicharacter-graded case; 2.1 and 0.1 plan constructions that QuantumGroups §8.5, HopfologicalAlgebra §2.1 and the pinned Tau Ceti already have; and the folder has no `Suggested.lean` although several headline statements elaborate at the pins. There are five small corrections and three format notes, none blocking. The conventions (R-matrix, Drinfeld element, `v⁻¹` twist, centre inversion and `(R_E)₂₁⁻¹`) were recomputed and agree with EGNO and its corrections list; nothing in the mathematics is left for a human to decide.

## R01 (P2) — 2.2 asks for the ribbon element of "a ribbon structure on all modules", but the category of all `H`-modules is never rigid, so there is no such structure to recover from.

An implementer cannot state this half of the dictionary: the README points to the existing `RibbonCategory` API ("Compare with existing `RibbonCategory` … do not redefine"), and `TauCeti.RibbonCategory` in `TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean` takes `[RigidCategory C] [BalancedCategory C]`, its one axiom being about `Xᘁ`. Already for `H = k`, `R = 1⊗1`, the category of all modules is all vector spaces, and an infinite-dimensional space has no dual (the forgetful functor to vector spaces is strong monoidal, so a dualizable module is finite-dimensional). EGNO Definition 8.10.1 likewise defines a ribbon structure only on a rigid category.

What the regular-module argument of 1.2 does give on all modules is the twist alone: a natural automorphism `θ` of the identity with `θ_{X⊗Y} = (θ_X⊗θ_Y) c_{Y,X} c_{X,Y}` is the action of a central unit `t = θ_H(1)` with `Δ(t) = (t⊗t)R₂₁R`, so `v = t⁻¹` satisfies the coproduct axiom; `S(v) = v` is not visible there. The smallest change: in 2.2, state the all-module dictionary as "balanced structures on all modules ↔ central units `v` with `Δ(v) = (v⊗v)(R₂₁R)⁻¹`", and state the ribbon dictionary (adding `S(v) = v` ↔ compatibility with duals) on `Rep_fd(H)` for finite-dimensional `H`, where the regular module is an object. For infinite-dimensional `H` keep only the forward direction on `Rep_fd(H)` (bijective antipode assumed), as 1.2 already does for braidings.

## R02 (P2) — The Yetter–Drinfeld comparison of 3.2 cites HopfologicalAlgebra §7.3, which constructs Yetter–Drinfeld modules only in the bicharacter-graded diagonal case, not over an arbitrary finite-dimensional Hopf algebra.

The target "compare with the Yetter–Drinfeld model of HopfologicalAlgebra" (3.2, line 169) and the contract "§7.3 supplies the Yetter–Drinfeld ambient" (line 228) cannot be written for a general `H`: HopfologicalAlgebra §7.3 is titled "The bicharacter-braided graded ambient, Nichols algebras and bosonization" and builds graded vector spaces over an abelian group with "Nichols algebras in the finite diagonal cases used here". The category 3.2 needs, left `H`-modules with a left `H`-coaction satisfying `δ(h·v) = h₁v₋₁S(h₃) ⊗ h₂·v₀` for any Hopf algebra (EGNO (7.48)), is planned in NonsymmetricTannakaReconstruction §5.4, whose scope section says "§5.4 here owns Yetter–Drinfeld modules over an arbitrary Hopf algebra … of which the diagonal case of §7.3 is an instance".

The smallest change: in 3.2 and in the supplier contracts, cite NonsymmetricTannakaReconstruction §5.4 for `YD(H)` and its braiding `c(v⊗w) = v₋₁·w ⊗ v₀` (it is already a supplier of this roadmap), and keep HopfologicalAlgebra §7.3 only for the diagonal instance. The sentence "This supplier does not depend on Layer 3 here" stays true.

## R03 (P2) — The pivotal structure of 2.1 and the comparisons of 0.1 are already stated by QuantumGroups §8.5 and HopfologicalAlgebra §2.1 and realised in the pinned Tau Ceti; they are planned again here instead of cited.

2.1 says "construct the associated pivotal structure. Include the naturality and monoidality comparisons". QuantumGroups §8.5 states exactly this for any group-like `g` with `S² = Ad(g)`: the double-dual trivialization `j_V(v)(φ) = φ(gv)`, its naturality and monoidality, bundled as a `TauCeti.PivotalCategory` on `TauCeti.FiniteHopfModuleCat k H`; the pin has `TauCeti.FiniteHopfModuleCat.unitEvalNatIso` and `unitEvalNatIso_isMonoidal` in `TauCeti/Algebra/Category/FiniteHopfModuleCat/Pivotal.lean`. With `g = u v⁻¹` the convention matches (`S²(h) = uhu⁻¹ = ghg⁻¹`). What is new in 2.1 is only that `g = u v⁻¹` is group-like and implements `S²`, and that the resulting pivotal structure agrees with the Drinfeld isomorphism composed with the twist.

Likewise 0.1 asks to "supply the comparison with the ordinary finite-dimensional subcategory of `ModuleCat H`", the forgetful functor and the restriction of the all-module tensor structure. `TauCeti.FiniteHopfModuleCat` is by definition that full subcategory (`TauCeti/Algebra/Category/FiniteHopfModuleCat/Basic.lean`), `forgetToFiniteModule` and the monoidal `forgetToModule` are at the pin, and HopfologicalAlgebra §2.1 states that the inclusion into all modules is a fully faithful monoidal functor. The smallest change: in 2.1 consume QuantumGroups §8.5 for the pivotal structure of a group-like and state only the two new facts; in 0.1 keep what is not yet stated anywhere (exactness and `k`-linearity of the forgetful functor, compatibility of the inclusion with both duals) and cite the rest; add these declarations to the QuantumGroups and Tau Ceti contracts.

## R04 (P2) — The folder has no `Suggested.lean`, although headline statements of Layers 1 and 2 are statable against the pinned Mathlib with two short definitions.

Without the file the roadmap has no acceptance test and nothing fixes the conventions formally. The following elaborates at the pins with `sorry` as the only warning (the R-matrix of the Conventions, the Drinfeld element, and the first theorem of 2.1):

```lean
import Mathlib
open scoped TensorProduct
open Algebra.TensorProduct in
structure RMat (k H : Type*) [Field k] [Ring H] [HopfAlgebra k H] where
  R : (H ⊗[k] H)ˣ
  twist : ∀ h : H, Algebra.TensorProduct.comm k H H (Bialgebra.comulAlgHom k H h) * R = R * Bialgebra.comulAlgHom k H h
  comul_left : map (Bialgebra.comulAlgHom k H) (AlgHom.id k H) (R : H ⊗[k] H) = map (includeLeft : H →ₐ[k] H ⊗[k] H) (AlgHom.id k H) (R : H ⊗[k] H) * map (includeRight : H →ₐ[k] H ⊗[k] H) (AlgHom.id k H) (R : H ⊗[k] H)
  comul_right : map (AlgHom.id k H) (Bialgebra.comulAlgHom k H) (R : H ⊗[k] H) = map (AlgHom.id k H) (includeRight : H →ₐ[k] H ⊗[k] H) (R : H ⊗[k] H) * map (AlgHom.id k H) (includeLeft : H →ₐ[k] H ⊗[k] H) (R : H ⊗[k] H)
noncomputable def RMat.u {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H] (r : RMat k H) : H :=
  LinearMap.mul' k H (TensorProduct.map (HopfAlgebra.antipode k) LinearMap.id (TensorProduct.comm k H H (r.R : H ⊗[k] H)))
theorem RMat.antipode_sq {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H] (r : RMat k H) :
    IsUnit r.u ∧ ∀ h : H, HopfAlgebra.antipode k (HopfAlgebra.antipode k h) * r.u = r.u * h := by sorry
```

The smallest change: add `Suggested.lean` with the headline theorems that are statable (at least `S²(h) = u h u⁻¹` with invertibility of `u`, and, for finite-dimensional `H`, the bijection between R-matrices and braidings of `TauCeti.FiniteHopfModuleCat k H`), and name in its module docstring those that are not, with the missing carrier: the double `D(H)` and the braided equivalence with the centre (the construction of `D(H)` is itself a target of 3.1), and the all-module dictionaries if the monoidal structure on all modules is not at the pin.

## C01 — 1.3 does not say that passing from the supplier's right comodules to left comodules replaces `r` by `r∘flip` on `H^cop`, and on a cocommutative `H` the two formulas give different braidings for the same `r`.

The formula of 1.3, `x⊗y ↦ R(y₋₁,x₋₁) y₀⊗x₀`, is colinear and satisfies both hexagons with the axioms of NonsymmetricTannakaReconstruction's Conventions (I checked all three), but that supplier's braiding on right comodules is `m⊗n ↦ r(m₁,n₁) n₀⊗m₀`. For `H = k[ℤ]`, `r = χ` a bicharacter, `x` of degree `i`, `y` of degree `j`, left and right comodules are the same graded spaces; 1.3 gives `χ(j,i) y⊗x` and the supplier gives `χ(i,j) y⊗x`. The comparison is: left `H`-comodules are right `H^cop`-comodules, and `r∘flip` is coquasitriangular on `H^cop`. State this in 1.3 where it says "Supply the left/right coaction comparison". Note also that the finite-dual dictionary needs no adapter on the right-comodule side: a left `H`-module is a right `H*`-comodule, and the supplier's braiding with `r(f,g) = (f⊗g)(R)` is exactly `x⊗y ↦ Σ b_i y ⊗ a_i x`.

## C02 — In 1.1, "prove it is equivalent to symmetry of the resulting braiding" does not say which of the two braidings just constructed is meant.

The sentence follows "the braiding on all left modules, and its restriction to finite modules". On all modules (or on finite modules of a finite-dimensional `H`) evaluating `c_{H,H} c_{H,H}` at `1⊗1` gives `R₂₁R = 1`; on finite modules of an infinite-dimensional `H` only "triangular implies symmetric" follows from that argument, for the reason 1.2 gives. Say "of the braiding on all modules".

## C03 — Two EGNO locators do not point at what they are cited for.

In 1.1 (line 82), "§§8.3.1–8.3.4" names no sections: §8.3 has no subsections, and 8.3.1–8.3.4 are Definition 8.3.1, Remark 8.3.2, Definition 8.3.3 and Example 8.3.4. In 3.2 (line 174), Proposition 8.3.8 states the R-matrix of the double; bijectivity of the Drinfeld map is asserted without proof in the paragraph after it and set as Exercise 8.6.4(i). Cite those, so a reader does not look for a proof in the proposition.

## C04 — The Conventions attribute to the ribbon element two axioms that follow from the others and that the cited definition does not have.

EGNO Definition 8.11.1 asks for an invertible central `v` with `Δ(v) = (v⊗v)(R₂₁R)⁻¹` and `S(v) = v`. The Conventions add `ε(v) = 1` and `v² = uS(u)`. Both follow: applying `ε⊗id` to the coproduct identity gives `ε(v)v = v`; and `g = uv⁻¹` group-like gives `S(g) = g⁻¹`, that is `v⁻¹S(u) = vu⁻¹`. Either say that this is the Reshetikhin–Turaev form (as in Kassel) and that the two extra identities are consequences to prove, or drop them from the definition; as written an implementer would put redundant fields in the structure.

## C05 — The pull request's description lists corrections and source notes that concern other folders and does not say which open roadmaps this one needs.

"Corrections include … projective-weighted FP dimension, nondegenerate separable-Frobenius bases, pointed conjugation cochains, both TY module branches, and coherent product-dependent O4/PW data" and "Original TY/DPR journal PDFs were not retrieved" describe nothing in this folder. The text that would be right for this folder: it adds a new roadmap of 260 lines and no Lean file; its corrections are the centre-braiding inversion with `(R_E)₂₁⁻¹`, the `v⁻¹` twist and the left-comodule braiding; it depends on two roadmaps that are still open, TensorMoritaAndCentres (3.1) and NonsymmetricTannakaReconstruction (1.3, 3.1), and on QuantumGroups and HopfologicalAlgebra on main.

## N01 — In the Conventions (lines 34–35) `ε_{X,Z}` denotes the inverted half-braiding while `ε` is the counit three lines below; another letter would avoid the clash.

## N02 — No convention carries a computed witness; one that separates `v` from `v⁻¹` and `u` from `u⁻¹`·pivot would help.

A candidate: for `k[C₂]`, characteristic not two, with the R-matrix of EGNO Example 8.3.6, `u = Σ S(b_i)a_i = ½(1 + g + g − 1) = g`, and the ribbon elements are `v = 1` (pivot `g`, odd line of quantum dimension `−1`, trivial twist) and `v = g` (pivot `1`, dimension `+1`, twist `−1` on the odd line).

## N03 — In "Scope and ownership", "Those are named suppliers" names none; say HopfologicalAlgebra (Layers 1 and 7) and QuantumGroups §8.5.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: braiding `τ∘R`, R-matrix axioms | EGNO (8.8), Def 8.3.1; `H=k`, `R=1` | `σ∘c_{H,H}` is left multiplication by `R`; `c(1⊗1)=R₂₁` | agrees | none |
| 0.1 tensor and rigid categories | pin: `FiniteHopfModuleCat`, `forgetToFiniteModule`, monoidal `forgetToModule` | carrier is the full subcategory of `ModuleCat H`; forgetful functors exist | largely already stated | R03 |
| 0.2 pairings and opposites | EGNO Prop 7.14.3 | canonical element inverse `(S⊗id)R=(id⊗S⁻¹)R` in `H⊗H*cop` | locator supports | none |
| 1.1 reversed braiding | `(τR)⁻¹ = R⁻¹τ = τ(R₂₁)⁻¹` | reverse of `τ∘R` is `τ∘(R₂₁)⁻¹` | agrees with EGNO Remark 8.3.2 | none |
| 1.1 triangular iff symmetric | all modules vs finite modules | `c_{H,H}c_{H,H}(1⊗1)=R₂₁R`; regular module finite only if `dim H<∞` | true on all modules | C02 |
| 1.2 recovering `R` | regular module, `1⊗1` | `c_{H,H}(1⊗1)=Σ b_i⊗a_i=R₂₁`, flip gives `R` | sound | none |
| 1.3 left-comodule braiding | supplier axioms; `k[ℤ]`, degrees `i,j` | colinear: `r(y₁,x₁)y₂x₂=x₁y₁r(y₂,x₂)` is axiom 3; hexagons are axioms 1, 2; `χ(j,i)` vs supplier `χ(i,j)` | true; comparison needs `r∘flip`, `H^cop` | C01 |
| 1.3 finite-dual dictionary | `r(f,g)=(f⊗g)(R)` on right `H*`-comodules | `r(m₁,n₁)n₀⊗m₀ = Σ b_i n⊗a_i m` | agrees with `τ∘R` | C01 |
| 2.1 Drinfeld element | EGNO Prop 8.9.5 | `u=ΣS(b_i)a_i`, `S²(x)=uxu⁻¹`, `Δ(u)=(u⊗u)(R₂₁R)⁻¹` | agrees | none |
| 2.1 `g=uv⁻¹` group-like | `R₂₁R` commutes with `Δ(h)` | `Δ(u)Δ(v⁻¹)=(R₂₁R)⁻¹(u⊗u)(R₂₁R)(v⁻¹⊗v⁻¹)=uv⁻¹⊗uv⁻¹` | true; pivotal structure already in library | R03 |
| 2.2 twist is `v⁻¹` | balancing `θ_{X⊗Y}=(θ⊗θ)cc`; corrections to Prop 8.11.2 | twist element `t` has `Δ(t)=(t⊗t)R₂₁R`, so `t=v⁻¹`; QuantumGroupsAtRootsOfUnity uses `u⁻¹g` | agrees | none |
| 2.2 ribbon structure on all modules | `H=k`: all vector spaces | infinite-dimensional space has no dual; `RibbonCategory` needs `RigidCategory` | no carrier | R01 |
| Ribbon axioms | `ε⊗id` on `Δ(v)`; `S(g)=g⁻¹` | `ε(v)v=v`; `v²=uS(u)` | two axioms redundant | C04 |
| Centre conventions | Mathlib `HalfBraiding.β : X⊗U≅U⊗X`, `Center.braiding = X.2.β Y.1`; EGNO (7.40), (8.15) | EGNO `c_{Z,W}` = inverse of Mathlib half-braiding of `W` at `Z` = reverse Mathlib braiding | agrees | none |
| 3.1 `(R_E)₂₁⁻¹` | reverse-braiding formula of 1.1 | reversed braiding has R-matrix `(R_E)₂₁⁻¹` | consistent with 1.1 | none |
| 3.1 coordinate double | EGNO Def 7.14.5, (7.46), (7.47), Props 7.14.6–8 | relation and product at the cited numbers; `dim D(H)=(dim H)²` in 7.14.8(i) | locators exact | none |
| 3.2 braided equivalence, factorizability | `H=k`; `H=k[C₂]` any characteristic | `H=k`: `f↦f(1)` bijective; `C₂`: legs of `R₂₁R` are `{δ_h g}` and `{hδ_g}`, 4 independent each, rank 4 | true; locator imprecise; YD supplier wrong | R02, C03 |
| Worked example: `k^G` | EGNO Example 8.3.5 | `δ_g⊗δ_h=δ_{gh}≠δ_{hg}` | true | none |
| Worked example: `D(kG)` ribbon | `R=Σg⊗δ_g` | `u=Σδ_g g⁻¹`, `S(u)=u`, central; `v=u` satisfies all axioms; dimension `|G|²` | true (EGNO Example 8.11.3(ii)) | none |
| Worked example: cotriangular bicharacter | corrections to Example 8.3.22 | condition `R(a,b)R(b,a)=1` | true | none |
| Worked example: super R-matrix | `k[C₂]`, char ≠ 2 | `u=g`; `R₂₁R=1` | true | N02 |

Downstream use: `Rep_fd(D(H)) ≃ Z(Rep_fd(H))` braided with `D(H)` factorizable, 7 clauses: finite-dimensional Hopf algebra → Mathlib `HopfAlgebra`, `Module.Finite`; `Rep_fd(H)` → `TauCeti.FiniteHopfModuleCat` (QuantumGroups §8.5); centre and its braiding → Mathlib `CategoryTheory.Center`; `D(H)` → 3.1 with TensorMoritaAndCentres §3.1 and NonsymmetricTannakaReconstruction §§1.3, 2.1–2.4; `H*cop` → `TauCeti.ConvolutionDual.instHopfAlgebra` and 0.2; R-matrix and Drinfeld map → Conventions, 1.1; Yetter–Drinfeld comparison → no provider at the cited section (R02).
Downstream use: R-matrices ↔ braidings of all `H`-modules, 3 clauses: monoidal category of all modules → HopfologicalAlgebra §2.1; R-matrix → 1.1; inverse constructions → 1.2.
Downstream use: ribbon elements ↔ ribbon structures, 3 clauses: ribbon element → Conventions; `RibbonCategory` on `Rep_fd(H)` → Tau Ceti with QuantumGroups §8.5 rigidity; "ribbon structure on all modules" → no provider (R01).

- Source locators checked against the text: 17 in EGNO (§§5.2–5.3, (7.40), Def 7.14.1, Prop 7.14.3, Def 7.14.5, (7.46), (7.47), Props 7.14.6–8, (7.48), Def 8.3.1–Example 8.3.6, Prop 8.3.8, Def 8.3.19–Example 8.3.22, Prop 8.5.1, Exercise 8.6.4, Prop 8.9.5, Def 8.10.1, Def 8.11.1, Prop 8.11.2, Example 8.11.3) and 5 entries of the authors' corrections list (dated November 8, 2026, as the References say).
- Library declarations opened at the pin: Mathlib `CategoryTheory/Monoidal/Center.lean` (`HalfBraiding`, `Center.braiding`); Tau Ceti `Algebra/HopfAlgebra/FiniteDual/Basic.lean` (`TauCeti.ConvolutionDual.instHopfAlgebra`), `Algebra/Category/FiniteHopfModuleCat/{Basic,Monoidal,Rigid,Pivotal}.lean`, `CategoryTheory/Monoidal/Braided/{Ribbon,Balanced}.lean`, `CategoryTheory/Monoidal/Rigid/Drinfeld.lean`. No quasitriangular structure, R-matrix of a Hopf algebra, Drinfeld double or Yetter–Drinfeld module in either library.
- Cross-roadmap citations resolved: QuantumGroups Q8 item 5 (§8.5) on main; HopfologicalAlgebra Layers 1, 2, 3 and §7.3 on main; TensorMoritaAndCentres §3.1 and NonsymmetricTannakaReconstruction §§1.3, 2.1–2.4, Layer 3 at their open heads; consumers QuasiHopfAlgebrasAndTwists and GenericQuantumGroupTensorCategories cite Layers 1 and 2 here consistently.
- Dependency check: `depcheck: 47 roadmaps, 201 edges, 0 problem(s)`; no UPWARD or CYCLE line. The two open suppliers add new roadmap folders.
- Automatic checks: one failed (the folder has no `Suggested.lean`), real, raised as R04. No change outside the roadmap folder.
- Elaboration: there is no Lean file to elaborate; the statement quoted in R04 elaborates with `sorry` as its only warning. The one-tactic probe and the signature comparison do not apply.
- Overlap check: read QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, NonsymmetricTannakaReconstruction, BraidedFusionAndModularData, TensorFibreFunctorsAndReconstruction, QuantumGroupsAtRootsOfUnity, PivotalSpherical, PresentationsOfMonoidalCategories, OcneanuRigidity; shared objects: the pivotal structure of a group-like element (owner QuantumGroups §8.5, R03), Yetter–Drinfeld modules over an arbitrary Hopf algebra (owner NonsymmetricTannakaReconstruction §5.4, R02), coquasitriangular structures (owner NonsymmetricTannakaReconstruction Layer 3, cited). Ordinary R-matrices, ribbon elements and the double have no other owner.
- Source independence: 12 passages compared with 2 sources (EGNO and its corrections list), none shared beyond formulas; largest share EGNO, 11 of 15 bracketed citations; contents compared with EGNO: independent (Layer 0 ↔ §§5.2–5.3, Layer 1 ↔ §8.3, Layer 2 ↔ §§8.9–8.11, Layer 3 ↔ §§7.14–7.15, not in the source's order; Layer 3 after Layer 1 is forced by its use of 1.2). The five worked examples are those of EGNO Examples 8.3.4–8.3.6, 8.3.22 and 8.11.3(ii), restated with the corrections. Kassel could not be read.
- Research link: Drinfeld's quasitriangular Hopf algebras and quantum double and the Drinfeld–Reshetikhin factorizability map, as presented in Etingof–Gelaki–Nikshych–Ostrik 2015, §§7.14, 8.3, 8.11; used by the open roadmaps on quasi-Hopf twists and generic quantum-group tensor categories. Rests on the EGNO text and the README's overview.

## Not verifiable

- Kassel, *Quantum Groups* (Chapters VIII, IX, XIV): no legal copy found (publisher's page is paywalled); the four citations are by chapter only and were not checked.
- Whether the monoidal structure on all `H`-modules (HopfologicalAlgebra §2.1) is already at the pinned Tau Ceti was not established; R04 leaves the choice to the module docstring.

## Source issues

- **Error** in EGNO at the paragraph after Example 8.3.20, p. 201: the source says the comodule braiding is the R-form applied to the two coactions, with no transposition; it should be `x⊗y ↦ R(y₋₁,x₋₁) y₀⊗x₀`; affects a stated result; corrected in print at the authors' corrections list (November 8, 2026), entry for p. 201.
- **Error** in EGNO at Example 8.3.22, p. 201: the source says a symmetric bicharacter gives a cotriangular structure; it should be that cotriangularity holds exactly when `R(a,b)R(b,a) = 1` for all `a, b`; affects a stated result; corrected in print at the authors' corrections list, entry for p. 201.
- **Error** in EGNO at Proposition 8.11.2, p. 221: the source says the balancing transformation is the action of `v`; it should be the action of `v⁻¹`, given Definition 8.11.1 and axiom (8.32); affects a stated result; corrected in print at the authors' corrections list, entry for p. 221.
- **Error** in EGNO at Example 8.10.2, p. 216: the source says the twist on representations of the double of a finite group is `u`; it should be `u⁻¹` for axiom (8.32); affects a stated result; corrected in print at the authors' corrections list, entry for p. 216.

## For the human reviewers

- **Licence.** Two conventions (1.3 and 2.2) rest on the authors' corrections list for EGNO, an unpublished document on an author's page dated November 8, 2026; I read it there and recomputed both corrections independently.
- **Scope.** The description states that drafting and three author-side review passes were assisted by an AI tool and that this is "not … a claim that the owner read every line".
- **Not tested.** Kassel's text (4 of 15 citations) was not read; EGNO, the source with the largest share, was.
