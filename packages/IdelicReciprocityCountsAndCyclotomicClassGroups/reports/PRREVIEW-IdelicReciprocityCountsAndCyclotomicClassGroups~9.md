# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3298 at 7660caf)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 433 changed lines since `30bd232`. Accepted. The folder is unchanged since the previous review, which had no findings; I recomputed every statement of the new Layer 11 and of the nine "In standard terms" paragraphs (on ℚ(i) with `ℤ/2`, on `ℚ_ℓ` with `ℤ_ℓ` and `ℤ_ℓ(1)`, on ℚ(√−23) at 3), resolved every new citation on `main` and at this head, and found no false or unsupported statement; the ten layers on `main` keep their ids and items. Three small corrections and one format note of the previous review still apply, none blocking: the chain of indices in 11.2 (c), the restatement of 11.2 (a) in SelmerBoundsForAnticyclotomicTwists §6.2 (b), and the description's silence on this roadmap's new suppliers. The scope of the family's main source is left to the human reviewers.

## C01 — In 11.2 (c) the chain of indices is stated before its finiteness proviso; with an infinite index read as `0`, as 5.2 (c) now does, its second inequality fails

An implementer who writes the chain with subgroup indices that are `0` when infinite (the reading the same sentence gives 5.2 (c)) would be proving a false statement. Take `K = ℚ_ℓ`, `ℓ` odd, `L = ℤ_ℓ`, `L′ = ℤ_ℓ(1)`, `m = 1`, `H = 0` and `S` all continuous homomorphisms `Γ → 𝔽_ℓ`. Then `[S : S ∩ q(Z_f(L))] = ℓ²/ℓ = ℓ`, `[A′ : H̄] = #A′ = ℓ`, and `Z_f(L′)` has rank `2`, so `[Z_f(L′) : 0]` is infinite and reads as `0` (11.2 (c), line 2113: "`[S : S ∩ q(Z_f(L))] ≤ [A′ : H̄] ≤ [Z_f(L′) : H ∩ Z_f(L′)]`"). With indices as cardinals the chain holds (`ℓ ≤ ℓ ≤ ∞`). The smallest repair: open the sentence with "When `[Z_f(L′) : H ∩ Z_f(L′)]` is finite," or add "(indices as cardinals)" after the chain.

## C02 — SelmerBoundsForAnticyclotomicTwists §6.2 (b), added by the same pull request, states the criterion of 11.2 (a) again, with its own proof and no citation of 11.2

Two roadmaps of this pull request each prove that the cup product of two cocycles under an equivariant pairing modulo `p^m` is a coboundary exactly when the cup product of the classes vanishes in `H²(K, μ_{p^m})`, both through the Kummer sequence and Hilbert 90: here 11.2 (a) (line 2097), there `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/README.md` 6.2 (b) (line 1651), whose *Needs* (line 1663) names ProfiniteCohomology §9.6 and ClassFieldTheory §5.1 but not this roadmap. Its 6.2 (c) is the conclusion of the new paragraph of 5.1 here.

This roadmap supplies that one (it cites §§4.5 and 5.2 here), so 11.2 (a) is the owner and nothing changes in this folder. The repair is in SelmerBoundsForAnticyclotomicTwists §6.2: cite 11.2 (a) for (b), and derive (c) from it.

## C03 — The description does not say which suppliers the revision adds to this roadmap, nor that 5.2 (c) now reads an infinite index as `0`

The description lists added suppliers for eleven roadmaps of the family but not for this one, where it only says that each comparison layer rests "on the general roadmaps that own the standard object". Against the README at `30bd232`:

- PadicHodgeRegulators (§§1.5, 1.6) is a new supplier (no mention at the merge base).
- ArithmeticGaloisDuality §§R02.1.2, R02.1.3, R02.2.3a, R02.3.1, R02.4.2 and D7.7.2, ClassFieldTheory §13.1 for the Hilbert class field, and ProfiniteCohomology §§5.4, 8.3, 8.5, 9.5, 9.6 are cited by section for the first time.
- 5.1 and 11.2 cite CrystallineRepresentationsAndKisinModules Layer 7, and the introduction of Layer 11 cites GaloisRepresentationsOfUnitaryEigenforms §10.7; this pull request adds both.

