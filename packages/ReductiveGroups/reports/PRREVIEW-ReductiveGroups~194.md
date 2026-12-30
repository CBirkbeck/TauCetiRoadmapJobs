# Review of ReductiveGroups (pull request #10315 at 49c64a3)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `cdcf0f5`. Checked: the rewording of §9A.1 and its new needs line, the comparison moved into §9B.1 (an isomorphism over ℤ from the Chevalley lattice onto Lie(G), compatible with base change and with the represented action), its SL₂/PGL₂ Check modulo 2, the fingerprint kinds, and the pull request's text. The moved comparison is true as stated and its Check is right. The cycle between §9A.1 and §9B is gone, and the dependency and section checks are clean. Accepted, with three small corrections and no format notes, none blocking: the comparison has no locator although Conrad states its rank-one brackets; the paragraph does not name the root-vector declarations the pinned Tau Ceti already has; and, in untouched text, one Tau Ceti name is absent at the pin. Nothing is left for a human to decide.

## C01 — The comparison in §9B.1 cites no source, though Conrad states its toral and opposite-root brackets over any base

Every other target of §9B.1 carries a locator, and someone implementing the comparison (line 5442) should be able to find where the rank-one relations of Lie(G) are proved. Conrad, *Reductive Group Schemes*, Corollary 5.1.12, p. 143, defines `H_a` as the image of 1 under the differential of the coroot. For `X` in the `a`-root space and `Y` in the `−a`-root space of a split reductive group over any nonempty base, it proves `[H, X] = a(H)X` and `[X, Y] = (XY)H_a`, where `XY` is the product under the linked trivialisations. These are the toral clause and the opposite-root clause of the comparison. The root-string constants `±(p+1)` are not there, and they come from the composite with the represented action, as the paragraph says.

Would "(Conrad, Reductive Group Schemes, Corollary 5.1.12, p. 143, for the toral and opposite-root brackets)" at the end of the paragraph, with Corollary 5.1.12 added to that reference's list of locators, serve?

## C02 — The comparison does not name the pinned Tau Ceti declarations that already give its root-vector clause

An implementer reading the paragraph would rebuild work the library has done. The pinned Tau Ceti (`TauCeti/Algebra/Lie/UniversalEnveloping/Kostant/RootSubgroup/Scheme/ToralClosure/Tangent.lean`) has the following for the toral closure of §9B.0:

- `TauCeti.UniversalEnvelopingAlgebra.kostantToralRootVector` is the differential of `x_α` at the additive unit tangent vector, that is `dx_α(1)`, with values in any commutative ring.
- `TauCeti.UniversalEnvelopingAlgebra.tangentMatrix_kostantToralRootVector` says that its matrix in Lie(GLₙ) is the integral matrix of the represented root generator.
- `TauCeti.UniversalEnvelopingAlgebra.mapValue_kostantToralRootVector` is its compatibility with a change of coefficients.

`ToralClosure/AdjointWeight.lean` has `TauCeti.UniversalEnvelopingAlgebra.adDerivation_kostantWeightTorusToral_kostantToralRootVector`: the weight torus acts on that vector through α. `TauCeti.GeneralLinear.tangentLieEquivMatrix` (`TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Tangent.lean`) identifies Lie(GLₙ) with matrices under the commutator bracket over any commutative ring. Together these give the `e_α` part of the last clause, "its composite with `Lie(G)→𝔤𝔩(M)` is the represented action", and the map `Lie(G)→𝔤𝔩(M)` itself.

Layer 2's own comparisons are stated over a field. Over ℤ, the objects the paragraph uses are these declarations and the native bracket `Derivation.instLieAlgebraCounitAlgebra`. The file says that it does not prove that the root lines fill their weight spaces, so the isomorphism stays a target. A sentence naming these declarations as inputs, in the paragraph or on its needs line (line 5449), would keep the record accurate.

## C03 — Untouched text: `TauCeti.UniversalEnvelopingAlgebra.kostantToralSchemePointMulEquiv` does not exist at the pin

It is named in the supplier contracts (README line 1075) and in §9B.0 (line 5357) as the identification of the convolution points of the toral closure with its scheme points. No declaration of that name exists in the pinned Tau Ceti. `ToralClosure/Points.lean` declares `kostantToralPointsSubgroup`, `kostantToralRootSubgroupPoints` and `kostantToralWeightTorusPoints`, but no such equivalence. A reader who searches for the name finds nothing. The generic comparison at the pin is `TauCeti.CommHopfAlgCat.schemePointsAlgΓMulEquiv` (`TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/SchemePoints.lean`), applied to the coordinate Hopf algebra. Naming that, or describing the comparison in words, would repair it. This is for a separate pull request: this change does not touch either passage, and the Lie comparison does not use the point comparison.

