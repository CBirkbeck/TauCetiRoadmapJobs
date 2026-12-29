# Review of SelfDualAutomorphicRepresentationsWithPrescribedRamification (pull request #9949 at cb5d1c5)
**Verdict:** accepted

**Summary.** Accepted: the five findings of the previous review are repaired (the three statements on `θ`-ellipticity in §§1.1, 1.2 and 2.5–2.6, the missing hypothesis of §5.3, and the unsupplied real descent and limit formula of §2.4), and so is the unitarity of `ω` that §4.1 and §6.4 need; a full second pass over every statement found nothing false. There is one small correction, on the pull request's description, and no format note. Arthur's second trace-formula paper still could not be read, so what §§5.1–5.2 take from it alone is listed as not verifiable; a maintainer should also note the order of this pull request and #9839.

## C01 — The description says no open pull request covers [CC09], but #9839 carries this same folder at its previous commit

The description's sentence "Overlap: no roadmap on main and no open PR covers [CC09], twisted EP functions or the twisted trace formula for `GL_N ⋊ θ`" is contradicted by #9839, which the same description names as the consumer: that pull request adds `TauCetiRoadmap/SelfDualAutomorphicRepresentationsWithPrescribedRamification/` too, and its README there is byte for byte the README of this branch one commit back, that is, the text before this repair, with the statements of §§1.1, 1.2, 2.6 and 5.3 that the previous review found false. The two heads merge without conflict because one is an ancestor of the other, so nothing breaks, but a reader of either description cannot tell which text is meant to land. One sentence settles it: "#9839 carries this folder at an earlier commit; this pull request merges first, and #9839 is then rebased so that it adds only its own roadmap."

## Previous findings

