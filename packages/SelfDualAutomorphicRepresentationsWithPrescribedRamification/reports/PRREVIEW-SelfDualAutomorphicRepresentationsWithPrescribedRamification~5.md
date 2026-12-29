# Review of SelfDualAutomorphicRepresentationsWithPrescribedRamification (pull request #9839 at 00c9248)
**Verdict:** accepted

**Summary.** Accepted: this head repairs all six findings of the previous review (the three on `θ`-ellipticity in §§1.1, 1.2 and 2.5–2.6, the weight hypothesis of §5.3, the real descent and limit formula of §2.4, and the unitarity of `ω` in Layer 4), and a full re-read of the roadmap with recomputed instances found no false or unsupported statement. There are two small corrections (a supplier citation in §7.2 that points one section too early, and Chebotarev invoked in §6.3 with no supplier) and one format note, none blocking. Nothing is left for a human beyond the final approval; four cited texts could not be read and are listed.

## C01 — §7.2 cites `CharacterTheory Layer 1` for the fact that the kernels of the irreducible representations of a finite group intersect trivially, but that layer is about class sums; the fact comes from CharacterTheory §2.1

An implementer of §7.2(iii) who opens the cited layer finds the centre of the group algebra, class sums and structure constants, and nothing about irreducible representations. The statement used follows from the Wedderburn isomorphism `k[G] ≃ ∏ Mat_{n_i}(k)` of CharacterTheory §2.1 (the group embeds in the units of the product, so the irreducible representations are jointly faithful), or directly from Maschke's theorem in Mathlib. The supplier contract repeats the label: "CharacterTheory Layer 1: characters of finite groups".

The smallest change: write `CharacterTheory §2.1` on the `*Needs:*` line of §7.2 (line 1219) and in the contract entry (line 1455), described as the Wedderburn decomposition of `ℂ[G]`. Of the same kind, the contract entry for ArithmeticLocallySymmetricSpaces (line 1465) describes §§ALS.F.6–ALS.F.7 as "`(𝔤, K)`-cohomology with algebraic coefficients"; ALS.F.6 is automorphic forms and cusp forms, and relative Lie algebra cohomology is ALS.F.5.

## C02 — §6.3 obtains the auxiliary prime "by Chebotarev", which no `*Needs:*` item supplies and which the argument does not need

The sentence "such `ℓ` exist by Chebotarev" (line 1091) names a theorem that neither the `*Needs:*` line of §6.3 nor the supplier contracts list. Only the existence of one prime with a degree-one place in a totally real cubic field is used, and that is elementary: a non-constant integer polynomial has a root modulo infinitely many primes, and at an unramified such prime a simple root gives a place of degree one. Either say this in place of "by Chebotarev", or add the supplier section that states Chebotarev's theorem to the `*Needs:*` line and the contracts.

## N01 — The reference list carries locators that the text never uses

[BLS] Prop. 8.4, [A2] p. 508, [La1] §2.7, §3.8 and Lemma 3.1.4, [Clo1] Thm. 1 and [K1] §2 appear only in the References. Drop them, or cite them where they are used.

## Previous findings

