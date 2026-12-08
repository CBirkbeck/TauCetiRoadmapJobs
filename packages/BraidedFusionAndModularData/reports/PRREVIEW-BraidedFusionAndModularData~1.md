# Review of BraidedFusionAndModularData (pull request #4744 at 615c2b7)

**Verdict:** needs changes

**Summary.** Needs changes: five findings. Sections 2.2, 3.1 and 3.2 state identities that fail without the modularity hypothesis; the modularity of the centre (2.3) and the factorizability criterion (0.2, 1.2) rest on inputs that no target, supplier or pinned declaration provides; the presentation of `SL₂(ℤ)` used in 3.2 has no owner; and the folder has no `Suggested.lean` although the square identity is statable at the pins. There are four small corrections and two format notes, and two points for the human reviewers (a single source, and a dependency on an open revision of PivotalSpherical).

## R01 (P2) — The Verlinde formula of 2.2, the Gauss-sum product of 3.1 and the relations of 3.2 are stated with no modularity hypothesis, and each fails for a pre-modular category that is not modular.

Only 2.1 says "For modular `C`"; 2.2 begins "For simples `Y,Z,W`, prove" (README line 101), 3.1 "prove `τ+ τ- = dim(C)` and nonvanishing" (line 124), 3.2 "Prove `(ST)^3 = τ- S²` and `S⁴ = dim(C)² I`" (line 136). An implementer who states them on the carrier 1.1 builds (a spherical braided fusion category) states false theorems.

Take `Rep(C₂)` with its symmetric braiding and trivial twist, the README's own second Check: `S` is the all-ones 2×2 matrix, `d = (1,1)`, `dim = 2`. Verlinde's right-hand side is `(1/2)(1+1) = 1` for every `Y,Z,W`, while `N_σσ^σ = 0`. `τ+ = τ- = 2`, so `τ+ τ- = 4 ≠ 2`. `S⁴ = 8S ≠ 4I`. For super vector spaces (`θ_σ = −1`) `τ± = 1 − 1 = 0`, so nonvanishing fails too. EGNO states all four for a modular category (Corollary 8.14.4, Proposition 8.15.4, Theorem 8.16.1).

Write "For modular `C`" in 2.2, in the product and nonvanishing sentence of 3.1 (the definition of `τ±` needs only a spherical braided fusion category) and in 3.2, and add `Rep(C₂)` and super vector spaces to the Checks as negative controls with the values above.

## R02 (P2) — Section 2.3 has no provider for the non-degeneracy of the centre: 1.2 only says when a braided fusion category is non-degenerate, and nothing listed shows that `Z(C)` is.

2.3 lists "*Needs:* 1.2 and PivotalSpherical §§11.3–11.5; [EGNO] Corollaries 8.20.13–8.20.14". PivotalSpherical 11.3–11.5 give that `Z(C)` is fusion, has dimension `dim(C)²` and is ribbon; 1.2 gives the equivalence of trivial transparent centre, factorizability and invertible `S`. None of them establishes any of the three conditions for `Z(C)`.

In EGNO, Corollary 8.20.13 is Proposition 8.20.12 combined with Proposition 8.6.3 (the centre is factorizable), and the proof of 8.6.3 identifies `Z(C)` with the dual of `C ⊠ C^op` on the module category `C` (Proposition 7.13.8) and then applies the Morita invariance of the centre (Proposition 8.5.3). That is exactly the material the overview says is not needed here; it is not needed for Verlinde, but 2.3 uses it.

Add to 2.3 the target "for a fusion category `C`, `Z(C)` is factorizable" (EGNO Proposition 8.6.3) with its own *Needs:* line: either TensorMoritaAndCentres §3.2 together with the dual-category description of `Z(C)`, or a direct argument stated here that a transparent simple object of `Z(C)` is the unit. Then 2.3 follows from it and 1.2.

## R03 (P2) — The functor `C ⊠ C^revBraided → Z(C)` of 0.2 and the equivalence proof of 1.2 use a braided Deligne product, the product formula for Frobenius–Perron dimensions and an equivalence criterion that nobody supplies.

0.2 lists "existing fusion Deligne product and centre APIs" (line 55). The pinned Tau Ceti and Mathlib have no Deligne product of categories (no declaration or file under `CategoryTheory` in either). The product is a target of PivotalSpherical §6.4, which gives the fusion structure on `C ⊠ D` and a universal property for `k`-linear functors only. Three clauses of the factorizability statement therefore have no provider:

- the braiding on `C ⊠ D` for braided `C`, `D`, and the monoidal (and braided) functor out of `C ⊠ D` induced by two tensor functors whose images centralize each other; without these "braided functor" in 0.2 cannot be stated;
- `FPdim(C ⊠ D) = FPdim(C) · FPdim(D)`, used in 1.2 to compare with PivotalSpherical §11.6 (that section, in the open revision, lists the product formula as an obligation of its own proof, not as a result it states);
- a fully faithful tensor functor between fusion categories of equal Frobenius–Perron dimension is an equivalence (EGNO Proposition 6.3.3), the step 1.2 calls "use the Frobenius–Perron dimension equality to prove it is an equivalence". `TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean` at the pin has the character, the dimension and the global dimension, and no statement about functors.

In 0.2 replace "existing fusion Deligne product" by "PivotalSpherical §6.4" and state the braiding and the induced-functor property as targets of 0.2; in 1.2 state the two dimension facts as targets with their EGNO locators, or name the supplier section that states them.

## R04 (P2) — The presentation of `SL₂(ℤ)` on which the projective representation of 3.2 is built is left conditional and unowned.

3.2 says to "supply the presentation-to-`SL₂(ℤ)` comparison if it is not already in library group APIs" (lines 143–144). It is not: neither pinned library has a presentation of `SL₂(ℤ)`. The nearest owner is FuchsianOrbifolds (on main), whose Layer 2 Examples obtain `⟨S, T | S², (ST)³⟩` for `PSL₂(ℤ)` from Poincaré's theorem. That does not suffice here: `s² ↦ [S²] = [E]`, and `E` is not scalar as soon as some simple is not self-dual (for the pointed category of `ℤ/3` with a non-degenerate form, `E` swaps the two non-trivial classes), so the homomorphism to the projective linear group does not factor through `PSL₂(ℤ)`.

Make it a definite target of 3.2: "`SL₂(ℤ)` is presented by `s, t` with `(st)³ = s²`, `s⁴ = 1`" (EGNO (8.63)), with *Needs:* FuchsianOrbifolds Layer 2 for the quotient by `±1` and the central extension argument stated here; and drop the conditional.

## R05 (P2) — The folder has no `Suggested.lean`, although the square identity, and with it the other matrix identities, can be stated at the pins.

A roadmap's acceptance test is missing, and the pull request's description confirms no Lean was written. The carriers exist at the pin: braided, pivotal and spherical categories, the fusion hypotheses of `TauCeti.globalDim_ne_zero`, `SimpleClasses`, `TauCeti.leftTrace`, `TauCeti.globalDim` and `TauCeti.endAlgEquivOfSimple`. The following elaborates against the pinned libraries with `sorry` as its only warning (imports `Mathlib` and the Tau Ceti modules `CategoryTheory.Monoidal.Pivotal.{Trace, Spherical, GlobalDim, Character}` and `CategoryTheory.Simple.Classes`; `C` carries the instance block of `TauCeti.endAlgEquivOfSimple_globalDim` plus `[SphericalCategory C] [BraidedCategory C]`):

```lean
noncomputable def sMatrix : Matrix (SimpleClasses C) (SimpleClasses C) ℂ := fun i j =>
  endAlgEquivOfSimple ℂ (𝟙_ C)
    (End.of (leftTrace ((β_ i.repr j.repr).hom ≫ (β_ j.repr i.repr).hom)))
open Classical in
noncomputable def dualMatrix : Matrix (SimpleClasses C) (SimpleClasses C) ℂ := fun i j =>
  if Nonempty (i.repr ≅ (j.repr)ᘁ) then 1 else 0
theorem sMatrix_sq [DecidableEq (SimpleClasses C)] (h : (sMatrix C).det ≠ 0) :
    sMatrix C * sMatrix C =
      endAlgEquivOfSimple ℂ (𝟙_ C) (End.of (globalDim C)) • dualMatrix C := by
  sorry
```

The probe needed `[DecidableEq (SimpleClasses C)]` for the determinant and nothing the README does not mention. Add `Suggested.lean` with the two definitions and the headline theorems that are statable this way (the square identity, Verlinde with the pinned fusion coefficients, the two relations of 3.2 with the twist read through `endAlgEquivOfSimple`, and "`S` invertible iff every transparent simple is the unit"), and name in its module docstring those that are not: the factorizability equivalence lacks the Deligne product (R03).