The parenthesis added to 5.2 (c), a statement of the route, is not in the list of corrected statements either. One line would do: "IdelicReciprocityCountsAndCyclotomicClassGroups: Layer 11 adds PadicHodgeRegulators §§1.5–1.6 as a supplier and cites further sections of ArithmeticGaloisDuality, ClassFieldTheory and ProfiniteCohomology; 5.2 (c) now reads an infinite index as `0`."

## N01 — Layer 11 uses the letter `A` for unrelated objects

In 11.1 (line 1991) one sentence writes `A_v` for the place of `Ω` and for the group `L_v ∩ Z¹(D_{A_v}, M)`, as 4.5 does; in 11.2 and in the table of symbols (line 138) the images of `H¹_f` are `A` and `A′`, while `A` elsewhere is a place of `Ω` (5.2 (d) writes `(k, A)`). Another letter for the images (say `𝒜`, `𝒜′`) would remove the clash.

## Verified sound

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| 11.1 (a) `Z(P)`, `#Z(∅)` | `ℚ(i)`, `M = ℤ/2`, `m = 2`, `S = ∅` | coboundary `(g−1)a` is `0` on `I_A`, at `c`; `Z(∅)` = unramified quadratic characters = `0`; `1·2/2 = 1` | holds |
| 11.1 (b) `y_w` a relation | conjugation; invariant at `w_j` | `w(gug⁻¹) = w(g) + g·w(u) + g·w(g⁻¹) = g·w(u)`; `z − κ·z(γ_j)` unramified; remaining invariant `ε·w(φ_j)(z(γ_j))` | holds |
| 11.1 (c) kernel | `σ̄` central | `(σ̄−1)f(δ) = (δ−1)f(σ̄)`; `f = ∂(−(1−σ̄)⁻¹f(σ̄))`; `#B¹ = #M^*/1 = #M` | holds |
| 11.1 (d) formula for cocycles | `ℚ(i)`, `ℤ/2`, `S = ∅` | left `1·2^{0+1} = 2`; right `#Z¹(μ₂) = #⟨i⟩·2/2 = 2` | holds |
| 11.1 (d) local factors | general | `v ∈ S`: `#L̄_v/#H⁰ = #A_v/#M`; complex: `1/#M`; ratio of `Z¹` cancels `#H⁰(M)/#H⁰(M^*)` | holds |
| 11.1 (e) | from (b)–(d) | `#{y_w} = #Z¹_{L^⊥}/#M`; `T` prime to `p` since `(m, p) = 1`, `S ∤ p` | holds |
| 11.1 (f) trivialised cocycles | general; `ℚ(i)`, `V = ℤ/2`, `ι = ∅` | `#Triv = #Z¹_F·∏_{v∣N}#H⁰(K_v, V)·#V^{r_∞}`; factor at `v_i` is `#H²= #V`; example: `z = 0`, `f` on 2 orbits, `#Triv = 4`; formula `2·#⟨i, 1+i⟩/2 = 4` | holds |
| 4.4 standard terms | (a) weight `n`; (b) `n = 1` | fixed `f` ⇔ `f∘(z − n) = 0` ⇔ `f = 0`; `n ≢ 0 mod l` | holds |
| 4.5, 4.6 standard terms | via 11.1 (b), (c), (e) | kernel is `B¹` under the hypotheses of 4.5 (d); 4.6 is conditional | holds |
| 11.2 (a) cup criterion | Kummer sequence | `H¹(K, ℚ̄_ℓ^×) = 0` ⇒ `H²(K, μ_{ℓ^m}) ↪ H²(K, ℚ̄_ℓ^×)` | holds |
| 11.2 (b) exact annihilators | `ℚ_ℓ`, `ℤ_ℓ`, `ℤ_ℓ(1)`, `m = 1` | `#A = ℓ^{1·(1−1)}·ℓ = ℓ`, `#A′ = ℓ^{1·(1−0)}·1 = ℓ`; `#H¹(𝔽_ℓ) = ℓ²` | holds |
| 11.2 (c) ranks, 5.2 (a) | same | `1 − 1 + 1 = 1`, `1 − 0 + 1 = 2`; sum `3 = d(2 + n)` | holds |
| 11.2 (c) chain | `H = 0`, `S = Hom(Γ, 𝔽_ℓ)` | `ℓ ≤ ℓ ≤ ∞` as cardinals; `ℓ ≤ ℓ ≤ 0` with index `0` | C01 |
| 11.2 route for 5.2 (b), (d) | Euler characteristic | `#B¹#B¹′#H¹ = ℓ^{md(2+n)}`; (d): `#M²·p^{[k̂:ℚ_p]v_p(#M)}`, `= #M^{2+d}` (`p = l`), `#M²` (`p ≠ l`, `d = 0`); `#Z¹(μ_n) = n²#(𝒪/n)` | holds |
| 5.2 (c) new parenthesis | `H = 0` | index `∞` read `0`; every integer divides `0`: asserts nothing | holds |
| 11.3 (a) class group | `ℚ(√−23)`, `ℓ = 3`, `ν = 1` | `Hom(ℤ/3, 𝔽_3)` has length `1 ≤ v_3(3)`; `x² + xy + 6y² = 3` unsolvable, so `Ш¹_S = 0` | holds |
| 11.3 (b) odd part | coboundary `(χ_ℓ^{−e} − 1)a` | fixed by `z ↦ z^c`; odd ⇒ `2z = 0` ⇒ `0`; `c·[z] = (−1)^e[z^c]`; `(z − z^c)/2` odd | holds |
| 11.3 (c) Tate–Shafarevich | `Γ_v ≅ Δ × ℤ_ℓ` | `H¹ = coker`, `H⁰ = ker` of `γ − 1` on `N^Δ`: equal lengths; `Ш^− = Ш ∩ H¹_{(ℓ)}^−` | holds |
| 11.3 (d) components; `ℓ = 2` remark | `Υ(c) = −1` | coboundary at `c` is `−2a`; `z(c) + (−2)z(c)/2 = 0`; kernel for `ℓ = 2`: coboundaries with `2z = 0` | holds |
| 2.1, 2.2 standard terms | uniformiser; `K = ℚ`, `x = −1` | arithmetic Frobenius then inverse (2.1 (a)); `Art_ℚ(−1) = r(−1_∞) = c`, `χ(c) = 1/2`, `N(−1) < 0` | holds |
| 5.1 standard terms | pairing of 5.1 (3) | `gψ − ψ = p^m c(g)` ⇒ reduction equivariant into `μ_{p^m}` | holds |
| 10.1, 10.7 standard terms | `e` odd; `ℚ(i)`, `e = 0` | `(−1)^{e+1} = 1`: fixed part; `Hom(Cl, ·) = 0`, `0 ≤ v_O(1)` | holds |
| Headline 6.1 (untouched) | `ψ = 0` | `χ = 0` satisfies every clause | holds |
| Headline 8.4 (untouched) | `ℚ`, `χ₋₄` | `L(1, χ₋₄) = π/4 ≠ 0` | holds |
| Headline 9.1 (untouched) | `θ` trivial, `n = 0` | `r_θ = 1` | holds |

