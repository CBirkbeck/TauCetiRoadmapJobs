# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 1916 changed lines since `c5393aa`. Accepted with no findings: I recomputed every statement that the change puts on cohomology classes (3.1–3.3, 4.1, 4.3–4.6, 5.1, 5.2, 10.1, 10.4–10.7) and the dictionary of Layer 11, from the formula of Greenberg and Wiles, local duality and the Euler characteristic as the cited sections state them, and each holds, with its examples; every supplier section the new text cites exists on `main` or at this head and says what it is cited for. There are two small corrections and no format note, none blocking. The description of the pull request could be read only in part, and the scope of the family's main source is left to the human reviewers.

## C01 — Three method paragraphs still refer to "4.5 (b)", which the head has split into (b1) and (b2)

A reader who follows the pointer finds no statement with that letter. In the method paragraph of 4.5, "in (b) the level `q` is large" (line 1034) and "(d) puts (b) and (c) together" (line 1039), and in the method paragraph of 4.6, "By its form of 4.5 (b)" (line 1174). The head states 4.5 (b1) (existence of the level and the split places) and 4.5 (b2) (exactness at split primes) at lines 1125–1132. The first passage describes what is now (b1) with the cocycle form of (b2), the two others the cocycle form of (b2); write "(b1)", "(b1), (b2)" or "(b2)" accordingly.

## C02 — 5.1 (f) holds by the definition of the dual defect

As a target it asks an implementer for nothing. At lines 1292–1293, "the dual defect is `0` exactly when `H¹_f(K, L)^{⊥𝒬} = H¹_f(K, L)`", and 5.1 (3) defines the dual defect as the `O`-length of the quotient of the second group by the first (line 1282); a module has length `0` exactly when it is zero. The statement stands for the declaration `New.Lift.dualDefect_eq_zero_iff` of the formal proof and replaces the same statement of `main` on cocycles, so it stays: mark it as a sanity check of the definition, or as the record of that declaration.

## Questions for the author

