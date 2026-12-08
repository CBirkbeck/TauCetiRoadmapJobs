# Review of HopfBraidingAndDoubles (pull request #4747 at f0f710b)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings. The categorical construction of the double in 3.1 takes finiteness of the centre and exactness of its forgetful functor from TensorMoritaAndCentres §3.1, which works over an algebraically closed field, while this roadmap's `k` is an arbitrary field; and the Lean statement of the R-matrix/braiding dictionary asserts only that the two sets are in bijection, not that the bijection is `R ↦ τ∘R`, although the pinned form elaborates. The four findings of the previous review are repaired in the README. There are three small corrections and four format notes, none blocking; nothing in the mathematics is left for a human to decide.

## R01 (P2) — 3.1 obtains finiteness of `Z(Rep_fd(H))` and exactness of its forgetful functor from TensorMoritaAndCentres §3.1, whose standing hypothesis is an algebraically closed field; over the arbitrary field of this roadmap nothing supplies them.

The Conventions here say "Let `k` be a field", and 3.1 asks to "prove the forgetful functor is exact and that the centre is finite using the named finite centre supplier; these are hypotheses of reconstruction". The supplier's Conventions (TensorMoritaAndCentres at its open head) read "Work over an algebraically closed field of arbitrary characteristic, with finite tensor categories", and its §3.1 builds the centre through the Deligne product `C ⊠ C^rev` under that hypothesis. For `k = ℚ` or `𝔽₂` and `H = k[C₂]`, `Rep_fd(H)` is not in the supplier's scope, so the two hypotheses that the reconstruction of NonsymmetricTannakaReconstruction §§1.3, 2.1–2.4 needs (which is stated over any field) have no provider, and `D(H)` as defined in 3.1 is not constructed. The contract "Its finite centre construction supplies finiteness and the exact forgetful functor required in 3.1" promises more than the supplier states.

The smallest change that keeps the general field: make the two facts targets of 3.1 with their own route. Exactness of `Z(C) → C` needs only biexactness of `⊗` (kernels and cokernels of central morphisms inherit the half-braiding). Finiteness follows from the coordinate model, which 3.1 already plans: construct `H ⊗ H*cop` with the product (7.47) first, identify `Z(Rep_fd(H))` with its finite modules by the regular-module argument of 1.2 applied to the half-braiding (this is linear algebra over any field), and deduce finiteness; the reconstructed Hopf algebra is then compared with it as planned. Keep TensorMoritaAndCentres §3.1 in the contract only as the comparison with the general finite centre when `k` is algebraically closed, and say so in the *Needs:* line of 3.1.

## R02 (P2) — `finite_braiding_correspondence` states only that R-matrices and braidings are equinumerous; the dictionary of 1.1–1.2, with the braiding `x⊗y ↦ Σ bᵢy ⊗ aᵢx`, is statable at the pins and is not what the file states.

The README asks in 1.2 to "Establish inverse constructions, not only an existence result", and every convention of the roadmap (the reversed braiding `(R₂₁)⁻¹`, the `(R_E)₂₁⁻¹` adapter of 3.1) depends on which bijection is meant. `Nonempty (RMat k H ≃ BraidedCategory (FiniteHopfModuleCat k H))` is satisfied equally by `R ↦ τ∘(R₂₁)⁻¹` or by any bijection of the two sets, and a consumer can extract no formula from it; its own docstring concedes that the map "is required in README 1.2 to act by flip after R". The supplier's analogous theorem (NonsymmetricTannakaReconstruction, `exists_equiv_coquasitriangularStructure_braidedCategory`) pins its map on pure tensors.

The following elaborates at the pins with `sorry` as its only warning, appended to the file as it stands:

```lean
open TauCeti CategoryTheory in
theorem exists_equiv_rMat_braidedCategory (k H : Type u) [Field k] [Ring H]
    [HopfAlgebra k H] [Module.Finite k H] :
    ∃ e : RMat k H ≃ BraidedCategory (FiniteHopfModuleCat k H),
      ∀ (r : RMat k H) (M N : FiniteHopfModuleCat k H) (m : M) (n : N),
        BialgebraModule.tensorEquiv k H N M
          (((e r).braiding M N).hom.hom.hom (BialgebraModule.tmul k H m n)) =
        TensorProduct.map ((LinearMap.toSpanSingleton H N n).restrictScalars k)
          ((LinearMap.toSpanSingleton H M m).restrictScalars k)
          (TensorProduct.comm k H H (r.R : H ⊗[k] H)) := by
  sorry
```