- Source locators checked: 2 (Milne, *Arithmetic Duality Theorems* I, Corollary 2.3 and Theorem 2.8, in the author's copy: MilneADT line 1138, line 1227); 4 declarations of [ShortProof] cited in 4.4–4.6 found in the repository at the cited commit (`CocycleCounts` lines 471, 707; `SelmerRelations` line 440; `RelationsModL` line 444).
- Cross-roadmap citations resolved: 17 headings on main (ArithmeticGaloisDuality §§R02.1.2, R02.1.3, R02.2.3a, R02.3.1, R02.4.2 with its paragraphs on unramified annihilators and on `Ш^r_S`, R02.5.1, D7.7.2, all also at its open revision; ClassFieldTheory C.6, §§5.1, 7.1, 10.1, 11.1, 13.1; PadicHodgeRegulators §§1.5, 1.6; ProfiniteCohomology §§5.4, 8.3, 8.5, 9.5, 9.6) and 7 at this head (CrystallineRepresentationsAndKisinModules §§4.1, 4.2, 7.2, 7.3, 7.5; GaloisRepresentationsOfUnitaryEigenforms §§9.2, 10.7).
- Record: the README at `30bd232` has 10 layers; the head keeps all 10 with titles and items and adds Layer 11. Every new supplier is on main; none is later in the merge order.
- Previous review: no findings; its three small corrections and one format note are restated above, the folder being unchanged since that head.
- Library: the change adds no Lean name; `Suggested.lean` is unchanged and declares nothing, so there is no elaborated type to compare and no one-tactic probe to run. `lake env lean` on it: no output.
- Dependency check: `depcheck: 43 roadmaps, 367 edges, 0 problem(s)`.
- Changes outside the folder: none outside the 22 roadmap folders of the family (22 files).
- Overlap check: read ArithmeticGaloisDuality (main; its open revision keeps the cited ids), EulerSystemsCyclotomicMainConjecture (open; shares nothing with the change), GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts, SelmerBoundsForAnticyclotomicTwists (this head). Owners: the Greenberg–Wiles formula, local terms and `Ш_S`: ArithmeticGaloisDuality, cited; Selmer modules against Selmer groups: GaloisRepresentationsOfUnitaryEigenforms §10.7, cited; even classes: CongruencesOfTwistedThetaLifts §8.6, which cites 11.3; the cup criterion 11.2 (a): this roadmap (C02).

Source independence: changed passages only; 8 passages compared with 5 sources (Milne ADT I 2.3, 2.8; ArithmeticGaloisDuality §§R02.4.2, R02.5.1; PadicHodgeRegulators §§1.5, 1.6; ClassFieldTheory C.6; SelmerBoundsForAnticyclotomicTwists §6.2), nothing shared beyond formulas and section titles; largest share [ShortProof], 42 of about 145 locators; contents: the added Layer 11 has no counterpart in [ShortProof] and its three sections follow this roadmap's Layers 4, 5 and 10: independent.

Research link: Layer 11 states the route's counts in the standard theory: the Greenberg–Wiles formula (via ArithmeticGaloisDuality §R02.5.1), the Bloch–Kato local conditions (Bloch–Kato 1990, via PadicHodgeRegulators §§1.5–1.6), local Tate duality (Milne 2006) and Hilbert class fields; the roadmap serves the family's route to the Riemann hypothesis for Dirichlet `L`-functions. Rests on the README and the cited roadmaps.

## Not verifiable

- Serre, *Galois Cohomology* (1997), II §5.2 Thm 2 and §5.7, cited for the origin of 11.2: Springer, no legal open copy; not read. The statements it is cited for were checked in Milne's text instead.

Automatic checks set aside as false positives: the scan for TeX-only syntax reports `a^{h_K}` in 1.5 (a) (line 381) and `N_{K/ℚ}(x)` in 2.2 (b) (line 507); both are inside code spans, the scan being thrown off by a span that runs over the preceding line break, and both are in untouched text. The listing of elaborated signatures takes two words of the module docstring of `Suggested.lean` for declarations; the file declares none.

## Source issues

- none

## For the human reviewers

- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README, References), not a refereed text; the README says the route proves the Riemann hypothesis for Dirichlet `L`-functions. Layer 11 itself rests on published theory.
- Not tested: the wording and arrangement of the changed passages were not compared with [ShortProof]; the added layer has no counterpart in it, and only four of its declaration names were looked up.