- R01 (P1), `TO_γ(f_π) = ±Θ_{π_H}(Nγ)` at every `θ`-elliptic `γ`: repaired. §2.6(ii) now reads "`e(γ) = ±1` when `I_γ(ℝ)` has a compact maximal torus, and `e(γ) = 0` otherwise"; §2.5 gives the same three values; the last paragraph of §2.6 has `ε(δ) ∈ {0, ±1}`; §6.5 uses `e(γ) ∈ {0, ±1}`; the Check `γ = 1 ∈ GL_6(ℝ)` is added.
- R02 (P1), "elliptic norm iff `θ`-elliptic" in §1.2: repaired. §1.2 now states one implication and "Conversely, a `γ` of elliptic norm is `θ`-elliptic when `1` is not an eigenvalue of `θ(γ)γ` … but not in general", with the Check on `1` and `J` in `GL_2(ℝ)`.
- R03 (P1), the centre `{±1}·D` in §1.1: repaired. §1.1 now gives the centre as "the group of `z ∈ k[δ′]^×` with `z z̄ = 1`", the block decomposition of the twisted centralizer, and the ellipticity criterion with the hyperbolic-plane exception; I recomputed all three (rows below).
- R04 (P2), §5.3 without a hypothesis on the weights: repaired. §5.3 now assumes "`λ_v ≠ 0` for some `v ∈ S_∞`" or a finite place whose function kills one-dimensional representations; §6.1 and §6.4 name the second alternative, §6.3 the first.
- R05 (P2), the real descent and the limit formula in §2.4: repaired. Both are now stated in §2.4 as tools "built here", with their hypotheses and locators, and "Scope and ownership" lists them.
- The finding raised on the same text in the review of #9839 (`ω` must be unitary in §4.1 and §6.4): repaired. `ω` is unitary in the Summary and in Layer 4, §4.1 has the negative-control Check `ω = ω_0|·|^s`, and §7.3 proves that its `ω` is unitary.
- C01 (§6.2 at `q = ℓ`): applied. C02 (locators): applied for §4.1 ([Zel80, Prop. 1.11; BZ77, Thm. 4.2], both checked) and §4.4 (own formulation, with [HL, §3.1], checked); [Hitta] stays without a locator and the references say so. C03 (edition of [BW]): applied. C04 (the two Layer 1 theorems): applied, the module docstring calls them sanity checks. C05 (§5.2 on `GL_N`): applied, the paragraph now gives the induction of unipotent classes and the rigid minimal class of `Sp_{2n}`. N01: applied.
- Questions: §6.3 now fixes one prime `ℓ` with a degree-one place in both fields; [Shimizu 2022, Prop. 2.2] is as §7.5 describes it (read this round); the mechanism of [A2, Cor. 7.5] is now stated in §5.2 but I still could not read [A2].

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 character values | `SU(2)`, `γ = diag(e^{iφ}, e^{−iφ})`; `γ = −1` | `sin((m+1)φ)/sin φ` bounded against `m+1`; `(−1)^m(m+1)`, ratio `±1` | as CC09 Prop. 1.9–Cor. 1.12 | none |
| 0.2 positivity | finite `K`, sum over `ρ` weighted by `dim ρ`; `{±1}` with `(1,1)`, `(0,1)` | `λ_0·|K| ≥ dim ρ_0·(positive)`; sums `2,0` and `1,−1` | holds; `λ_0 = 0` violates the hypothesis | none |
| 1.1 centralizer and commutation | `B = γJ`, `g B ᵗg = B` | `B ᵗB⁻¹ = γθ(γ) = δ′`; `g δ′ g⁻¹ = δ′`; adjoint of `δ′` is `ᵗB B⁻¹ = δ′⁻¹` | holds | none |
| 1.1 centre, blocks, ellipticity | pairs `{P,P*}`; self-reciprocal `P`; eigenvalues `±1`; `n=1`: `γ=1`, `J`, `J R_{π/3}` | centres `K^×`, `U_1`, `{±1}`; `δ′=1` gives symmetric `B`, `δ′=−1` alternating; `O(1,1)`, `O(2)`, `SO(2)` | centre is `{z : z z̄ = 1}`; criterion holds | none |
| 1.2 norm (sampled) | `n=1`: `N(J)`, `N(1)`, `N(J R_α)` | `diag(−1,−1,1)` twice; `−e^{2iα}`; `1` not elliptic, `J` elliptic | one implication plus stated converse; CC09 Prop. 2.4 (CC09 line 793) | none |
| 1.3 `γ₀` and Lean | general `n`; `n = 0` | `Jγ₀J = −γ₀`, `γ₀θ(γ₀) = −1`; `γ₀J` alternating; `0×0`: `−1 = 1` | Lean statements true over any commutative ring | none |
| 1.4 Whittaker automorphism | `n = 1` | `J₀ = [[0,1],[−1,0]]`, `J₀² = −1`, `θ₀(g) = (det g)⁻¹g` | holds | none |
| 2.1 `θ`-discrete series (sampled) | `n=1`, `p = ½, 3/2` | `m = (0,0)`, `π_H` trivial; `m = (1,−1)`, `dim π_H = 3 = 2p` | as CC09 §2.1 (line 699), with its misprint in `m(π)` corrected | none |
| 2.3 twisted characters (sampled) | `n = 1` | `dim π_H = 2p`; denominator is the Weyl denominator of `SO(3)` | as CC09 Thm. 2.6 | none |
| 2.4 descent and limit formula | `γ = 1 ∈ GL_6(ℝ)`; `γ = 1 ∈ GL_2(ℝ)` | `SO(3,3)`: rank 3, compact rank 2, nearby regular `xγ` have split torus, so `h(1) = 0`; `SO(1,1)` split | third bullet follows from the two tools | none |
| 2.6 Thm. 2.12 (sampled) | `γ = J`, `γ₀` (`n=1`); `γ = 1` (`n = 1, 3`) | `±(−1)^λ`; `±(2λ+1)`; `0` (not elliptic); `0` with `Θ = 1` (`e = 0`) | (i), corrected (ii) agree with §2.4 | none |
| 3.2 Lefschetz numbers | `G_m`, `θ = 1`, inversion; `GL_{2n}` | `1−1 = 0`; `1−(−1) = 2`; `P(1)=2`, `q = 2n−1`, `ε(θ) = (−1)^n/(−1) = (−1)^{n−1}` | as CC09 Prop. 3.6, Ex. 3.5 | none |
| 3.3 EP functions | `PGL_2(ℚ_ℓ)`, `θ = 1`; twist `St⊗χ` | trace `1−0` on `1`, `0−1` on `St`; `St⊗χ` has no cohomology (Casselman) | as CC09 Prop. 3.8 | none |
| 3.4 non-semisimple integrals (sampled) | `1_K` on `PGL_2` | split regular integrals positive, hypothesis fails | as CC09 Prop. 3.10, Cor. 3.13 (lines 1464, 1565) | none |
| 4.1 `I(χ_1,χ_2)` | dual; hermitian dual; `ω = ω_0|·|^s` | dual is `I(χ_2⁻¹,χ_1⁻¹)`; swap needs `ω̌ ~ ω`; `ω_0² = 1` needed for unitarity of `I(1)`, excluded | holds with `ω` unitary; Zel80 Prop. 1.11, BZ77 Thm. 4.2 read | none |
| 4.3 stability (sampled) | `M = GL_n × GL_n` | `θ` swaps the factors up to conjugation; centralizers tori of `GL_n`, `H¹ = 0` | as CC09 Prop. 4.5, Cor. 4.6 (lines 1823, 1843) | none |
| 4.4 trace Paley–Wiener (sampled) | `θ = 1`, `N = 1` | Laurent polynomials are Mellin transforms | conditions are (i), (ii) of HL §3.1 (HL lines 1447–1468) | none |
| 4.5 positive pseudo-coefficients (sampled) | `π_q` unramified | spherical unit has trace `1` | as CC09 Lemma 4.16 (line 2096) | none |
| 5.1 invariant formula (sampled) | `N = 1` | `Σ_{γ ∈ F^×/F^{×2}}` against quadratic Hecke characters | CC09 Prop. 3.15 applies [A2] with [KR], Mezo (line 1611); [A2] itself not read | none |
| 5.2 simple form (sampled) | `Sp_{2n}`, class `(2,1^{2n−2})` | orbit dimension `2n`; induced from `GL_1×Sp_{2n−2}` would be `4n−2`; equal only at `n=1` | rigid for `n ≥ 2`; CC09 uses Cors. 7.2, 7.4, 7.5 as stated (lines 1620, 1964) | none |
| 5.3 cuspidal form (sampled) | `n=1`, `F=ℚ`, `λ=0`; `λ ≠ 0`; `f_p` present | trivial representation contributes `(−1)·2·1`; killed by infinitesimal character; killed at `p` | identity holds under either assumption | none |
| 6.2 temperedness | `q = ℓ`; `q ≠ ℓ` | `St` square-integrable; `St⊗η_ℓ ≇ St`, base change cuspidal, component `Π_q` | §AG2.5.12 covers the use | none |
| 6.3 Whittaker sign | quadratic and cubic field, same `ℓ` | `ε(μ)ε(μ′) = c` for large `μ`; `c = ε_0²=1`; `ε_0³ = c` | `ε_0 = 1` | none |
| 6.4 `TO_{γ₀}(f_p) ≠ 0` | all `μ` including `0` | second assumption of §5.3 at `p`; coefficients independent of `μ` | §0.2 applies | none |
| 6.5 Thm. 3.2 (headline, sampled) | principal and other terms | `c·dim V_λ` against `o(dim V_λ)`; `Sp_{2n}(ℝ)` has a compact torus so `e(γ₀) = ±1` | as CC09 Thm. 3.2, §3.15.1 (line 1627) | none |
| 7.1 Kronecker–Weber (sampled) | `p = 2` | `ℚ_2(√5) = ℚ_2(ζ_3)` unramified; `i ∈ μ_4`; `√2 ∈ ℚ_2(μ_8)` | holds | none |
| 7.2 Chenevier's lemmas | (i) from (ii); `ℤ/2×ℤ/2` | `H ∩ I_M = 1`, `H` centralizes `I_M`, so `H ⊂ I_M`; three quadratic subfields | as Chenevier2007 Lemma 4 | none |
| 7.3 twist (sampled) | on `g`; unitarity | `η(g)⁻¹` against `η(g)`; `η` finite order, `det ψ` bounded | as CC09 proof of Thm. 5.1 (line 2380) | none |
| 7.4 Galois representations | `N` at `p`; kernel on `Gal(ℚ̄_p/ℚ_p^{ab})` | `rec(I(χ))` has `N = 0`, bound gives `N = 0`; kernel is that of `ψ` | holds | none |
| 7.5 Thm. 5.1, Cor. 5.2, Rem. 5.3 (headlines, Lean, sampled) | `S = {2,3}`, `m = 5`; `m = 1`; `S = {p}` | abelian degrees `2^a3^b`; `L = ℚ`; excluded by `v ≠ w` | Lean equals README; CC09 lines 2370–2440; Shimizu2022 line 582 | none |
| Description, "no open PR covers [CC09]" | README of #9839 against this branch's commits | identical to the commit before this head | contradicted | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | LieGroups §§6.1–6.9 | yes | yes | heading found on main |
| 0.1 | CompactGroupsPartII §§6.6–6.8 | yes | yes | heading found on main |
| 0.1 | LieHighestWeight §6.2 | yes | yes | heading found on main |
| 0.1 | ClassicalGroups §5.1 | yes | yes | heading found on main |
| 0.2 | CompactGroups Layer 5 | yes | yes | heading found on main |
| 0.2 | CompactGroups §6.3 | yes | yes | heading found on main |
| 0.2 | LieGroups §6.8 | yes | yes | heading found on main |
| 1.1 | EndoscopicTransferAndUnitaryTraceComparison §1.16 | yes | yes | heading found on main |
| 1.2 | EndoscopicTransferAndUnitaryTraceComparison §§1.4, 1.16 | yes | yes | heading found on main |
| 1.2 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | heading found on main |
| 1.4 | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.1, AL.3.1.2, AL.3.4.1, AL.3.4.2 | yes | yes | heading found on main |
| 1.4 | SmoothRepresentationsOfLocalGroups §§SR.2.3, SR.4.3 | yes | yes | heading found on main |
| 1.5 | AutomorphicLFunctionsAndLocalFactors §§AL.3.4.3, AL.3.7.1 | yes | yes | heading found on main |
| 1.5 | SmoothRepresentationsOfLocalGroups §SR.4.3 | yes | yes | heading found on main |
| 1.5 | AutomorphicSpectralTheory §§4.3–4.6 | yes | yes | heading found on main |
| 2.1 | AutomorphicLFunctionsAndLocalFactors §§AL.R.1–AL.R.2 | yes | yes | heading found on main |
| 2.1 | ArithmeticLocallySymmetricSpaces §§ALS.F.6–ALS.F.7 | yes | yes | heading found on main |
| 2.1 | AutomorphicSpectralTheory §§0.48–0.49 | yes | yes | heading found on main |
| 2.2 | ClassicalGroups Layer 3A | yes | yes | heading found on main |
| 2.2 | LieHighestWeight §6.2 | yes | yes | heading found on main |
| 2.3 | EndoscopicTransferAndUnitaryTraceComparison §6.13 | yes | yes | read this round: 6.13; rest by heading |
| 2.3 | AutomorphicSpectralTheory §§0.48–0.49 | yes | yes | heading found on main |
| 2.4 | EndoscopicTransferAndUnitaryTraceComparison §§6.13, 6.17 | yes | yes | read this round: 6.13; rest by heading |
| 2.4 | AutomorphicSpectralTheory §6.18 | yes | yes | heading found on main |
| 2.5 | EndoscopicTransferAndUnitaryTraceComparison §§2.10, 6.10, 6.13 | yes | yes | read this round: 6.10, 6.13; rest by heading |
| 2.5 | ArithmeticLocallySymmetricSpaces §ALS.F.7 | yes | yes | heading found on main |
| 2.6 | EndoscopicTransferAndUnitaryTraceComparison §§2.4, 2.11 | yes | yes | heading found on main |
| 2.6 | LieGroups §6.9 | yes | yes | heading found on main |
| 3.1 | SmoothRepresentationsOfLocalGroups §§SR.0d.1, SR.0d.2, SR.2.1, SR.2.2, SR.3.1, SR.3.3, SR.3.4 | yes | yes | heading found on main |
| 3.1 | SmoothRepresentationsOfLocalGroups §SR.2a.1 | yes | yes | heading found on main |
| 3.1 | ReductiveGroupsPartII §§RG2.2.1–RG2.2.3 | yes | yes | heading found on main |
| 3.2 | SmoothRepresentationsOfLocalGroups §§SR.3.3, SR.3.4 | yes | yes | heading found on main |
| 3.3 | ReductiveGroupsPartII §§RG2.2.1–RG2.2.3 | yes | yes | heading found on main |
| 3.3 | SmoothRepresentationsOfLocalGroups §§SR.1.1, SR.0.4 | yes | yes | heading found on main |
| 3.3 | EndoscopicTransferAndUnitaryTraceComparison §6.4 | yes | yes | heading found on main |
| 3.4 | EndoscopicTransferAndUnitaryTraceComparison §§2.16, 2.20, 6.17 | yes | yes | heading found on main |
| 3.4 | AutomorphicSpectralTheory §6.10 | yes | yes | heading found on main |
| 4.1 | SmoothRepresentationsOfLocalGroups §§SR.2.2, SR.2.3, SR.3.1, SR.3.2, SR.5.1, SR.5.2 | yes | yes | read this round: SR.5.2; rest by heading |
| 4.1 | SmoothRepresentationsOfLocalGroups §SR.2a.1 | yes | yes | heading found on main |
| 4.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.1 | yes | yes | heading found on main |
| 4.2 | SmoothRepresentationsOfLocalGroups §§SR.3.2, SR.0.4 | yes | yes | heading found on main |
| 4.3 | EndoscopicTransferAndUnitaryTraceComparison §§6.4, 2.16 | yes | yes | heading found on main |
| 4.3 | AutomorphicSpectralTheory §7.0a | yes | yes | heading found on main |
| 4.4 | SmoothRepresentationsOfLocalGroups §§SR.3.2, SR.3.3, SR.2.2 | yes | yes | heading found on main |
| 4.4 | SmoothRepresentationsOfLocalGroups §SR.2a.1 | yes | yes | heading found on main |
| 4.4 | EndoscopicTransferAndUnitaryTraceComparison §§6.4, 2.20 | yes | yes | heading found on main |
| 4.5 | SmoothRepresentationsOfLocalGroups §SR.3.3 | yes | yes | heading found on main |
| 5.1 | EndoscopicTransferAndUnitaryTraceComparison §§6.13, 6.17, 6.19 | yes | yes | read this round: 6.13; rest by heading |
| 5.1 | AutomorphicSpectralTheory §§6.6, 6.12, 6.13, 6.15, 6.16 | yes | yes | heading found on main |
| 5.2 | AutomorphicSpectralTheory §§6.12, 6.13, 6.15 | yes | yes | heading found on main |
| 5.3 | AutomorphicSpectralTheory §4.14a | yes | yes | heading found on main |
| 5.4 | EndoscopicTransferAndUnitaryTraceComparison §§1.4, 1.16, 2.4, 2.11, 6.5 | yes | yes | heading found on main |
| 5.4 | ArithmeticGaloisDuality §§R02.4.2, R02.4.3 | yes | yes | heading found on main |
| 6.1 | AdelicAlgebraicGroups §4.1 | yes | yes | heading found on main |
| 6.2 | AutomorphicSpectralTheory §§7.0b, 7.1 | yes | yes | heading found on main |
| 6.2 | AutomorphicGaloisRepresentationsPartII §§AG2.0.2, AG2.0.3, AG2.2.5, AG2.5.12 | yes | yes | read this round: AG2.5.12; rest by heading |
| 6.5 | AutomorphicSpectralTheory §4.14a | yes | yes | heading found on main |
| 7.1 | ClassFieldTheory §§7.1, 8.1 | yes | yes | heading found on main |
| 7.2 | ClassFieldTheory §9.1 | yes | yes | heading found on main |
| 7.2 | CharacterTheory Layer 1 | yes | yes | heading found on main |
| 7.3 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes | yes | read this round: SR.5.2; rest by heading |
| 7.3 | ClassFieldTheory §9.1 | yes | yes | heading found on main |
| 7.4 | AutomorphicGaloisRepresentationsPartII §§AG2.0.2, AG2.0.3, AG2.3.2, AG2.5.2 | yes | yes | read this round: AG2.3.2, AG2.5.2; rest by heading |
| 7.4 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes | yes | read this round: SR.5.2; rest by heading |
| 7.5 | ArithmeticGaloisDuality §R02.3.1 | yes | yes | heading found on main |
| 7.5 | ArithmeticGaloisRepresentations §2.1 | yes | yes | heading found on main |