Its right-hand side is `Σ bᵢ·n ⊗ aᵢ·m` for `R = Σ aᵢ⊗bᵢ`. The smallest change: replace the `Nonempty` statement by this one (or keep the `Nonempty` form as a corollary beside it).

## C01 — The declaration named in 2.1, `TauCeti.FiniteHopfModuleCat.Pivotal.unitEvalNatIso`, does not exist at the pin.

A reader who searches for it finds nothing. The declaration is `TauCeti.FiniteHopfModuleCat.unitEvalNatIso`, in `TauCeti/Algebra/Category/FiniteHopfModuleCat/Pivotal.lean` (namespace `TauCeti.FiniteHopfModuleCat`; `Pivotal` is the file, not a namespace), with its monoidality `TauCeti.FiniteHopfModuleCat.unitEvalNatIso_isMonoidal`. Use those two names in 2.1 (line 130).

## C02 — The module docstring of `Suggested.lean` says nothing about the ribbon dictionary of 2.2, the second headline of the Summary.

The docstring names the double and the all-module dictionary as not stated, with the missing carrier, but a reader cannot tell whether the ribbon statement was judged not statable or forgotten. At the pin `TauCeti.FiniteHopfModuleCat.rigidCategory` is a definition depending on a proof of bijectivity, not an instance, and no braiding is attached to an R-matrix, so `TauCeti.RibbonCategory` on `FiniteHopfModuleCat k H` can only be written with explicit instance arguments; say this in the docstring. The algebraic kernel of 2.1 is statable with one short structure for the ribbon element: `g = u v⁻¹` is group-like (`IsGroupLikeElem k`) and `S²(h) g = g h`; it would be a natural third statement.

## C03 — In 2.2 the hypothesis "with bijective antipode" on an infinite-dimensional `H` carrying a ribbon element is implied by the R-matrix.

By 2.1 of this roadmap `S²(h) = u h u⁻¹` with `u` invertible, so `S²`, hence `S`, is bijective for every quasitriangular Hopf algebra, and `Rep_fd(H)` is rigid without further assumption. As written an implementer would carry a redundant hypothesis in the forward ribbon theorem. Say "(its antipode is bijective by 2.1)" instead (line 148).

## N01 — In the Conventions (lines 40–42) `e_{X,Z}`, `γ_{Z,X}⁻¹`, `c_{Z,W}`, `γ_{W,Z}⁻¹`, `γ_{Z,W}` are TeX subscripts in running text; put them in code spans like the formulas around them.

## N02 — Two passages narrate the history of the text rather than the mathematics: "the author-side source/interface repairs were AI-assisted" in the authorship paragraph of the README, and "OD status is recorded separately; these source signatures are not a compile receipt" in the module docstring. A reader a year from now cannot place either.

## N03 — The README never names `RMat`, `RMat.u`, `RMat.antipode_sq` or the braiding theorem, so a prose statement in 1.1, 1.2 and 2.1 cannot be matched to its formal one; name each where it is stated. The braiding theorem takes `k H : Type u` although `TauCeti.FiniteHopfModuleCat` allows `H` in another universe (the statement elaborates with `H : Type (u+1)`); either is fine, but say which is meant.

## N04 — The *Needs:* lines of 1.3 and 3.2 omit suppliers their text consumes (NonsymmetricTannakaReconstruction Layer 3 and 1.1 in 1.3; NonsymmetricTannakaReconstruction §5.4 in 3.2). In 3.1, "Propositions 7.14.6–8" covers Exercise 7.14.7; write "Proposition 7.14.6, Exercise 7.14.7 and Proposition 7.14.8".

## Verified sound

