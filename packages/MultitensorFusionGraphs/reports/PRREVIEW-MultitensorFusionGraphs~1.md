# Review of MultitensorFusionGraphs (pull request #7893 at c287ac6)
**Verdict:** needs changes

**Summary.** I recomputed every statement and Check of the nine sections, and all of them hold. The textbook locators (Etingof–Gelaki–Nikshych–Ostrik, *Tensor categories*) say what is claimed at the pages given. Two findings block. First, the matching and finiteness-at-different-roots parts of the second main theorem can be stated at the pins but are missing from `Suggested.lean`, and its docstring does not say why. Second, the unit decomposition and the component rules of §§1.1–1.2 are also planned by the open revision of FiniteTensorAndExactModuleCategories (§0.6), so they have two owners. There are five small corrections and two format notes; nothing is left for a human beyond the final approval.

## R01 (P2) — The matching and the finiteness-at-different-roots parts of the second main theorem can be stated at the pins but are missing from `Suggested.lean`

The Summary's second main theorem has four parts. `Suggested.lean` states only the path count (`card_path_eq_finrank`), and only for an arbitrary object and vertex. So the acceptance test checks neither of the two Layer 3 statements that are this roadmap's own. PrincipalGraphPathCalculus §2.2 relies on both: the odd-vertex matching and "`V_+` is finite exactly when `V_−` is". The module docstring does not name either of them as not statable.

Both can be written against the pins. They need only the library's tensor power (module `TauCeti.CategoryTheory.Monoidal.TensorPow.Basic`) and a set-valued definition with a real body. The following elaborates after the file's last declaration:

```lean
def reach (z : C) (x : SimpleClasses C) : Set (SimpleClasses C) :=
  {y | ∃ n, Module.finrank k (x.repr ⊗ TauCeti.tensorPow z n ⟶ y.repr) ≠ 0}

theorem finite_reach_iff [RigidCategory C] (z : C) (hz : Nonempty (z ≅ zᘁ))
    (i j : SimpleClasses C) (hi : simpleMultiplicities (𝟙_ C) i ≠ 0)
    (hj : simpleMultiplicities (𝟙_ C) j ≠ 0)
    (hm : ∃ m, ¬ Limits.IsZero (i.repr ⊗ TauCeti.tensorPow z m ⊗ j.repr)) :
    (reach k z i).Finite ↔ (reach k z j).Finite := sorry
```

The matching can be stated the same way, as equal path counts, and that statement also elaborates. Take `y` with `¬ IsZero (i.repr ⊗ y.repr)` and `¬ IsZero (y.repr ⊗ j.repr)`, so that its source is i and its target is j. Then for every n, `finrank k (i.repr ⊗ tensorPow z n ⟶ y.repr) = finrank k (j.repr ⊗ tensorPow z n ⟶ y.dual.repr)`. Both sides equal `[1_i z^n 1_j : y]`, by the duality of 1.3 and the route of 3.3.

The smallest repair is to add these two theorems, with `V(z, x)` as a definition like `reach`, to the Layer 3 part of `Suggested.lean`. Alternatively, if one of them is held to be not statable, name it in the module docstring together with the carrier it lacks.

## R02 (P2) — The unit decomposition and the component rules of §§1.1–1.2 have a second owner in an open pull request

If both pull requests merge, the same theorems are planned in two roadmaps, and two formalisations of them will be written. The open pull request #6418 (another author) revises FiniteTensorAndExactModuleCategories. It adds a section 0.6, "Units, multitensor blocks and unit extensions", at lines 227–229 of that roadmap's README at its head.

