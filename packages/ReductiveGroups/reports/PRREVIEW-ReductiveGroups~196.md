# Review of ReductiveGroups (pull request #10315 at 49c64a3)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `cdcf0f5`. Checked: the reworded §9A.1 and its new needs line, the comparison of the Chevalley lattice with Lie(G) now stated in §9B.1 (an isomorphism of Lie algebras over ℤ, compatible with base change and with the represented action), its SL₂/PGL₂ Check modulo 2, the fingerprint kinds and the pull request's text. The moved statement is true as written, its Check is correct and separates the two isogeny types, and §9A.1 no longer needs §9B. Accepted, with four small corrections and no format notes, none blocking: the comparison has no locator, it cites Layer 2 for a bracket that Layer 2 identifies only over a field, it does not name the pinned declarations that already give its root-vector clause, and (in untouched text) one Tau Ceti name does not exist at the pin. Nothing is left for a human to decide.

## C01 — The comparison in §9B.1 carries no locator, although Conrad proves its toral and opposite-root brackets over any base

The other targets of §9B.1 are cited; an implementer of the comparison (README line 5442) has nowhere to look for the rank-one relations in Lie(G). Conrad, *Reductive Group Schemes*, Corollary 5.1.12, p. 143, defines `H_a` as the image of 1 under the differential of the coroot and proves, for a split reductive group over a nonempty base, `[H, X] = a(H)X`, `[H, Y] = −a(H)Y` and `[X, Y] = (XY)H_a` for `X`, `Y` in the root spaces of `a`, `−a` (equation 5.1.4; `conrad` line 5995–6003). Those are the first two bracket equations of §9A.1's frame. The root-string constants `±(p+1)` are not in that corollary; they follow from the composite with the represented action, which the paragraph already asks for.

Would "(Conrad, Reductive Group Schemes, Corollary 5.1.12, p. 143, for the toral and opposite-root brackets)" at the end of the paragraph do?

## C02 — "Lie(G) with Layer 2's bracket" is used over ℤ, while Layer 2 states its identifications for groups of finite type over a field

The comparison (line 5445) and its needs line (line 5450, "Layer 2's Lie algebra of a group scheme") send the reader to Layer 2 for the Lie algebra of a ℤ-group scheme. Layer 2 (line 1690) uses the native counit-derivation Lie algebra and then identifies it with the tangent space "for each affine group scheme of finite type over a field". What the comparison uses over ℤ is the native object alone: `Derivation.instLieAlgebraCounitAlgebra` (`TauCeti/Algebra/AlgebraicGroup/Tangent/Lie/Basic.lean`) is declared for a bialgebra over any commutative ring. No statement is wrong, but the reader cannot tell which part of Layer 2 is meant.

A clause such as "the native counit-derivation bracket that Layer 2 uses, which is defined over every commutative ring" in the paragraph or on its needs line would settle it.

## C03 — The comparison does not name the pinned Tau Ceti declarations that already give its root-vector clause

An implementer reading "`e_α↦dx_α(1)`" and "its composite with `Lie(G)→𝔤𝔩(M)` is the represented action" would rebuild what the library has for the toral closure of §9B.0. At the pin, `TauCeti/Algebra/Lie/UniversalEnveloping/Kostant/RootSubgroup/Scheme/ToralClosure/Tangent.lean` declares `TauCeti.UniversalEnvelopingAlgebra.kostantToralRootVector` (the differential of the root map at the unit tangent vector, over any coefficient ring) and `tangentMatrix_kostantToralRootVector` (its matrix is the integral matrix of the represented root operator); `adDerivation_kostantWeightTorusToral_kostantToralRootVector` gives the weight-torus action on it through α. The isomorphism itself (that the root lines and Lie(T) fill Lie(G)) is not there and stays the target.

Naming these as inputs on the needs line (line 5449) would keep the record accurate.

## C04 — Untouched text: `TauCeti.UniversalEnvelopingAlgebra.kostantToralSchemePointMulEquiv` (supplier contracts, line 1075; §9B.0, line 5357) is not declared at the pin

A search of the pinned Tau Ceti for this name finds nothing; `ToralClosure/Points.lean` has `kostantToralPointsSubgroup`, `kostantToralRootSubgroupPoints` and `kostantToralWeightTorusPoints` only. The change touches neither passage and the Lie comparison does not use the point comparison, so this is for a separate pull request: name the declaration that exists, or describe the comparison in words.