- Two other open pull requests, #4629 and #4656, change this README, and their heads conflict with this one in it. The part of the description I could read states no order between them. Which is rebased on which? I could not check what they change here: their heads were not among the files I had.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.1 (2): Selmer structure `𝓛^P`, with GRU §9.2 over a CM field | `E` CM: no real place; `P = ∅` | GRU structure `(S ∪ P, S, …)`: unramified off `S ∪ P`, `ℒ_v` at `S`, nothing at infinity; same group | holds | none |
| 3.2 (a): unramified iff `ev_{γ_A} = 0` | `ρ` trivial on `I_A`; `ρ(γ)` of order `m`, wild inertia | wild image: `p`-group of exponent dividing `m`, trivial; `H¹(I_t, Bⁿ) = Bⁿ/(γ − 1)Bⁿ` | holds | none |
| 3.2 (b): lengths at a place not above `ℓ` | `B = O/ℓ`, `n = 1`, trivial action, `μ_ℓ ⊂ E_P`; `μ_ℓ ⊄ E_P` | `1 + 1 = 2 = length Hom(D_A, O/ℓ)`; `1 + 0 = 1`; fixed forms vanish on `(ρ(γ) − 1)Bⁿ` | holds | none |
| 3.2 (d): `idOrConj_false` | `γ_A y = ζ y`; Frobenius `σ`, value at `σ⁻¹` | `cγ_A⁻¹c(cy) = c(ζ⁻¹)cy = ζ·cy`; `z(σ⁻¹) = −σ⁻¹z(σ)`, `(σ⁻¹ − 1)Bⁿ = (σ − 1)Bⁿ` | holds | none |
| 3.3: finiteness | restriction to the kernel of `G → G_{K,S′}` | homomorphism with `f(gng⁻¹) = g f(n)`, kernel normal and closed, contains the inertia groups: `0` | holds | none |
| 4.1 (4): `F_ι^⊥` is the dual of `F_ι` | `v ∤ N`: `v ∤ #V` since `#V` divides a power of `m | N` | unramified classes exact annihilators (AGD §R02.4.2 needs order prime to residue characteristic); `0^⊥` = all | holds | none |
| 4.3, 4.4: `#Triv(V)` | complex, real, finite `v | N` | stabilisers `1`, `{1, c}`, `D`: `#V`, `#V^c`, `#H⁰(K_v, V)` choices of `f(x)`; `#V/#H⁰(K, V)` cocycles per class | holds | none |
| 4.4 (a), (b): from the formula | factor at `v_i`; second case | `#H¹/#H⁰ = #H⁰(K_{v_i}, V^*) = #V`; `(ρ(z) − χ_l(z))V = V` gives `H⁰(K, V^*) = 0`, ratio `1` | holds | none |
| 4.5 (ii): reciprocity | `x = κ·x(γ_j) +` unramified at `w_j` | invariant `ε·w(φ_j)(x(γ_j))`, same `ε` and `ζ_m` at all `j`; `γ′ = γ^u`: `x(γ′) = u·x(γ)` | holds | none |
| 4.5 (iii): `H¹(G_K/U, M^*) = 0` | cocycle `f`, central `σ̄` | `(σ̄ − 1)f(δ) = (δ − 1)f(σ̄)`; `f = ∂a`, `a = (σ̄ − 1)⁻¹f(σ̄) = −(1 − σ̄)⁻¹f(σ̄)` | holds | none |
| 4.5 (b2): exact annihilators | orders | `#im α·#im β = [H¹_{𝓛^P} : H¹_𝓛]·[H¹_{𝓛^⊥} : H¹_{(𝓛^P)^⊥}] = #M^{#ι}`; orthogonal by (ii) | holds | none |
| 4.5 (c): three inequalities | `k = #ι + 1` | `∏_{v|∞} #H⁰(K_v, M) = #M^{r_∞}`; number of `ν` is `#M^{#ι}/#im ≥ #M^{#ι}·#H¹_𝓛/#H¹_{𝓛^P}` | holds | none |
| 4.5 (d), 11.1 (d), (e) | `K = ℚ(ζ_15)⁺`, `M = 𝔽_2`, `S = ∅` | `H¹_𝓛 = 0`, dual group `𝒪_K^×/2` of order `16`: `1·2·2⁴ = 16·2`; cocycle form `16` against `2` when `res_U` is not injective | holds | none |
| 4.6: bound `ℓ^{k+r_∞−3}` | steps (1)–(6); `K = ℚ(ζ_16)`, `M = μ_3` | `dim W₀ ≤ 1 + 1`; factors `ℓ`, `1/ℓ`, `≤ 1`; image dimension `#ι − dim(im α)[ℓ] ≥ k + r_∞ − 3`; example: `H¹_ur = μ_3/(−2)μ_3 = 0` | holds | none |
| 5.2 (a) modulo `ℓ^m` | `K = ℚ_ℓ`, `L = ℤ_ℓ`, `L′ = ℤ_ℓ(1)`: `ℓ` odd; `ℓ = 2` | `ℓ^m·ℓ^m = ℓ^{2m}`; `2^m·2^{m+1} = 2^{2m+1} = 2^m·2^m·#μ_{2^m}(ℚ_2)` | holds | none |
| 5.2 (a): order of `H¹_f(K, V̄)` | saturation | `H¹_f(L)/ℓ^m`: `ℓ^{m·rank}·#H¹(L)[ℓ^m]`; `#H⁰(V̄) = ℓ^{m h⁰(V)}·#H¹(L)[ℓ^m]`; agrees with Crystalline §4.2 (a) | holds | none |
| 5.2 (c), (d) | `p = l`; `p ≠ l`; `k̂ = ℚ_2`, `n = 2` | `#H̄^⊥/#H¹_f(V̄) = [H¹_f(V̄′) : H̄]`; factor `#M^d` or `1`; `#H¹(μ_2) = 2·2·2 = 8` | holds | none |
| 10.1 (1): `M_e⁻` and `ev^c` | `e` even, odd; `ℓ = 2` | `c` acts by `(−1)^e(−1)^{e+1} = −1`; `b₀` with `2b₀ = 0`: `(u − 1)b₀ = 0` for `u ∈ 1 + 2ℤ_2` | holds | none |
| 10.1 (2): component as an extension | Selmer complex, strict at the real place | classes `(∂b, a)` are `(0, a − b)`, `a − b ∈ M^c`, modulo `M^{G_ℚ}`; `M^c = 0` for odd `ℓ`, odd `Υ` | holds; decision applied | none |
| 10.6 (a), (b): classes from cocycles | `a` fixed by `s`; `ev_{g₀}(x) = 0` | `∂a` vanishes on `s`, unramified outside `ℓ`: `0`; `z − ∂a` vanishes at `g₀` and on `s ⊂ ker χ_ℓ` | holds | none |
| 10.7 (b): `∑_ψ res_ψ∘cor_ψ = d` | `g = 1`; `g ∉ H` | `∑_ψ ψ⁻¹(g) = d`, `0`; `H¹(⟨c⟩, W_ψ) = W_ψ/2W_ψ`; `[E:ℚ]·4X_e²·x = 0` | holds | none |
| 10.7 (c), the integer `X` | `ℓ > y²`; `y_e ≥ 5` | `#s′ ≤ [E:ℚ]²(v_ℓ(X_e) + 1)/2 ≤ y²(y⁶ + 1)/2 ≤ y⁸`; summand `≤ 3y_e^{26}`, sum `≤ 3(N+t+3)^{27}` | holds | none |
| 11.1 (b): relations are restrictions | relation `y ≠ y_w` for all `w` | Frobenius in `u_wU₁`; (b2) gives `w₀` with `y(u_{w₀}) = y_{w₀}(u_{w₀})`: contradiction | holds | none |
| 11.1 (f), 11.2 (c) | ranks; cocycle counts | `2d − h⁰ − h⁰′ + (nd + h⁰ + h⁰′) = d(2 + n)`; `#B¹·#B¹′·#H¹ = ℓ^{md(2+n)}`; `n²·#(𝒪/n)` | holds | none |
| 11.3 (a), (b), (c) | `E = ℚ(√−23)`, `ℓ = 3`; odd `ℓ` | `x² + xy + 6y² = 3` has no solution: primes above `3` not principal, `ℤ/3` against `0`; fixed classes: `x^c = −x` | holds | none |
| 7.3: splitting of rank `k` | `k = 0, 1, 2` | `η² = 1`: `k = 2` as `k = 0`, trivial on the ideles of `E⁺`, a base change by (a) | holds | none |
| 9.1 (a): proof route | trivial `θ`, `n = 0`; general | `ι(θ(x)·∏_τ τ(x)^{n_τ}) = 1` on `K^×` by 7.5; trivial character gives `r_θ = 1` | holds | none |
| Headlines (1)–(5) of the Summary | against 4.4 (b), 4.5 (d), 6.1, 8.4, 9.1, 10.7 | same hypotheses and the same formula as lines 1005–1009, 1145, 2344–2346 | agree | none |
| 4.5 (b) letters (C01) | lines 1034, 1039, 1174 | head has (b1), (b2) only | pointer out of date | C01 |
| 5.1 (f) (C02) | length of a module | `0` exactly for the zero module | holds by definition | C02 |