## C01 — `Center.forgetInductionAdjunction` is said to be "available", and it is not at the pin.

"`Center.forgetInductionAdjunction` is available for rigid split finite semisimple categories without pivotality" (lines 179–180): the name occurs nowhere in the pinned Mathlib or Tau Ceti, and the pinned `TauCeti/CategoryTheory/Monoidal/Center/` has no induction file. The adjunction is a target of PivotalSpherical §11.1. Write "PivotalSpherical §11.1 supplies the adjunction between the forgetful functor and induction".

## C02 — Three descriptions of what EGNO contains at a cited place are off.

In 2.2, "§§8.14.5–8.14.6" are not sections: the diagonalization is Corollary 8.14.5, and Proposition 8.14.6 is the integrality of `dim(C)/dim(X)²`, which the roadmap does not state; cite Corollary 8.14.5 alone. In 0.1, "the closure argument in §8.20" does not exist: the book asserts that `D'` is a fusion subcategory without argument, so the citation should be for the statement. In 1.2, "Theorem 8.20.7 alone is a rank theorem": its second sentence already states that `C` is non-degenerate iff `C' = Vec`, and Proposition 8.20.12 adds factorizability; say that 8.20.7 gives the `S`-matrix criterion and 8.20.12 the factorizability one.

## C03 — Two facts 1.1 and 3.1 ask to be proved are already in the pinned Tau Ceti, and 3.1 leaves their supplier unnamed.

1.1 includes "nonvanishing of the simple dimensions": that is `TauCeti.leftDim_ne_zero_of_simple` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`). 3.1 asks for `dim(C)` strictly positive real through "the stated positivity supplier": over `ℂ`, `TauCeti.endAlgEquivOfSimple_globalDim` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Character.lean`) writes the global dimension as a real sum of squared absolute values, and `TauCeti.globalDim_ne_zero` makes it nonzero. Cite these by name in the two *Needs:* lines and in the supplier contracts, and keep only the choice of the positive square root as work of 3.1.

## C04 — The description is written for a group of four pull requests and misdescribes this one.

"Three new directories pass the repository metadata topic checker … The centre amendment changes only its existing README": this pull request adds one folder and amends nothing. The Douglas–Schommer-Pries–Snyder paper it names is not cited by this README. It also does not say what a reader must know: the roadmap is new; it has no `Suggested.lean`; and its 1.2 consumes PivotalSpherical §11.6, which exists only in the companion revision of PivotalSpherical and not on main, so that revision has to merge first. A text that would be right: "Adds the roadmap BraidedFusionAndModularData (README only). Source: EGNO. Depends on the revision of PivotalSpherical that adds §11.6."

## N01 — The supplier contracts name files (`Semisimple/FrobeniusPerron.lean`, `Pivotal/Nondegenerate.lean`) rather than declarations with their namespace, and several sentences address the implementer ("Use the actual matrix, trace … APIs", "must match"); naming the declarations consumed (`TauCeti.frobeniusPerronGlobalDim`, `TauCeti.frobeniusPerronDim_tensorObj`, …) would let a reader check them.

