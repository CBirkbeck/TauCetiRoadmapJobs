# Review of SchemeAndStackFoundations (pull request #9810 at 71c17c1)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 28 changed lines since `8c4420f`. The change is one supplier addition, §3.15 (tangent modules of a group scheme over a base). Its statement, its route and its three Checks are correct. But its central claim is already stated on `main`, by JetSchemesAndArcSpaces §5.2 in the case m = 0 and by FunctorOfPoints §5.1: the kernel of `G(s_ε) → G(s)` is a commutative group identified with `Hom_R(s^*ω_G, R)`, an `R`-module through `ε ↦ aε`. Both of those roadmaps consume this one, so the section gives the object a second owner that cannot cite the first (R01, P2). There is one small correction (the Tau Ceti declaration named for the affine case gives less than the sentence says) and no format note. Nothing is left for a human to decide.

## R01 (P2) — §3.15 restates what JetSchemesAndArcSpaces §5.2 (case m = 0) and FunctorOfPoints §5.1 already state, so the tangent kernel of a group scheme gets a second owner

With this section, two roadmaps on `main` plan the same theorem, so two proofs of it would be written. Both owners already consume SchemeAndStackFoundations: JetSchemesAndArcSpaces lists it under its supplier contracts, and FunctorOfPoints cites its §§1.1 and 2.9. So this roadmap cannot cite them back. The section also contradicts this README's own Summary, which says the roadmap builds what "neither Mathlib nor another Tau Ceti roadmap owns" (line 6).

**What the existing owners state.**
- JetSchemesAndArcSpaces §5.2 states, "for every group scheme `G` over `S` and `m ≥ 0`", that the kernel of `J_{m+1}G → J_mG` is commutative and isomorphic to the vector group `𝕍(ω_G)`, `ω_G = e^*Ω_{G/S}`, with points `Hom(e^*Ω_G ⊗ O_T, u^{m+1}O_T)`. Its Convention 1 and §5.1 give `J_0G = G` and `(J_1G)(T) = G(T[u]/(u²))`. So at m = 0 and `T = Spec R` over `s`, that kernel is exactly `Tan(G, s)`, and the identification is the first claim of §3.15 (lines 7425–7427).
- FunctorOfPoints §5.1 states, for a scheme over an affine base and any `A`-point `x`, that the dual-number tangent space is `A`-linearly `Hom_A(Γ(x^*Ω), A)`. Its addition goes through `A[ε₁, ε₂] → A[ε]` and its scalars act through `ε ↦ aε`, and the differential of a morphism is functorial. Applied to `G ×_S Spec R` at its unit, this gives the module claim of §3.15 and its naturality in `G`.
- Tau Ceti already proves the affine parts at the pin: `TauCeti.FunctorOfPoints.tangentMapLinear` and `TauCeti.FunctorOfPoints.tangentSpace.baseChangeSemilinearMap`, the semilinear map along a ring map.
- FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.44 already names JetSchemesAndArcSpaces §5.2 as an owner of the Lie algebra of a group scheme.
- The consumer, AbelianDualityAndLifting §1.1 (g), already cites FunctorOfPoints §5.1 and proves the comparison with it itself.

What §3.15 adds beyond these owners:
- base change along `S′ → S`, which is a tautology on points (`G_{S′}(s′_ε) = G(s_ε)`);
- the clause for smooth `G` on sections of `s^*Lie(G/S)`, which AbelianDualityAndLifting names only in its supplier list.

**Repair.** Two options:
- *Cite the existing owners (smallest change).* Drop §3.15. Let AbelianDualityAndLifting §1.1 (g) cite JetSchemesAndArcSpaces §5.2 (the case m = 0) for the group law and the identification with `Hom_R(s^*ω_G, R)`, and FunctorOfPoints §5.1, which it already cites, for the action through `ε ↦ aε` and the naturality. Write the base-change remark in §1.1 (g) itself.
- *Keep §3.15 as the owner.* Citing JetSchemesAndArcSpaces puts §1.1 (g) behind that roadmap's jet-scheme construction (§§4.1–5.1). If that cost is the reason for a section here, this roadmap could own the first-order case instead, as the earliest of the three. §3.15 would then say that it is the case m = 0 of JetSchemesAndArcSpaces §5.2 and the group-scheme case of FunctorOfPoints §5.1. Those two sections would be changed to cite it, which needs a separate pull request: this one may not edit them.

## C01 — The sentence saying that the affine case "is" `TauCeti.derivationLinearEquivTangentKer` (line 7437) claims more than that declaration gives

For a commutative Hopf algebra `A` over `R` and a commutative `R`-algebra `B`, the declaration is a `B`-linear equivalence between derivations at the counit point and the additive tangent kernel. It is in `TauCeti/Algebra/AlgebraicGroup/Tangent/Basic.lean`, and it has two limits:
- The `B`-module structure on the kernel is transported from derivations (the instance `Module B (Additive (tangentKer R A B))` in the same file), not defined through `ε ↦ aε`.
- The file's docstring says that no functoriality in `B` is constructed.