- **The unit decomposition.** Section 0.6 states it for every locally finite k-linear abelian rigid monoidal category with bilinear tensor product: the unit is a sum of pairwise non-isomorphic simples `𝟙_i`, with `𝟙_i𝟙_j = 0` and `𝟙_i𝟙_i ≅ 𝟙_i`. This is the first paragraph of §1.1 here. Its setting contains this roadmap's whole setting: a semisimple category with finite-dimensional Hom spaces is locally finite, whatever the number of simple classes.
- **The blocks.** For finite multitensor categories, §0.6 constructs the blocks `C_ij`, the products `C_ij ⊗ C_jl → C_il`, the duality `C_ij ↔ C_ji` and the unit `𝟙_i` of `C_ii`. It also proves that matched products of nonzero objects are nonzero. These are the bullets of §1.1 and the first bullet of §1.2, in the multifusion case.
- **The based ring.** The same pull request's new roadmap BasedRingsAndFusionGradings, §0.2 (line 30 of its README), identifies the Grothendieck ring of a split semisimple rigid category with its based-ring data of finite rank. This is the second statement of 2.3 at finite rank.

The description says that §§1.1–1.2 work in a setting "which that finite setting does not cover", and that "Neither pull request needs the other". For the unit decomposition, the first of these is not so.

The smallest repair is to settle one owner with the author of #6418 and say in the description which roadmap it is. This roadmap cannot cite a revision that is not on main, so one workable division would be this: §§1.1–1.2 own the semisimple statements for any number of simple classes, and the revision cites them for that case; nothing in this folder then changes. If that revision merges first instead, the unit decomposition of §1.1 would become a citation of FiniteTensorAndExactModuleCategories §0.6. In either case, the two quoted sentences of the description should be replaced by the decision.

## C01 — Three sentences say that Tau Ceti's fusion results assume a simple unit, or that they cover more than they do

The three sentences are:

- the Summary: the roadmap "extends the fusion coefficients and fusion matrices there from simple objects of a category with simple unit";
- the routes of 1.3: "with simple a, b, c and simple unit", reciprocity and transitivity are `TauCeti.fusionCoeff_dual_left`, `TauCeti.fusionCoeff_dual_right` and `TauCeti.exists_fusionCoeff_pos_right`;
- 2.3: when the unit is simple, the first statement "is" `TauCeti.SplitK0.fusionMatrix_map_mulVec_ringHom`.

At the pin, none of the following carries a `Simple (𝟙_ C)` hypothesis:

- `TauCeti.fusionCoeff` and `TauCeti.fusionMatrix`, in `TauCeti/CategoryTheory/Semisimple/GrothendieckRing.lean`;
- `fusionCoeff_dual_left`, `fusionCoeff_dual_right` and `fusionMatrix_dual`, in `TauCeti/CategoryTheory/Semisimple/Rigid.lean`.

Only the double dual, `SimpleClasses.dual_dual` and transitivity need a simple unit. `fusionMatrix_map_mulVec_ringHom` is the left-matrix form of 2.3's first statement for a simple z. It assumes finitely many simple classes and no simple unit.

As written, a reader would think that reciprocity for simple classes with a nonsimple unit is still missing, when the library already proves it. Suggested rewordings:

- in the Summary, "extends the fusion coefficients and fusion matrices there, defined for simple objects, to arbitrary objects, and the double dual and transitivity, which assume a simple unit, to any unit";
- in 1.3, "for simple a, b, c and any unit, reciprocity is `fusionCoeff_dual_left` and `fusionCoeff_dual_right`; with a simple unit, transitivity is `exists_fusionCoeff_pos_right`";
- in 2.3, "for simple z and finitely many simple classes, its left-matrix form is `fusionMatrix_map_mulVec_ringHom`".

## C02 — `leftFusionMatrix_repr` holds by `rfl`, so as a target it asks an implementer for nothing

Both sides unfold to `Matrix.of fun x y ↦ finrank k (S.repr ⊗ x.repr ⟶ y.repr)`, and `rfl` closes the theorem on a copy of the file. If it is meant as a sanity check that the two definitions agree, it could be marked as one. If the comparison of 2.1 is meant ("`L_z = TauCeti.fusionMatrix` at the class of z for simple z"), it could instead be stated for an arbitrary simple `z`, as `leftFusionMatrix k z = fusionMatrix k (SimpleClasses.classOf z)`. That form uses the invariance under isomorphism of 2.1.

