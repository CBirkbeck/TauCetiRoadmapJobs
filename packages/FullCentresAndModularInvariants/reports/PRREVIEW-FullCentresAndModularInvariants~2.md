# Review of FullCentresAndModularInvariants (pull request #6689 at ab9864c)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the existence theorem in `Suggested.lean` has lost its ground field, so it asserts full centres in every finite semisimple rigid abelian monoidal category with simple unit, where the README and its suppliers work over an algebraically closed field of characteristic zero. Both findings of the previous review are otherwise repaired (the canonical algebra is now taken from PivotalSpherical §6.5; the Lean file exists and elaborates), and the mathematics checked against Kong–Runkel and Davydov is sound. There are four small corrections and two format notes, none blocking, and one point of policy for the human reviewers.

## R01 (P2) — `fullCentre_exists` is stated with no ground field: the Lean theorem is not the README's existence theorem

The README proves existence "in the fusion setting" of its conventions: an algebraically closed field `k` of characteristic zero, a `k`-linear rigid fusion category with finite-dimensional Hom spaces (conventions, lines 39–43; §0.2, lines 152–157). In `TauCetiRoadmap/FullCentresAndModularInvariants/Suggested.lean` these hypotheses stand only in a `variable` block (lines 57–62), and a theorem keeps only the section variables its statement mentions. The elaborated type of `fullCentre_exists` (line 66) is

    ∀ {C} [Category C] [MonoidalCategory C] [Abelian C] [MonoidalPreadditive C] [RigidCategory C]
      [IsFiniteSemisimpleCategory C] [Simple (𝟙_ C)] [EssentiallySmall C] [Fintype (SimpleClasses C)]
      (A : Mon C), Nonempty (FullCentre A)

with no `k`, `Field`, `IsAlgClosed`, `CharZero`, `Linear`, `MonoidalLinear` or `FiniteDimensional`. As written it applies to the real representations of ℤ/3 (the rotation representation has endomorphism ring ℂ, so the simples are not split) and to ℤ/p-graded vector spaces over an algebraically closed field of characteristic p; neither is in the README's scope. The route of §0.2 does not reach them either: the model of the right adjoint it names, PivotalSpherical §11.1 and the pinned `forget C ⊣ induction k C`, takes `k` and split simples. I do not claim the wider statement is false; it is a different theorem, with no source and no route here, and the acceptance test would be failed by a correct implementation of §0.2.

The smallest change: carry the binders in the theorem's own signature. This elaborates at the pins with `sorry` as its only warning and keeps every hypothesis:

    theorem fullCentre_exists {C : Type u} [Category.{v} C] [MonoidalCategory C]
        (k : Type w) [Field k] [IsAlgClosed k] [CharZero k]
        [Abelian C] [MonoidalPreadditive C] [RigidCategory C] [Linear k C] [MonoidalLinear k C]
        [IsFiniteSemisimpleCategory C] [∀ X Y : C, FiniteDimensional k (X ⟶ Y)]
        [Simple (𝟙_ C)] [EssentiallySmall.{w} C] [Fintype (SimpleClasses C)] (A : Mon C) :
        Nonempty (FullCentre A)

If the field-free statement is the one intended, the README's §0.2 must state it with its own hypotheses, a route and a source.

## C01 — The description still says the pull request has no Lean file

"README and metadata only: no Lean/Lake was run locally and no Lean elaboration result is claimed." The head adds `Suggested.lean` with five declarations (`IsCentralMap`, `IsFullCentre`, `FullCentre`, `fullCentre_exists`, `fullCentre_morita`), and §1.2 now takes the canonical algebra from PivotalSpherical §6.5. Text that would be right: "README, `Suggested.lean` (the full-centre universal property, existence in the fusion setting, Morita invariance) and metadata; PivotalSpherical §6.5 is a supplier of §1.2."

## C02 — The bimodule form of Morita invariance needs coequalizers preserved by the tensor product, which §1.1 does not say