- Source locators checked against the text: 24 in [CC09] (the sampled targets and every corrected passage), 1 each in [Chenevier 2007], [Shimizu 2022], [Zel80], [BZ77], 2 in [HL], 1 in [Harris 2012].
- Library declarations opened at the pin: `TauCeti.RestrictedRamification.maxUnramifiedOutside` and `maxUnramifiedOutside_mono` (`NumberTheory/NumberField/RestrictedRamification/Basic.lean`), `TauCeti.tameInertia` (`NumberTheory/LocalField/Tame/Quotient.lean`), `TauCeti.tameQuotientEquiv` (`NumberTheory/LocalField/Tame/Presentation.lean`), `localCyclotomicCharacter_artinMap_padic` (`NumberTheory/ClassFieldTheory/Local/ExplicitCyclotomicSymbol/ArtinMap.lean`); no automorphic representation of `GL_n(𝔸)` at the pin.
- Cross-roadmap citations resolved: 66 rows, 17 roadmaps, every cited id is a heading on main; for §SR.5.2 the supplier owns `rec` as an input theorem and the contract lists the standard properties assumed of it.
- Automatic checks: all passed. The dependency check prints `depcheck: 169 roadmaps, 1175 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s)`; the targeted build passed.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (four theorems); the seven elaborated types were compared with the README, no binder lost; the one-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `simp` with the three definitions) closed none of the four.
- Downstream use: [CC09, Thm. 5.1] in Lean, 5 clauses: `ℚ_S` → `TauCeti.RestrictedRamification.maxUnramifiedOutside`; decomposition group → `TauCeti.GaloisRep.decompositionGroup`; `Q` above `v` → the hypothesis on `Q.under`; a second prime → `w ∈ S`, `v ≠ w`; trivial intersection → §7.5 through §§7.1–7.4.
- Downstream use: [CC09, Thm. 3.2], 6 clauses: cuspidal `Π` of `GL_{2n}(𝔸_ℚ)` → AutomorphicLFunctionsAndLocalFactors §AL.3.4.1 and AutomorphicSpectralTheory §4.4 (no carrier at the pin, as the module docstring says); `Π̌ ≅ Π` → §1.5; `Π_∞ ≅ π_λ` → §2.1; unramified elsewhere → SmoothRepresentationsOfLocalGroups §SR.4.3; `Π_p ≅ I(χ)` → §4.1; `Π_ℓ ≅ St` → SmoothRepresentationsOfLocalGroups §SR.3.4.
- Filed text: none found.

