# Review of TensorGroupActionsAndEquivariantization (pull request #4751 at 648f933)

**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons, none of which is a false statement: every stated result I checked agrees with [EGNO] and [DGNO] and survives the degenerate cases. The nondegeneracy and centralizer statements of 3.2 are made over any algebraically closed field of characteristic zero but rest on a supplier that works over `ℂ` only; the equivariantization category of 1.1 is already defined, as a category, by SheafTheoreticSmithTheory §7.3 on main and is not cited; and the folder has no `Suggested.lean`. There are five small corrections and three format notes, none blocking, and two points for the human reviewers.

## R01 (P2) — The nondegeneracy and centralizer statements of 3.2 are over a general field `k`, but the supplier they consume is stated over `ℂ` only

Section 3.2 (lines 166–170) asserts, under the Conventions' "algebraically closed field … characteristic zero", that the neutral component is the de-equivariantization of the centralizer of `Rep(G)` and that "D is nondegenerate iff the grading is faithful and (D_G)_e is nondegenerate", with *Needs:* "centralizer/nondegeneracy results of BraidedFusionAndModularData". An implementer cannot write this statement against that supplier when `k ≠ ℂ` (for instance `k` the algebraic closure of `ℚ`, `D = Z(Vec_G)`): there is no centralizer and no notion of nondegeneracy to quote.

BraidedFusionAndModularData at its open head says in its summary "The base field is `ℂ`", and its §1.2 states the criterion as `C' ≃ Vec_ℂ`; its §0.1 centralizers live under the same convention. The sources ([DGNO] Proposition 4.56, [EGNO] Remark 8.24.4) are over an arbitrary algebraically closed field of characteristic zero, so narrowing 3.2 to `ℂ` would lose generality the sources give.

The smallest repair is in the supplier contract "From BraidedFusionAndModularData and PivotalSpherical": say that §0.1 (centralizers) and the transparent-centre definition of §1.2 are consumed over an algebraically closed field of characteristic zero, and either have that roadmap state those two items at that generality (they use no complex-analytic input) or define the centralizer of `Rep(G)` and nondegeneracy (`D′ ≃ Vec_k`) here in 3.2 and cite the supplier only for `k = ℂ`.

## R02 (P2) — The category of equivariant objects of 1.1 is already defined by SheafTheoreticSmithTheory §7.3 on main, which this roadmap does not cite

Section 1.1 opens "Define equivariant morphisms and C^G", the Conventions define the equivariant object by `u_g T_g(u_h) = u_{gh} η_{g,h,X}` with a unit condition, 0.1 supplies functoriality for intertwining functors, and "Scope and ownership" says the roadmap "owns coherent tensor actions, equivariantization". SheafTheoreticSmithTheory §7.3, on main and earlier in the merge order, already has this object for a discrete group acting coherently on an additive category: objects with isomorphisms `u_γ: γE → E`, `u_{γδ} = u_γ ∘ γ(u_δ)` after the composition isomorphism, `u₁` the unit isomorphism, morphisms commuting with every `u_γ`, the forgetful functor, and the functor induced by a coherently equivariant functor; its Check for the trivial action on vector spaces is this roadmap's first worked example. Two roadmaps would then build the same carrier, and the conventions (which happen to agree) could drift.

The repair is a citation, not a deletion: in 1.1 and in "Scope and ownership", take the underlying category `C^G`, its forgetful functor and its functoriality from SheafTheoreticSmithTheory §7.3, add a `### From SheafTheoreticSmithTheory` contract recording that the cocycle and unit conventions coincide, and keep as this roadmap's own what that section lacks: the monoidal action, the tensor product and duals on `C^G`, induction and its adjunctions, finiteness, semisimplicity and everything after.

## R03 (P2) — The folder has no `Suggested.lean`, so the roadmap has no acceptance test and nothing was elaborated

The folder contains `README.md` and `metadata.toml` only; the module `TauCetiRoadmap.TensorGroupActionsAndEquivariantization.Suggested` does not exist, and the description confirms "no Suggested.lean or implementation is included". Every roadmap carries this file, even when it states nothing.

