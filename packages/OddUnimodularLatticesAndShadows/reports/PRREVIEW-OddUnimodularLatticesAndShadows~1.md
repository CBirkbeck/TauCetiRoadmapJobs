# Review of OddUnimodularLatticesAndShadows (pull request #7220 at 8e9b8ed)
**Verdict:** needs changes

**Summary.** Changes are needed. The README and `Suggested.lean` both state the Rains–Sloane bound for every rank n ≥ 1, but it is false in rank 23, where the shorter Leech lattice has minimum 3. The roadmap's own Check and its source both say so. There are two further findings. First, `Suggested.lean` defines its own Jacobi theta constants, and §1.2 sets as targets laws that the pinned Tau Ceti already defines and proves. Second, two Summary headlines that can be stated at the pins are missing from `Suggested.lean`: the classification in rank below 12, and the shadow and degree clauses of Hecke's theorem. There are also three small corrections and three format notes. Nothing is left for a human to decide.

## R01 (P1) — The Rains–Sloane bound is stated for every rank n ≥ 1, but it fails in rank 23

As written, the headline asks an implementer to prove something false, and the acceptance test `exists_ne_zero_norm_sq_le` (`Suggested.lean`, line 181) cannot be proved: its only rank hypothesis is `0 < finrank ℝ E`. §5.2 (lines 551–553) says that a unimodular lattice "of rank `n ≥ 1` has a nonzero vector of norm at most `2⌊n/24⌋ + 2`". The Summary (lines 29–30) says the same, with the rank-23 bound added as an extra clause rather than an exception. At n = 23 that bound is 2⌊23/24⌋ + 2 = 2. The shorter Leech lattice O₂₃ is unimodular of rank 23 with minimum 3, so it has no nonzero vector of norm at most 2. The roadmap says this itself: the Check at line 585 states that the bound fails for O₂₃, and the route at line 576 only reaches a contradiction "unless `n = 23`". Rains and Sloane's Theorem 1 states the bound with the exception "unless n = 23 when μ ≤ 3", and their Remark (1) names O₂₃ as the reason.

The fix is to state the first clause for rank n ≥ 1 with n ≠ 23, in the Summary, in §5.2 and in Lean as the hypothesis `(h23 : finrank ℝ E ≠ 23)`; that statement elaborates at the pins. The Check at lines 580–581 would then say that O₂₃ attains the exceptional bound 3 in rank 23.

## R02 (P2) — `Suggested.lean` defines its own Jacobi theta constants, and §1.2 sets as targets laws the pinned Tau Ceti already proves

As written, `delta₈`, `xi` and Hecke's theorem are built on parallel copies of theta constants the library already has. An implementer would first have to bridge these copies to Tau Ceti's, or reprove the laws for them. Tau Ceti already defines θ₂, θ₃ and θ₄ as `TauCeti.jacobiThetaTwo`, `TauCeti.jacobiThetaThree` and `TauCeti.jacobiThetaFour` (`TauCeti/Analysis/SpecialFunctions/JacobiTheta/Basic.lean`). At z = 0 these are the constants `theta₂`, `theta₃` and `theta₄` of `Suggested.lean` (lines 45–53): `theta₂ τ = TauCeti.jacobiThetaTwo 0 τ` closes with a single `simp` using `jacobiThetaTwo_def` and `thetaMultiplier_def`, and `theta₄ τ = jacobiTheta (τ + 1)` is Σ(−1)ⁿ𝔮^{n²} = `jacobiThetaFour 0 τ`.

The pin also proves, for every z, the §1.2 laws (lines 116–128) that the README asks to "prove":
- holomorphy: `differentiableOn_uncurry_jacobiThetaTwo` and its companions;
- the translations τ ↦ τ + 1: `jacobiThetaTwo_add_one`, `jacobiThetaThree_add_one`, `jacobiThetaFour_add_one`;
- the inversions: `jacobiThetaTwo_neg_inv`, `jacobiThetaThree_neg_inv`, `jacobiThetaFour_neg_inv`;
- nonvanishing of the three constants: `jacobiThetaTwo_zero_ne_zero` and its companions;
- Jacobi's quartic identity: `jacobiThetaThree_zero_pow_four`.