- Source locators checked in the text (1): Stacks Project, tag 09EE (Lemma 15.114.5: wild inertia a `p`-group, tame quotient cyclic), for 3.2. Milne, *Arithmetic Duality Theorems*, I 2.3 and 2.8, was read by the previous review at the same sentences and not read again.
- Library declarations opened at the pins (8): Tau Ceti `TauCeti.ContCohomology.SelmerStructure`, `SelmerStructure.selmerGroup`, `SelmerStructure.mem_selmerGroup_iff` (`TauCeti/RepresentationTheory/Homological/ContCohomology/SelmerStructure.lean`), `tateDualityPairing`, `tateDualityPairing_perfect`, `eulerCharacteristic_mixed`, `isMulCoboundary₁_of_isMulCocycle₁_of_isLocallyConstant`, `ContCohomology.explicitCup11`; Mathlib `Set.unit`.
- Cross-roadmap citations resolved (41 sections): on `main`, ArithmeticGaloisDuality §§R02.1.2, R02.1.3, R02.2.3a, R02.3.1, R02.4.2, R02.5.1 (with *Cocycle form*, *Changing one local condition*, *Unramified classes are exact annihilators*), D7.7.2; SelmerIwasawaCohomology §§2.3, 2.7, 2.21, 2.22, 2.22a; ProfiniteCohomology §§2.1, 2.4, 5.4, 5.5, 6.2–6.4, 8.3, 8.5, 9.5, 9.6; PadicHodgeRegulators §§1.5, 1.6; ClassFieldTheory §§5.1, 10.1, 13.1; ArithmeticGaloisRepresentations §5.1; EulerSystemsAndKolyvaginSystems §3.1; at this head, GaloisRepresentationsOfUnitaryEigenforms §§9.2, 10.7 (f), (g), CrystallineRepresentationsAndKisinModules §§3.4 (e), 4.1 (d)–(f), 4.2 (a), AuxiliaryAlgebraAndAnalysisForThetaLifts §1.2. Every section of this roadmap that the other roadmaps of the family cite (26 distinct citations) exists at this head.
- Record: the same 11 layers and the same section numbers at the merge base and at this head; three layers and the roadmap retitled, statements on cocycles replaced by statements on classes under their numbers, 4.5 (b) now (b1), (b2).
- Dependency check: `depcheck: 45 roadmaps, 197 edges, 0 problem(s)`; nothing changes outside the family's folders.
- Elaboration: `lake env lean` on `Suggested.lean`: no output, exit 0. The file declares nothing, so there was no signature to compare and no one-tactic probe to run; its docstring's claims about the Selmer structures of Tau Ceti were checked in the file named above.
- Downstream use: the formula of 4.5 (d) for SelmerBoundsForAnticyclotomicTwists, 5 clauses: relation setting → 4.5; `H¹_𝓛(K, M)` → 3.1 (2); dual Selmer group and the formula → ArithmeticGaloisDuality §R02.5.1; `H⁰(K_v, M)` at `D_{A_v}` → 1.3; `r_∞` → Conventions. Not statable in Lean: the formula is not in the pinned libraries.
- Downstream use: `length_O Sha_e(O, ν) ≤ v_O(X)` for CongruencesOfTwistedThetaLifts §6.1, 4 clauses: `Sha_e(O, ν)` → 10.1 (1) and GaloisRepresentationsOfUnitaryEigenforms §9.2; `X` and its size → 10.7 (6), 10.2 (c); every prime → 10.5 (b), 10.6; `O` with the character values → 10.7.