## C03 — The path count supplies its quiver through a `letI` inside the statement, so it cannot be used with an instance

`card_path_eq_finrank` (line 106) opens with `letI := fusionQuiver k z`. The reason is that `FusionGraph z` does not record `k`, so `fusionQuiver` cannot be an instance, and anyone who applies the theorem must rebuild the same local instance. If the vertex type carried the field, as `FusionGraph k z`, then `fusionQuiver` could be declared as an `instance` and the statement would need no `letI`.

## C04 — `Suggested.lean` defines its own `tensorPow`, although the library has one with the same short name

Tau Ceti has `TauCeti.tensorPow X n` (`TauCeti/CategoryTheory/Monoidal/TensorPow/Basic.lean`), the n-fold tensor power with `tensorPow X 0 = 𝟙_ C`. The file's `tensorPow x z n` is `x ⊗ z^n` up to associators, and under the file's `open TauCeti` its short name collides with the library's. Writing `x.repr ⊗ TauCeti.tensorPow z n` in `card_path_eq_finrank`, with that module imported, would match the README's `[x z^n : y]` and remove a definition.

## C05 — The route of reciprocity in 1.3 names the wrong double dual

The route uses "`b ≅ b**` of 1.2 for the second form". The second form, `[ab : c] = [b : a* c]`, comes from the exact pairing of `a*` with `a**`, so what it uses is `a ≅ a**`. It can also be done with no double dual: `[ab : c] = [c : ab] = [a* c : b]`. The route would read "using `a ≅ a**` of 1.2".

## N01 — None of the fourteen Lean names appears in the README

The README writes `R_z`, `L_z` and `Γ(z)` but never names `rightFusionMatrix`, `leftFusionMatrix`, `fusionQuiver`, `card_path_eq_finrank` or any other declaration of `Suggested.lean`, so a reader cannot match a prose statement to its formal one. One mention in each of 2.1, 2.2 and 3.1 would do.

## N02 — In `Suggested.lean` the double-dual theorem of 1.2 stands under the section comment "Layer 2: fusion matrices"

