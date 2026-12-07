# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3533 at 619b15a)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 250 changed lines since `c5393aa`. Accepted with no findings: the folder's text is the one the previous review read, and I recomputed the new proof route of 5.2 (ranks, the two inequalities, the count of Kummer cocycles), the new definitions of 2.2, 4.1, 7.3 and 8.2 and the comparison of 9.1 with the standard `ℓ`-adic character, and resolved every new citation at this head, on `main` or at the pins. Two small corrections of the previous review are still open (a phrase in 11.3 and a pointer in 5.2), with one format note, none blocking; its third correction, on the description's account of Layer 7 of CrystallineRepresentationsAndKisinModules, is settled, since that layer is kept at this head. The scope of the family's main source is left to the human reviewers.

## C01 — The proof route of 11.3 (a) still takes the value of a character at `Art_E(a)` from "the definition of `Art_E` in 2.2", and 2.2 no longer defines `Art_E` by that formula

A reader who follows the pointer finds another definition. In 2.2 (lines 503–509) `Art_K(a) = r_K(a′)^{−1}`, with `r_K` the library's absolute Artin map, and the sum `χ(Art_K(a)) = ∑_v χ(Art_v(a_v))` is now a presentation that 2.2 asks to prove. The sentence in 11.3 (lines 2248–2249) reads "comes from the definition of `Art_E` in 2.2 and from 2.1 (a)". The smallest repair is "comes from the presentation of `Art_E` proved in 2.2 and from 2.1 (a)". The formula of 11.3 (a) is unaffected: the presentation gives it.

## C02 — Step (1) of the new proof route of 5.2 credits Hilbert 90 for `ℚ̄_ℓ` over a finite extension of `ℚ_ℓ` to 2.4, whose Hilbert 90 is stated for `Ω` only

At line 1090 the route uses `H¹(K, ℚ̄_ℓ^×) = 0` "(…, 2.4)". The Hilbert 90 of 2.4 is for a profinite group acting on `Ω`, the fixed algebraic closure of `ℚ` (lines 630–637), and `ℚ̄_ℓ` is not `Ω`. The statement needed is ProfiniteCohomology §9.5 and Tau Ceti `TauCeti.isMulCoboundary₁_of_isMulCocycle₁_of_isLocallyConstant`, which is stated for every Galois extension `L/K` (`TauCeti/FieldTheory/GaloisCohomology/Hilbert90.lean`); both are already on the *Needs* line of 5.2. Replace "2.4" by "ProfiniteCohomology §9.5" at that place. The uses of 2.4 for `Ω/k` in the part of the route for (d) are right as written.

## N01 — The proof route of 5.2 and that of 11.2 derive 5.2 (b) and (d) twice, the second almost sentence for sentence

Lines 1103–1123 and 2173–2182. The route of 11.2 could refer to that of 5.2 for (b) and (d) and keep what needs the Bloch–Kato conditions.

## Questions for the author