## Previous findings

The previous review of this head had no finding. Its three small corrections (the missing locator, the unnamed pinned declarations, the absent Tau Ceti name in untouched text) are unrepaired, the head being the same; they are C01, C03 and C04 above, rechecked.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9A.1 | no other roadmap | — | — | its new needs line names Tau Ceti's Cartan–Killing classification, numbered root data, Serre presentation and Geck constructions (all under the supplier contracts and in Layer 9's Dependencies) and Mathlib `RootPairing`, `RootPairing.chainBotCoeff` (pinned, `Mathlib/LinearAlgebra/RootSystem/Chain.lean`) |
| 9A | LieHighestWeight Layer 7, §§3.1, 3.2 and 7.1 | yes, on main: `### 3.1`, `### 3.2`, `## Layer 7`, `### 7.1` | yes | untouched needs lines of items of §9A other than the changed 9A.1: §7.1 states the split-field Serre presentation over the native Serre system, §3.1 PBW, §3.2 the induced-tensor presentation of the Verma module; the changed 9A.1 needs line itself cites no roadmap |
| 9A | RootSystems §§5.1, 5.2 | yes, on main: `### 5.1`, `### 5.2` | yes | untouched needs line of §9A.1a-L: §5.1 proves that W complements the based subgroup in the root-pairing automorphisms over a characteristic-zero domain (ℤ included), §5.2 identifies the based subgroup with the oriented diagram automorphisms |
| 9B.1 | no other roadmap | — | — | its needs line names §9A.1, §9A, §9B.0, Layer 2 and Layer 7 of this roadmap only (C02 on Layer 2) |

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 9B.1: `H_y↦d(y)(1)`, `e_α↦dx_α(1)` is a Lie isomorphism over ℤ from `Y⊕⨁ℤe_α` onto Lie(G) | SL₂ on ℤ²; PGL₂; 𝔾_m; empty datum | SL₂: `d(α∨)(1)=diag(1,−1)`, `dx_±α(1)=E₁₂,E₂₁`, `[E₁₂,E₂₁]=diag(1,−1)`; ranks 3=1+2. 𝔾_m: ℤ=Y. Empty: 0=0 | holds | C01–C03, statement unchanged |
| 9B.1: Lie(T)=Y for T=D(X) | X=ℤ | cocharacter y gives the counit derivation `e^x↦⟨x,y⟩`; Hom(X,ℤ)=Y | holds | none |
| 9B.1: commutes with ℤ→k | SL₂, k=𝔽₂ | G smooth, so Lie(G)⊗k=Lie(G_k); `h⊗1↦I`, which lies in Lie(SL₂/𝔽₂) since trace 2=0 | holds | none |
| 9B.1: composite with `Lie(G)→𝔤𝔩(M)` is ρ | weight-μ vector; root map `x_α(s)=exp(sρ(e_α))` | `y(t)` acts by `t^⟨μ,y⟩`, derivative `⟨μ,y⟩=ρ(H_y)`; `d/ds exp(sρ(e_α))` at 0 is `ρ(e_α)` | holds | C03 |
| 9B.1 Check: SL₂ against PGL₂ modulo 2 | ℤ, 𝔽₂, ℚ | PGL₂: ⟨α,y⟩=1, α∨=2y, `[e,f]=H_(α∨)=2H_y≡0`; SL₂: `[e,f]=h`, a basis vector, ≠0 mod 2; over ℚ both are 𝔰𝔩₂ | true, separates | none |
| 9A.1 frame: `[e_α,e_β]=±(p+1)e_(α+β)`, p largest with β−pα∈Φ | A₂ simple roots; B₂ α short, β long | A₂: p=0, constant ±1. B₂: chain β, β+α, β+2α: 1 for `[e_α,e_β]`, 2 for `[e_α,e_(α+β)]`; p is Mathlib's `chainBotCoeff` | holds | none |
| 9A.1 Checks (no roots; A₁) | Y=0, Y=ℤ; e=f=0 | dimensions 0 and 1; `[e,f]=h` reads 0=h | true | none |
| 9A.1 needs line | each named input | all four Tau Ceti inputs appear in the supplier contracts; neither Mathlib name is missing at the pin; no section of the layer named | holds | none |
| Fingerprint kinds | 9A, 9A.1 editorial; 9B.1 strengthened | 9A.1 on main asks Jacobi, independence and the comparison; at head Jacobi and independence, so nothing new to prove; 9B.1 gains the comparison | kinds right | none |