A `Layer 1` section comment before it would keep the README's order.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 unit decomposition, types | bimodules over k²; Vec × Vec | `𝟙 = e_11 ⊕ e_22`; `e_11 e_12 e_22 = e_12`, so type (1,2); Vec × Vec: `1_1 ⊗ a ⊗ 1_2 = 0` | holds; Checks true | none |
| 1.2 nonzero products, unit multiplicities | `e_12`, `e_21` | `e_12 e_12 = 0` (unmatched); `e_12 e_21 = e_11 ≠ 0`; `Σ_i [e_12 e_21 : 1_i] = 1`, `Σ_i [e_12 e_12 : 1_i] = 0` | holds | none |
| 1.2 Lean double dual (no k in elaborated type) | nonsimple unit, no field | `η ∘ ι_i ≠ 0` for some unit summand; split, so nonzero `r : z zᘁ → 𝟙`; nonzero `z → zᘁᘁ` between simples | true without k | none |
| 1.3 multiplicities | S₃, ρ | `[ρρ : ρρ] = 1+1+1 = 3`; `[ρρ : 1] = [ρ : ρ*] = 1` | holds | C05 (route) |
| 1.3 transitivity, both directions | `x = e_12`, `y = e_11`; `x = e_12`, `y = e_22` | same source: `z = e_21`, `[e_12 e_21 : e_11] = 1`; sources 1 ≠ 2: `e_12 z` has source 1, never `e_22` | holds | none |
| 2.1 R, L and support | `z = e_12` | R at `(e_11,e_12)`, `(e_21,e_22)`; L at `(e_21,e_11)`, `(e_22,e_12)`; rows with target 1 and columns with target 2 nonzero | holds | none |
| 2.2 `R_a R_b = R_ab` | S₃, `R_ρ` | `R_ρ²` rows `(1,1,1)`, `(1,1,1)`, `(1,1,3)` = `I + R_sgn + R_ρ` | holds | none |
| 2.2 `L_a L_b = L_ba` | `Vec_{S₃}`, `g = (12)`, `h = (123)` | `L_g L_h = L_hg`; `hg ≠ gh`, so `L_hg ≠ L_gh` | wrong order excluded | none |
| 2.2 transpose, conjugation | `z = e_12` | `R_{e_21}` at `(e_12,e_11)`, `(e_22,e_21)` = `R_{e_12}ᵀ`; `L_{e_12}(e_21,e_11) = 1 = R_{e_21}(e_12,e_11)` | holds | none |
| 2.2 `R_a = R_b` only if `a ≅ b` | `z = e_12` | `Σ_i R_z(1_i, y) = [e_11 e_12 : y] + [e_22 e_12 : y] = [e_12 : y]` | holds | none |
| 2.3 dimension functions | `d(e_12) = t`, `d(e_21) = t⁻¹` | row: `t = d(e_11) d(e_12)`; column `Σ_x d(x) R(x, e_12) = 1` against `t²`: needs `d(z*) = d(z)` | holds; hypothesis needed | none |
| 2.3 S₃ eigenvector | `R_ρ (1,1,2)ᵀ` | `(2,2,4) = 2 (1,1,2)` | holds | none |
| 2.3 `K₀ → Mat_I(A)` | bimodules | `t e_12 · t⁻¹ e_21 = e_11`; ideals of `M₂(ℤ)` are `M₂(nℤ)`, quotients noncommutative unless zero | holds; no hom to ℝ | none |
| 3.1 path count | S₃, `Γ(ρ)`, 1 to ρ, n = 3; n = 0 | 3 paths through ρ then 1, sgn, ρ; `ρ³ = 1 + sgn + 3ρ`, so 3; n = 0: δ on both sides | holds | none |
| 3.1 left and right graphs | `Vec_G`, `z = ⊕_S s` | R: `x → xs`; L: `x → sx` | holds | none |
| 3.2 reachable set | `Vec_ℤ`, degree 1 | `V(z,0) = ℕ`; arrow `−1 → 0` enters V but does not start in it | holds; Check true | none |
| 3.3 return after two steps | S₃, `y = 1`, `z = ρ` | `yz = ρ ≠ 0`; `[ρ² : 1] = 1` | holds | none |
| 3.3 matching | `z = e_12 ⊕ e_21` | target-2 vertices of `Γ(z,1_1)` = `{e_12}` map to `{e_21}` = target-1 vertices of `Γ(z,1_2)`, depth 1 on both | holds | none |
| 3.3 finiteness at two roots | `z = e_12 ⊕ e_21` (m = 1); `Vec_G × Vec_H`, G finite, H infinite | largest depths 1 and 1, differ ≤ 1; with no m, G finite while H infinite | holds; hypothesis needed | none |
| 3.3 bipartite | `z = e_12 ⊕ e_21`; `Vec_ℤ`, `1 ⊕ (−1)` | `e_11` depth 0, target 1; `e_12` depth 1, target 2; the line with a simple unit is bipartite | holds; `i ≠ j` not necessary | none |
| H1 Lean finsum identities | junk: `finsum` over infinite support is 0 | supports lie in row x of `R_a` or `L_a`, finite by 2.1 | no junk value | none |
| H1 Lean conjugation | `z ⊗ x` against `xᘁ ⊗ zᘁ` | `[xᘁ zᘁ : yᘁ] = [(zx)ᘁ : yᘁ] = [y : zx] = [zx : y]` | holds | none |
| `leftFusionMatrix_repr` | `rfl` | both sides `Matrix.of fun x y ↦ finrank (S.repr ⊗ x.repr ⟶ y.repr)` | closes by `rfl` | C02 |
| `card_path_eq_finrank` | n = 0, x ≠ y | 0 paths; `[x : y] = 0` | holds | C03, C04 |
| H2 finiteness and matching | statement written at the pins | both elaborate with `TauCeti.tensorPow` and a `Set` definition | statable, absent | R01 |
| unit decomposition ownership | FiniteTensorAndExactModuleCategories §0.6 at #6418 | locally finite ⊇ Hom-finite semisimple; blocks shared at finite rank | two owners | R02 |