None of these appears under "From Tau Ceti" (lines 650–678).

The fix:
- Define `theta₂ τ := TauCeti.jacobiThetaTwo 0 τ` and `theta₄ τ := TauCeti.jacobiThetaFour 0 τ`, or use those constants directly.
- Name the declarations above in §1.2 and in the supplier contracts.
- Keep as §1.2 targets only what the pin lacks: the laws at the cusp 1, the expansions with integer coefficients, and the bound on |θ₂|.

## R03 (P2) — Two headline statements that can be stated at the pins are missing from `Suggested.lean`, and its docstring does not mention them

The first is the classification in rank below 12. The Summary (lines 26–28) lists it as a headline, and §4.3 (lines 486–488) promises it "in both models", but `Suggested.lean` does not state it. In the rational model it can be written exactly like Tau Ceti's rank-nine theorem `TauCeti.IntegralLattice.IsPosDef.nonempty_isometry_of_isUnimodular_of_finrank_le_nine`.

The second is part of Hecke's theorem. The Summary (lines 15–19) includes three clauses: the constant term is 1, the same polynomial gives the theta series of the shadow, and the degree is (n − m)/8. `existsUnique_polynomial_thetaSeries` (lines 127–131) states only existence and uniqueness with degree at most ⌊n/8⌋. All three missing clauses can be written with what the file already defines.

The two statements below elaborate against the file's definitions, with `TauCeti.LinearAlgebra.IntegralLattice.PosDef.SmallRankUnimodular` added to the imports. The fix is to add them, together with `P.coeff 0 = 1` and the degree clause, or to say in the docstring why they are left out.

```lean
theorem nonempty_isometry_of_finrank_lt_twelve {V : Type*} [AddCommGroup V] [Module ℚ V]
    (L : TauCeti.IntegralLattice V) (hpos : L.IsPosDef) (hL : L.IsUnimodular)
    (hn : finrank ℤ L < 12) :
    Nonempty (TauCeti.IntegralLattice.Isometry
      (TauCeti.IntegralLattice.unitLattice (Fin (finrank ℤ L))) L) ∨
    Nonempty (TauCeti.IntegralLattice.Isometry
      ((TauCeti.IntegralLattice.unitLattice (Fin (finrank ℤ L - 8))).orthogonalSum
        TauCeti.IntegralLattice.typeE₈RootLattice) L) := by sorry

theorem shadowTheta_eq_polynomial (hL : ZLattice.IsUnimodular L) (P : Polynomial ℤ)
    (hP : ∀ τ : ℍ, ZLattice.thetaSeries L τ =
      theta₃ τ ^ finrank ℝ E * (P.map (Int.castRingHom ℂ)).eval (xi τ)) (τ : ℍ) :
    shadowTheta L τ = theta₂ τ ^ finrank ℝ E *
      (P.map (Int.castRingHom ℂ)).eval (xi ((ModularGroup.T * ModularGroup.S) • τ)) := by sorry
```

## C01 — The Liouville part of §1.4 is Mathlib's weight-zero theorem applied to Γ_θ

The route at lines 185–194 rebuilds a norm-to-level-one argument that Mathlib already has. Mathlib's `ModularForm.eq_const_of_weight_zero` (`Mathlib/NumberTheory/ModularForms/NormTrace.lean`) proves that a weight-0 modular form of any `Subgroup.IsArithmetic` level is constant, by the same reduction. `Mathlib/NumberTheory/ModularForms/ArithmeticSubgroups.lean` provides the `IsArithmetic` instance for finite-index subgroups of `SL(2, ℤ)`, so the theorem applies to Γ_θ.

The supplier contract at lines 647–648 says "Mathlib has no theta group and no modular form on it". A reader can take this to mean that Mathlib's `ModularForm` type cannot be used on Γ_θ, which is not the case.

