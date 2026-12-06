# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3533 at 67bfd4d)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 250 changed lines since `c5393aa`. Accepted with no findings: the new definitions (the Artin map of 2.2 as the inverse of the library's, `E_N(U)` as `S`-units and the trace condition in 4.1, Hecke characters of type `n` in 8.2, the splitting condition in 7.3) and the new proof routes of 5.2 and 9.1 hold on every small case I computed, and every new citation resolves at this head or at the pins. There are three small corrections (an out-of-date phrase in 11.3, a pointer in 5.2 to a section that states less than it is used for, and the description's account of the Crystalline Layer 7) and one format note, none blocking. One question for the author concerns the ℓ-adic character of 9.1, and the scope of the family's main source is left to the human reviewers.

## C01 — The proof route of 11.3 (a) still says that the value of a character at `Art_E(a)` comes from "the definition of `Art_E` in 2.2"; 2.2 no longer defines `Art_E` by that formula

A reader who follows the pointer finds a different definition in 2.2. There `Art_K(a) = r_K(a′)^{−1}`, with `r_K` the library's absolute Artin map, and the sum `χ(Art_K(a)) = ∑_v χ(Art_v(a_v))` is now a presentation that 2.2 asks to prove (lines 503–509). The sentence in 11.3 (line 2248–2249) reads "comes from the definition of `Art_E` in 2.2 and from 2.1 (a)". The smallest repair is "comes from the presentation of `Art_E` proved in 2.2 and from 2.1 (a)". The mathematics of 11.3 (a) is unaffected: the presentation gives the same formula.

## C02 — In step (1) of the new proof route of 5.2, Hilbert 90 for `ℚ̄_ℓ` over a finite extension of `ℚ_ℓ` is credited to 2.4, which states Hilbert 90 only for `Ω`

At line 1090 the route uses `H¹(K, ℚ̄_ℓ^×) = 0` "(… 2.4)". However, 2.4 states Hilbert 90 for a profinite group acting on `Ω`, the fixed algebraic closure of `ℚ`, not on `ℚ̄_ℓ` (lines 630–637). The general statement is in ProfiniteCohomology §9.5 (any Galois extension `L/K` with profinite group) and in `TauCeti.isMulCoboundary₁_of_isMulCocycle₁_of_isLocallyConstant` (stated for every Galois `L/K`). Both are already on the *Needs* line of 5.2, and 11.2 (a) credits the library for the same step. The fix is to replace "2.4" by "ProfiniteCohomology §9.5" at that place. The later uses of 2.4 in the same route, for `Ω/k` in (d), are correct as written.

## C03 — The description says that Layer 7 of CrystallineRepresentationsAndKisinModules is kept; at this head that README has no Layer 7

The description says that "Layer 7 keeps all six sections and 29 statements under their numbers and titles" and that "the numbers of Layer 7 stay valid as well". At this head the Crystalline README's last layer is "Layer 6: Limits of crystalline representations", followed by "What the library already provides". The head commit's message says the layer is dissolved. For this roadmap nothing breaks. Its former citations of that layer (5.1 (2), the *In standard terms* paragraph of 5.1, the introduction of Layer 11 and 11.2) now cite §§3.1 (a), 3.4 (e), (j), 3.5 (e)–(g) and 4.1 (a), (d)–(f), and each of these resolves at this head and states what it is cited for. A text matching the head would be: "Layer 7 is dissolved: its statements stand in the sections that introduce the objects, and the roadmaps that cited it cite those sections."

## N01 — The new proof route of 5.2 and the proof route of 11.2 give the same derivations of 5.2 (b) and (d), the second nearly sentence for sentence

Compare lines 1103–1123 with lines 2173–2182, and step (1) of 5.2 with 11.2 (a). The 11.2 route could refer to the route of 5.2 for (b) and (d) and keep only what needs the Bloch–Kato conditions.

## Questions for the author