Overlap check: read EndoscopicTransferAndUnitaryTraceComparison, AutomorphicSpectralTheory, BaseChangeAndGaloisRepresentationsForUnitaryGroups; nothing shared (the first owns the twisted formula for the unitary base-change spaces, the real twisted Paley–Wiener theorem and the Clozel–Labesse Lefschetz functions, the second the connected formula and cyclic base change, and this roadmap cites both). Also read: StableSetsOfPrimes §3.8 (fullness for sets almost containing a Chebotarev set, a different theorem), LubinTateFormalModulesAndQuasiCanonicalLifts §2.5 (norm groups of the cyclotomic levels; the compositum statement of §7.1 is stated nowhere else), and NeukirchUchidaWithRestrictedRamification §6.1 at the head of #9839, which cites §7.5 and does not restate it.

Source independence: 17 passages compared with 7 sources, none shared beyond formulas and constructions of a dozen words; largest share CC09, 82 of 125 locators; contents compared with CC09: independent (its Chapter 3 is divided among Layers 1, 3, 5 and 6, its Chapter 4 among Layers 0, 1, 4, 5 and 6; the layers go by place, then the global formula).

Research link: The headline targets are Theorems 3.2, 3.3/4.3 and 5.1 of Chenevier–Clozel (2009), read in the arXiv version; Shimizu (2022), Prop. 2.2 (read) quotes their Remark 5.3 for the Neukirch–Uchida theorem with restricted ramification, the use the README names.