Previous findings at this head: R01 (ribbon structure on all modules) repaired, 2.2 now reads "All modules are not asserted rigid, so this is a balanced dictionary"; R02 (Yetter–Drinfeld supplier) repaired, 3.2 cites "NonsymmetricTannakaReconstruction §5.4, whose braiding is `v⊗w ↦ v₋₁⋅w⊗v₀`", which that section states; R03 (pivotal structure and 0.1 planned again) repaired, 2.1 reads "Consume the associated pivotal structure of QuantumGroups §8.5" and 0.1 "State only the extra exact `k`-linear and rigid comparison refinements" (name slip: C01); R04 (no Lean file) partly repaired, the file exists and elaborates, the braiding statement is too weak (R02 above). C01–C05 and N01–N03 of that review are applied.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, `RMat` fields | legs of `map includeLeft id`, `map includeRight id`; `H=k` | `(a⊗1)⊗b = R₁₃`, `(1⊗a)⊗b = R₂₃`; `a⊗(1⊗b)·a'⊗(b'⊗1) = R₁₃R₁₂`; `H=k`: `R=R²`, so `R=1` | Lean equals README and EGNO (8.8) | none |
| 0.1 tensor and rigid categories | pin: `FiniteHopfModuleCat`, `forgetToModule` monoidal, `rigidCategory` | full subcategory of `ModuleCat H`; no monoidal structure on all modules at the pin | consumes, does not restate | none |
| 0.2 pairings, `H*cop` | EGNO Prop 7.14.3, Remark 7.14.10 | `R⁻¹=(S⊗id)R=(id⊗S⁻¹)R` in `H⊗H*cop`; `H*` in place of `H*cop` fails | locator supports | none |
| 1.1 braiding `τ∘R`, reversed braiding | `H`-linearity; `(τR)⁻¹` | `τ(RΔ(h))=Δ(h)τR` from `Δᵒᵖ(h)R=RΔ(h)`; `(τR)⁻¹=τ(R₂₁)⁻¹` | agrees with Remark 8.3.2 | none |
| 1.2 / `finite_braiding_correspondence` | `H=k`; `k[C₂]`, char ≠ 2 | `H=k`: 1 R-matrix, 1 braiding (`c=c²`); `C₂`: `1⊗1` and the super one on both sides; `Nonempty` blind to `R` vs `(R₂₁)⁻¹` | true, too weak | R02 |
| 1.3 finite-dual and left-comodule adapters | supplier formula `r(m₁,n₁)n₀⊗m₀`; `ρ(x)=Σhᵢx⊗hᵢ*` | gives `Σ bᵢn⊗aᵢm = τ∘R`; left comodule as right `H^cop`-comodule with `r∘flip` gives `R(y₋₁,x₋₁)y₀⊗x₀` | agrees with corrections, p. 201 | none |
| 2.1 / `RMat.antipode_sq` | super R-matrix on `k[C₂]` | `u=½(1+g+g−1)=g`, unit, `S²=id` and `g` central: `S²(h)u=uh` | agrees with Prop 8.9.5(ii),(iv) | none |
| 2.1 `g=uv⁻¹` group-like | `Δ(u)Δ(v)⁻¹` | `(R₂₁R)⁻¹(g⊗g)(R₂₁R)=g⊗g` since `(S²⊗S²)R=R` | true | C02 |
| 2.2 balanced and ribbon dictionary | `ε⊗id` on `Δ(v)`; `S(g)=g⁻¹`; dual action | `ε(v)=1`; `v²=uS(u)`; `θ_{X*}=(θ_X)*` iff `S(v)=v`; `S` bijective from `S²=Ad(u)` | true; one redundant hypothesis | C03 |
| Centre conventions | Mathlib `HalfBraiding.β : X⊗U≅U⊗X`; EGNO (7.40) `X⊗Z→Z⊗X` | EGNO braiding `Z⊗W→W⊗Z` is inverse of `W`'s Mathlib half-braiding at `Z` = reverse Mathlib braiding | agrees | none |
| 3.1 double | EGNO Def 7.14.5, (7.46), (7.47), Prop 7.14.8(i); `k=ℚ`, `H=k[C₂]` | locators exact, `dim=(dim H)²`; supplier of finiteness assumes `k` algebraically closed | route unsupported for general `k` | R01 |
| 3.2 braided equivalence, factorizability | `H=k`; paragraph after Prop 8.3.8 | `H=k`: `f↦f(1)` bijective; `R₂₁R=Σhᵢ*hⱼ⊗hᵢhⱼ*` | true; YD supplier resolves | none |
| Worked example: super R-matrix | `v=1`, `v=g` | `R²=1`; `v=1`: pivot `g`, odd dimension `−1`, twist `1`; `v=g`: pivot `1`, dimension `1`, twist `−1` | true | none |
| Worked example: `ℂ^C₃` | `a=1` | `u(a)=R(a,−a)=ζ^(−a²)`, `S(u)=u`, `ε(u)=1`; `v(1)=ζ⁻¹≠ζ=v⁻¹(1)` | true | none |
| Worked example: `D(kG)` | `R=Σg⊗δ_g` | `u=Σδ_g g⁻¹` central, `S(u)=u`, `ε(u)=1`; dimension `|G|²` | true (Example 8.11.3(ii)) | none |
| Worked examples: `k^G`, cotriangular bicharacter | `δ_g⊗δ_h=δ_{gh}`; corrections p. 201 | `gh≠hg`; condition `R(a,b)R(b,a)=1` | true | none |