The fix is to cite `ModularForm.eq_const_of_weight_zero` in the route and in the *Needs:* line, so that what §1.4 still has to prove is boundedness at the two cusps, and to keep only "Mathlib has no theta group".

## C02 — Layers 1 and 2 and §3.1 carry no source locators, though the cited sources state these results

The sources already in the README give these locators:
- §1.1: Elkies, *A characterization of the ℤⁿ lattice*, the paragraph defining Γ⁺. It gives the index 3, the index 2 of Γ(2), and the description as the matrices congruent mod 2 to 1 or S.
- §2.1, unimodular case at v = 0: the same paper, eq. (8).
- §2.3: the same paper, eqs. (17) and (20); Rains–Sloane §4, eq. (16), which is the integral case with the factor (det Λ)^{1/2}.
- §2.2: Rains–Sloane Theorem 7, which gives shadow norms ≡ n/4 mod 2.

## C03 — The pull request description misstates the hypothesis of Elkies' bound on norm-2 vectors

The description says: "his bound on vectors of norm 2 for shadow minimum `n − 8`". §4.2 states the bound N₂ ≥ 2n(23 − n) for every unimodular lattice without vectors of norm 1. Equality holds exactly when the least characteristic norm is n − 8, and the least norm of the shadow is then (n − 8)/4, not n − 8. Suggested wording: "his bound N₂ ≥ 2n(23 − n) for lattices without vectors of norm 1, with equality exactly when the least characteristic norm is n − 8".

## N01 — `levelOne_weight_zero_const` (lines 203 and 647) is `ModularFormClass.levelOne_weight_zero_const`

## N02 — IntegralLattices sections are cited as "milestone 1L" and "milestones 1L and 6C"

These appear at lines 281, 329, 442, 501, 504, 517 and 621. Writing `IntegralLattices §1L` and `IntegralLattices §§1L and 6C` gives the form that the repository's tools read as a supplier citation.

## N03 — The Mathlib-vocabulary form of §4.1 spells out the parity condition that Tau Ceti names `LinearMap.BilinForm.IsCharacteristic`