So the affine case of the module claim and of the naturality is not that declaration. The comparison of the two module structures is `TauCeti.FunctorOfPoints.tangentSpaceCorepresentableLinearEquivIntrinsic`, and the naturality in the ring is `TauCeti.FunctorOfPoints.tangentSpace.baseChangeSemilinearMap`.

If §3.15 is kept, it would read: "The affine identification, as groups, is Tau Ceti's `TauCeti.derivationLinearEquivTangentKer`; that its module structure is the action through `ε ↦ aε` is Tau Ceti's `TauCeti.FunctorOfPoints.tangentSpaceCorepresentableLinearEquivIntrinsic`."

## Previous findings

- The previous review of this folder was of pull request #7685 at 73c59de. It was accepted, and its R01, C01, N01 and N02 were settled in that pull request. None of them concerns this pull request's text, so nothing carries over.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.15: `Tan(G, s)` is a commutative group under the law of `G` | `GL_2` over `R` (non-commutative `G`); `R = 0`; constant `S₃` over `S` | `(I+εM)(I+εN) = I+ε(M+N) = (I+εN)(I+εM)`; `R = 0`: one element; `S₃`: `G(R[ε]) = G(R)`, kernel trivial | holds | none (R01: already stated elsewhere) |
| §3.15: `Tan(G, s) ≅ Hom_R(s^*ω_G, R)` as groups | `𝔾_m`, `𝔾_a`, `μ_p` over an `𝔽_p`-algebra | `𝔾_m`: `1+bε ↔ b`, `ω = R·du`; `𝔾_a`: `bε ↔ b`; `μ_p`: `Ω` free on `du` (`p u^{p−1} = 0`), `Hom = R` = kernel | holds | none |
| §3.15: `a` acts through `ε ↦ aε` | `𝔾_m`; a derivation `D` | `1+bε ↦ 1+abε ↔ ab`; `D ↦ aD` after composing with `ε ↦ aε`; the inverse convention would give `a⁻¹b`, which `a ∉ R^×` excludes | holds | none |
| §3.15: naturality in `G`, in `R`, and base change | `det : GL_2 → 𝔾_m`; `φ : ℤ → 𝔽_p` on `𝔾_m`; `S′ → S` | `I+εM ↦ 1+ε·tr M` (`R`-linear); `1+bε ↦ 1+φ(b)ε` (`φ`-semilinear); `G_{S′}(s′_ε) = G(s_ε)` | holds | none |
| §3.15: for smooth `G`, sections of `s^*Lie(G/S)` | `GL_2`; affine open `U = Spec R` | `ω` free of rank 4, `Lie = M_2(O_S)`, `Tan = M_2(R) = Γ(U, Lie)` | holds; the affine-open clause needs only quasi-coherence of `ω_G` | none |
| §3.15 route: `R[ε] ×_R R[ε] = R[ε₁, ε₂]/(ε₁, ε₂)²` | pairs `(r+aε, r+bε)` | `↔ r + aε₁ + bε₂`, all products of `ε₁`, `ε₂` zero | holds | none |
| Check 1 (`𝔾_m`) | `b, b′ ∈ R` | `(1+bε)(1+b′ε) = 1+(b+b′)ε`; `a·(1+bε) = 1+abε` | true | none |
| Check 2 (`GL_2`) | `M, N ∈ M_2(R)` | `ε²MN = 0`, so both orders give `I+ε(M+N)` | true | none |
| Check 3 (`μ_p`) | `R` an `𝔽_p`-algebra; a field `K` over `R` | `(1+bε)^p = 1+pbε = 1`; `u^p = 1` in `K` gives `(u−1)^p = 0`, so `u = 1` | true | none |
| R01: JetSchemesAndArcSpaces §5.2 at m = 0 against §3.15 | `T = Spec R` over `s` | `V_1(T) = ker(G(R[u]/(u²)) → G(R)) = Tan(G, s)`; `Hom(e^*Ω ⊗ O_T, uO_T) = Hom_R(s^*ω_G, R)` | same statement | R01 |
| C01: `TauCeti.derivationLinearEquivTangentKer` | its type and the `Module` instance at the pin | `Derivation R A (CounitAlgebra R A B) ≃ₗ[B] Additive (tangentKer R A B)`, module transported; docstring: no functoriality in `B` | less than "the affine case is" | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.15 | own §3.8 | yes | yes: `ω_G = e^*Ω¹_(G/S)` is the object of `invariant_differentials` | no other roadmap is cited by §3.15 |
| §3.15 | Tau Ceti `TauCeti.derivationLinearEquivTangentKer` | yes, `Algebra/AlgebraicGroup/Tangent/Basic.lean` | partly (C01) | |
| §3.15 | Mathlib `DualNumber` | yes, `Mathlib/Algebra/DualNumber.lean` | yes | |