Downstream use: `Rep_fd(D(H)) ≃ Z(Rep_fd(H))` braided, `D(H)` factorizable, 8 clauses: finite-dimensional Hopf algebra → Mathlib `HopfAlgebra`, `Module.Finite`; `Rep_fd(H)` → `TauCeti.FiniteHopfModuleCat` (QuantumGroups §8.5); centre and braiding → Mathlib `CategoryTheory.Center`; finiteness and exact forgetful functor → TensorMoritaAndCentres §3.1 only for algebraically closed `k` (R01); reconstruction → NonsymmetricTannakaReconstruction §§1.3, 2.1–2.4; `H*cop` → `TauCeti.ConvolutionDual.instHopfAlgebra`, 0.2; R-matrix and Drinfeld map → Conventions, 1.1; Yetter–Drinfeld model → NonsymmetricTannakaReconstruction §5.4.
Downstream use: R-matrices ↔ braidings of `Rep_fd(H)`, `H` finite-dimensional, 3 clauses: R-matrix → `RMat`; braided structures → Mathlib `BraidedCategory` on `TauCeti.FiniteHopfModuleCat`; the map `R ↦ τ∘R` → 1.1–1.2 in prose, absent from the Lean statement (R02; the statement quoted there is the witness).
Downstream use: ribbon elements ↔ ribbon structures on `Rep_fd(H)`, 4 clauses: ribbon element → Conventions; rigidity → `TauCeti.FiniteHopfModuleCat.rigidCategory` with HopfologicalAlgebra §1.2; pivotal structure → QuantumGroups §8.5, `TauCeti.FiniteHopfModuleCat.unitEvalNatIso`; `TauCeti.RibbonCategory` → pinned Tau Ceti.