At the pins the pieces around the headlines exist (`CategoryTheory.Center` and `CategoryTheory.HalfBraiding` in `Mathlib/CategoryTheory/Monoidal/Center.lean`, `CategoryTheory.Functor.Monoidal` and `Functor.Braided`, `Discrete G` with its monoidal structure, `TauCeti.frobeniusPerronGlobalDim` in `TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`), but neither library has a category of equivariant objects with its tensor structure, a crossed product, a de-equivariantization or a braided `G`-crossed structure. So the headlines (`D ≃ (D_G)^G`, `FPdim(C^G) = |G| FPdim(C)`, the nondegeneracy criterion) are probably not statable with "a few simple definitions". The repair: add `Suggested.lean` with `import Mathlib`, the namespace `TauCetiRoadmap.TensorGroupActionsAndEquivariantization`, and a module docstring naming each headline theorem and the carrier it lacks; state any headline you find statable (a coherent action as a monoidal functor `Discrete G ⥤ (C ⥤ C)` with monoidal components has a real body on native carriers), and make sure it elaborates with `sorry` as the only warning.

## C01 — Six of the nine sections give no source locator, and the three that do cite whole sections

A reader cannot find the hypotheses of 0.1–2.1 in the sources without searching. The statements are there; these are the locators I read them at. 0.1: [EGNO] Definitions 2.7.1 and 4.15.1; [DGNO] Definitions 4.13–4.14. 1.1: [EGNO] Definition 2.7.2, Definition 4.15.1 and the paragraph after it, Proposition 8.23.1; [DGNO] Proposition 4.26 for `FPdim(C^G) = |G| FPdim(C)` (fusion case only). 1.2: [EGNO] Remark 4.15.8 and Proposition 4.15.9. 1.3: [EGNO] Definition 4.15.5, Example 7.12.25, Corollary 8.23.13. 2.1: [EGNO] Theorem 8.23.3 and its proof; [DGNO] §4.2.4 and Proposition 4.26. 2.2: [EGNO] Theorem 8.23.3, Remark 8.23.5; [DGNO] Theorem 4.18 and Proposition 4.19. 3.1: [EGNO] Definition 8.24.1, Remark 8.24.2, Theorem 8.24.3; [DGNO] Definition 4.41. 3.2: [EGNO] Proposition 8.23.8, Remark 8.24.4; [DGNO] Proposition 4.22, Theorem 4.44, Proposition 4.56.

Two statements have no stated counterpart in either source and should say so: the equality `FPdim(C^G) = |G| FPdim(C)` for nonsemisimple finite `C` in 1.1 (it follows from `U I(1) = |G|·1` and the dimension formula `FPdim(I(X)) = FPdim(C^G)/FPdim(C) · FPdim(X)` for the adjoint of a surjective tensor functor, [EGNO] Lemma 6.2.4), and the identification of equivariant `A`-modules with modules in `C^G` in 0.2.

## C02 — The contract with FiniteTensorAndExactModuleCategories lists "equivariant module functors", which that roadmap does not contain

The contract (line 205) says that roadmap supplies "internal Homs and equivariant module functors". Its README at its open head never uses the word equivariant; its Layers 1–2 have module functors and their exactness. Either "module functors" is meant, or the equivariant ones are a target of 0.2 here; say which.

## C03 — The pre-metric example is attributed to suppliers that do not contain pre-metric groups

The contract "From BraidedFusionAndModularData and PivotalSpherical" (line 231) says "Pointed/pre-metric examples use their classification and dimension theory". Neither roadmap mentions pre-metric groups: PivotalSpherical Layer 8 has `Vec^ω_G`, and the pre-metric classification and the very quotient of the fifth worked example (group `A/B`, descended `q`, for isotropic `B ⊂ rad(b_q)`) are ConcreteFusionCategories §§2.1–2.2. Name that roadmap for the example, as an illustration and not as a supplier of any layer, and add the source locator [EGNO] Example 8.23.7.

## C04 — "MonoidalFunctor" and "MonoidalNatIso" are not declarations of the pinned Mathlib