- The new *In standard terms* paragraph of 9.1 identifies `r_θ` with `r_{ℓ,ι⁻¹}(χ_θ)` of AutomorphicGaloisRepresentationsPartII, Layer AG2.0. That roadmap is on `main`, and its explicit formula, read with the inverse Artin map, gives the first statement of 9.1 (a) on all finite ideles (I checked the exponents `a_τ = −n_τ` and the normalisation). The new proof route instead derives that statement from 2.3 (c). Is the derivation kept because 2.3 (c) is this roadmap's own and AG2.0 is not yet realised in the library? Or would 9.1 cite AG2.0 for existence, as the pull request does elsewhere where a citation removes a step, keeping the restriction to `G_L` as its own? What stopped me is that this is a choice of supplier, not a defect I can show; the duplication predates the change.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: `Γ` with `IsGaloisGroup Γ K Ω` and open stabilisers | `Γ = D_A` over `k_A`; `G_ℚ × ℤ/2` acting through `G_ℚ` | `D_A`: faithful, fixed field exactly `k_A`; product: not faithful, excluded by the field `faithful` | holds | none |
| 2.2: `Art_K(a) = r_K(a′)^{−1}` and the presentation | `K = ℚ`, `a = ι_p(p)`, `χ = ψ∘χ_N`, `p ∤ N` | `r_ℚ(a′)` acts on `μ_N` by `ζ ↦ ζ^p`; `χ(Art_ℚ(a)) = −χ(Frob_p) = χ(Art_p(p))` by 2.1 (a) | holds | none |
| 2.2 (a) local components under the new definition | `x ∈ K_v^×` | `Art_K(ι_v(x)) = r_v(x)^{−1} = Art_v(x)` (arithmetic local map inverted) | holds | none |
| 2.4: transfer of Hilbert 90 to `Γ` | `Γ = D_A` over `k_A`; general `Γ` | kernel of `Γ → Gal(Ω/K)` trivial (faithful); image compact, fixed field `K`, so everything; compact to Hausdorff, a homeomorphism | holds | none |
| 4.1 (1): `E_N(U) = 𝒪_L[1/N]^×` | `L = ℚ`, `N = 6`; `L = ℚ(i)`, `N = 2` | `ℤ[1/6]^×` rank 2, `#X = 3`; `μ_4 × (1+i)^ℤ` rank 1, `#X = 2`; 4.2 (a) bound `rank + 1 ≤ #X` sharp | holds | none |
| 4.1 (5): trace condition, projectivity for `ℓV = 0` | `Δ = ℤ/2`: `ℓ = 2`, `V = 𝔽_2`, `𝔽_2[Δ]`; `ℓ = 3`, `V = 𝔽_3` | `𝔽_2`: `τ + τ = 0 ≠ 1`, not projective; regular: projection works; `ℓ = 3`: `τ = 2`, sum `1` | holds | none |
| 5.2 (a) route: ranks of `Z_f` | `K = ℚ_ℓ`, `L = ℤ_ℓ`, `L′ = ℤ_ℓ(1)`; `K = ℚ_ℓ(μ_ℓ)` | ranks `1 + 2 = 3 = 2d + nd`; ranks `1 + ℓ = 2 + n` with `n = ℓ − 1` | holds | none |
| 5.2 (b) route: `#Y^⊥·#Y ≤ ℓ^{md(2+n)}` | `K = ℚ_ℓ`, `ℓ` odd, `V̄ = 𝔽_ℓ`, `Y = Z¹(μ_ℓ)` | `#H¹(V̄) = ℓ²`, `#B¹(V̄^*) = ℓ`, `#Y = ℓ³`, `#Y^⊥ = 1`; product `ℓ³` equals the bound | holds, sharp | none |
| 5.2 (c) route | same, `m = 1`; `H = 0`, then `H = Z_f(L′)` | `H = 0`: index `ℓ` against infinite (read `0`, nothing asserted); `H = Z_f(L′)`: `#Y_H = ℓ²`, index `1` divides `1` | holds | none |
| 5.2 (d) route: the two counts | `k ⊂ ℚ_3`, `n = 2`; `k ⊂ ℚ_2`, `n = 2` | `4/2 = 2 = n·#(𝒪/2)`, cocycles `4 = n²·1`; `8/2 = 4 = 2·2`, cocycles `8 = 4·2` | holds | none |
| 5.2 (d) route: `#X·#W ≤ #M^{2+d}` | `M = 𝔽_ℓ`; `p ≡ 1 mod ℓ` (`d = 0`); `p = ℓ` odd (`d = 1`) | `#H¹ = ℓ²`, bound `ℓ²`; `p = ℓ`: `#B¹·#B¹·#H¹ = ℓ³ = #M³` | holds | none |
| 7.3: splitting of rank `k` via `η^k` | `E = ℚ(i)`, `η = χ_{−4}`; `k = 0, 1, 2` | `k = 0`: trivial on `𝔸_ℚ^×`, base change by (a); `k = 2` equals `k = 0`, as `(ν υ_1^l)_{k+2l} = ν_k` requires | holds | none |
| 8.2: Hecke character of type `n` | `K = ℚ`, `n = 1`: `χ_{−4}`; `ψ = 1` with `n = 1` | `χ_{−4}` has sign at `∞`; `ψ = 1`: `ψ(−1)·sign(−1) = −1 ≠ 1`, not of type 1 | holds | none |
| 8.2: `\|ψ\| = 1` from 1.5 (c) | `K = ℚ`, `𝔸_f^× = ℚ_{>0}·Ẑ^×` | `ψ = 1` on `ℚ_{>0}`, finite order on `Ẑ^×`, so `\|ψ\| = 1` | holds | none |
| 8.4, 8.5 with the new type | base change of `μ` of weight `e` | component at `w` is `(y/ȳ)^{e(w)} = (y/\|y\|)^{2e(w)}`: type `2e`, as the method of 8.5 says | holds | none |
| 9.1 proof route | `K = ℚ(i)`, `n_τ = 1`, `n_τ̄ = 0`, conductor `(1+i)³`, split `𝔭 = (π)`, `π ≡ 1` | `r_θ(Frob_𝔭) = ι(π)`, the character of `y² = x³ − x` | holds | none |
| 9.1 *In standard terms* | AG2.0 formula, its `ι` = our `ι⁻¹`, `a_τ = −n_τ` | AG2.0 gives `(r∘Art)(x) = ι(θ(x_f))·∏_τ (ι∘τ)(x_ℓ)^{n_τ}`, the formula of 9.1 (a) | holds | question |
| 10.7: comparison paragraph | BernoulliBounds §10.1 (b), UniformWildKernelBounds §7.3 (a), Congruences §§4.1, 4.4, 6.1 | sums over odd `ℓ ∤ n`; over odd `ℓ`; 10.7 cited in all three sections | holds | none |
| Crystalline citations in 5.1, 5.2, Layer 11, 11.2 | §§3.1 (a), 3.4 (e), (j), 3.5 (e)–(g), 4.1 (a), (d)–(f), 4.2 (a) at this head | each states what is cited; 3.4 (e) with `c = 1` gives jumps `−u − 1` | holds | none |
| 11.3 (a) route (C01) | 2.2 at this head | `Art_E` defined as `r_E^{−1}` on finite ideles; the sum formula is the presentation | phrase out of date | C01 |
| 5.2 step (1) (C02) | 2.4 against ProfiniteCohomology §9.5 | 2.4: `Ω` only; §9.5 and the Tau Ceti declaration: every Galois `L/K` | pointer states less | C02 |
| 8.4 locator, Milne (2020) VI 4.8–4.9 | printed pp. 197–198 | 4.8: density `1/(I:H)` iff all `L(1, χ) ≠ 0`, through `log L ~ m(χ) log(1/(s−1))`; 4.9: second inequality | supports the finite-order case as cited | none |