## N02 — A Check that sees the dual permutation would help: for the pointed category of `ℤ/3` with a non-degenerate quadratic form, `S² = 3E` with `E` the transposition of the two non-trivial classes, not `3I`; the centre of `Vec(C₂)`, as the README says, cannot tell the two apart.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: `S_ij`, `T_ii = θ_i⁻¹` | EGNO (8.46), §8.16; semion | `s_σσ = θ_σ⁻²·1 = −1` by (8.48) with `θ_σ = i`; matches `S=[[1,1],[1,−1]]` | agrees | none |
| 0.1 centralizer (Def. 8.20.1) | `Vec`; `Rep(C₂)` symmetric | `C' = Vec`; `C' = C` (2 simples) | agrees; "closure argument" not in source | C02 |
| 0.2 central functor (Prop. 8.6.1, Def. 8.1.4) | `Vec`; `Rep(C₂)` | `Vec ⊠ Vec → Z(Vec)` equivalence; 4 simples → 4 simples, `σ ⊠ σ` and unit both map to transparent image, not full | statement sound; product unowned | R03 |
| 1.1 characters `h_j(i) = S_ij/d_j` (Prop. 8.13.11) | semion, `j = σ` | `h_σ = (1, −1)`, multiplicative: `h_σ(σ)² = 1 = h_σ(1)` | agrees | C03 |
| 1.2 trivial centre ⇔ factorizable ⇔ `S` invertible (Thm 8.20.7, Prop. 8.20.12, Thm 7.16.6) | `Vec`; `Rep(C₂)`; semion | `det S = 1`; `det S = 0`, `C' ≠ Vec`; `det S = −2`, `C' = Vec` | agrees in both directions | R03, C02 |
| 2.1 `S² = dim(C) E` (Prop. 8.14.2) | semion; `Z(Vec(C₂))`; `ℤ/3` pointed | `2I`; `4I`; `3E` with `E` a transposition | agrees | N02 |
| 2.2 Verlinde (Cor. 8.14.4) | `Z(Vec(C₂))`, `N_em^ε`; `Rep(C₂)`, `N_σσ^σ` | `(1/4)(1+1+1+1) = 1` ✓; `(1/2)(1+1) = 1 ≠ 0` | true if modular, false otherwise | R01 |
| 2.2 eigenvector orientation | semion, `X = Y = σ` | `N_σ = [[0,1],[1,0]]`, `v = (1,−1)`, `N_σ v = −v`, `S_σσ/d_σ = −1` | agrees with (8.49) | none |
| 2.3 centre modular, `dim = dim(C)²` (Cor. 8.20.13–14) | `Vec(C₂)` | 4 simples, `dim = 4 = 2²`, `S² = 4I` | true; route lacks Prop. 8.6.3 | R02 |
| 3.1 `τ+ τ- = dim(C)` (Prop. 8.15.4) | semion; `Z(Vec(C₂))`; `Rep(C₂)`; sVec | `(1+i)(1−i) = 2` ✓; `2·2 = 4` ✓; `4 ≠ 2`; `τ± = 0` | needs modular | R01 |
| 3.1 `dim(C) > 0` (Thm 7.21.12) | pinned `endAlgEquivOfSimple_globalDim` | `dim = Σ ‖d_S‖²` real, nonzero by `globalDim_ne_zero` | already at the pin | C03 |
| 3.2 `(ST)³ = τ- S²`, `S⁴ = dim² I` (Thm 8.16.1) | semion with `T = diag(1,−i)`; `Rep(C₂)` | `(ST)³ = (2−2i)I = (1−i)·2I` ✓, `τ+` would give `(2+2i)I`; `S⁴ = 8S ≠ 4I` | true if modular; convention pinned | R01 |
| 3.2 projective action through the presentation (8.63) | `ℤ/3` pointed | `[S²] = [E] ≠ 1` in `PGL₃`, so no factoring through `PSL₂(ℤ)` | presentation of `SL₂(ℤ)` needed, unowned | R04 |
| Checks (four bullets) | each recomputed | `Vec`: all 1; `Rep(C₂)`: `det S = 0`; `Z(Vec(C₂))`: `S² = 4I`; semion: `τ- = 1−i` | all true | none |
| Square identity in Lean | scratch statement | elaborates, `sorry` the only warning, needs `DecidableEq (SimpleClasses C)` | statable | R05 |

