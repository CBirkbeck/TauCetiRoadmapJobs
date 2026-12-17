# Review of FullCentresAndModularInvariants (pull request #6689 at 3574989)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons: §1.2 plans again the canonical algebra `⨁ S ⊠ S∨` of a fusion category, with its dual-basis multiplication and its independence of choices, which PivotalSpherical §6.5 on main already owns; and the folder has no `Suggested.lean`, although the full-centre universal property and its Morita invariance can be stated at the pins. The mathematics checked against Kong–Runkel and Davydov is sound, including the dual-index convention and the crossing in the product algebra. There are six small corrections and one format note, none blocking, and two points for the human reviewers.

## R01 (P2) — §1.2 builds the canonical algebra of the doubled category a second time; PivotalSpherical §6.5 already owns it

§1.2 (lines 206–213) asks to construct `Q = E⁻¹ R(𝟙)`, prove that its underlying object is `⨁_i U_i ⊠ U_i∨`, give "the finite-sum multiplication formula using dual bases of fusion Hom spaces", and prove "independence from representatives and dual bases". PivotalSpherical §6.5 on main ("The canonical algebra and Hopf bimodules", `TauCetiRoadmap/PivotalSpherical/README.md` lines 249–270) already plans exactly this for any fusion category: the internal end `A` of `𝟙` for the action of `C ⊠ Cᴹᵒᵖ`, with underlying object `⨁ S, S.repr ⊠ ᘁS.repr`, a multiplication whose dual-basis description must agree with the internal-end one, comparison isomorphisms under changes of simple representatives and dual bases, and the functor `V ↦ (V ⊠ 𝟙) ⊗ A`, which is this roadmap's `E⁻¹ R(V)`. The right adjoint of the tensor functor `C ⊠ Cᴹᵒᵖ → C` at `𝟙` is that internal end, so for braided `C` the two are one object under `Cᴹᵒᵖ ≃ C^rev`. Two roadmaps would each build it, and §1.2's *Needs:* line and the PivotalSpherical contract (lines 366–371) name §§3.1–3.4 and 6.4 but not §6.5.

The smallest change: in §1.2 cite PivotalSpherical §6.5 for the algebra, its dual-basis multiplication and its independence of choices, and keep here only what is new: the transport along the braided identification `Cᴹᵒᵖ ≃ C^rev`, the algebra isomorphism of the result with `E⁻¹ R(𝟙)` for the centre adjunction, and commutativity in `C ⊠ C^rev`. Add §6.5 to the *Needs:* line, to the PivotalSpherical contract and to the scope paragraph that says the "fusion product model" is "developed here" (line 327).

## R02 (P2) — The folder has no `Suggested.lean`, and at least two headline statements are statable at the pins

A roadmap's Lean file is its acceptance test; without it nothing fixes the form of the full centre against the pinned `CategoryTheory.Center` and `Mon`, and a reader is not told which headlines cannot be stated yet. The folder holds only `README.md` and `metadata.toml` (the description says so). The universal property of §0.1 and the Morita invariance of §1.1 need no carrier beyond Mathlib's: the following elaborates at the pins with `sorry` as its only warning (imports `Mathlib.CategoryTheory.Monoidal.Center`, `…Monoidal.Bimod`, `…Monoidal.CommMon_`).

    def IsCentralMap (A : Mon C) (Z : Center C) (ζ : Z.1 ⟶ A.X) : Prop :=
      (ζ ▷ A.X) ≫ MonObj.mul = (Z.2.β A.X).hom ≫ (A.X ◁ ζ) ≫ MonObj.mul
    structure IsFullCentre (A : Mon C) (Z : Center C) (ζ : Z.1 ⟶ A.X) : Prop where
      central : IsCentralMap A Z ζ
      lift : ∀ (W : Center C) (η : W.1 ⟶ A.X), IsCentralMap A W η →
        ∃! f : W ⟶ Z, f.f ≫ ζ = η
    theorem fullCentre_morita (A B : Mon C) (X : Bimod A B) (Y : Bimod B A)
        (h₁ : Nonempty (X.tensorBimod Y ≅ Bimod.regular A))
        (h₂ : Nonempty (Y.tensorBimod X ≅ Bimod.regular B))
        (Z W : Center C) (ζ : Z.1 ⟶ A.X) (η : W.1 ⟶ B.X)
        (hZ : IsFullCentre A Z ζ) (hW : IsFullCentre B W η) :
        Nonempty (Z ≅ W) := by sorry