The definition is in `TauCeti/LinearAlgebra/BilinearForm/Characteristic.lean`. Using it in `exists_basis_bilin_eq_ite`, or noting the equivalence, would connect the statement to `LinearMap.BilinForm.IsSymm.exists_isCharacteristic` and the mod-8 lemmas in the same file.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 theta group | T, TS, ST²S⁻¹, (TS)T(TS)⁻¹, SL₂(𝔽₂) | T: ab=1; TS: ab=−1; ST²S⁻¹=(1 0;−2 1); (TS)T(TS)⁻¹=(0 1;−1 2)=S⁻¹T⁻²; 2 of 6 mod-2 classes pass | holds; index 3, two cusps of widths 2, 1 | none |
| 1.2 theta constants | τ = i; θ₂(1−1/τ) | θ₂(i)=θ₄(i); θ₃⁴=2θ₂⁴; (e^{πi/4})⁴=−1, ⁸=1; θ₂⁸=256q(1+8q+⋯) | holds | R02 (ownership) |
| 1.3 Δ₈, ξ | products, Euler identity | Δ₈: 1, −8, 28, −64; ξ: 1, −24, 300; ξ♭=−2⁻¹²q⁻¹∏(1−q^{2k−1})²⁴; ξ♭θ₂²⁴=−2¹²η(2τ)²⁴; θ₂θ₃θ₄=2η³ | holds | none |
| 1.4 polynomials in ξ | F=ξ, 1/ξ, 1/ξ+ξ | ξ: P=X, lead (−4096)(−1/4096)=1; 1/ξ unbounded at ∞; 1/ξ+ξ satisfies d=1 | holds | C01 |
| 2.1 inversion every rank | ℤ v=0, ½; n=2k; τ=i | ℤ, v=½: (−iτ)^{1/2}Σ(−1)ᵐ𝔮^{m²}=(−iτ)^{1/2}θ₄; τ=i both Θ_L(i)>0; principal (−iτ)^{k}=(−i)^kτ^k | holds | none |
| 2.2 shadow | ℤ, E₈, D₁₂⁺, √2ℤ | S(ℤ)=ℤ+½, ¼≡1/4; E₈ min char 0; D₁₂⁺ min char 4, 24 vectors ±2eᵢ; √2ℤ: S=ℤ/√2 ⊃ L index 2 | holds | none |
| 2.3 shadow theta | ℤ, E₈, √2ℤ; derivation | 2.1 at L^∨, v=s, τ↦−1/τ gives covol L·(i/τ)^{n/2}Θ_L(1−1/τ); √2ℤ: √2(i/τ)^{1/2}(−iτ/2)^{1/2}=1 | holds | none |
| 3.1 invariant ratio | E₈, ℤⁿ | R♭=Θ_S/θ₂ⁿ; E₈: k=1, limit 1/256; ℤⁿ: k=0, limit 2ⁿ/2ⁿ=1 | holds | none |
| 3.2 Hecke | E₈, D₁₂⁺, ℤ⊕E₈, O₂₄, n=0 | c₂=N₂−2n(n−1)−c₁(2n−24); N′: E₈ 1, D₁₂⁺ 24; O₂₄ c₂=−1104+1152=48, N′₈=48; n=0 P=1 | holds | R03 (Lean clauses) |
| 4.1 Elkies ℤⁿ | n<8, E₈⊕ℤⁿ⁻⁸, (1)⊕(−1), √3ℤ, n=0 | m≡n (8), 0≤m≤n ⇒ m=n; (0;1,…,1) norm n−8; a²−b² unbounded; √3ℤ min 3≥1, not unimodular; Fin 0 basis spans ⊥ | holds | none |
| 4.2 Elkies Thm 1 | E₈, D₁₂⁺, E₈², O₂₃, Leech, n≥24 | 240=2·8·15; 264; 480−224=2⁸·1; O₂₃ 2¹²·23=94208, N₃=4600; derived N₃=8n(n−8)(28−n)/3; n≥24 equality impossible | holds | none |
| 4.3 rank < 12 | n₀=9, 10, 11, 12 | 2^{n₀−11}n₀ = 9/4, 5, 11 (not even), 24 (even, D₁₂⁺) | holds | R03 (absent in Lean) |
| 5.1 c_{2μ} | n=8, n≤23, n=23 | γ₂=144−384=−240; γ₂=2n(n+1)−48n=−2n(23−n); n=23: l=μ=1, no even j≤2 with r₁(j)>0 | holds | none |
| 5.2 Rains–Sloane | n=23 O₂₃; 24 Leech; 8 E₈ | n=23: bound 2⌊23/24⌋+2=2, O₂₃ minimum 3; Leech 4=4; E₈ 2=2 | FALSE at n=23 | R01 |
| Lean `card_isCharacteristic_norm_sq_add_eight` | n=0, n=8 | 0=2⁰·0; 2¹¹·1=2⁸·8 | holds | none |
| Lean `theta₂`, `theta₄` | unfold | e^{πiτ/4}jacobiTheta₂(τ/2,τ)=Σe^{πi(n+½)²τ}=jacobiThetaTwo 0 τ (one simp) | same object as Tau Ceti | R02 |