- R01 — repaired. §2.6(ii) now reads "`e(γ) = ±1` when `I_γ(ℝ)` has a compact maximal torus, and `e(γ) = 0` otherwise", §2.5 defines `e(γ)` the same way, the last paragraph of §2.6 has `ε(δ) ∈ {0, ±1}`, and `γ = 1 ∈ GL_6(ℝ)` is a Check.
- R02 — repaired. §1.2 now states "A `θ`-elliptic `γ` has elliptic norm" and the converse only "when `1` is not an eigenvalue of `θ(γ)γ`", with the identity of `GL_2(ℝ)` as the counterexample.
- R03 — repaired. §1.1 now gives the centre as "the group of `z ∈ k[δ′]^×` with `z z̄ = 1`", the block decomposition, and the ellipticity criterion with the hyperbolic-plane exception; the Conventions' use of the centre of `I_γ` is stated.
- R04 — repaired. §5.3 now assumes "`λ_v ≠ 0` for some `v ∈ S_∞`" or a finite place whose function kills one-dimensional representations; §6.1 and §6.4 name the second assumption, §6.3 the first.
- R05 — repaired. §2.4 now states "Real semisimple descent" and "Harish-Chandra's limit formula" as built here, with locators ([La1, Lemma 3.1.1, Cor. 3.1.5], [A3, Lemma 2.1], [HC66, pp. 33–34]), and Scope and ownership lists both.
- R06 — repaired. The Summary and Layer 4 now take `ω` unitary, say why this costs nothing in §6.5, and §7.3 proves that its `ω` is unitary.
- C01 — repaired (§6.2 treats `q = ℓ` separately). C02 — repaired ([Zel80, Prop. 1.11; BZ77, Thm. 4.2]; §4.4 says it is this roadmap's formulation and gives [HL, §3.1]; [Hitta] has its venue). C03 — repaired (the 1980 edition). C04 — repaired (the module docstring calls the two Layer 1 theorems sanity checks). C05 — repaired (§5.2 defines "elliptic semisimple part" and gives the induced-class mechanism). N01 — repaired (the four narrating sentences are gone).
- The second question of the previous review (the prime `ℓ` of §6.3) is answered in the text: `ℓ` has a degree-one place in `F′` and splits in `F`.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | LieGroups §§6.1–6.9 | yes | yes | maximal tori through the Weyl integration formula; §§6.1, 6.8, 6.9 opened |
| 0.1 | CompactGroupsPartII §§6.6–6.8 | yes | yes | highest-weight representations, restriction to the torus, classical forms |
| 0.1 | LieHighestWeight §6.2 | yes | yes | rational Weyl identities |
| 0.1 | ClassicalGroups §5.1 | yes | yes | Weyl dimension |
| 0.2 | CompactGroups Layer 5 and §6.3 | yes | yes | Peter–Weyl; class functions and the character basis |
| 0.2 | LieGroups §6.8 | yes | yes | invariant volume and Haar |
| 1.1 | EndoscopicTransferAndUnitaryTraceComparison §1.16 | yes | yes | twisted classes and norms; stable twisted conjugacy |
| 1.2 | EndoscopicTransferAndUnitaryTraceComparison §§1.4, 1.16 | yes | yes | twisted endoscopic data; images and norms |
| 1.2 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | dual group |
| 1.4 | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.1, AL.3.1.2, AL.3.4.1, AL.3.4.2 | yes | yes | local Whittaker uniqueness and realization; Fourier expansion; global factorization |
| 1.4 | SmoothRepresentationsOfLocalGroups §§SR.2.3, SR.4.3 | yes | yes | Whittaker functionals; `GL_n` spherical theory |
| 1.5 | AutomorphicLFunctionsAndLocalFactors §§AL.3.4.3, AL.3.7.1 | yes | yes | multiplicity one, strong multiplicity one |
| 1.5 | SmoothRepresentationsOfLocalGroups §SR.4.3 | yes | yes | Satake parameters of `GL_n` |
| 1.5 | AutomorphicSpectralTheory §§4.3–4.6 | yes | yes | spectral decomposition, Hecke compatibility; §§4.3, 4.6 opened |
| 2.1 | AutomorphicLFunctionsAndLocalFactors §§AL.R.1–AL.R.2 | yes | yes | archimedean parameters of `GL_n(ℝ)` |
| 2.1 | ArithmeticLocallySymmetricSpaces §§ALS.F.6–ALS.F.7 | yes | yes (F.7) | cohomological representations are F.7; see C01 on the contract's description |
| 2.1, 2.3 | AutomorphicSpectralTheory §§0.48–0.49 | yes | yes | real reductive representations, globalizations |
| 2.2 | ClassicalGroups Layer 3A; LieHighestWeight §6.2 | yes | yes | `SO`/`Sp` carriers and highest weights; Weyl identities |
| 2.3 | EndoscopicTransferAndUnitaryTraceComparison §6.13 | yes | yes | real twisted Paley–Wiener, character support |
| 2.4 | EndoscopicTransferAndUnitaryTraceComparison §§6.13, 6.17 | yes | yes | as above; invariant twisted distributions on a component |
| 2.4 | AutomorphicSpectralTheory §6.18 | yes | yes | discrete functionals and pseudo-coefficients |
| 2.5 | EndoscopicTransferAndUnitaryTraceComparison §§2.10, 6.10, 6.13 | yes | yes | §6.10 states the vanishing without discrete series and the centralizer sign, citing the Clozel–Labesse erratum |
| 2.5 | ArithmeticLocallySymmetricSpaces §ALS.F.7 | yes | yes | cohomological representations at infinity |
| 2.6 | EndoscopicTransferAndUnitaryTraceComparison §§2.4, 2.11 | yes | yes | `κ`-orbital and stable orbital integrals, twisted |
| 2.6 | LieGroups §6.9 | yes | yes | Weyl integration formula |
| 3.1 | SmoothRepresentationsOfLocalGroups §§SR.0d.1, SR.0d.2, SR.2.1, SR.2.2, SR.2a.1, SR.3.1, SR.3.3, SR.3.4 | yes | yes | derived smooth category and invariants; induction; second adjunction; tempered; Steinberg (in SR.3.4) |
| 3.1, 3.3 | ReductiveGroupsPartII §§RG2.2.1–RG2.2.3 | yes | yes | the building, facets and fixers, functoriality |
| 3.2 | SmoothRepresentationsOfLocalGroups §§SR.3.3, SR.3.4 | yes | yes | tempered representations, Steinberg |
| 3.3 | SmoothRepresentationsOfLocalGroups §§SR.1.1, SR.0.4 | yes | yes | Hecke algebra, characters |
| 3.3 | EndoscopicTransferAndUnitaryTraceComparison §6.4 | yes | yes | twisted characters on a coset, part (d) |
| 3.4 | EndoscopicTransferAndUnitaryTraceComparison §§2.16, 2.20, 6.17 | yes | yes | Harish-Chandra's character theorem, Kazhdan density, twisted distributions |
| 3.4 | AutomorphicSpectralTheory §6.10 | yes | yes | orbital integrals with their measures |
| 4.1 | SmoothRepresentationsOfLocalGroups §§SR.2.2, SR.2.3, SR.2a.1, SR.3.1, SR.3.2, SR.5.1, SR.5.2 | yes | yes | induction, Bernstein centre, derivatives; `rec` is the item *classical-llc-normalization* of SR.5.2 |
| 4.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.1 | yes | yes | genericity |
| 4.2 | SmoothRepresentationsOfLocalGroups §§SR.3.2, SR.0.4 | yes | yes | Bernstein projection and centre |
| 4.3 | EndoscopicTransferAndUnitaryTraceComparison §§6.4, 2.16; AutomorphicSpectralTheory §7.0a | yes | yes | twisted characters and Weyl integration; cyclic twisted `GL_n` |
| 4.4 | SmoothRepresentationsOfLocalGroups §§SR.2.2, SR.2a.1, SR.3.2, SR.3.3; EndoscopicTransferAndUnitaryTraceComparison §§6.4, 2.20 | yes | yes | inputs of the proof; the theorem itself is built here |
| 4.5 | SmoothRepresentationsOfLocalGroups §SR.3.3 | yes | yes | tempered and square-integrable representations |
| 5.1 | EndoscopicTransferAndUnitaryTraceComparison §§6.13, 6.17, 6.19 | yes | yes | §6.19 is the unitary base-change formula that §5.1 says it repeats for `GL_N ⋊ θ` |
| 5.1, 5.2 | AutomorphicSpectralTheory §§6.6, 6.12, 6.13, 6.15, 6.16 | yes | yes | coarse formula, fine expansions, invariantization, invariant formula |
| 5.3 | AutomorphicSpectralTheory §4.14a | yes | yes | every discrete constituent of `GL_N` is a block `τ⊠ν`, cuspidal exactly for `ν = 1` |
| 5.4 | EndoscopicTransferAndUnitaryTraceComparison §§1.4, 1.16, 2.4, 2.11, 6.5 | yes | yes | §6.5 is Kottwitz's Tamagawa formula |
| 5.4 | ArithmeticGaloisDuality §§R02.4.2, R02.4.3 | yes | yes | local terms, Poitou–Tate |
| 6.1 | AdelicAlgebraicGroups §4.1 | yes | yes | weak approximation |
| 6.2 | AutomorphicSpectralTheory §§7.0b, 7.1 | yes | yes | §7.1 gives solvable base change and the `η`-self-twist criterion |
| 6.2 | AutomorphicGaloisRepresentationsPartII §§AG2.0.2, AG2.0.3, AG2.2.5, AG2.5.12 | yes | yes | §AG2.5.12: temperedness at all finite places for regular algebraic conjugate self-dual cuspidal forms over CM fields |
| 6.5 | AutomorphicSpectralTheory §4.14a | yes | yes | residual constituents of `GL_N` are the blocks `τ⊠ν` with `ν > 1`; used to exclude the residual spectrum at `ℓ` and at `p` |
| 7.1 | ClassFieldTheory §§7.1, 8.1 | yes | yes | local reciprocity with the cyclotomic normalization; local existence |
| 7.2 | ClassFieldTheory §9.1 | yes | yes | the local Weil group |
| 7.2 | CharacterTheory Layer 1 | yes | no | class sums and the centre; the fact used is in CharacterTheory §2.1 and in Mathlib (C01) |
| 7.3 | SmoothRepresentationsOfLocalGroups §SR.5.2; ClassFieldTheory §9.1 | yes | yes | `rec`; Weil group |
| 7.4 | AutomorphicGaloisRepresentationsPartII §§AG2.0.2, AG2.0.3, AG2.3.2, AG2.5.2 | yes | yes | §AG2.3.2 takes a polarized pair with `π^∨ ≅ π ⊗ χ⁻¹`, met by `(Π, 1)`; §AG2.5.2 gives the comparison at `v ∤ ℓ` and the monodromy bound |
| 7.4 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes | yes | `rec` of an irreducible product |
| 7.5 | ArithmeticGaloisDuality §R02.3.1; ArithmeticGaloisRepresentations §2.1 | yes | yes | `G_{K,S}` and monotonicity (`maxUnramifiedOutside_mono` at the pin); decomposition groups |

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.2 positivity (sampled) | `K` finite, `N = 0`; `K = {±1}`, `λ = (1,1)` and `(0,1)` | `λ_0 dim ρ`; sums `2, 0`; sums `1, −1` | agrees with [CC09, Prop. 4.15] as printed; negative control fails the hypothesis | none |
| 1.1 centre and ellipticity | `n = 1`: `γ = 1`, `J`, `J R_{π/3}`; `n ≥ 2`, `γ = 1` | `B = γJ`, `δ′ = B ᵗB⁻¹`; centralizers `O(1,1)`, `O(2)`, `SO(2)`; `SO(n,n)` finite centre | `z B ᵗz = z z̄ B` checked; criterion matches each instance | none |
| 1.2 norm | `n = 1`: `1`, `J`, `J R_α` | `diag(−1,−1,1)` twice; `−e^{2iα}` | one-way implication, converse off eigenvalue `1` | none |
| 1.3 / Lean `gammaZero_mul_theta_gammaZero` | general `n`; `n = 0`; `n = 1` | `Jγ₀J = −γ₀`, so `γ₀θ(γ₀) = −γ₀² = −1`; empty matrices; `γ₀J = [[0,1],[−1,0]]` | true over every commutative ring | none |
| Lean `twistedCentralizer_gammaZero_iff` | `g` with unit determinant | `g⁻¹γ₀J ᵗg⁻¹J⁻¹ = γ₀ ⇔ γ₀J = gγ₀J ᵗg` | true; `hg` needed | none |
| 1.4 `θ₀` | `n = 1`; `Dθ(D)` | `J₀² = −1`, `θ₀(g) = g/det g`; `Dθ(D) = −1`, central character of `I(χ)` trivial | `π(D)A_θ` involutive; `TO^{θ₀}_{γD}(h) = TO^θ_γ(f)` | none |
| 2.2 twining character (sampled) | trivial `V`; adjoint of `PGL_2` at `J` | `1 = 1`; `tr diag(−1,−1,1) = −1` | matches [CC09, (2.5)] and its proof | none |
| 2.3 twisted character (sampled) | `n = 1`, `p = ½, 3/2` | `dim π_H = 2p`: `1`, `3`; `m(π) = (0,0)`, `(1,−1)` | matches [CC09, Thm. 2.6] | none |
| 2.4 third bullet and limit formula | `γ = 1 ∈ GL_6(ℝ)` | maximal tori of `SO(3,3)` all have a split part; regular `xγ` non-elliptic, so `h(1) = 0` | consistent with §2.6 | none |
| 2.6 (sampled) | `n = 1`, `γ = J`, `γ₀`; `n = 3`, `γ = 1` | `sin((2λ+1)π/2) = (−1)^λ`; `±(2λ+1)`; rank `3` against compact rank `2`, value `0` | (ii) with `e ∈ {0, ±1}` holds on all three; source says `±1` | none |
| 3.1 smooth cohomology (sampled) | `G_m`; `PGL_2` | `H⁰ = H¹ = ℂ`; `H¹(1) = 0`, `H¹(St) = ℂ` | matches [CC09, §3.5.1 and proof of Prop. 3.6] | none |
| 3.2–3.3 | `G_m` with `θ = 1`, inversion; `PGL_2`, `θ = 1` | `P(1) = 0, 2`; trace of `f_EP`: `1` on trivial, `−1` on `St` | signs agree with `(−1)^{q(G)}ε(θ)` | none |
| 3.4 (sampled) | `PGL_2`, `f_EP` against `1_K` | split regular integrals `0` against positive | [CC09, Prop. 3.10, Lemma 3.11, Rem. 3.12, Cor. 3.13] as printed | none |
| 4.1 (sampled) | `n = 1`, `ω_0` unitary with `ω_0²` ramified; `ω_0|·|^s` | never `|·|^{±1}`; hermitian forces `χ̄⁻¹ = χ` mod `Γ`, so `|χ| = 1` | unitarity "iff" holds for unitary `ω`, fails without | none |
| 4.3 (sampled) | `n = 1` | support in the diagonal torus; swap of the two blocks | matches [CC09, Prop. 4.5, Cor. 4.6] | none |
| 4.4 (sampled) | `N = 1`, `θ = 1` | Laurent polynomials are Mellin transforms | [HL, §3.1] conditions (i), (ii) are those stated; [HL, §1.4] gives Rogawski's scope | none |
| 5.2 (sampled) | `GL_N`; `Sp_{2n}`, `n = 1` and `n ≥ 2` | every unipotent class of `GL_m(E)` Richardson; `(2)` regular in `SL_2`; `(2,1^{2n−2})` rigid | mechanism coherent; [A2] not read | none |
| 5.3 | `n = 1`, `F = ℚ`, `λ = 0`; `λ ≠ 0`; `f_p` at `p` | `(−1)·2·1 ≠ 0`; infinitesimal character differs, trace `0`; trace `0` on one-dimensional | identity fails without, holds with either assumption | none |
| 5.4 (sampled) | anisotropic torus, `θ = 1` | Kottwitz's count | matches [CC09, Lemma 4.11] | none |
| 6.3 | quadratic and cubic fields | `ε_0² = c`, `ε_0³ = c`, so `ε_0 = 1` | `c` is the same since `F_w = F′_{w′} = ℚ_ℓ` | none (C02) |
| 6.4 (sampled) | every `μ` including `0` | spectral terms `≥ 0` after `t_ℓ`; tempered `I(χ)` has `χ` unitary | §0.2 applies; [CC09, Thm. 4.3] | none |
| 6.5 existence (headline) | `γ ≠ γ₀` | `Nγ ≠ 1`, centre of `SO(2n+1)` trivial, ratio `→ 0` | leading term `v·c·dim V_λ` | none |
| 7.1 (sampled) | `p = 2` | `ℚ_2(i) ⊂ ℚ_2(μ_4)`, `ℚ_2(√5)` unramified, `√2 ∈ ℚ(μ_8)` | true | none |
| 7.2 (sampled) | `ℤ/2 × ℤ/2`; `q^ν = 1` | no faithful irreducible representation; `r ∣ ν` for all `r` | (i)–(iii) as [Chenevier 2007, Lemma 4] | C01 |
| 7.3 (sampled) | `n = 1`, `ψ` unramified | `η(g)⁻¹ ≠ η(g)` on `g`; `det(ψ ⊗ η)` bounded | matches [CC09, proof of Thm. 5.1]; unitarity argument sound | none |
| 7.5 full local groups (headline, Lean) | `S = {p}`; `S = {2,3}`, `m = 5`; infinite `S` | excluded by `v ≠ w`; abelian degrees `2^a3^b`; `ℚ_{{ℓ,p}} ⊆ ℚ_S` | README and Lean agree; `m = 0` excluded by `hm` | none |

- Downstream use: full local Galois groups of `G_{ℚ,S}` at `p` (the statement the Neukirch–Uchida roadmap of this pull request cites as §7.5), 5 clauses: `S` a set of primes with `v ≠ w` in it → Lean binders; `ℚ_S` → `TauCeti.RestrictedRamification.maxUnramifiedOutside`; `D_Q` → `TauCeti.GaloisRep.decompositionGroup`; `Q` above `v` → `Ideal.under`; trivial intersection → the Lean statement, elaborated.
- Downstream use: existence of `Π` (§6.5), 6 clauses: cuspidal self-dual `Π` → §1.5 and AutomorphicLFunctionsAndLocalFactors; `Π_∞ ≅ π_λ` → §2.1; `Π_ℓ ≅ St` → §3.3(i); `Π_p ≅ I(χ)` → §§4.1–4.2; unramified elsewhere → §1.4; non-vanishing → §§5.3, 6.4. Not statable at the pin, as the module docstring says.
- Source locators checked against the text: 30 of [CC09] (Thm. 2.6, Lemma 2.10, footnote 11, (2.5), Thm. 2.12, Cor. 2.13, Ex. 3.5, Prop. 3.6, Rem. 3.7, Prop. 3.10, Lemma 3.11, Rem. 3.12, Cor. 3.13, §3.14.1, footnote 21, §4.1, Prop. 4.2, Thm. 4.3, Prop. 4.5, Cor. 4.6, (4.5), Lemma 4.11, Props. 4.12, 4.14, 4.15, Lemma 4.16, §4.17, Thm. 5.1, Cor. 5.2, Rem. 5.3), 1 of [Chenevier 2007] (Lemma 4), 2 of [HL] (§§1.4, 3.1), 1 of [Harris 2012] (§3, for [HC66, pp. 33–34]).
- Library declarations opened at the pin: `maxUnramifiedOutside`, `galoisGroupS`, `maxUnramifiedOutside_mono` (`TauCeti/NumberTheory/NumberField/RestrictedRamification/Basic.lean`), `decompositionGroup`, `inertiaGroup` (`TauCeti/RingTheory/Valuation/Ramification/DecompositionGroup/Basic.lean`), `tameInertia`, `tameQuotientEquiv` (`TauCeti/NumberTheory/LocalField/Tame/`), `localCyclotomicCharacter_artinMap_padic`.
- Cross-roadmap citations resolved: every `*Needs:*` citation, 17 roadmaps, all on main; table above.
- Automatic checks: all passed at this head. The dependency check prints `depcheck: 169 roadmaps, 1175 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s)`; nothing changes outside the two roadmap folders of the pull request; no fingerprint of this folder changes.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (four theorems). One-tactic probe (`simp` with the three definitions unfolded, on a copy of the file): none of the four closes. The elaborated types were compared with §1.3 and §7.5; no binder is lost.
- Headline theorems: existence (§6.5) and non-vanishing (§6.4) are not statable and the docstring says so; full local Galois groups and the degree corollary (§7.5) are stated. `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Pull request text: the title and description describe the other roadmap of the pull request and say that this folder is that of pull request #9949, which merges first; the head agrees, and the two heads merge cleanly.
- Filed text: none found.

Overlap check: read EndoscopicTransferAndUnitaryTraceComparison, AutomorphicSpectralTheory, BaseChangeAndGaloisRepresentationsForUnitaryGroups; nothing shared. Also searched main and the open heads by object for the bodies of theory built here (trace Paley–Wiener over `p`-adic fields, Casselman's cohomology theorems, Bouaziz's character formula, twisted Euler–Poincaré functions, real semisimple descent and the limit formula, local Kronecker–Weber for `ℚ_p`): SmoothRepresentationsOfLocalGroupsPartII names density and trace Paley–Wiener as outside itself, LubinTateFormalModulesAndQuasiCanonicalLifts §2.5 gives the norm groups of the cyclotomic tower and not `ℚ_p^{ab} = ℚ_p^{nr}ℚ_p(μ_{p^∞})`; no second owner.

Source independence: 12 passages compared with 4 sources (§§0.2, 1.1, 2.2, 2.4, 2.6, 3.4, 4.1, 4.3, 5.3, 7.2, 7.3, 7.5 against CC09, Chenevier2007, [HL], [Harris 2012]), none shared beyond formulas; largest share CC09, 89 of 128 locators; contents compared with CC09: independent (its Chapters 1–5 are spread over Layers 0–7, with Layers 0, 1 and 5 each drawn from several chapters).

Research link: The headline targets are Theorems 3.2, 3.3/4.3 and 5.1 of Chenevier–Clozel (2009), read in the arXiv version; Theorem 5.1 over `ℚ` is the fullness input of Shimizu (2022) on the Neukirch–Uchida theorem with restricted ramification, as the README says and as the roadmap for that theorem in this pull request uses it.

Scope: mainstream mathematics — number theory; headline targets are in Chenevier–Clozel, J. Amer. Math. Soc. 22 (2009), 467–519, and rest on Chenevier, Compos. Math. 143 (2007), 1359–1373; both venues verified in the Crossref records; no cited author matches the pull request's author; the lowest rung cites roadmaps on main.

## Filed text

Filed text: none found.

## Not verifiable

- [A2] (Thms. 3.3, 4.4, §7, Cor. 7.5, pp. 528, 541): no legal copy was read; §§5.1–5.2 rest on it, and the account of Cor. 7.5 in §5.2 was checked only for internal coherence.
- [HC66, pp. 33–34]: not read; [Harris 2012, §3] says that those pages prove a group analogue of the limit formula at a semisimple element, of which the formula at the identity stated in §2.4 is the central case.
- [Zel80, Prop. 1.11] and [BZ77, Thm. 4.2]: not read; the criterion stated is the standard one.
- [Ro], [Bou], [BW], [La1], [A3], [K1], [KS], [S1], [Clo1], [AC], [BLS], [Hitta]: not read; their locators are those [CC09] gives, which were checked in [CC09].
- [Shimizu 2022, Prop. 2.2]: no legal copy read; the description in §7.5 could not be compared with it.
- The numbering of the published version of [CC09] against arXiv v2: not compared; the Conventions say which is used.

## Source issues

- **Error** in CC09 at Theorem 2.12(ii), p. 21: the source says the twisted orbital integral of the pseudo-coefficient at every elliptic element is a sign times the character value at the norm; it should be zero when the centralizer has no compact maximal torus, e.g. at the identity of GL(6, R); affects a stated result.
- **Error** in CC09 at §2.7, the sentence before Lemma 2.10, p. 20: the source says the norm is conjugate into the compact form exactly when the element is elliptic; it should be one implication only, as the identity of GL(2, R) shows; affects a stated result.
- **Error** in CC09 at footnote 11, p. 20: the source says the centre of the centralizer of δ is the scalars times the Zariski closure of the group generated by δ; it should be the unit group of the algebra generated by δ; affects the proof.
- **Gap** in CC09 at §4.1, pp. 34–35: the source says I(χ) is unitary exactly when χ is, using that ω is its own conjugate-contragredient; it should assume ω unitary, which is not stated; affects a stated result.
- **Gap** in CC09 at §4.17, p. 43: the source applies the simple trace identity with spherical units at all finite places; it should justify the vanishing of non-semisimple elliptic terms, which §3.14.1 drew from the function at ℓ; affects the proof.
- **Misprint** in CC09 at §4.1, proof of Proposition 4.2, p. 35: the source defines Γ by ωχ ≅ χ; it should be ωχ ≅ ω; affects nothing.

## For the human reviewers

- none