Overlap check: read SelmerBoundsForAnticyclotomicTwists, CongruencesOfTwistedThetaLifts, GaloisRepresentationsOfUnitaryEigenforms, ClassFieldTheory; the odd Selmer groups and the components are owned by GaloisRepresentationsOfUnitaryEigenforms §9.2 and imported in 10.1 with the same conditions; Selmer groups in general and the formula of Greenberg and Wiles by SelmerIwasawaCohomology and ArithmeticGaloisDuality, cited; the dual defect is stated here in 5.1 (3) and used by SelmerBoundsForAnticyclotomicTwists §3.1. Ownership against the two open pull requests that change this README was not checked: their files were not available.

Source independence: changed passages only; 7 passages compared with 6 texts (ArithmeticGaloisDuality §§R02.4.2, R02.5.1, GaloisRepresentationsOfUnitaryEigenforms §9.2 and §10.7, CrystallineRepresentationsAndKisinModules §4.1, PadicHodgeRegulators §§1.5, 1.6, Stacks tag 09EE), none shared beyond forced formulas; largest share [ShortProof], a Lean repository; contents not compared, the change adding, removing or reordering no layer.

Research link: the headline targets restate, in the form the route of [ShortProof] toward the Riemann hypothesis for Dirichlet L-functions uses, the formula of Greenberg and Wiles, local Tate duality (Milne 2006), the Bloch–Kato conditions, Kolyvagin's Euler system of Gauss sums (Rubin 1991, 2000) and Serre's ℓ-adic characters (1968); README Summary, Origin lines and References.

## Previous findings

- The previous review had no finding. Its C01 is repaired: 11.3 (a) now reads "comes from the presentation of `Art_E` proved in 2.2 and from 2.1 (a)" (lines 2561–2562).
- Its C02 is repaired: the Hilbert 90 for `ℚ̄_ℓ` is now credited to "ProfiniteCohomology §9.5" (11.2 (a), line 2490), and the proof route of 5.2 uses 2.4 for `Ω` only.
- Its N01 is repaired: the route of 11.2 (b) refers to "5.2 (a) and its *Proof route*" in place of a second derivation.
- Its question on 9.1 (the derivation of `r_θ` beside AutomorphicGaloisRepresentationsPartII, Layer AG2.0) concerns text this head leaves as it was.

## Not verifiable

- The description of the pull request: I had it only up to its account of SecondMomentsOfPoincareSeries. The part read agrees with this folder (the row "2.4, 5.2: ProfiniteCohomology" and the sentence on the further suppliers of the sections rewritten for Selmer groups). The section "Selmer groups of cohomology classes in five roadmaps", which it announces, was not read, so whether it states the new title, the retitled Layers 3–5 and the letters (b1), (b2) of 4.5 was not checked.
- Serre, *Galois Cohomology* (1997), II §5.2 Thm 2 and §5.7, and Harris, Kudla and Sweet (1996), §1: no legal open copy; not read. The statements that name them (5.2, 11.2, 7.3) were checked against the supplier sections and the pinned declarations instead.

Automatic checks set aside as false positives: the listing of elaborated signatures takes two words of the module docstring of `Suggested.lean` ("of", "2.3") for declarations; the file declares none.

## Source issues

- none

## For the human reviewers

- Decision applied (cocycles replaced by classes and Selmer groups under the same section numbers): Layers 3–5 and 10 state classes; cocycles stand only in method lines, proof routes and Layer 11; 4.5 (b) is now (b1), (b2); the roadmap and Layers 3–5 are retitled.
- Decision applied (component at 2): 10.1 (2) defines the component as the first cohomology of the Selmer complex strict at the real place; only that group and the sequence of SelmerIwasawaCohomology §2.22 are used.
- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README, References), not a refereed text; the changed passages rest on published theory through roadmaps on `main`.
- Not tested: Serre (1997) and Harris–Kudla–Sweet (1996) could not be read; the description of the pull request was read only in part.