- Source locators checked against EGNO (authors' final version, AMS MSM 205), 9 of 9: Def 4.1.1 (EGNO line 3571), Thm 4.3.8(ii) (line 3782, p. 69), Ex 4.3.3 (line 3762), Rem 4.3.4 (line 3765), Ex 4.3.11(1) (line 3812, p. 70), Prop 4.8.1 (line 4087, p. 76), Prop 2.10.8 (line 2526), Def 3.1.3 (line 2800), Prop 4.9.1 (line 4123, p. 76). All say what is claimed, and the pages match the printed numbers.
- Library declarations opened at the pin, 17:
  - `TauCeti/CategoryTheory/Semisimple/GrothendieckRing.lean`: fusionCoeff, fusionMatrix, fusionCoeff_eq_simpleMultiplicities, SplitK0.fusionMatrix_map_mulVec_ringHom;
  - `TauCeti/CategoryTheory/Semisimple/Rigid.lean`: nonempty_iso_rightDual_rightDual, SimpleClasses.dual_dual, fusionCoeff_dual_left, fusionCoeff_dual_right, fusionMatrix_dual, exists_fusionCoeff_pos_right;
  - `TauCeti/CategoryTheory/Simple/Rigid.lean`: SimpleClasses.dual, dualReprIso;
  - `TauCeti/CategoryTheory/Monoidal/Rigid/Simple.lean`: simple_rightDual;
  - `TauCeti/CategoryTheory/Semisimple/Basic.lean`: IsFiniteSemisimpleCategory;
  - `TauCeti/CategoryTheory/Simple/Classes.lean`: SimpleClasses;
  - `TauCeti/CategoryTheory/Monoidal/TensorPow/Basic.lean`: tensorPow.
- Cross-roadmap citations resolved: 6, all in the Summary and Scope (table below). No *Needs:* line cites another roadmap.
- Automatic checks: dependency check `depcheck: 84 roadmaps, 330 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 1fa9a990374e`. The one scanner hit is the `letI` (C03), which is real.
- Elaboration: `Suggested.lean` gives nine `sorry` warnings and nothing else. `#check @` was compared with the README for all 14 declarations; no statement loses a binder it needs. The double-dual theorem elaborates with no field, and it is true in that generality (row above).
- One-tactic probes: `rfl` closes `leftFusionMatrix_repr`. `simp` leaves goals on `finite_support_rightFusionMatrix` and `rightFusionMatrix_rightDual`. The other theorems have no one-lemma proof at the pin.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary, Scope | PivotalSpherical (main) | yes | yes: theory for a simple unit; its Scope excludes multifusion | deferral |
| Scope | OcneanuRigidity Layer 6 (main) | yes | yes: module categories, 6.7 module fusion rules | deferral |
| Scope | FiniteTensorAndExactModuleCategories (main) | yes | yes: module categories, Layers 1–3 | deferral; its open revision is R02 |
| Scope | CategoricalOperatorAlgebras (main) | yes | yes: CA2a unitary multitensor categories, balanced solutions, dimensions | deferral |
| Summary, Scope | PrincipalGraphPathCalculus (this pull request) | yes | yes: §2.1 shaded generator, §3.1 Jones–Wenzl objects, §4.2 path bases | consumer |
| Scope | Subfactors §5.2 (main) | yes | yes: adjacency on ℓ², `‖Γ‖ ≤ d(X)`, amenability, for principal graphs | deferral |

Downstream use: right fusion matrices multiply as the objects do, 6 clauses: semisimple multitensor C → Mathlib `RigidCategory`, `MonoidalLinear` and `TauCeti.IsFiniteSemisimpleCategory`; Irr → `TauCeti.SimpleClasses`; `R_z` → §2.1 (`rightFusionMatrix`); finite sums → §2.1 (`finite_support_rightFusionMatrix`) and Mathlib `finsum`; `a ⊗ b` → Mathlib; associativity of multiplicities → §1.3.

Downstream use: finiteness at two roots, 7 clauses: `z ≅ z*` → Mathlib `zᘁ`, `Iso`; unit summands `1_i`, `1_j` → §1.1 (in Lean, `simpleMultiplicities (𝟙_ C) i ≠ 0`); `z^m` → `TauCeti.tensorPow`; `1_i z^m 1_j ≠ 0` → Mathlib `IsZero`; `V(z, 1_i)` → §3.2 (no Lean carrier yet; a `Set` definition suffices, see R01); finiteness → `Set.Finite`; depth bound → §3.2 depth.

Downstream use: PrincipalGraphPathCalculus §2.3, `Σ_y N_z(x,y) d_y = d_x d_z` for z homogeneous with source t(x), 4 clauses: `N_z` → §2.1 restricted by §3.3; dimension function → §2.3 definition; the identity → §2.3 first statement (same hypotheses); restriction to `V_σ` → §3.3 second statement.

Overlap check: read FusionCategoriesOverArbitraryFields (#7101), PivotalSpherical (main; #6418, #6759, #7706), BasedRingsAndFusionGradings (#6418), OcneanuRigidity, PresentationsOfMonoidalCategories (main), and also FiniteTensorAndExactModuleCategories (main and #6418), Subfactors, CategoricalOperatorAlgebras and TensorMoritaAndCentres (main). Shared objects:
- The unit decomposition and the block rules, with FiniteTensorAndExactModuleCategories §0.6 at #6418: no single owner (R02).
- The finite-rank based ring, with BasedRingsAndFusionGradings §0.2 at #6418: no single owner (R02).
- Principal-graph path counts and depth, with Subfactors §5.2 (main), which plans them for a subfactor's bimodules, an instance of 3.1–3.2. This roadmap owns the general statement.

Nothing else is shared. PivotalSpherical and OcneanuRigidity exclude a nonsimple unit, and #7101 treats finite based rings over arbitrary fields.

Source independence: 10 passages compared with 1 source (EGNO Def 4.1.1, Ex 4.3.3, Rem 4.3.4, Thm 4.3.8, Ex 4.3.11, Prop 4.8.1, Prop 4.9.1, Def 3.1.3, Prop 2.10.8, Example 4.1.3, against the README and the docstrings of `Suggested.lean`); nothing shared beyond forced formulas and standard terms. Largest share: EGNO, 9 of 9 locators. Contents compared with EGNO: independent. Layer 1 draws on §§2.10, 4.3 and 4.8, Layer 2 on §§3.1 and 4.9, and Layer 3 on no section of EGNO.

Research link: Layer 3's graphs seen from a unit summand are the principal and dual principal graphs of PrincipalGraphPathCalculus §2.2 and of subfactors (Subfactors §5.2). Layers 1–2 carry Etingof–Gelaki–Nikshych–Ostrik (AMS, 2015) §§4.3 and 4.8–4.9 over to arbitrary objects and infinitely many simple classes. This rests on the README and on EGNO.

Scope: mainstream mathematics — Etingof–Gelaki–Nikshych–Ostrik, *Tensor Categories*, AMS Mathematical Surveys and Monographs 205 (2015), carries the multitensor notions; the venue was read on the title page of the authors' final version. The headlines are their consequences for fusion matrices and graphs. No cited author is the pull request's author.

## Not verifiable

- none

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
