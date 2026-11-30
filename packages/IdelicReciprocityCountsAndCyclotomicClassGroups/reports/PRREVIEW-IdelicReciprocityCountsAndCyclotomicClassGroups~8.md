# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 433 changed lines since `30bd232`. Accepted. I checked every statement of the new Layer 11 and of the nine new "In standard terms" paragraphs on small cases (ℚ(i) with `ℤ/2`, ℚ(√−23) at 3, `ℚ_ℓ` with `ℤ_ℓ` and `ℤ_ℓ(1)`), resolved every new citation, and found no false or unsupported statement; all ten layers on `main` keep their ids and items. There are three small corrections and one format note, none blocking: the index chain in 11.2 (c) fails under the infinite-index reading, SelmerBoundsForAnticyclotomicTwists restates 11.2 (a) (that roadmap has to fix it), and the description does not mention the new suppliers. The scope of the family's main source is left to the human reviewers.

## C01 — In 11.2 (c) the chain of indices comes before its finiteness proviso; under the reading of an infinite index as `0`, which 5.2 (c) now adopts, its second inequality is false

An implementer who formalises the chain with subgroup indices, which are `0` when infinite (the convention the same paragraph invokes for 5.2 (c)), would be proving a false statement. Take `K = ℚ_ℓ` with `ℓ` odd, `L = ℤ_ℓ`, `L′ = ℤ_ℓ(1)`, `m = 1` and `H = 0`. Then `Z_f(L′)` has rank 2, so `[Z_f(L′) : H ∩ Z_f(L′)]` is infinite and reads as `0`. But `H̄ = 0`, so `[A′ : H̄] = #A′ = ℓ` (11.2 (c), line 2113: "`[S : S ∩ q(Z_f(L))] ≤ [A′ : H̄] ≤ [Z_f(L′) : H ∩ Z_f(L′)]`"). The chain holds when indices are read as cardinals. The smallest repair is to open the sentence with "When `[Z_f(L′) : H ∩ Z_f(L′)]` is finite," or to add "(indices as cardinals)" after the chain.

## C02 — SelmerBoundsForAnticyclotomicTwists §6.2 (b), added by the same pull request, states 11.2 (a) again for crystalline cocycles, with its own proof and no citation of 11.2

As a result, two roadmaps in this pull request each own the same criterion: a cup product of cocycles under an equivariant pairing modulo `p^m` is a coboundary with values in `ℚ̄_p^×` exactly when the cup product of the classes vanishes. Both prove it the same way, by Kummer and Hilbert 90. See `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/README.md`, line 1651; its *Needs* at line 1663 cites ProfiniteCohomology §9.6 and ClassFieldTheory §5.1 but not this roadmap. Its 6.2 (c) is also the conclusion of the new paragraph in 5.1 here.

This roadmap supplies SelmerBoundsForAnticyclotomicTwists (which cites §§4.5 and 5.2 here), so 11.2 (a) is the owner and nothing changes in this folder. The repair belongs in SelmerBoundsForAnticyclotomicTwists §6.2: cite 11.2 (a) for its (b), and derive its (c) from that.

## C03 — The description does not say which suppliers the revision adds to this roadmap, nor that 5.2 (c) now reads an infinite index as `0`

All the description says is that each comparison layer rests "on the general roadmaps that own the standard object". For this roadmap:

- PadicHodgeRegulators (§§1.5, 1.6) is a new supplier.
- ArithmeticGaloisDuality §§R02.1.2, R02.1.3, R02.2.3a, R02.3.1, R02.4.2 and D7.7.2, ClassFieldTheory §13.1, and ProfiniteCohomology §§5.4, 8.3, 8.5, 9.5 and 9.6 are cited for the first time.
- 5.1 and 11.2 cite CrystallineRepresentationsAndKisinModules Layer 7, and the Layer 11 introduction cites GaloisRepresentationsOfUnitaryEigenforms Layer 10; both layers are added by this pull request.