The contract "From Mathlib and Tau Ceti" (line 236) says to reuse them. At the pin the bundled structure is gone: monoidality is the class `CategoryTheory.Functor.Monoidal` (`Mathlib/CategoryTheory/Monoidal/Functor.lean`) and a monoidal transformation is `CategoryTheory.NatTrans.IsMonoidal` (`Mathlib/CategoryTheory/Monoidal/NaturalTransformation.lean`); only `LaxMonoidalFunctor` is bundled. The same contract could name the carrier a coherent action extends: Mathlib's `CategoryTheory.HasShift` (`Mathlib/CategoryTheory/Shift/Basic.lean`) is exactly a monoidal functor `Discrete A ⥤ C ⥤ C`, and `TauCeti/CategoryTheory/Action/` already carries `Rep(G)`-type categories with their monoidal and rigid structure.

## C05 — The description's account of sources and dependencies does not match this folder

"The README contains precise source locators" is not what the head shows (C01). The list "Foundations: #4742 … #4743 … #4744 … #4745" omits three suppliers the README names: TensorFibreFunctorsAndReconstruction (needed by 1.1, listed only as a companion), CohomologyOfGroups and InductionRestriction (1.2). The sentence beginning "Corrections include centre braiding inversion, inverse twist/ribbon conventions…" lists changes to other folders of the series; for this folder a reader needs: "adds a new roadmap of four layers (README and metadata only, no `Suggested.lean`); suppliers FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, BraidedFusionAndModularData, PivotalSpherical, CohomologyOfGroups, InductionRestriction".

## N01 — The three orientation conventions have no computed witness

The scalar character in 1.2, the direction of `γ` in the Conventions and the translation side in 2.2 are stated but not pinned by an example. Suggested Checks: for 1.2, on `V = Hom(Y, X)` with `(g, v)` acting by `f ↦ v T_g(f) u_g⁻¹` the scalar `λ` acts by `λ`, while on `Hom(X, Y)` it acts by `λ⁻¹`; for `γ`, Mathlib's `HalfBraiding.β` is `X ⊗ U ≅ U ⊗ X` with the central object on the left, so `γ_X = (β_X)⁻¹`; for 2.2, on `D = Rep(G)` the algebra carries left translations as an object and the action on `D_G = Vec` comes from right translations ([DGNO] §4.2.4).

## N02 — Three *Needs:* lines name no section

In 3.1, "graded finite-sum APIs and braided monoidal categories" names no supplier; in 1.2, "CohomologyOfGroups" has no layer (Layer 6, normalized cochains and factor sets, is what is used); "InductionRestriction Layer 7" resolves, in the folder `RepresentationTheory/InductionRestriction`, where §§7.2–7.4 are the projective representations and twisted group algebras meant.

## N03 — "The authors' errata" is cited without saying where it is