- The new paragraph *In standard terms* of 9.1 identifies `r_θ` with the character `r_{ℓ,ι⁻¹}(χ_θ)` of AutomorphicGaloisRepresentationsPartII, Layer AG2.0, a roadmap on `main`; I checked that its explicit formula, with exponents `a_τ = −n_τ` and the geometric Artin map, gives the formula of 9.1 (a) on finite ideles. The new proof route derives the same character from 2.3 (c) instead. Is the derivation kept on purpose (2.3 (c) is this roadmap's own), or would 9.1 (a) cite AG2.0 for existence and keep only the restriction to `G_L`? I could not decide it: it is a choice of supplier, and the duplication predates this change.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: `Γ` with `IsGaloisGroup Γ K Ω` | `Γ = D_A` over `k_A`; `G_ℚ × ℤ/2` acting through `G_ℚ` | `D_A`: faithful, invariants exactly `k_A`; product: not faithful, excluded by the field `faithful` | holds | none |
| 2.2: `Art_K(a) = r_K(a′)^{−1}` and the presentation | `K = ℚ`, `a = ι_p(p)`, `χ` through `μ_N`, `p ∤ N` | `r_ℚ(a′)` is `ζ ↦ ζ^p` on `μ_N`; inverse is geometric Frobenius, as `Art_p(p)` in 2.1 | holds | none |
| 2.4: Hilbert 90 carried to `Γ` | general `Γ`, profinite, faithful | map to `Gal(Ω/K)`: injective; image compact with fixed field `K`, so onto; compact to Hausdorff: homeomorphism | holds | none |
| 4.1 (1): `E_N(U) = 𝒪_L[1/N]^×` | `L = ℚ`, `N = 6`; `L = ℚ(i)`, `N = 2` | `{±2^a 3^b}`, rank 2, three places above `6∞`; `μ_4 × (1+i)^ℤ`, rank 1, two places | holds | none |
| 4.1 (5): trace condition against projectivity | `Δ = ℤ/2`: `V = 𝔽_2` trivial; `V = 𝔽_2[Δ]`; `V = 𝔽_3` trivial | `τ + τ = 0 ≠ 1`, not projective; coordinate projection sums to `1`; `τ = 2` gives `2 + 2 = 1` | holds | none |
| 5.2 (a) route: ranks | `K = ℚ_ℓ`, `L = ℤ_ℓ` (jump 0), `L′ = ℤ_ℓ(1)` (jump −1) | `rank Z_f = 1` and `1 + 1 = 2`; sum `3 = 2d + nd` with `d = n = 1` | holds | none |
| 5.2 (b) route | general; `K = ℚ_ℓ`, `ℓ` odd, `V̄ = 𝔽_ℓ`, `Y = Z¹(μ_ℓ)` | `#B¹(V̄)·#B¹(V̄^*)·#H¹(V̄) = #V̄·#V̄^*·ℓ^{mdn}`; instance: `#Y = ℓ³`, `#Y^⊥ = 1`, bound `ℓ³` | holds, sharp | none |
| 5.2 (c) route | chain of divisibilities | `[S + qZ : qZ]` divides `#Y_H^⊥/#qZ`, which divides `ℓ^{md(2+n)}/(#qZ·#Y_H) = [Z_f(L′) : H_f + ℓ^m Z_f(L′)]` | holds | none |
| 5.2 (d) route: the bound | `p = l` (`#M = l^a`); `p ≠ l` | `p^{[k̂:ℚ_p]·a} = #(𝒪/l)^a = #M^d`; `v_p(#M) = 0` and `d = 0`: factor `1` | holds | none |
| 5.2 (d) route: Kummer counts | `k̂ = ℚ_3`, `n = 2`; `k̂ = ℚ_2`, `n = 2` | `#H¹ = 2·2·1 = 4`, cocycles `4 = n²·1`; `#H¹ = 2·2·2 = 8`, cocycles `8 = n²·2` | holds | none |
| 5.2 (d) route: `k̂` finite over `ℚ_p`, `Ω ∩ k̂ = k` | `(k, A)` of 1.1 (4) | complete discrete valuation, characteristic 0, finite residue field: degree `e·f`; henselian: algebraically closed in completion | holds | none |
| 5.2 step (1) (C02) | 2.4 against the library | 2.4: `Ω` only; the Tau Ceti theorem: every Galois `L/K` | pointer states less | C02 |
| 7.3: splitting of rank `k` through `η^k` | `E = ℚ(i)`; `k = 0, 1, 2` | `k = 0`: trivial on `𝔸_ℚ^×`, base change by (a); `k = 2` same as `k = 0` since `η² = 1`; `υ = η` there by 7.2 (b) | holds | none |
| 8.2: Hecke character of type `n` | `K = ℚ`: `ψ = 1`, `n = 0`; `ψ = 1`, `n = 1` | `n = 0`: relation holds; `n = 1`: `sign(−1) = −1 ≠ 1`, not of type 1 | holds | none |
| 8.2: `\|ψ\| = 1` | `K^×·ker ψ` | contains `K^×·(ker ∩ Ô^×)`, of finite index (class group, 1.5 (c)); `\|ψ\|` into torsion-free `ℝ_{>0}` is trivial | holds | none |
| 9.1 proof route | `θ(x)·∏_τ τ(x)^{n_τ} = 1` on `K^×` (7.5) | character `ι(θ(x))·∏(ι∘τ)_𝔸(x)^{n_τ}` is `1` on `K^×`, continuous; 2.3 (c) applies (`K` totally complex) | holds | none |
| 9.1 *In standard terms* | AG2.0 formula at `x_∞ = 1`, its `ι` our `ι⁻¹`, `a_τ = −n_τ` | `r(Art(x)) = ι(θ(x))·∏_τ (ι∘τ)(x_ℓ)^{n_τ}`, the formula of 9.1 (a) | holds | question |
| 10.7: comparison paragraph | BernoulliBounds §10.1 (b); UniformWildKernelBounds §7.3 (a); Congruences §§4.1, 4.4, 6.1 | sum over odd `ℓ ∤ n`, `n = [E:ℚ]`; sum over odd `ℓ`; 10.7 on the *Needs* of each of the three | holds | none |
| Crystalline citations in Layer 5, 5.1, 5.2, Layer 11, 11.2 | §§3.1 (a), 3.4 (e), (j), 3.5 (e)–(g), 4.1 (a), (b), (d)–(f), 4.2 (a) at this head | each present and states what it is cited for; 3.4 (e) with `c = 1`: jumps `−u − 1` | holds | none |
| 11.3 (a) route (C01) | 2.2 at this head | `Art_E` is `r_E^{−1}` on finite ideles; the sum formula is the presentation | phrase out of date | C01 |
| 5.2 origin, Milne (2006) | I 2.3, I 2.8 (MilneADT lines 1138, 1227) | duality into `Hom(M, K^{s×})` for finite `M` of order prime to the characteristic; `χ(M) = (R : mR)^{−1}` | supports the route | none |

- Earlier findings: the previous review had none; of its small corrections, C01 and C02 stand (text unchanged, above), C03 is settled (CrystallineRepresentationsAndKisinModules has its Layer 7, six sections 7.1–7.6, at this head, as the description says), N01 stands.
- Source locators checked in the text (2): Milne, *Arithmetic Duality Theorems*, I 2.3 and I 2.8; two texts not readable (below).
- Library declarations opened at the pins (10): Mathlib `IsGaloisGroup` (`Mathlib/RingTheory/IsGaloisGroup/Defs.lean`), `Set.unit` (`Mathlib/RingTheory/DedekindDomain/SInteger.lean`); Tau Ceti `HeckeCharacter`, `ClassFormation.absoluteArtinMap`, `globalClassFormation`, `globalGroundEquiv`, `isMulCoboundary₁_of_isMulCocycle₁_of_isLocallyConstant`, `tateDualityPairing`, `tateDualityPairing_perfect`, `eulerCharacteristic_mixed`.
- Cross-roadmap citations resolved (24): 12 lettered statements of CrystallineRepresentationsAndKisinModules and AuxiliaryAlgebraAndAnalysisForThetaLifts §1.2 at this head; ProfiniteCohomology §§8.3, 9.5, 9.6, ClassFieldTheory §§5.1, 10.1, 11.1, AutomorphicGaloisRepresentationsPartII AG2.0, BernoulliBoundsForClassGroupEigenspaces §10.1 (b), UniformWildKernelBounds §7.3 (a) on `main`; CongruencesOfTwistedThetaLifts §§4.1, 4.4, 6.1 at this head.
- Record: 11 layers and the same headings at the merge base and at this head; 142 lettered and numbered statements on each side.
- Automatic checks: only the scan for TeX syntax reports anything (set aside below); nothing changes outside the family's folders; dependency check output: `depcheck: 51 roadmaps, 252 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean`: no output, exit 0. The file is unchanged since the merge base and declares nothing, so there was no signature to compare and no one-tactic probe to run.

Overlap check: read SelmerBoundsForAnticyclotomicTwists, CongruencesOfTwistedThetaLifts, GaloisRepresentationsOfUnitaryEigenforms, ClassFieldTheory; nothing the change adds is owned by them (the global Artin map: ClassFieldTheory and the library, now the definition in 2.2 and cited); outside these lists, the `ℓ`-adic character of 9.1 (a) is also AutomorphicGaloisRepresentationsPartII AG2.0's, predating the change (question above). Ownership against the open ClassFieldTheory revisions was checked for the cited ids only: none is dropped.

Downstream use: not run (a review of a change).

Source independence: changed passages only; 5 passages compared with 2 texts (the route of 5.2 with Milne, *Arithmetic Duality Theorems*, I §2; the paragraph of 9.1 with the text of AG2.0), none shared beyond forced formulas; largest share [ShortProof], a Lean repository, about half of the source mentions; contents not compared, the change adding, removing or reordering no layer.

Research link: the headline targets are inputs to the route of [ShortProof] toward the Riemann hypothesis for Dirichlet L-functions and restate published theory in the route's form: local Tate duality (Milne 2006, I 2.3, 2.8), Hecke L-functions (Tate 1950), Serre's ℓ-adic characters (1968), splitting characters (Harris–Kudla–Sweet 1996); README Summary and References, and Milne's text.

## Not verifiable

- Harris, Kudla and Sweet, *Theta dichotomy for unitary groups* (1996), §1, cited for the splitting condition that 7.3 now states: the publisher's page refused the request and no other legal copy is known; not read.
- Tate (1950), §4.4–4.5, the origin of 8.2: no legal open copy of the chapter; not read. The new definition of 8.2 rests on the Tau Ceti declaration, which was opened.

Automatic checks set aside as false positives: the scan for TeX-only syntax reports five hits in the new proof route of 5.2 (`ℓ^{m·rank Z_f(T)}`, `p^{[k̂ : ℚ_p]·v_p(#M)}`, `l^{[k̂ : ℚ_l]}` and `k^{×n}` twice); each is inside a code span that runs over a line break, which the scan reads as outside the span. The listing of elaborated signatures takes two words of the module docstring of `Suggested.lean` for declarations; the file declares none.

## Source issues

- none

## For the human reviewers

- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README, References), not a refereed text; the Summary says the route proves the Riemann hypothesis for Dirichlet `L`-functions. The changed passages rest on published theory and the pinned libraries.
- Not tested: Harris–Kudla–Sweet (1996) §1, which 7.3 now names for its definition of a splitting character of rank `k`, could not be read; the attribution was not checked against the text.