Also, the list of corrected statements does not include the new reading of 5.2 (c). One line would do, for example: "IdelicReciprocityCountsAndCyclotomicClassGroups: Layer 11 adds PadicHodgeRegulators §§1.5–1.6 as a supplier and cites new sections of ArithmeticGaloisDuality, ClassFieldTheory and ProfiniteCohomology; 5.2 (c) now reads an infinite index as `0`."

## N01 — Layer 11 uses the letter `A` for unrelated objects

In 11.1, line 1991, a single sentence uses `A_v` both for the place and for the group `L_v ∩ Z¹(D_{A_v}, M)`, as 4.5 does. In 11.2 and in the table of symbols (line 138), the images of `H¹_f` are called `A` and `A′`, while the table's `A` is a place of `Ω` and 5.2 (d) writes `(k, A)`. Another letter for the images (say `𝒜`, `𝒜′`) and for the groups of local cocycles would remove the clash.

## Verified sound

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| 11.1 (a) `Z(P)` as Selmer cocycles, `#Z(∅)` | `K = ℚ(i)`, `M = ℤ/2`, `m = 2`, `S = ∅` | `Z(∅)` = unramified quadratic characters = 0 (`h = 1`); `#H¹_L·#M/#H⁰ = 1·2/2 = 1` | holds |
| 11.1 (b) `y_w` is a relation | local invariant at `w_j` | `z − κ·z(γ_j)` unramified; unramified ∪ unramified = 0 (`H²(Ẑ, finite) = 0`); remaining term `±w(φ_j)(z(γ_j))` | holds |
| 11.1 (c) kernel | central `σ̄` | `(1−σ̄)f(δ) = (1−δ)f(σ̄)` gives `f = δ(−(1−σ̄)⁻¹f(σ̄))`; `#B¹ = #M^*/#(M^*)^G = #M` | holds |
| 11.1 (d) Greenberg–Wiles for cocycles | `ℚ(i)`, `ℤ/2`, `S = ∅` | left `1·2^{0+1} = 2`; `H¹_{L^⊥}(K, μ₂) = ⟨i⟩`, `#Z¹_{L^⊥} = 2·2/2 = 2` | holds |
| 11.1 (e) | from (b), (c), (d) | `#Z¹_{L^⊥} = #M·#{y_w}`; equality iff every relation is some `y_w` | holds |
| 11.1 (f) trivialised cocycles | `ℚ(i)`, `V = ℤ/2`, `N = m = 2`, `ι = ∅`, `U = G_K` | `z = 0` only (quadratic extensions unramified outside `(1+i)` ramify there); `f`: `2·2`; total 4. Formula: `#⟨i, 1+i⟩ = 4` | holds |
| 4.4 standard terms: `z` fixes no vector of `V^*` | (a) `(z·f)(a) = n·f(z⁻¹a)`; (b) `n = 1` | fixed ⇔ `f∘(z − n) = 0` ⇔ `f = 0`, as `z − n` is bijective on `V` | holds |
| 4.5, 4.6 standard terms | via 11.1 (b), (e) | `T` = places of `S` and above `m`, prime to `p` when `p` is avoided | holds |
| 11.2 (a) cup coboundaries | Kummer sequence | `H¹(K, ℚ̄_ℓ^×) = 0` ⇒ `H²(K, μ_{ℓ^m}) → H²(K, ℚ̄_ℓ^×)` injective | holds |
| 11.2 (b) exact annihilators | `ℚ_ℓ`, `ℓ` odd, `ℤ_ℓ`, `ℤ_ℓ(1)`, `m = 1` | `#A = ℓ^0·ℓ = ℓ` (unramified), `#A′ = ℓ^1·1 = ℓ` (units); `#H¹(ℚ_ℓ, 𝔽_ℓ) = ℓ²` | holds |
| 11.2 (c) ranks, 5.2 (a) | same | `rank Z_f(ℤ_ℓ) = 1−1+1 = 1`, `rank Z_f(ℤ_ℓ(1)) = 1−0+1 = 2`; sum `3 = d(2+n)`; agrees with Crystalline 4.2 (a) | holds |
| 11.2 (c) chain, infinite index | `H = 0` | `[Z_f(L′) : 0] = ∞`, read `0`; `[A′ : 0] = ℓ > 0` | C01 |
| 11.2 (c) 5.2 (b), (d) | Euler characteristic | `#Y^⊥#Y ≤ #V̄#V̄′ℓ^{mdn} = ℓ^{md(2+n)}`; (d): `#M^d` if `p = l`, `1` if `p ≠ l`; `#Z¹(μ_n) = n²#(𝒪/n)` | holds |
| 11.3 (a) class group | `ℚ(√−23)`, `ℓ = 3`, `ℤ_3`, `ν = 1` | `Cl = ℤ/3`; `Sha_0 ≅ ℤ/3`, length `1 ≤ v_3(3)`; `x²+xy+6y² = 3` unsolvable, so `Ш¹_S = 0` | holds |
| 11.3 (b) odd part | coboundary `(χ^{−e}−1)a` | fixed by `z ↦ z^c`; `ℓ` odd ⇒ odd coboundary 0; `c·[z] = (−1)^e[z^c]` | holds |
| 11.3 (c) Tate–Shafarevich | `Γ_v ≅ Δ × ℤ_ℓ` | `H¹`, `H⁰` = coker, ker of `γ−1` on `N^Δ`, equal lengths; `ℚ(i)`, `ℓ = 3`, `e = 1`: `H⁰(ℚ_9, 𝔽_3(−1)) = 0` | holds |
| 11.3 (d) components | `Υ(c) = −1` | coboundary at `c` is `−2a`; `z + (Υ⁻¹−1)z(c)/2` vanishes at `c` | holds |
| 2.1 standard terms | uniformiser | arithmetic Frobenius (ClassFieldTheory C.6, §7.1), then inverse: 2.1 (a) | holds |
| 2.2 standard terms | `K = ℚ`, `x = −1` | `r(−1) = 1` ⇒ `Art_ℚ(−1) = c`; `χ(c) = 1/2 ≠ 0`, `N(−1) < 0`: 2.2 (b) | holds |
| 5.1 standard terms | Crystalline 7.2 (e), 7.5 (a); 11.2 (a) | reduction of a pairing is equivariant into `μ_{p^m}`; criterion pairing by pairing | holds |
| 10.1, 10.7 standard terms | `ℚ(i) ⊂ ℚ(μ_4)`, `e = 0` | `Sha_0 = Hom(Cl, ·) = 0`, length `0 ≤ v_O(h) = 0` | holds |
| 5.2 (c) new reading | `H = 0` | index `∞` read `0`; `a ∣ 0` for every `a`: vacuous | holds |
| Headline 6.1 (untouched) | `ℚ(i)`, `p = 2`, `ψ = 0` | `χ = 0` satisfies every clause | holds |
| Headline 8.4 (untouched) | `ℚ`, `ψ = χ₋₄` | `L(1, χ₋₄) = π/4 ≠ 0`, matching (b) with `m = 0` | holds |
| Headline 9.1 (untouched) | `θ` trivial, `n = 0` | `r_θ = 1` | holds |