- Source locators checked against the text: 17 (EGNO Def. 8.1.4 by reference, Prop. 8.6.1, Def. 8.6.2, Prop. 8.6.3, Thm 7.16.6, Thm 7.21.12, Def. 8.13.2, Rem. 8.13.3, Props 8.13.10–11, Prop. 8.14.2, Cors 8.14.4–5, Prop. 8.14.6, Def. 8.15.1, Prop. 8.15.4, Thm 8.16.1, Def. 8.20.1, Thm 8.20.7, Prop. 8.20.12, Cors 8.20.13–14, and Props 6.3.3, 8.5.3 for the routes).
- Library declarations opened at the pin: `TauCeti.globalDim_ne_zero`, `TauCeti.endAlgEquivOfSimple_globalDim` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Character.lean`), `TauCeti.endAlgEquivOfSimple` (`TauCeti/CategoryTheory/Preadditive/Schur.lean`), `TauCeti.frobeniusPerronGlobalDim` and the file's declaration list (`TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`), `TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`, `TauCeti/CategoryTheory/Monoidal/Pivotal/FrobeniusPerron.lean`, Mathlib `CategoryTheory.Center.ofBraided`, `BraidedCategory` reverse braiding (`Mathlib/CategoryTheory/Monoidal/Braided/Basic.lean`).
- Cross-roadmap citations resolved: PivotalSpherical §§6.2, 6.4, 6.9, 11.1, 11.3–11.5 on main; §11.6 only at the head of its open revision; TensorMoritaAndCentres (open) Layers 0–3; VertexOperatorAlgebrasAndTensorCategories (open) 10.0b and 10.3; PresentationsOfMonoidalCategories Layer 4; FuchsianOrbifolds Layer 2 Examples; QuantumGroupsAtRootsOfUnity (open) excludes modular data and leaves it to a separate roadmap.
- Dependency check: `depcheck: 46 roadmaps, 197 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: one failed (the folder lacks `Suggested.lean`); it is real and is R05. No targeted build exists for the same reason. Elaboration: the scratch statement of R05 only.
- Downstream use: `S² = dim(C) E` for modular `C`, 5 clauses: spherical braided fusion category over `ℂ` → pinned classes; `S` → 1.1 (scratch `sMatrix`); modular → Conventions/1.2; `dim(C)` → pinned `globalDim`; `E` → Conventions.
- Downstream use: factorizability (`C' ≃ Vec` iff `C ⊠ C^rev → Z(C)` is a braided equivalence), 6 clauses: braided fusion `C` → pinned; `C'` → 0.1; reverse braiding → Mathlib; `Z(C)` fusion → PivotalSpherical 11.3; braided `C ⊠ C^rev` and the functor out of it → no provider (R03); `FPdim` comparison and equivalence criterion → §11.6 at the open revision, the rest no provider (R03).
- Downstream use: projective `SL₂(ℤ)` action for modular `C`, 4 clauses: `S`, `T` → 1.1, Conventions; `τ-`, `√dim` → 3.1; relations → 3.2; presentation of `SL₂(ℤ)` → no provider (R04).

Overlap check: read PivotalSpherical (main and its open revision), TensorMoritaAndCentres, OcneanuRigidity, PresentationsOfMonoidalCategories, and also VertexOperatorAlgebrasAndTensorCategories and QuantumGroupsAtRootsOfUnity; the Frobenius–Perron dimension of the centre is owned by PivotalSpherical §11.6, the Deligne product by PivotalSpherical §6.4, the normalised Hopf-link comparison and Huang's Verlinde proof by VertexOperatorAlgebrasAndTensorCategories Layer 10, Morita invariance of the centre by TensorMoritaAndCentres §3.2; centralizers, the `S`-matrix identities and Gauss sums are owned only here.

Source independence: 22 passages compared with 1 source, none shared; largest share EGNO, 17 of 17 locators; contents compared with EGNO Chapter 8: independent (Layers 0–1 take §8.20 and §8.6 before §8.13, Layer 2 joins §8.14 with the end of §8.20; only Layer 3 follows §§8.15–8.16, an order 3.2's use of 3.1 forces).

Research link: The targets are the modular-category identities of Etingof–Gelaki–Nikshych–Ostrik 2015, §§8.13–8.20; the README's relation section places them beside Huang's modular tensor categories of vertex operator algebras and his proof of the Verlinde conjecture. Rests on the README and on the EGNO text read.

## Not verifiable

- The index placement in the matrix of EGNO Corollary 8.14.5 was read from the text extraction of the author's copy only; the page image could not be rendered here.
- Ownership against open pull requests was checked for the roadmaps named in the overlap line; the remaining open pull requests were searched by object (Verlinde, Müger, factorizable, transparent, modular category), not read.

## Source issues

- **Misprint** in EGNO at Corollary 8.14.5, printed page 228: the source says the matrix conjugated to the diagonal one has entries the multiplicity of `Z` in `X ⊗ Y`; it should be the multiplicity of `Y` in `X ⊗ Z`, as (8.49) gives (for `ℤ/3` the printed matrix is an involution, the diagonal one has order 3); affects nothing.
- **Misprint** in EGNO at the proof of Proposition 8.6.3, printed page 209: the source says the braided equivalence of centres is by "Theorem 8.5.3"; it should be Proposition 8.5.3; affects nothing.

## For the human reviewers

- **Scope / sources.** Every locator of the README (17 of 17) is to one textbook, EGNO 2015; no primary article is cited. The text was read from an author's page (`math.mit.edu/~etingof`).
- **Merge order.** README line 80 consumes PivotalSpherical §11.6, defined only by the same author's open revision of PivotalSpherical (the pull request the description lists as a companion), not on main.
- **Not tested.** The pull request's description states that no Lean was run and that drafting was assisted by an AI system; the folder has no `Suggested.lean`.