- Source locators checked in the text: Milne, *Class Field Theory* v4.03, VI 4.8, 4.9 (for 8.4), V 5.3 and II 1.22–1.23 (wording); Milne, *Arithmetic Duality Theorems*, I 2.3, 2.8 (for 5.2 and 11.2); two not readable (below).
- Library declarations opened at the pins (11): Mathlib `IsGaloisGroup` (RingTheory/IsGaloisGroup/Defs.lean), `Set.unit` (RingTheory/DedekindDomain/SInteger.lean); Tau Ceti `HeckeCharacter`, `infiniteComponent`, `ClassFormation.absoluteArtinMap`, `globalClassFormation`, `globalGroundEquiv`, `isMulCoboundary₁_of_isMulCocycle₁_of_isLocallyConstant`, `tateDualityPairing`, `tateDualityPairing_perfect`, `eulerCharacteristic_mixed`.
- Cross-roadmap citations resolved (26): Crystalline at this head (14 lettered statements), AuxiliaryAlgebraAndAnalysisForThetaLifts §1.2 at this head; ProfiniteCohomology §§8.3, 9.5, 9.6, ClassFieldTheory §5.1, AutomorphicGaloisRepresentationsPartII AG2.0, BernoulliBounds §10.1 (b), UniformWildKernelBounds §7.3 (a) on `main`; CongruencesOfTwistedThetaLifts §§4.1, 4.4, 6.1 at this head.
- Record: 11 layers at the merge base and at this head, none removed or retitled; headings unchanged; 142 lettered and numbered statements on each side.
- Automatic checks rerun: only the TeX scan fires (five hits, set aside below), and the list of other changed files names only the pull request's own folders; dependency check `depcheck: 51 roadmaps, 252 edges, 0 problem(s)`; nothing changed outside the family's folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output and exit 0; the file is unchanged since the merge base and declares nothing, so there was nothing to `#check`.