- Source locators checked: Milne, *Arithmetic Duality Theorems* I, Corollary 2.3 (local duality) and Theorem 2.8 (Euler–Poincaré characteristic), in the author's copy (MilneADT, line 1138 and line 1227).
- Cross-roadmap citations resolved:
  - on main: ArithmeticGaloisDuality §§R02.1.2, R02.1.3, R02.2.3a, R02.3.1, R02.4.2 (unramified annihilators, `Ш^r_S`), R02.5.1 and D7.7.2, all also present at its open revision's head; ClassFieldTheory C.6, §§5.1, 7.1, 10.1, 11.1, 13.1; PadicHodgeRegulators §§1.5, 1.6; ProfiniteCohomology §§5.4, 8.3, 8.5, 9.5, 9.6.
  - at this head: CrystallineRepresentationsAndKisinModules §§4.1 (d), 4.2, 7.2 (c)–(e), 7.3 (d), 7.5 (a)–(b); GaloisRepresentationsOfUnitaryEigenforms §§9.2, 10.7.
  - within this roadmap: 1.3 (b), 1.4 (a), 1.5 (a), 2.1 (a), 2.4.
- Record: the README at `30bd232` has 10 layers, and the head keeps all 10 with their titles and items. The 16 deleted lines are all sentences rewritten in longer form. No route section's *Needs* line cites Layer 11.
- Library: the change adds no Lean name. `Suggested.lean` is unchanged and declares nothing, so there is no `#check @name` to compare. Elaboration with `lake env lean` is clean, with no output.
- Dependency check: `depcheck: 45 roadmaps, 391 edges, 0 problem(s)`.
- Gate re-run: two TeX-syntax hits (set aside below) and the 21 sibling folders of this pull request; nothing else.
- Wording: the 6,717 added words were compared with Milne ADT (no shared run of 8 or more words), ArithmeticGaloisDuality (cited section titles and one 11-word standard phrase), PadicHodgeRegulators (formulas only) and ClassFieldTheory (no run of 10 or more words).
- Overlap check: I read ArithmeticGaloisDuality (on main and at its open revision), EulerSystemsCyclotomicMainConjecture (open), and GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts and SelmerBoundsForAnticyclotomicTwists (all at this head). Owners of the shared objects:
  - the cup-coboundary criterion of 11.2 (a), restated in SelmerBoundsForAnticyclotomicTwists §6.2 (b): this roadmap (C02);
  - Selmer modules against Selmer groups: GaloisRepresentationsOfUnitaryEigenforms §10.7, cited here;
  - even classes: CongruencesOfTwistedThetaLifts §8.6, which cites 11.3;
  - the Greenberg–Wiles formula, the local terms and `Ш_S`: ArithmeticGaloisDuality, cited here.