- **Change and record.** One section of 28 lines (§3.15 with three Checks) follows §3.8 at the end of Layer 3. No list line is added and `Suggested.lean` is untouched. Against `8c4420f`: 0 deletions, all 6 layers kept with their titles. The id 3.15 is free on `main` and at the heads of the open pull requests changing this folder (#8224, #8268, #8864, #9800 and #9835 add §§3.9–3.10).
- **Library declarations opened at the pin.**
  - Tau Ceti, `Algebra/AlgebraicGroup/Tangent/Basic.lean`: `TauCeti.tangentKer`, `TauCeti.derivationMulEquivTangentKer`, `TauCeti.derivationLinearEquivTangentKer` and the `CommGroup` and `Module` instances.
  - Tau Ceti, `FunctorOfPoints/Infinitesimal`: `TauCeti.FunctorOfPoints.tangentMapLinear`, `isInfinitesimallyLinear_yoneda`, `tangentSpaceCorepresentableLinearEquivIntrinsic` and `tangentSpace.baseChangeSemilinearMap`.
  - Tau Ceti, `Modules/Differentials/Basic.lean`: `AlgebraicGeometry.Scheme.relativeDifferentialsHomEquiv`.
  - Mathlib: `DualNumber`, and the field `projective_kaehlerDifferential` of `Algebra.Smooth`.
- **Cross-roadmap reading on `main`.**
  - JetSchemesAndArcSpaces: Conventions, §§2.1, 2.3, 4.1, 5.1, 5.2 and the supplier contracts.
  - FunctorOfPoints: §§5.1, 5.2.
  - Special cases elsewhere: FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.44, ReductiveGroups Layer 2, the ownership list of GroupSchemesOverABase, AbelianSchemesAndArithmeticModuli §A1.3, PurityForFlatCohomology §3.1, and the Hodge-line interface of ArakelovGeometryAndAbelianHeights.
  - The consumer: AbelianDualityAndLifting §1.1 (g) and its supplier contracts at this head.
- **Downstream use** (consumer at this head): AbelianDualityAndLifting §1.1 (g), 6 clauses, each provided by §3.15:
  - group under the law of `G` → §3.15;
  - `R`-module through `ε ↦ aε` → §3.15;
  - identification with `Hom_R(s^*ω_G, R)` → §3.15;
  - semilinear map along `R → R′` → §3.15;
  - `R`-linear map from a homomorphism → §3.15;
  - isomorphism along a Cartesian arrow → §3.15.
- **Seeded sample.** None of the 15 sampled targets is in the change or affected by it, and no source locator is added.
- **Automatic checks, rerun.**
  - `depcheck: 164 roadmaps, 1119 edges, 0 problem(s)`.
  - `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
  - The gate run under this roadmap's name reports 0 on every check except `outside-folder=3`. Those three files are AbelianDualityAndLifting's, which this pull request owns; the worker's own run passed every check.
  - `Suggested.lean` elaborates with exit 0: 66 `sorry` warnings and nothing else.
- **Fingerprints.** No unit of this folder changes fingerprint.
- **Filed text.** None found.

Overlap check:
- Read: PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII (the vocabulary lists; the list by results is empty). Also read by object: JetSchemesAndArcSpaces, FunctorOfPoints, ReductiveGroups, GroupSchemesOverABase, AbelianSchemesAndArithmeticModuli and FiniteFlatGroupsAndIntegralPadicHodgeTheory.
- The first-order tangent kernel of a group scheme over a base is owned by JetSchemesAndArcSpaces §5.2 (m = 0) and FunctorOfPoints §5.1 (R01).
- Special cases are owned elsewhere: PurityForFlatCohomology §3.1 (smooth affine commutative `G`, as étale sheaves), ReductiveGroups Layer 2 (affine `G` over a field), AbelianSchemesAndArithmeticModuli §A1.3 (`Lie` of an abelian scheme), FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.44 (`p`-divisible groups).
- EtaleCohomologyFoundations and VirtualFundamentalClassPartII share nothing with §3.15.

Source independence: 1 changed passage (§3.15) compared, changed passages only. It cites no source, so no wording is compared at a locator. Its route is the standard derivation step of Stacks Lemma 37.9.1 (04FG), read online, and shares no wording with it. The arrangement was not compared: no layer is added, removed or reordered.

Research link: §3.15 serves AbelianDualityAndLifting §1.1 (g), whose tangent modules carry `h¹(A, O_A) = dim A` on that family's route to the Birch–Swinnerton-Dyer formula over global function fields. This rests on the consumer's README and on this README's Summary (general foundations for the arithmetic roadmaps).

Scope: mainstream mathematics — §3.15 is the Lie algebra of a group scheme over a base: SGA 3 Exp. II (Springer LNM 151, 1970), Demazure–Gabriel II §4 (North-Holland, 1970), venues from publication records, not opened; derivation step Stacks Lemma 37.9.1 (04FG), read online. Ruled in scope by a maintainer; not the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- SGA 3 Exp. II and Demazure–Gabriel II §4 were not opened: there is no copy in the sources cache. No remark rests on them.

## Source issues

- none

## For the human reviewers

- none