§1.1 states the transport "in the general monoidal scope" and then deduces `Z(A) ≅ Z(B)` "for algebra Morita witnesses A,B". `fullCentre_morita` states the bimodule form, and for the balanced products `X ⊗_B Y` to exist it assumes `HasCoequalizers C` and that tensoring on either side preserves them (Lean lines 73–75; Mathlib's `Bimod.tensorBimod` requires this). In a bare monoidal category only the module-equivalence form of [D] Corollary 6.3 makes sense. Add the clause to §1.1 and to the convention on Morita equivalence (lines 58–62): the bimodule-witness form is stated where coequalizers exist and are preserved by tensoring on both sides.

## C03 — The contract with BraidedFusionAndModularData lists §§3.1–3.2, which no section now uses

After the repair of the T convention, the *Needs:* line of §2.2 cites §§1.1 and 2.1–2.2 only, but the contract (line 383) still says "§§2.1–2.2 and 3.1–3.2 supply categorical S/T identities and charge conjugation". Gauss sums and the projective action are not used; the matrix `T_ii = θ_i⁻¹` and the matrix `E` of charge conjugation are fixed in that roadmap's conventions, and the duality formulas for S are in its §1.1. Drop §§3.1–3.2 from the contract, or say what of them is used and add them to the *Needs:* line.

## C04 — [KR] does not prove the S-intertwining identity at the place cited; it quotes it

The references say the "multiplicity and S-intertwining formulas occur in the proof of the proposition on properties of Z(A) in §2.3". They occur there, but the proof of [KR] Proposition 2.7 takes `Σ_k Z_ik s_kj = Σ_l s_il Z_lj` from two other papers (its [Fj2], equation (A.3), with [Fu1], equation (5.65) and Theorem 5.1), and `Z_00 = dim Hom_A|A(A,A)` from [Fj2] (A.2). An implementer who opens [KR] for the trace-intertwiner lemma of §2.2 finds no argument. Say in the reference that [KR] quotes the identity and name where it is proved; I did not open those two papers.

## N01 — The Lean names do not appear in the README, and the Morita theorem concludes `Nonempty` of an isomorphism under a name that does not say so

None of the five declarations is named in §§0.1, 0.2 or 1.1, so a prose statement cannot be matched to its formal one. `fullCentre_morita` concludes `Nonempty (ZA.Z ≅ ZB.Z)`; a name of the form `nonempty_…_iso` would say that the isomorphism is asserted to exist and is not given as data. The module docstring's title would read "…: target signatures".

## N02 — Mathlib pull-request numbers in the references

[M1] and [M2] are still cited by pull-request link; the text around them now says correctly which names are at the pin and which are proposed.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 central map, terminal object ([D] §4, Prop. 4.1) | Vec_k, A = Mat₂(k), k × k; A = 𝟙 in fusion C | centres k (dim 1), k × k (dim 2); for A = 𝟙 every ζ is central, terminal object is R(𝟙), not 𝟙 | agrees with README and Lean `IsCentralMap` (β : F(Z)⊗A ≅ A⊗F(Z)) | none |
| 0.1 Check, no covariant functoriality | k × k → Mat₂(k) | e₁₁e₁₂ = e₁₂, e₁₂e₁₁ = 0; diag(a,b) = g(a,b)·I forces a = b | no compatible map; Check true | none |
| 0.2 left centre, Z(A) ≅ C_l(R(A)) ([D] Thm 5.4; [KR] §1, Def. 2.4) | Vec (R = id); fusion R(A) = ⨁ S⊗A⊗S∨ | condition m∘c_{B,B}∘(i⊗id) = m∘(i⊗id) as in [KR]; counit = projection on S = 𝟙, split epi | epic-counit hypothesis is in [D] Thm 5.4 | none |
| 0.2 trace pairing ([KR] (1.1), Lemma 2.3) | Mat_n(ℂ), n = 1, 2 | Tr(L_ab) = n·Tr(ab): Tr(ab), 2Tr(ab); m∘Δ = id, ε∘η = dim A | nondegenerate; Check true | none |
| 0.2 existence, Lean `fullCentre_exists` | elaborated type; Rep_ℝ(ℤ/3); Vec_{ℤ/p} in characteristic p | no field in the type; End(rotation) = ℂ ≠ ℝ; global dimension p = 0 | Lean wider than README | R01 |
| product-algebra crossing (conventions; [KR] §2.3) | B ⊗ D | c_{B,D}⁻¹ : D⊗B → B⊗D, as in [KR]; c_{D,B} gives the other product | types match | none |
| 1.1 module centre, Morita transport ([D] Prop. 6.1, Thm 6.2, Cor. 6.3) | Mat_n(ℂ) and ℂ in Vec; A = B, X = Y = regular | centres ℂ, ℂ; dims n², 1; unique ζ-compatible iso | true; Lean needs coequalizers | C02 |
| 1.2 doubled model ([KR] §2.2 (2.8), §2.3; [D] Prop. 8.1, Rem. 8.2) | Vec; pointed ℤ/3 | Q = ℂ; Q = ⨁_a a ⊠ (−a), dim 3 = Dim(C), Hom(𝟙,Q) dim 1 | canonical algebra now cited from PivotalSpherical §6.5 | none |
| 2.1 Kong–Runkel ([KR] Thm 1.1, Prop. 2.7, 4.3, 4.10) | Vec; unit algebra in ℤ/3 | all Mat_n one class, Z = ℂ; Z(𝟙) = Q, dim 3, haploid | hypotheses match: simple, non-degenerate, modular over ℂ | none |
| 2.2 M_A dual index | unit algebra, ℤ/3 | M = identity; [KR]'s Z_ij = δ_{j,i*} = swap of 1, 2; M = Z·C | Check true | none |
| 2.2 S M = M S | Z S = S Z, C S = S C | M C S = S M C ⇒ M S C = S M C ⇒ M S = S M | holds; [KR] quotes Z S = S Z | C04 |
| 2.2 T M = M T | twist on U_i ⊠ U_j∨ in C ⊠ C^rev | θ_i θ_j⁻¹ = 1 on the support; same for inverse twists | holds | C03 |
| 2.2 dimension identity ([KR] (2.11)) | unit algebra in ℤ/3; Mat_n in Vec | Σ δ_ij·1·1 = 3 = Dim(C); [1], 1 = 1 | holds, M(0,0) = 1 | none |
| Lean `FullCentre` | does it fix the algebra structure | ζ∘F(m) = μ∘(ζ⊗ζ) is central from Z⊗Z, so m is the unique lift | determined | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TensorMoritaAndCentres §3.1 | yes | yes | centre, forgetful functor |
| 0.2 | TensorMoritaAndCentres §3.1 | yes | yes | right adjoint R, projection formula |
| 0.2 | PivotalSpherical §2.1 | yes | yes | scalar traces |
| 0.2 | PivotalSpherical §§3.1–3.4 | yes | yes | pairing, dual bases, split simple families |
| 0.2 | PivotalSpherical §11.1 | yes | yes | `I X = ⨁ S ⊗ X ⊗ Sᘁ`, adjoint to the forgetful functor; needs `k` (R01) |
| 1.1 | TensorMoritaAndCentres §§0.1–0.2 | yes | yes | balanced products, with coequalizer hypotheses (C02) |
| 1.1 | FiniteTensorAndExactModuleCategories §§1.1–1.2, 3.1 | yes | yes | module functors, algebra modules, internal Hom |
| 1.2 | BraidedFusionAndModularData §§0.2, 1.2 | yes | yes | functor `C ⊠ C^revBraided → Z(C)`; equivalence when nondegenerate |
| 1.2 | PivotalSpherical §§3.1–3.4, 6.4–6.5 | yes | yes | Deligne product; canonical algebra, dual-basis product, independence of choices |
| 1.2 | TensorMoritaAndCentres §3.1 | yes | yes | `R(𝟙)` commutative, projection formula |
| 2.1 | TensorMoritaAndCentres §§0.1–0.2 | yes | yes | bimodule witnesses |
| 2.1 | FiniteTensorAndExactModuleCategories §§1.1–1.2, 3.1 | yes | yes | internal endomorphism algebras |
| 2.1 | PivotalSpherical §§3.1–3.4, 6.2 | yes | yes | global dimension |
| 2.2 | BraidedFusionAndModularData §§1.1, 2.1–2.2 | yes | yes | S, symmetry and duality, `S² = dim(C) E`; T and E in its conventions |
| 2.2 | PivotalSpherical §§2.1, 3.1–3.4, 10.1 | yes | yes | traces, completeness relation, ribbon twist |

Previous findings: R01 (canonical algebra planned twice) repaired: §1.2 now reads "Take the canonical algebra in C ⊠ Cᴹᵒᵖ … from PivotalSpherical §6.5", with §6.5 in the *Needs:* line, the contract and the scope paragraph. R02 (no `Suggested.lean`) repaired as to the file, which states the universal property, existence and Morita invariance and names §§1.2, 2.1, 2.2 as not statable; its existence theorem is R01 above. C01 (T convention) repaired in the conventions, the contract partly (C03). C02, C03, C04, C05, C06 repaired. N01 partly (N02).

- Source locators checked against the text: 15 ([KR] Thm 1.1, Rem. 1.2, §1 (1.1) and the centre conditions, Def. 2.1, 2.2, Lemma 2.3, §2.2 (2.8), Def. 2.4, 2.6, the product convention of §2.3, Prop. 2.7 and (2.11), Prop. 4.3, 4.10; [D] §4 with Prop. 4.1, §5 with Thm 5.4, Prop. 6.1, Thm 6.2, Cor. 6.3, §8 with Prop. 8.1 and Rem. 8.2; [DG] §§2.4–2.6 by heading).
- Library declarations opened at the pin: `IsFiniteSemisimpleCategory` (`TauCeti/CategoryTheory/Semisimple/Basic.lean`), `SimpleClasses` (`TauCeti/CategoryTheory/Simple/Classes.lean`), `forgetInductionAdjunction` (`TauCeti/CategoryTheory/Monoidal/Center/Induction/Adjunction.lean`), the Deligne product files under `TauCeti/CategoryTheory/Linear/DeligneProduct/` (monoidal, no braiding, no functor to the centre), `RibbonCategory`, `twist_inv_rightDual`, `Coalgebra.IsFrobenius` (`Mathlib/RingTheory/Coalgebra/IsFrobenius.lean`); `FrobeniusAlgebra`, `IsSymmAlg`, `IsSeparatingLeftAlg` are not in the pinned Mathlib.
- Cross-roadmap citations resolved on main: 15, all found (table above); prose mentions of TensorGroupActionsAndEquivariantization and ModularDataClassificationCertificates found on main.
- Dependency check: `depcheck: 39 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. All four suppliers are on main. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning (two). `#check @name` was run for the definitions and both theorems: `fullCentre_exists` loses every `k`-binder (R01); `fullCentre_morita` keeps its three colimit hypotheses; the three definitions mention only the monoidal category. One-tactic probe: `infer_instance` and `simp` fail on both theorems, and `exact?` finds only the theorem itself; nothing is padding.
- Not-statable claims of the module docstring checked: no braided structure on the Deligne product and no equivalence `E` at the pin; no trace-pairing predicate for algebra objects; the docstring is right.
- Downstream use: Kong–Runkel equivalence (Summary; [KR] Thm 1.1; consumed by SU2ModuleCategoriesAndFullCentreRealization §§2–3), 6 clauses: modular category → conventions, BraidedFusionAndModularData §1.2; simple algebra → conventions, Mathlib `Bimod.regular`; trace-nondegenerate → conventions and §0.2; Morita equivalence → TensorMoritaAndCentres §§0.1–0.2, Mathlib `Bimod.tensorBimod`; Z(A) → §0.1 and `FullCentre`, existence §0.2 (R01); isomorphism of algebras → Mathlib `CommMon (Center C)`.
- Downstream use: S M_A = M_A S and T M_A = M_A T (Summary), 6 clauses: M_A → conventions and §2.2; E⁻¹ → BraidedFusionAndModularData §1.2; Deligne product → PivotalSpherical §6.4; representatives and dual permutation → PivotalSpherical §3.4 and conventions; S → BraidedFusionAndModularData conventions and §1.1; T → the same conventions. Statement written against the pins: the repaired `fullCentre_exists` in R01.

Overlap check: read FiniteGroupCentralAlgebras (#6691), SU2ModuleCategoriesAndFullCentreRealization (#6919), ConcreteFusionCategories, TensorMoritaAndCentres, FusionExtensionsAndBrauerPicard, and by object PivotalSpherical; the full centre of an algebra is owned here alone (the first says so and consumes nothing; the second consumes §§0.2, 1.1–1.2, 2.1–2.2); the canonical algebra `⨁ S ⊠ S∨` is owned by PivotalSpherical §6.5 and cited; `R(𝟙)` is owned by TensorMoritaAndCentres §3.1 and cited.

Source independence: 10 passages compared with 2 sources ([KR], [D]), none shared beyond formulas and standard names; largest share [KR], 6 of 15 locators; contents compared with [KR] and [D]: sections 0.1, 0.2, 1.1, 1.2 run in the order of [D] §§4, 5, 6, 8, an order the *Needs:* lines force (0.2 needs 0.1; 1.1 needs 0.1–0.2; 1.2 needs 0.2 and 1.1), with material of [KR] §§2.1–2.3 inside 0.2 and 1.2 and Layer 2 from [KR] §§3–4: independent. [EGNO] was not read.

Research link: Layer 2 is the theorem of Kong–Runkel (2008) that full centres separate Morita classes of simple non-degenerate algebras in a modular tensor category; Layers 0–1 are Davydov's universal full centre (2010); both serve the algebraic description of rational conformal field theory. Rests on the README references and [KR] §1.

Scope: mainstream mathematics — Kong–Runkel, Adv. Math. 219 (2008) 1548–1576 (arXiv journal reference); Davydov, Adv. Math. 225 (2010) 319–348 and J. Algebra 323 (2010) 1321–1348 (Crossref records); Etingof–Gelaki–Nikshych–Ostrik, AMS 2015. No cited author is the pull request's author; suppliers are on main.

## Not verifiable

- [EGNO] §§7.12–7.16, 8.13–8.17, 8.20–8.21: the book was not read (no open copy); no statement of the README rests on it alone.
- The contents of the Mathlib pull requests [M1] and [M2] were not read against their descriptions in the references.
- The two papers from which [KR] takes the S-intertwining identity (its [Fj2] and [Fu1]) were not opened (C04).

Automatic checks set aside as false positives: none. The one flagged point, the `Nonempty` conclusion of the Morita theorem, is a matter of naming and is N01.

## Source issues

- none

## For the human reviewers

- The contract "From Mathlib and Tau Ceti" (README lines 406–416) takes interface shapes from two open, unmerged Mathlib pull requests ([M1], [M2]); whether a roadmap may follow unmerged designs is a matter of policy.