(with `[HasCoequalizers C]` and the two tensor-colimit instances `Bimod.tensorBimod` asks for; the README does not mention these hypotheses, and the conclusion should be an isomorphism of algebras in the centre). The smallest change: add `Suggested.lean` stating the headlines that are statable (the universal property with its commutative algebra structure, existence in the fusion setting, Morita invariance; the Kong–Runkel equivalence and the two commutation identities if the trace pairing and `M_A` can be written on the carriers of BraidedFusionAndModularData's Lean file), and name in its module docstring each headline that is not statable and the carrier it lacks (the braided Deligne product and the equivalence `E` are the likely ones).

## C01 — The matrix T here is the diagonal of twists, while the supplier cited for the S/T identities uses inverse twists

The conventions (line 83) say "T is the diagonal matrix of ribbon twists"; BraidedFusionAndModularData, cited in §2.2 for the S/T identities, fixes `T_ii = θ_i⁻¹` in its conventions and in its Lean definition of the T-matrix. The theorem `T M_A = M_A T` is the same for both (a matrix commutes with an invertible diagonal matrix exactly when it commutes with its inverse), but a reader who combines §2.2 with the supplier's `(ST)³` identity gets the wrong Gauss sum. Use the supplier's T, or add the sentence that the two differ by inversion and that the commutation statement does not see it. In the same line, §§3.1–3.2 of that supplier (Gauss sums, the projective action) are in the *Needs:* of §2.2, and nothing in §2.2 uses them.

## C02 — In §2.1 "the central tensor functor" applied to the doubled full centre must be the tensor-product functor to C

The conventions reserve "the central tensor functor" for `E : C ⊠ C^rev → Z(C)` (line 54). Applied to `E⁻¹ Z(A)` it returns `Z(A)` in `Z(C)`, not an algebra in `C` that can decompose into internal endomorphism algebras of simple A-modules (lines 244–246). What [KR] §4.1 uses is `T : C ⊠ C^rev → C`, that is `F ∘ E`. Say "the tensor-product functor `F ∘ E`".

## C03 — Two locators in the references name the wrong sections

In [DG] (arXiv v1) the full centre is §2.4 and modular invariants are §2.6; §2.3 is local modules. "§§2.3–2.5 (full centres, algebra realizations and modular invariants)" should read §§2.4–2.6. In [EGNO], §§8.20–8.21 are centralizers, non-degeneracy and dimensions of centralizers; modular data (the S-matrix, Verlinde, Gauss sums, the modular group) are §§8.13–8.17, and §8.27 is titled "Other results".

## C04 — The ambient category of §§0.1, 0.2 and 1.1 is left between the fusion convention and "the general theorem"

The conventions put every general construction in a fusion category over an algebraically closed field of characteristic zero, where the counit of `F ⊣ R` is always epic; yet §0.2 asks to "keep the conditional general theorem with its epic-counit hypothesis intact" and its Check warns against "arbitrary categories". Under the fusion reading that hypothesis is always true and the conditional theorem asks for nothing; under the other, the class of categories is not stated. [D] states the universal property (§4), its algebra structure (Proposition 4.1) and Morita invariance (Theorem 6.2, Corollary 6.3) for any monoidal category, and Theorem 5.4 for a monoidal category whose forgetful functor has a right adjoint with epic counit. State §0.1 and the first two paragraphs of §1.1 for a monoidal category (existence as a hypothesis), the conditional theorem of §0.2 with the hypotheses that the left centre of `R(A)` exists and the counit is epic, and keep the fusion convention for the existence theorem.

## C05 — `Coalgebra.IsFrobenius` is already in the pinned Mathlib

The contract (lines 383–385) attributes `Coalgebra.IsFrobenius` to the open Mathlib pull request [M1]. It is declared at the pin in `Mathlib/RingTheory/Coalgebra/IsFrobenius.lean`. Cite it there; `FrobeniusAlgebra`, `IsSymmAlg` and `IsSeparatingLeftAlg` are not at the pin.

## C06 — The Check of §0.1 does not show the failure of functoriality it stands beside

§0.1 says covariant functoriality fails for arbitrary algebra maps, and its Check uses `k → Mat₂(k)`. There the full centres are `k` and `k` and the inclusion does induce a map, so the example does not separate the two notions; the sentence about "the composite of an arbitrary central map" is also hard to parse. The diagonal subalgebra `k × k → Mat₂(k)` does: its centre is `k × k`, of dimension 2, and the composite to `Mat₂(k)` is not central (`e₁₁` does not commute with `e₁₂`), so no map to the centre `k` of `Mat₂(k)` is compatible with it.

## N01 — Mathlib pull-request numbers and a time-bound sentence in the contract

[M1] and [M2] are cited by pull-request number, and "Adopt the Mathlib interfaces when they land" (line 390) dates the text. The three names that exist only in those open pull requests are in code font, so a reader cannot tell them from declarations at the pin; say that they are proposed names.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 central-map condition and terminal object | Vec_k with A = Mat₂(k); A = k × k | typed: F(Z)⊗A → A on both sides; centre k (dim 1); centre k × k (dim 2) | agrees with [D] §4, Prop. 4.1 | C04, C06 |
| 0.2 left centre and Z(A) ≅ C_l(R(A)) | Vec (R = id); fusion model R(A) = ⨁ S⊗A⊗S∨ | counit = identity; counit = projection on the summand S = 𝟙, split epi | [D] Thm 5.4 has the epic-counit hypothesis | C04 |
| 0.2 trace pairing | Mat_n(ℂ), n = 1, 2 | Tr(L_ab) = n·Tr(ab): Tr(ab) and 2Tr(ab); nondegenerate since n ≠ 0 in characteristic 0 | agrees with [KR] (1.1), Lemma 2.3 | none |
| product-algebra crossing (conventions) | R(1)⊗Ã → R(A) under the adjunction | with c_{Ã,R(1)}⁻¹: (id⊗β)∘c⁻¹ = β⊗id by naturality in C; with the half-braiding of R(1): summands S ≠ 𝟙 of A contribute, not equal | the stated crossing is the right one for the positive embedding of A | none |
| 1.1 module centre and Morita transport | Mat_n(ℂ) and ℂ in Vec | centres ℂ and ℂ; dimensions n² and 1 | [D] §6, Thm 6.2, Cor. 6.3 | C04 |
| 1.2 doubled model | Vec; pointed ℤ/3 | Q = ℂ; Q = ⨁_a a ⊠ (−a), dim 3 = Dim(C), Hom(𝟙,Q) of dim 1 | [KR] §2.2, (2.8); [D] Prop. 8.1, Rem. 8.2 | R01 |
| 2.1 Kong–Runkel criterion | Vec; unit algebra in ℤ/3 | all Mat_n one class, Z = ℂ; Z(𝟙) = Q, dim 3, haploid | [KR] Thm 1.1, Prop. 2.7(ii), Prop. 4.10, Rem. 1.2(ii) | C02 |
| 2.2 M_A, dual index | unit algebra, ℤ/3 | M = identity; undualized = swap of 1, 2; differ | Z_ij of [KR] is undualized, M = Z·C | none |
| 2.2 S M = M S | M = Z·C with Z S = S Z ([KR] proof of 2.7) | C S = S C since S_{i*,j} = S_{i,j*}; so M S = S M | holds | none |
| 2.2 T M = M T | twist of U_i ⊠ U_j∨ in C ⊠ C^rev | θ_i θ_j⁻¹ = 1 on the support; θ_{j*} = θ_j; same for T and T⁻¹ | holds for either T | C01 |
| 2.2 dimension identity | unit algebra in ℤ/3; Vec | Σ δ_ij·1·1 = 3 = Dim(C); [1], 1 = 1 | holds; M(0,0) = Z_00 = dim End_{A|A}(A) = 1 | none |
| Lean | no file in the folder | scratch statement of 0.1 and Morita invariance elaborates, `sorry` only | statable | R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TensorMoritaAndCentres §3.1 | yes | yes | centre, forgetful functor F, half-braiding comparison |
| 0.2 | TensorMoritaAndCentres §3.1 | yes | yes | right adjoint R, projection formula |
| 0.2 | PivotalSpherical §2.1 | yes | yes | scalar traces |
| 0.2 | PivotalSpherical §§3.1–3.4 | yes | yes | pairing, dual bases, split simple families, field case |
| 0.2 | PivotalSpherical §11.1 | yes | yes | `I X = ⨁ S ⊗ X ⊗ Sᘁ`, adjoint to the forgetful functor |
| 1.1 | TensorMoritaAndCentres §§0.1–0.2 | yes | yes | balanced products; module functors and bimodules |
| 1.1 | FiniteTensorAndExactModuleCategories §§1.1–1.2, 3.1 | yes | yes | module functors, algebra modules, internal Hom |
| 1.2 | BraidedFusionAndModularData §§0.2, 1.2 | yes | yes | functor to the centre; equivalence when nondegenerate |
| 1.2 | PivotalSpherical §§3.1–3.4, 6.4 | yes | yes | Deligne product; §6.5 owns the algebra and is not cited (R01) |
| 1.2 | TensorMoritaAndCentres §3.1 | yes | yes | `R(𝟙)` commutative, projection formula |
| 2.1 | TensorMoritaAndCentres §§0.1–0.2 | yes | yes | bimodule witnesses |
| 2.1 | FiniteTensorAndExactModuleCategories §§1.1–1.2, 3.1 | yes | yes | internal endomorphism algebras |
| 2.1 | PivotalSpherical §§3.1–3.4, 6.2 | yes | yes | global dimension |
| 2.2 | BraidedFusionAndModularData §§1.1, 2.1–2.2 | yes | yes | S, its symmetry, `S² = dim(C) E` |
| 2.2 | BraidedFusionAndModularData §§3.1–3.2 | yes | not used | T there is the inverse twist (C01) |
| 2.2 | PivotalSpherical §§2.1, 3.1–3.4, 10.1 | yes | yes | traces, completeness relation, ribbon twist |

- Source locators checked against the text: 14 ([KR] Thm 1.1, Rem. 1.2, §2.1 with Lemma 2.3, §2.2, §2.3 with Def. 2.4, 2.6 and Prop. 2.7, §3, §4 with Prop. 4.3 and 4.10; [D] §4, Thm 5.4, Thm 6.2, Cor. 6.3, §8; [DG] §§2.4–2.6; [EGNO] section titles).
- Library declarations opened at the pin: `CategoryTheory.Center`, `HalfBraiding`, `Center.forget` (`Mathlib/CategoryTheory/Monoidal/Center.lean`); `Bimod`, `Bimod.regular`, `Bimod.tensorBimod` (`Mathlib/CategoryTheory/Monoidal/Bimod.lean`); `Coalgebra.IsFrobenius` (`Mathlib/RingTheory/Coalgebra/IsFrobenius.lean`); `TauCeti.RibbonCategory`, `TauCeti.IsSplitSimpleFamily`.
- Cross-roadmap citations resolved on main: 16, all found; two prose mentions (TensorGroupActionsAndEquivariantization §0.3, ModularDataClassificationCertificates) found.
- Dependency check: `depcheck: 38 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line. All four suppliers are on main.
- Automatic checks: one failure, the missing `Suggested.lean`, raised as R02. No elaboration of a roadmap file was possible; the scratch statement in R02 elaborated with `sorry` as its only warning. No `#check` comparison was run, there being no declaration.
- Downstream use: Kong–Runkel equivalence (Summary; [KR] Thm 1.1), 6 clauses: modular category → conventions and BraidedFusionAndModularData §1.2; simple algebra → conventions, Mathlib `Bimod.regular`; trace-nondegenerate → conventions and §0.2; Morita equivalence → TensorMoritaAndCentres §§0.1–0.2; Z(A) → §0.1, existence §0.2; isomorphism of algebras in the centre → Mathlib `Mon (Center C)`.
- Downstream use: S M_A = M_A S and T M_A = M_A T (Summary), 6 clauses: M_A → conventions and §2.2; E⁻¹ → BraidedFusionAndModularData §1.2; Deligne product → PivotalSpherical §6.4; simple representatives and dual permutation → PivotalSpherical §3.4 and conventions; S → BraidedFusionAndModularData conventions and §1.1; T → the same, up to inversion (C01).

Overlap check: read FiniteGroupCentralAlgebras (#6691), ConcreteFusionCategories, TensorMoritaAndCentres, FusionExtensionsAndBrauerPicard, and by object PivotalSpherical; the canonical algebra `⨁ S ⊠ S∨` is shared with PivotalSpherical §6.5, its owner (R01); `R(𝟙)` in the centre is owned by TensorMoritaAndCentres §3.1 and cited; the full centre of an algebra is owned here alone (FiniteGroupCentralAlgebras says so and consumes nothing of it).

Source independence: 9 passages compared with 3 sources ([KR], [D], [DG]), none shared beyond formulas and standard names; largest share [KR], 6 of 15 locators; contents compared with [KR] and [D]: sections 0.1, 0.2, 1.1, 1.2 run in the order of [D] §§4, 5, 6, 8, an order the *Needs:* lines force (0.2 needs 0.1; 1.1 needs 0.1–0.2; 1.2 needs 0.2 and 1.1), with material of [KR] §§2.1–2.3 inside 0.2 and 1.2 and Layer 2 from [KR] §§3–4: independent.

Research link: Layer 2 is the theorem of Kong–Runkel (2008) that full centres classify Morita classes of simple non-degenerate algebras in a modular tensor category; Layers 0–1 are Davydov's universal full centre (2010); both serve the algebraic description of rational conformal field theories (Fuchs–Runkel–Schweigert, Fjelstad et al.). Rests on the README references and [KR] §1.

## Not verifiable

- The Mathlib pull requests [M1] and [M2] exist and are open; their contents were not read against the two descriptions in the references.
- [EGNO] §§7.12–7.16 were checked by section title only; no statement of the README rests on them alone.

## Source issues

- none

## For the human reviewers

- The README ends with the line "Prepared aided by Muse Spark and Codex." (line 424), where the author's roadmaps on main carry an "Authorship and sources" paragraph after the summary; whether and where such a line stands is yours to decide.
- The contract "From Mathlib and Tau Ceti" (lines 383–391) follows the designs of two open, unmerged Mathlib pull requests; whether a roadmap may take its interface from unmerged work is a matter of policy.