- Source locators checked against the text: 11 (Elkies 1995a Theorem, Introduction, eqs. (8), (17), (20); Elkies 1995b Theorem 1, eqs. (8)–(11), the paragraph after the table, eq. (12); Rains–Sloane Theorem 1 with Remark (1), Corollary 3, §4 eq. (16), §6 proof of Theorem 1).
- Library declarations opened at the pins: Mathlib `jacobiTheta_T_sq_smul`, `jacobiTheta_S_smul`, `hasSum_nat_jacobiTheta`, `differentiableAt_jacobiTheta`, `ModularFormClass.levelOne_weight_zero_const`, `ModularForm.eq_const_of_weight_zero`, `CongruenceSubgroup.Gamma`. Tau Ceti `ZLattice.thetaSeries`, `thetaCoset`, `thetaCoset_S_smul` (assumes even rank), `thetaSeries_two_vadd`, `thetaSeries_orthSum`, `dual`, `orthSum`, `TauCeti.IntegralLattice` (structure, `IsUnimodular`, `IsPosDef`, `Isometry`, `unitLattice`), `IsCharacteristicVector`, `vanDerBlij`, `IsUnimodular.exists_isCharacteristicVector`, `IsUnimodular.isCharacteristicVector_iff`, the unit-norm splitting and small-rank declarations of §§4.1 and 4.3, `TauCeti.jacobiTheta_ne_zero`, the theta-function declarations of R02, `LinearMap.BilinForm.IsCharacteristic`.
- Elaboration: `Suggested.lean` elaborates with only `sorry` warnings (19). The elaborated types of all 28 declarations were compared with the README; no binder is lost and nothing was changed. Statements written against the file elaborate for the classification below rank 12, the shadow clause and Rains–Sloane with n ≠ 23. One-tactic probes on `index_thetaGroup`, `mem_thetaGroup_iff` and `mem_shadow_iff_isCharacteristic` fail, so they are not padding.
- Dependency check: `depcheck: 44 roadmaps, 151 edges, 0 problem(s)`. Every supplier is on main.
- Downstream use: Elkies' theorem in Mathlib's vocabulary (consumed by FourManifolds §5.4), 6 clauses: free finite ℤ-module → Mathlib `Module.Free`, `Module.Finite`; symmetric positive form → hypotheses; unimodular → `Function.Bijective B`; characteristic → inline condition (Tau Ceti `LinearMap.BilinForm.IsCharacteristic`); passage to a lattice → Tau Ceti `TauCeti.IntegralLattice.ofIntegralForm`, ThetaSeries §2.4; orthonormal basis → §4.1 and `IsPosDef.nonempty_isometry_unitLattice_of_unitNormSubmodule_eq_top`.
- Downstream use: Rains–Sloane, 5 clauses: unimodular → `ZLattice.IsUnimodular`; rank → `finrank`; shadow series → §2.3; coefficient argument → §§3.2, 5.1, FormalLagrangeInversion §§4.3–4.4; exception in rank 23 → missing (R01).
- Downstream use: Hecke, 5 clauses: θ₃ → `jacobiTheta`; ξ → §1.3 `xi`; Θ_L → `ZLattice.thetaSeries`; P ∈ ℤ[X] → Mathlib `Polynomial`; shadow clause → `shadowTheta` and `(T * S) • τ`, statable but absent (R03).
- Overlap check: read ThetaSeries (on main and its open revisions), HalfIntegralWeightModularForms, BarnesWallLattices, LatticePackingsAndPerfectForms, and the suppliers IntegralLattices, SpecialFunctionsTheta and ModularFormsPartII. Shared objects and their owners:
  - theta series and the even-rank inversion: ThetaSeries, which excludes odd rank (Convention 18); cited here;
  - rational characteristic vectors and rank ≤ 9: IntegralLattices §§1L, 6C; cited here;
  - the transformation of Riemann's theta function under the genus-g theta group: SpecialFunctionsTheta §7.6, a different object from the subgroup of `SL₂(ℤ)` owned here;
  - odd-rank modularity on Γ₀(4N): HalfIntegralWeightModularForms, not used here.
  Nothing is owned twice.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpecialFunctionsTheta §1.3 | yes | yes | τ ↦ τ + 1 laws |