Source independence: changed passages only; 9 passages compared with 5 sources (Milne ADT I 2.3 and 2.8; ArithmeticGaloisDuality §§R02.4.2, R02.5.1; PadicHodgeRegulators §§1.5–1.6; ClassFieldTheory §§5.1, 13.1; CrystallineRepresentationsAndKisinModules §7.5). Nothing is shared beyond section titles, formulas and one standard 11-word phrase. The largest share is [ShortProof], 46 of about 130 citations. Contents: the added Layer 11 has no counterpart in [ShortProof] (README line 106), and its sections follow this roadmap's Layers 4, 5 and 10. Independent.

Research link: Layer 11 states the route's counts and local duality in the standard theory: the Greenberg–Wiles formula (Darmon–Diamond–Taylor §2.3, via ArithmeticGaloisDuality §R02.5.1), the Bloch–Kato local conditions (Bloch–Kato 1990, via PadicHodgeRegulators §§1.5–1.6) and Hilbert class fields. The roadmap serves the family's route to the Riemann hypothesis for Dirichlet `L`-functions. This rests on the README and on the roadmaps it cites.

## Not verifiable

- Serre, *Galois Cohomology* (1997), II §5.2 Thm 2 and §5.7, cited for the origin of 11.2: published by Springer, with no legal open copy; not fetched.
- [ShortProof] (the Lean repository at the pinned commit): not opened. The README says Layer 11 has no counterpart in it.

Automatic checks set aside as false positives:
- The TeX-syntax scan flagged `a^{h_K}` in 1.5 (a) (line 381) and `N_{K/ℚ}(x)` in 2.2 (b) (line 507). Both sit inside code spans that open on the line before, and both are untouched.
- The check for changes outside the folder lists the 21 other ShortGRH roadmaps, which this pull request revises.
- The signature listing read two words of the module docstring of `Suggested.lean` ("of", "2.3") as declarations; the file declares none.

## Source issues

- none

## For the human reviewers

- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README References, line 2301). The README's opening says that the route proves the Riemann hypothesis for Dirichlet `L`-functions. I did not search for a refereed account. Layer 11, the layer this change adds, rests on published theory: Greenberg–Wiles, Bloch–Kato and Hilbert class fields.
- Not tested: [ShortProof], the source with the largest share of citations, was not opened, so the wording and arrangement checks were not made against it. The added layer has no counterpart in it.