Overlap check: read ArithmeticGaloisDuality, EulerSystemsCyclotomicMainConjecture, BernoulliBoundsForClassGroupEigenspaces, CongruencesOfTwistedThetaLifts, SelmerBoundsForAnticyclotomicTwists, GaloisRepresentationsOfUnitaryEigenforms; nothing the change adds is owned by them (the Greenberg–Wiles formula and Poitou–Tate: ArithmeticGaloisDuality, cited, not restated); outside these lists, the ℓ-adic character of 9.1 (a) is also AutomorphicGaloisRepresentationsPartII AG2.0's, predating the change (question above).

Downstream use: not run (a review of a change).

Source independence: changed passages only; 6 passages compared, 5 with 2 sources (Milne, *Class Field Theory*; Milne, *Arithmetic Duality Theorems*) and the wording of 9.1 with AG2.0's text, none shared beyond forced formulas; largest share [ShortProof], 48 of 102 source mentions; contents not compared, the change adding, removing or reordering no layer.

Research link: the headline targets are inputs to the route of [ShortProof] (a Lean repository) toward the Riemann hypothesis for Dirichlet L-functions, and restate in the route's form published theory: local Tate duality (Milne 2006, I 2.3, 2.8), Hecke L-functions (Tate 1950; Milne 2020, VI 4.8–4.9), Serre's ℓ-adic characters (1968), Rubin's Gauss-sum Euler system (1991); README Summary and References.

## Not verifiable

- Harris, Kudla and Sweet, *Theta dichotomy for unitary groups* (1996), §1, cited for the splitting condition that 7.3 now states: the publisher's page refused the request and no other legal copy is known; not read.
- Tate (1950), §4.4–4.5, cited for 8.2: no legal open copy of the Cassels–Fröhlich chapter; not read.

Automatic checks set aside as false positives: the scan for TeX-only syntax reports five hits in the new proof route of 5.2 (`ℓ^{m·rank Z_f(T)}`, `p^{[k̂ : ℚ_p]·v_p(#M)}`, `l^{[k̂ : ℚ_l]}` and `k^{×n}` twice). All are inside code spans that run over a line break, which the scan reads as outside the span. The list of files changed outside the folder names only the other 24 folders of the family and the family index, all the pull request's own. The listing of elaborated signatures takes two words of the module docstring of `Suggested.lean` for declarations; the file declares none.

## Source issues

- none

## For the human reviewers

- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README, References), not a refereed text; the Summary (README, opening paragraph) says the route proves the Riemann hypothesis for Dirichlet `L`-functions. The changed passages rest on published theory and the pinned libraries.