In 3.1 (line 148) and in the References. Give its location, or say directly which label is corrected: in the first diagram of [EGNO] Definition 8.24.1 the tensorator out of `T_g(T_h(Y) ⊗ X)` must carry the index `T_h(Y), X` (see Source issues).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: equivariant object `u_g T_g(u_h) = u_{gh} η_{g,h,X}` | types; trivial action on Vec | both sides `T_gT_hX → X`; on Vec gives `ρ(g)ρ(h) = ρ(gh)` | agrees with [EGNO] Def. 2.7.2 (EGNO line 2168) | none |
| Conventions: left action `ρ γ⁻¹` | types | `γ_M⁻¹: A⊗M → M⊗A`, then `ρ: M⊗A → M` | well typed; source's own label is inverted | Source issues |
| 0.1 coherent action | `G = 1`; Vec | `T_e ≅ Id`; tensor action on Vec unique since `Aut_⊗(Id_Vec) = 1` | matches [EGNO] Def. 4.15.1, Example 4.15.2 | C01 |
| 0.2 equivariant algebra modules | `A = 1`; `G = 1` | `Mod(1) = C` with given action; no condition | consistent | C01 |
| 1.1 `FPdim(C^G) = |G| FPdim(C)` | Vec, char 0; Vec, char `p` dividing `|G|`; `G = 1` | `|G| = |G|·1`; `Σ dim S_i dim P_i = dim k[G] = |G|`; equal | true, including nonsemisimple | C01 |
| 1.1 semisimplicity | `Vec^G`, char `p` dividing `|G|` | `Rep_k(G)` not semisimple; hypothesis `|G|` invertible excludes it | hypothesis needed and present | none |
| 1.2 `FPdim(Y) = [G:G_X] dim V FPdim(X)` | trivial action on Vec; sum of squares over an orbit | `dim V`; `[G:G_X]²·|G_X|·FPdim(X)² = |G|·Σ_orbit FPdim²` | matches [EGNO] Prop. 4.15.9 and 1.1 | C01, N01 |
| 1.3 crossed product and duality | Vec with trivial action; `G = 1` | `Vec ⋊ G = Vec_G`, FPdim `|G|`; dual is `(C^G)^op`, the reversal the text allows for | matches [EGNO] 4.15.5–4.15.6, Example 7.12.25 | C01 |
| 2.1 `FPdim(D_G) = FPdim(D)/|G|` | `D = Rep(G)`; `G = 1`; `D = Z(Vec_G)` | `|G|/|G| = 1` (Vec); `D_G = D`; `|G|²/|G| = |G|` (`Vec_G`) | true; [DGNO] Prop. 4.26 | C01 |
| 2.2 `D ≃ (D_G)^G`, `(C^G)_G ≃ C` | `D = Rep(G)`; `C = Vec` | `Vec^G = Rep(G)`; `Rep(G)_G = Vec` | hypotheses equal [EGNO] Thm 8.23.3; [DGNO] Thm 4.18, Prop. 4.19 | none |
| 3.1 crossed braiding and braiding on `C^G` | `X ∈ C_e`; types of both hexagons | `c: X⊗Y → T_e(Y)⊗X ≅ Y⊗X`; `(v_g ⊗ id)∘c: X_g⊗Y → Y⊗X_g` | matches [EGNO] Def. 8.24.1, (8.108) | N03 |
| 3.2 nondegeneracy criterion | `D = Rep(G)`, `G ≠ 1`; `D = Z(Vec_G)` | degenerate, grading on Vec not faithful, `Vec` nondegenerate; nondegenerate, `Vec_G` faithful, neutral `Vec` | both directions hold; faithfulness essential; [DGNO] Prop. 4.56(ii) | R01 |
| Worked example: pre-metric quotient | `q(b+h) = q(b) q(h) b(b,h)`; `H = 0` with degenerate `B` | `= q(b)` for `h` isotropic in the radical; quotient degenerate | true; [EGNO] Example 8.23.7 | C03 |
| Worked example: weak action on Vec | monoidal versus linear actions | monoidal: unique, gives `Rep(G)`; linear only: classes in `H²(G, k×)` | true | none |

- Source locators checked against the text: 21 (13 in [EGNO], 8 in [DGNO]); every one the README gives, plus those listed in C01.
- Library declarations opened at the pin: `CategoryTheory.HalfBraiding`, `CategoryTheory.Center` (`Mathlib/CategoryTheory/Monoidal/Center.lean`); `Functor.Monoidal`, `LaxMonoidalFunctor` (`Mathlib/CategoryTheory/Monoidal/Functor.lean`); `NatTrans.IsMonoidal`; `Functor.Braided`; `HasShift`; `Discrete.monoidalFunctor`; `TauCeti.frobeniusPerronGlobalDim`. Neither library has equivariantization of a tensor category, a crossed product category or a `G`-crossed structure.
- Cross-roadmap citations resolved: 9 roadmaps (six at their open heads, InductionRestriction, CohomologyOfGroups and PivotalSpherical on main); TannakianCategories' scope does cover super fibre functors and Deligne's theorems.
- Dependency check: `depcheck: 47 roadmaps, 201 edges, 0 problem(s)`; no UPWARD or CYCLE line. None of the five supplier roadmaps cites this one; FusionExtensionsAndBrauerPicard and ConcreteFusionCategories do, and are not suppliers here.
- Elaboration: not run, there is no Lean file (R03); the `#check` comparison was therefore not possible.
- Downstream use: `D ≃ (D_G)^G` ([EGNO] Thm 8.23.3), 9 clauses: fusion `D` over `k` → PivotalSpherical Layer 6; `Rep_k(G)` → Tau Ceti `Action`/PivotalSpherical Layer 7; `Z(D)` → Mathlib `Center`; braided `j` → Mathlib `Functor.Braided`; full faithfulness → Mathlib; `A` → 2.1; `⊗_A` → 2.1 with TensorMoritaAndCentres §0.1; action on `D_G` → 2.2; `(–)^G` → 1.1 (and R02).
- Downstream use: the nondegeneracy criterion ([DGNO] Prop. 4.56), 5 clauses: braided fusion `D` → Mathlib/PivotalSpherical; crossed structure on `D_G` → 3.1–3.2; grading faithful → 3.1; centralizer of `Rep(G)` over `k` → no provider when `k ≠ ℂ` (R01); nondegenerate over `k` → no provider when `k ≠ ℂ` (R01).
- Downstream use: FusionExtensionsAndBrauerPicard §§4.1–4.2, 3 clauses: braided `G`-crossed definition with crossed hexagons → 3.1; crossed product → 1.3; Morita witness between `C^G` and `C ⋊ G` → 1.3.