- Source locators checked against the text: 18 in EGNO (§§5.2–5.3, Def 7.13.1 with (7.40), Prop 7.14.3, Def 7.14.5, (7.46), (7.47), Prop 7.14.6, Exercise 7.14.7, Prop 7.14.8, Remark 7.14.10, (8.8), Def 8.3.1, Remark 8.3.2, Examples 8.3.4–8.3.6, Prop 8.3.8, Def 8.3.19, Examples 8.3.20–22, Exercise 8.6.4, Prop 8.9.5, Def 8.11.1, Prop 8.11.2, Example 8.11.3) and 4 entries of the authors' corrections list (pp. 201, 216, 221), dated November 8, 2026 as the References say.
- Library declarations opened at the pin: Tau Ceti `Algebra/Category/FiniteHopfModuleCat/{Basic,Monoidal,Rigid,Pivotal}.lean`, `Algebra/Bialgebra/Module/TensorProduct.lean` (`Tensor`, `tmul`, `tensorEquiv`), `Algebra/HopfAlgebra/FiniteDual/Basic.lean`, `CategoryTheory/Monoidal/Braided/{Balanced,Ribbon}.lean`. No R-matrix, quasitriangular structure, double or Yetter–Drinfeld module in either library; no monoidal structure on all modules of a bialgebra.
- Cross-roadmap citations resolved: QuantumGroups §8.5 and HopfologicalAlgebra §§1.2, 2.1, 3.3, 7.3 on main; NonsymmetricTannakaReconstruction §§1.3, 2.1–2.4, Layer 3 (convention `r(m₁,n₁)n₀⊗m₀`), §5.4 and TensorMoritaAndCentres §3.1 at their open heads (both add new roadmaps); consumers QuasiHopfAlgebrasAndTwists and GenericQuantumGroupTensorCategories cite Layers 1–3 here consistently.
- Dependency check: `depcheck: 49 roadmaps, 188 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` on its two theorems as the only warnings; no `set_option`, no sorried data. `#check @name` on the four declarations: every binder is in each signature, nothing lost. One-tactic probe (`simp`, `rfl`, `infer_instance`, `Equiv.refl`) closes neither theorem.
- Automatic checks: two flagged, both real: TeX subscripts in the Conventions (N01) and the `Nonempty` equivalence (R02).
- Overlap check: read GenericQuantumGroupTensorCategories, QuasiHopfAlgebrasAndTwists, BraidedFusionAndModularData, TensorFibreFunctorsAndReconstruction, NonsymmetricTannakaReconstruction, PivotalSpherical, PresentationsOfMonoidalCategories, OcneanuRigidity; shared objects: coquasitriangular structures and general Yetter–Drinfeld modules (owner NonsymmetricTannakaReconstruction, cited), the pivotal structure of a group-like (owner QuantumGroups §8.5, cited), the finite centre (owner TensorMoritaAndCentres §3.1, cited beyond its hypotheses: R01). Ordinary R-matrices, ribbon elements and the double have no other owner.
- Source independence: 9 passages compared with 2 sources (EGNO and its corrections list), none shared beyond formulas; largest share EGNO, about 20 of 24 locators; contents compared with EGNO: independent (Layer 0 ↔ §§5.2–5.3, Layer 1 ↔ §8.3, Layer 2 ↔ §§8.9–8.11, Layer 3 ↔ §§7.14–7.15, not the source's order; Layer 3 after Layer 1 is forced by its use of 1.2). Kassel could not be read.
- Research link: Drinfeld's quasitriangular Hopf algebras and quantum double, the Reshetikhin–Turaev ribbon element and the Drinfeld–Reshetikhin factorizability map, as in Etingof–Gelaki–Nikshych–Ostrik 2015, §§7.14, 8.3, 8.11; prerequisites of the open roadmaps on quasi-Hopf twists and generic quantum-group tensor categories. Rests on the EGNO text and the README's overview.

## Not verifiable

- Kassel, *Quantum Groups* (Chapters VIII, IX, XIV): no legal copy (the publisher's page is paywalled); its four chapter-level citations were not checked against the text.

## Source issues

- **Error** in EGNO at the paragraph after Example 8.3.20, p. 201: the source says the comodule braiding applies the R-form to the two left coactions without transposition; it should be `x⊗y ↦ R(y₋₁,x₋₁) y₀⊗x₀`; affects a stated result; corrected in print at the authors' corrections list (November 8, 2026), entry for p. 201.
- **Error** in EGNO at Example 8.3.22, p. 201: the source says a symmetric bicharacter gives a cotriangular structure; it should be that cotriangularity holds exactly when `R(a,b)R(b,a) = 1` for all `a, b`; affects a stated result; corrected in print at the authors' corrections list, entry for p. 201.
- **Error** in EGNO at Proposition 8.11.2, p. 221: the source says the balancing transformation is the action of `v`; it should be the action of `v⁻¹`, given Definition 8.11.1; affects a stated result; corrected in print at the authors' corrections list, entry for p. 221.
- **Error** in EGNO at Example 8.10.2, p. 216: the source says the twist on representations of the double of a finite group is `u`; it should be `u⁻¹`; affects a stated result; corrected in print at the authors' corrections list, entry for p. 216.

## For the human reviewers

- **Licence.** The conventions of 1.3 and 2.2 rest on the authors' corrections list for EGNO, an unpublished document on an author's page dated November 8, 2026; both corrections were recomputed independently here.
- **Scope.** The README's authorship paragraph (lines 19–23) states that drafting and the later repairs were AI-assisted and that it "does not claim independent expert review".
- **Not tested.** Kassel's text (4 of about 24 locators) was not read; EGNO, the source with the largest share, was.