| 1.2 | SpecialFunctionsTheta §2.2 | yes | yes | quartic identity |
| 1.2 | SpecialFunctionsTheta §3.1 | yes | yes | inversion with principal root |
| 1.2, 1.3 | SpecialFunctionsTheta §4.2 | yes | yes | products, nonvanishing |
| 1.3 | ModularFormsPartII §6.8 | yes | yes | λ(1−λ)/16 product with q = e^{πiτ} |
| 2.1 | ThetaSeries §1.1 | yes | yes | Poisson, character e(+⟨v,m⟩) |
| 2.1 | ThetaSeries §1.4 | yes | yes | dual transport |
| 2.1 | ThetaSeries §1.6 | yes | yes | Gaussian in every rank, `cpow` |
| 2.1 | ThetaSeries §2.3 | yes | yes | covol of the dual |
| 2.1, 2.3 | ThetaSeries §3.1 | yes | yes | convergence, holomorphy |
| 2.2 | ThetaSeries §2.1 | yes | yes | predicates |
| 2.2, 4.1 | ThetaSeries §2.4 | yes | yes | model comparison; characteristic transfer is this roadmap's own |
| 2.2 | IntegralLattices 1L | yes | yes | van der Blij |
| 2.3, 3.1, 3.2 | ThetaSeries §3.3 | yes | yes | period-2 expansion, bounded at i∞ |
| 2.3 | ThetaSeries §3.4 | yes | yes | orthogonal sums |
| 2.3, 3.1, 4.1 | ThetaSeries §3.5 | yes | yes | Θ_ℤ = jacobiTheta, ℤⁿ |
| 2.3, 3.1 | ThetaSeries §4.1 | yes | yes | Θ_L(τ+2) = Θ_L(τ) |
| 4.3 | IntegralLattices 6C | yes | yes | rank ≤ 9, E₈ |
| 5.1, 5.2 | FormalLagrangeInversion §4.3 | yes | yes | ℚ-algebra form |
| 5.2 | FormalLagrangeInversion §4.4 | yes | yes | applied to H(1 − Xφ′/φ), φ(0) a unit |

Source independence: 17 passages compared with 3 sources (Summary and §§4.1–4.3, 5.1–5.2 statements and routes, `Suggested.lean` docstrings), none shared beyond theorem statements the mathematics forces; largest share Rains–Sloane, 3 of 7 locators in the layers; contents compared with Rains–Sloane §§1–7: independent, and the order shadow → Hecke → bound is forced by the *Needs:* lines of §§3.1, 3.2 and 5.2.

Research link: Layer 4 is Elkies' theorem (Math. Res. Lett. 1995), which with Seiberg–Witten theory reproves Donaldson's diagonalisation theorem (Elkies 1995a, Introduction) and which FourManifolds §5.4 consumes. Layer 5 is the Rains–Sloane bound (J. Number Theory 1998), from the shadow theory of modular lattices. This rests on the sources read.

Scope: mainstream mathematics — Elkies, Math. Res. Lett. 2 (1995) 321–326 and 643–651; Rains–Sloane, J. Number Theory 73 (1998) 359–389; Conway–Sloane, Springer Grundlehren 290 (1993); journal references verified on the arXiv abstract pages; no author matches the pull request's author.

## Not verifiable

- Conway–Sloane, *Sphere Packings, Lattices and Groups*, Ch. 7 Thm 7 and pp. 416–417: a Springer book with no open copy. The locators agree with Elkies' citations of the book.
- Serre, *A Course in Arithmetic*, Ch. V: a Springer book with no open copy. Elkies cites it as Ch. V, Thm. 2 for the same fact.

Automatic checks set aside as false positives: the check for TeX-style subscripts flagged the formulas of §2.3 (lines 291–292 and 296). They are already code: one is a code span broken across two lines, the other a fenced block indented inside a list item.

## Source issues

- **Misprint** in Elkies95b at eq. (12), in the discussion after the list of fourteen lattices: the source says the congruence holds for every even unimodular lattice without norm-1 vectors, except two even lattices of rank 16; it should say every integral unimodular lattice without norm-1 vectors, the exceptions being its two even ones of rank 16; affects nothing.

## For the human reviewers

- none