Overlap check: read FusionExtensionsAndBrauerPicard, ConcreteFusionCategories, TensorMoritaAndCentres, FiniteTensorAndExactModuleCategories, BraidedFusionAndModularData, TensorFibreFunctorsAndReconstruction, PivotalSpherical and SheafTheoreticSmithTheory §7.3 (PresentationsOfMonoidalCategories and OcneanuRigidity searched for the objects only: no mention); braided `G`-crossed categories and crossed products: this roadmap (the first two cite it); pre-metric quotient: ConcreteFusionCategories §2.2 (C03); the category of equivariant objects: SheafTheoreticSmithTheory §7.3 on main (R02); the central algebra `R(𝟙)` of TensorMoritaAndCentres §3.1 is a different object from `A = j(Fun(G,k))`.

Source independence: 7 passages compared with 2 sources, none shared (longest common run three words); largest share EGNO, 4 of 6 in-text locators; contents compared with EGNO: independent (the material is drawn from its §§2.7, 4.15, 7.12, 8.23, 8.24, which are not a run; the braided half of §8.23 is placed in Layer 3; the order action → equivariantization → inverse → crossed structure is forced by the *Needs:* lines of 1.1, 2.1 and 3.2).

Research link: Layer 2 is the Bruguières–Müger de-equivariantization as in Drinfeld–Gelaki–Nikshych–Ostrik 2010, Theorem 4.18; Layer 3 is the Kirillov–Müger correspondence ([EGNO] Theorem 8.24.3; [DGNO] Theorem 4.44, Proposition 4.56), consumed by the extension theory planned in FusionExtensionsAndBrauerPicard. Rests on [EGNO] §8.24 and [DGNO] §4, both read.

## Not verifiable

- The authors' errata to [EGNO] cited in 3.1 and the References: no location is given and I did not locate it; the misprint it presumably corrects is visible in the text I read (Source issues).
- Agreement of the numbering of the author's final version of [EGNO] with the printed book: the copy read is marked as the author's final version; printed page numbers were read from its running heads.

Automatic checks set aside as false positives: none (the one failed check, that the folder holds its `Suggested.lean`, is real and is R03).

## Source issues

- **Misprint** in EGNO at the proof of Theorem 8.23.3, p. 250: the source says the arrow from `A ⊗ N` to `N ⊗ A` is `γ_N`, having declared `γ_X` as a map `X ⊗ A → A ⊗ X`; it should be `γ_N⁻¹`; affects nothing.
- **Misprint** in EGNO at Definition 8.24.1, diagram (8.105), p. 254: the source says the tensorator out of `T_g(T_h(Y) ⊗ X)` has index `T_g(Y), X`; it should be index `T_h(Y), X`; affects nothing.
- **Misprint** in EGNO at Remark 4.15.7, p. 87: the source says the duality between `C^G` and `C ⋊ G` is in Example 7.12.19, which treats `Vec` only; it should be Example 7.12.25; affects nothing.

## For the human reviewers

- **Not tested.** No Lean file exists in this folder, and the description says the same holds for all seven companion pull requests and that drafting was AI-assisted with author-side review only (pull request description, "Validation and dependencies").
- **Scope of the series.** Two suppliers of this roadmap cite each other at their open heads: TensorMoritaAndCentres §3.1 needs TensorFibreFunctorsAndReconstruction §0.1, whose §0.2 needs TensorMoritaAndCentres §2.1. The sections are acyclic; the merge order of the two folders is yours to settle.