## Previous findings

The previous review on the board was of another open pull request that revises this roadmap. Its C01 (the needs line of 3A.8) and N01 (Layer 3's Dependencies for §3.6) concern sections that the other pull request adds. Neither §3.6 nor 3A.8 is in this head, so neither remark applies here.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| — | none | — | — | §9A.1's new needs line cites only Tau Ceti's supplier contracts and Mathlib (`RootPairing`, `RootPairing.chainBotCoeff`, at the pin in `LinearAlgebra/RootSystem/Chain.lean`); §9B.1's cites only this roadmap's §9A.1, §9A, §9B.0, Layers 2 and 7 |
| 9A | LieHighestWeight Layer 7 (§7.1) | yes, on main: §7.1, the item on Serre's relations and the split-field presentation | yes: over any field of characteristic zero, a Killing L with a triangularizable Cartan; the Serre lift's surjectivity is native and §7.1 owns its injectivity, which is what 9A.1a (isomorphism over K of characteristic 0), 9A.1b and 9A.1c consume | on the untouched needs lines of 9A.1a and 9A.1b (as Layer 7) and 9A.1c (as §7.1); only §7.1 of Layer 7 is used |
| 9A | RootSystems §§5.1, 5.2 | yes, on main: §5.1 the base stabilizer, §5.2 oriented diagrams | yes: §5.1 gives W complementing the based subgroup of Aut for finite reduced crystallographic pairings over a characteristic-zero domain, ℤ included, with no spanning hypothesis; §5.2 adds spanning, which the ADE root lattice of 9A.1a satisfies | on the untouched needs line of 9A.1a-L |

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 9B.1 comparison: `H_y↦d(y)(1)`, `e_α↦dx_α(1)` is a Lie isomorphism over ℤ onto Lie(G) | SL₂ on ℤ²; 𝔾_m (X=ℤ); empty datum | SL₂: `d(α∨)(1)=diag(1,−1)`, `dx_±α(1)=E₁₂,E₂₁`, `[E₁₂,E₂₁]=diag(1,−1)`; rank 3 = rank X plus the number of roots. 𝔾_m: Lie=ℤ=Y. Empty: 0=0 | holds | C01, C02 (statement unchanged) |
| 9B.1: `Y=Lie(T)` for `T=D(X)` | X=ℤ, cocharacter y | counit derivation on `ℤ[X]`: `e^x↦⟨x,y⟩`; `d(y)(1)` is y | holds | none |
| 9B.1: commutes with base change ℤ→k | SL₂, k=𝔽₂ | lattice⊗𝔽₂: `h↦diag(1,1)=I`; Lie(SL₂/𝔽₂) contains I (trace 2=0), as Layer 2's Check says | holds | none |
| 9B.1: composite with `Lie(G)→𝔤𝔩(M)` is ρ | SL₂ on ℤ², weights ±1 | torus: `d(y)(1)↦diag(⟨wt_i,y⟩)=ρ(H_y)`; roots: `dx_α(1)↦ρ(e_α)` (pinned `tangentMatrix_kostantToralRootVector`) | holds | C02 |
| 9B.1 Check: isogeny type modulo 2 | SL₂, PGL₂ over ℤ, 𝔽₂, ℚ | PGL₂ in gl₂/ℤI: `[E₁₂,E₂₁]=diag(1,−1)≡2E₁₁=2H_y`, 0 mod 2; SL₂: h≠0 mod 2; 𝔽₂ derived algebras of dimension 1 and 2 | true, separates | none |
| 9A.1 frame `[e_α,e_β]=±(p+1)e_(α+β)`, p from `chainBotCoeff` | B₂, α short, β long simple | α-chain through β is β, β+α, β+2α: coefficient 1 for `[e_α,e_β]`, 2 for `[e_α,e_(α+β)]` | holds | none |
| 9A.1 Checks (no roots) | Y=0; Y=ℤ | dimensions 0 and 1; the coroot-only variant gives 0 for Y=ℤ | true | none |
| Conrad Thm 5.1.13, pp. 143–145 (9B.1's open cell) | statement and pages | the theorem opens on printed p. 143, the proof runs through p. 145; open cell `U⁻×T×U⁺`, any enumeration of Φ⁺, nonempty base | matches | none |
| Fingerprint kinds | 9A, 9A.1 editorial; 9B.1 strengthened | 9A.1 at main: Jacobi, independence and comparison; at head: Jacobi and independence (less). 9B.1 gains the comparison | kinds correct | none |

Downstream use: the 9B.1 comparison, 8 clauses: smooth G → §9B.0's `kostantToralGroupScheme` with 9B.1's charts; Lie(G) over ℤ with its bracket → `Derivation.instLieAlgebraCounitAlgebra`; open-cell splitting → 9B.1's charts; `d(y)(1)` → §9B.0's weight torus and `TauCeti.derivationCompLieHom`; `dx_α(1)` → `kostantToralRootVector`; lattice and bracket → §9A.1; base change → `Derivation.tangentScalarExtensionEquiv` (cotangent module finite projective, from smoothness); `Lie(G)→𝔤𝔩(M)` → `derivationCompLieHom` and `TauCeti.GeneralLinear.tangentLieEquivMatrix`.

- Source locators checked: 2, against the cached Conrad (Theorem 5.1.13, pp. 143–145; Corollary 5.1.12, p. 143). The seeded sample (3.1–8.2) lies in untouched text the change does not affect.
- Library declarations opened at the pins: `RootPairing.chainBotCoeff` (Mathlib `LinearAlgebra/RootSystem/Chain.lean`); `Derivation.instLieAlgebraCounitAlgebra` (`Tangent/Lie/Basic.lean`); `TauCeti.GeneralLinear.tangentLieEquivMatrix`; `kostantToralRootVector` and three theorems on it (`ToralClosure/Tangent.lean`, `AdjointWeight.lean`); `ToralClosure/Points.lean` (no `kostantToralSchemePointMulEquiv`).
- Cross-roadmap: no other roadmap cites the comparison. QuantumEnvelopingAlgebras cites §9A.1 for the frame, which stays. ChevalleyGroups and GroupSchemesOverABase defer Layer 9 and Layer 2 to this roadmap.
- Dependency check: `depcheck: 169 roadmaps, 1174 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against cdcf0f5c08b5 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged): exit 0, 15 `sorry` warnings and nothing else; no `set_option`; `metadata.toml` has `core = true`.
- Other open pull requests on this README: #4629, #2450, #6810 and #10191 merge cleanly. #6682 conflicts here, but it already conflicts with `main` in this file, and it changes none of the lines this change touches, so #6682 is the one that rebases.
- Description against this head: the comparison moved to §9B.1 over ℤ with base change, the SL₂/PGL₂ Check modulo 2, §9A.1's own needs line naming no section, and the record's kinds all agree with the head. The "line 6182" it quotes is the Layer 9 Dependencies sentence on 9A.1–9A.5 at the merge base.
- Filed text: none found.

Overlap check: read ChevalleyGroups, GroupSchemesOverABase, ReductiveGroupsPartIII and FiniteReductiveGroups; nothing shared (the comparison of Lie(G) over ℤ with the Chevalley lattice is owned here, and ChevalleyGroups and GroupSchemesOverABase defer Layer 9 and Layer 2 to this roadmap).

Source independence: changed passages only; 4 passages (§9A.1's reworded sentences and needs line, the 9B.1 comparison, its Check) compared with 1 source (Conrad, Corollary 5.1.12 and Theorem 5.1.13), none shared beyond notation; largest share milne (about 90 locators; Conrad next, about 20); contents not compared, since the diff adds, removes and reorders no layer.

Research link: Layer 9 constructs the Chevalley–Demazure group schemes over ℤ whose existence and classification Conrad states (Reductive Group Schemes, Theorems 6.1.16–6.1.17). The comparison of their Lie algebras with the Chevalley lattice is the integral link to Chevalley's construction (Conrad, Corollary 5.1.12). Rests on the README and on Conrad's text, read.

Scope: mainstream mathematics — the change moves a target already on main (the Lie algebra over ℤ of the Chevalley group is the Chevalley lattice) from §9A.1 to §9B.1; its brackets are Conrad, Reductive Group Schemes, Corollary 5.1.12 (author's copy read; venue not re-verified this round); the roadmap's main sources were checked in earlier reviews.

## Not verifiable

- A single refereed locator for the full integral comparison, including the root-string constants: Jantzen's *Representations of Algebraic Groups* Part II is recorded as uncertified, and the cached Jantzen preprint is Part I only.

Automatic checks set aside as false positives: none; every check passed.

## Source issues

- none

## For the human reviewers

- none