Downstream use: the 9B.1 comparison, 7 clauses: G → §9B.0's `kostantToralGroupScheme` with 9B.1's charts; Lie(G) and its bracket over ℤ → `Derivation.instLieAlgebraCounitAlgebra`; splitting into Lie(U⁻)⊕Lie(T)⊕Lie(U⁺) → 9B.1's open cell; `d(y)(1)` → §9B.0's weight torus; `dx_α(1)` → `kostantToralRootVector`; lattice and bracket → §9A.1; `Lie(G)→𝔤𝔩(M)` and base change → the pinned tangent API of the supplier contracts and 9B.1's smoothness.

- Source locators checked: 2, in the cached Conrad (Corollary 5.1.12 and Theorem 5.1.13, both opening on printed p. 143). The seeded sample (1.1–8.2) lies in untouched text the change does not affect.
- Library declarations opened at the pins: `RootPairing.chainBotCoeff`; `Derivation.instLieRingCounitAlgebra` and `instLieAlgebraCounitAlgebra` (`[CommRing R]`); `kostantToralRootVector` in `ToralClosure/Tangent.lean`; `kostantToralSchemePointMulEquiv` absent.
- Cross-roadmap: QuantumEnvelopingAlgebras cites §9A.1 for the basis of the integral Cartan lattice, which stays; no roadmap on main or open cites §9A.1 for the group comparison. ChevalleyGroups cites §9B.1 for the open cell, smoothness and fibres, all unchanged.
- Dependency check: `depcheck: 167 roadmaps, 1166 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against cdcf0f5c08b5 (CYCLE, UNRESOLVED and HELD block)`. Citation signs: 0 problems.
- Elaboration of `Suggested.lean` (unchanged by the pull request): exit 0, 15 `sorry` warnings and no other message; no `set_option`; `metadata.toml` has `core = true`.
- Record at the merge base against the head: 27 layers, none removed, retitled or added; no heading and no Lean declaration changed; no item removed (the comparison moves from §9A.1 to §9B.1 with its full statement).
- Description against this head: the move to §9B.1 over ℤ with base change, the Check modulo 2, §9A.1's needs line naming no section of the layer, and the three recorded kinds all agree with the head. Other open pull requests change this README; the description lists them and says the second to merge is rebased.
- Filed text: none found.

Overlap check: read ChevalleyGroups, GroupSchemesOverABase and ReductiveGroupsPartIII (FiniteReductiveGroups has no folder on main under that name); nothing shared: none states the comparison of Lie(G) over ℤ with the Chevalley lattice, ChevalleyGroups cites §9A.1 and §9B.1 for it, and GroupSchemesOverABase leaves `Lie(G)` to Layer 2 here.

Source independence: changed passages only; 4 passages (§9A.1's reworded sentences, its needs line, the 9B.1 comparison, its Check) compared with 1 source (Conrad, Corollary 5.1.12 and Theorem 5.1.13), none shared beyond the formulas; largest share of the README's locators is Milne's; contents not compared, since the diff adds, removes and reorders no layer.

Research link: Layer 9 constructs the split reductive group schemes over ℤ of the existence and classification theory in Conrad, Reductive Group Schemes (2014), after SGA 3; the moved comparison identifies their Lie algebras with Chevalley's integral lattice (Conrad, Corollary 5.1.12, read). Rests on the README and on Conrad's text.

Scope: mainstream mathematics — the change moves a target already on main (the Lie algebra over ℤ of the Chevalley group is the Chevalley lattice) from §9A.1 to §9B.1; its brackets are Conrad, Reductive Group Schemes, Corollary 5.1.12 (author's copy read; venue not re-verified this round); the roadmap's main sources were checked in earlier reviews.

## Not verifiable

- A single refereed locator for the whole integral comparison, root-string constants included: Jantzen's *Representations of Algebraic Groups*, Part II, is recorded as uncertified and was not read.
- Whether the heads of the other open pull requests on this README merge with this one was taken from the worker's overlap list, not recomputed.

Automatic checks set aside as false positives: none; every check passed.

## Source issues

- none

## For the human reviewers

- none