Scope: mainstream mathematics — number theory; Chenevier–Clozel, J. Amer. Math. Soc. 22 (2009), 467–519, and Chenevier, Compositio Math. 143 (2007), 1359–1373, both confirmed in Crossref; no cited author matches the pull request's author; the Layer 7 headlines are stated on declarations of the pinned library.

## Filed text

Filed text: none found.

## Not verifiable

- [A2] (Thms. 3.3, 4.4, §6, §7 with Cors. 7.2–7.5, pp. 508, 528, 541): the publisher's page refused the request and no other legal copy was found; I checked only that [CC09] uses these results as §§5.1–5.3 say.
- [HC66, pp. 33–34]: not read; [Harris 2012, §3] says that a group analogue of its limit formula is proved on those pages, which is how the references cite it.
- [Ro]: no legal copy; §4.4 is checked against [HL] only.
- The originals of the references marked "cited after [CC09]" ([A1], [A3], [AC], [BLS], [Bou], [BW], [Clo1], [Hitta], [K1], [KR], [KS], [La1], [S1]): not read.
- The numbering of the published version of [CC09] against arXiv v2: not compared.

## Source issues

- **Error** in CC09 at Theorem 2.12(ii), p. 21: the source says the twisted orbital integral of the pseudo-coefficient at every elliptic element is a sign times the character value at the norm; it should be zero when the centralizer has no compact maximal torus, e.g. at the identity of GL(6, R); affects a stated result.
- **Error** in CC09 at §2.7, the sentence before Lemma 2.10, p. 20: the source says the norm is conjugate into the compact form exactly when the element is elliptic; it should be one implication only, since the identity of GL(2, R) has compact norm and split connected centralizer; affects a stated result.
- **Error** in CC09 at footnote 11, p. 20: the source says the centre of the centralizer of δ is the scalars times the Zariski closure of the group generated by δ; it should be the unit group of the algebra generated by δ; affects the proof.
- **Gap** in CC09 at §4.17, p. 43: the source says the simple trace identity (4.6) applies with spherical units at all finite places; it should justify the vanishing of non-semisimple elliptic terms, which §4.10 drew from the function at ℓ; affects the proof.
- **Gap** in CC09 at §4.1, p. 34: the source says I(χ) is unitary exactly for unitary χ, using that ω is isomorphic to its conjugate dual; it should assume ω unitary, which the standing hypotheses do not; affects a stated result.
- **Misprint** in CC09 at §2.1, p. 15: the source says the middle entries of the weight m(π) are p_n and −1/2; it should be p_n − 1/2 and −p_n + 1/2; affects nothing.
- **Misprint** in CC09 at §2.5, end of the proof, p. 18: the source says the computation gives Theorem 2.2; it should be Theorem 2.6; affects nothing.
- **Misprint** in CC09 at §4.1, p. 34: the source says ω is not isomorphic to an unramified twist of ω; it should be of the contragredient of ω; affects nothing.
- **Misprint** in Chenevier2007 at Lemma 4, proof of (ii), p. 7: the source says q is the cardinality of the residue field of K; it should be of M; affects nothing.

## For the human reviewers

- #9839 (same author) adds this folder too, at the commit before this head, so with the three statements this repair corrected; the heads merge cleanly. Merge this pull request first, or have #9839 drop the folder.
- [A2] (Arthur, J. Amer. Math. Soc. 1 (1988)) could not be read from a legal copy: the statements of §§5.1–5.2 rest on [CC09]'s use of it.
