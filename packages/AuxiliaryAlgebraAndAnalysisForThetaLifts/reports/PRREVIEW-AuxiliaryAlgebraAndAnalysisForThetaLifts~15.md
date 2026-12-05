# Review of AuxiliaryAlgebraAndAnalysisForThetaLifts (pull request #3533 at 8ccf5b3)
Folder: `TauCetiRoadmap/ShortGRH/AuxiliaryAlgebraAndAnalysisForThetaLifts/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 405 changed lines since `c5393aa`. The following were checked and hold: the new proof route of 1.1 (b) from Amitsur's formula; the new routes of 1.2 and 4.1 (c) from the modular Artin theorem; the restatement of 1.2 on projectivity over `𝔽_ℓ[Δ]`, with the trace condition as Higman's criterion; the description in 2.2 of the Hecke functions as the Hecke ring of `K` in its commensurator; every supplier section and library declaration that the change cites; and the `Suggested.lean` changes, which touch only docstrings. Accepted with no finding. There are two small corrections: 2.2 attributes a Tau Ceti declaration to Mathlib, and the description leaves out a supplier this folder gains and one it drops. There are also two format notes, one on untouched text. Left for the human reviewers: Serre (1977) and Amitsur (1980) could not be read legally.

## C01 — The product of the Hecke ring that 2.2 attributes to Mathlib is Tau Ceti's

The library paragraph after 2.2 (c) (line 349) reads "(Mathlib `HeckeRing`, a Hecke pair by `IsHeckeTriple.of_diagonal`, with the product `HeckeCosetModule.mul`, …)". Mathlib's `HeckeRing` file at the pin (`Mathlib/NumberTheory/HeckeRing/Defs.lean`) defines only the type of finitely supported combinations of double cosets, and says the convolution product "is developed in later files". So a reader who looks for the product in Mathlib finds no ring structure. `HeckeCosetModule.mul` is in Tau Ceti (`TauCeti/NumberTheory/HeckeRing/Multiplication.lean`). It works over any semiring and its structure constants are Shimura's multiplicities, which do agree with the counts of 4.2 (d). Suggested wording: "(Mathlib `HeckeRing`, a Hecke pair by `IsHeckeTriple.of_diagonal`, with Tau Ceti's product `HeckeCosetModule.mul`, …)".

## C02 — The description's table understates this folder's supplier changes

The row "AuxiliaryAlgebraAndAnalysisForThetaLifts | 1.1: IntegralHeckeAndGaloisDeterminants; 1.2: ModularInduction" leaves out two changes:
- 4.1 now takes (c) from RepresentationTheory/ModularInduction §1.3 and §4.6.
- RepresentationTheory/ModularCharactersAndBlocks (§1.1, §2.3, §3.1) is no longer cited anywhere in the README. At the merge base it was cited six times, in 1.2, in 4.1 and in the list of results taken from other roadmaps.

The row also counts IntegralHeckeAndGaloisDeterminants as new for 1.1, but 1.1 already cited its §0.5 at the base, in its closing sentence; what is new is §0.2 and the *Needs:* line. Suggested wording: "1.1: IntegralHeckeAndGaloisDeterminants §0.2, §0.5 (now the route of (b)); 1.2, 4.1: ModularInduction, in place of ModularCharactersAndBlocks, which this roadmap no longer cites". The row could also mention that 1.1 is retitled, with the same id and subject.

## N01 — The Origin of 1.1 would be clearer as "equation (1.5), p. 14" of Chenevier

Amitsur's formula is Chenevier's equation (1.5), on p. 14, but Chenevier's §1.5 is the determinant of a matrix representation, which is the section IntegralHeckeAndGaloisDeterminants §0.2 cites. So "2014, (1.5)" (line 96) is correct, but next to the new citation of §0.2 it can be read either way.

## N02 — Untouched text: README, Origins of 2.2 (line 292) and 4.2 (line 553): Tamagawa (1963) is cited without a theorem or page

This is carried over from the previous review. A theorem or page number would let a reader find the commutativity statement meant. The change does not touch these lines.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 (a), restated with "lifts to `B[X]`" | `B = ℤ`, `A = ℚ`, `n = 2`, `ρ(w) = [[0,1/2],[2,0]]`; `n = 0` | `χ = X² − 1` lifts; `F = det = −1`; `adj ρ(w) = −ρ(w)`, so `v = −w` gives `ρ(v)ρ(w) = −1 = F`; `n = 0`: `χ = 1`, `F = 1` | holds |
| 1.1 (b), new route via IntegralHecke §0.5 | `s = [[0,1/2],[2,0]]`, `t = diag(1,−1)`, `x = s + t`, `i = 2` | `c₂(s)+c₂(t)+c₁(s)c₁(t)−c₁(st) = −1−1+0−0 = −2 = det(s+t)`; the word `st` has `m = 1 < i` | route and the §0.5 Check agree |
| 1.1 Origin, Chenevier (1.5) | Chenevier2014 lines 552–565, printed p. 14 | (1.5) is the degree-`i` part of (1.4): `Λ_i(Σ t_j r_j)` over Lyndon factorisations, any commutative base | locator right |
| 1.2, form with projectivity | `Δ = C₆`, `ℓ = 2`, `z` of order 3, `S = 𝔽₄` | `P_S = 𝔽₂[C₂]⊗𝔽₄`, `[P_S:S] = 2`; `φ(P_S) = 1` gives `φ(S)² = 1`, so `φ(S) = 1`; a `±1`-valued `φ` would give `−1` | holds; `ℚ_{≥0}` needed |
| 1.2, trace form and the criterion | same `S`; `z = 1`; `|Δ|` prime to `ℓ` | on `S`: `Σ_g gτg⁻¹ = 2·Σ_h hτh⁻¹ = 0 ≠ id`, and `S` is not projective; `z = 1`: `𝒞 = {0}`, `τ = 0`; prime to `ℓ`: `τ = |Δ|⁻¹id` | consistent both ways |
| 1.2 route, steps (3), (4) | `D ≤ Δ`, `|D|` prime to `ℓ`; `D = 1` | `Σ_{g∈Δ} g(|D|⁻¹π_N)g⁻¹ = |D|⁻¹·|D|·Σ_cosets proj = id`; `m ↦ Σ g⊗g⁻¹m` is equivariant, with coefficient `m` at `1` | holds |
| 1.3, cost as `Finsupp.weight` | `ι = {u}`, `κ = 2`, `T = {0,1}`, `g = X`, `d = 1`, `f = X² − X` | `weight(2) = 2·½ = 1 = cost`; `cost(X) = ½ < 1`; `g(z) = z = z²`; `X²` has cost `1 ≥ d` | holds |
| 2.1 (untouched) | `K = L = ℝ`, `U = ℝ`, `𝒜 = {±1}`, `ℓ_a(v) = av` | `a₁ = 1`, `z₁ = 1`: `ℓ₁(z₁) = 1`, `|ℓ_{−1}(z₁)| = 1 ≤ 1` | holds |
| 2.2, new commensurator paragraph | `F = ℂ((t))`, `n = 2`, `g = diag(t,1)`; structure constants | `KgK/K ↔ ℙ¹(ℂ)` is infinite, so `g ∉ Comm_G(K) = F^×K` and `𝓗 ≅ A[ℤ]`; Shimura's pair count equals `#{yK ⊆ KgK : y⁻¹h ∈ Kg′K}` | holds (C01 on attribution) |
| 2.2 (a) | `n = 2`, `O = ℤ_p`, `g = [[1,1],[0,1]]` | `ᵗg = wgw⁻¹` with `w = [[0,1],[1,0]] ∈ K` | holds |
| 3.1 (untouched) | `n = 1`, `A = a`, `Re a > 0`, shift `0` | `∫_ℂ e^{−a|x|²}dx = π/a = π/det A`; `det A = a ≠ 0` | holds |
| 3.2 (b), the bound `#κ ≥ 7` (untouched) | one row, `G = S = 1`, `c = 0` | `π⁶/6! ≈ 1.335 > 1`; `π⁷/7! ≈ 0.599 ≤ 1` | README's 1.34 right |
| 4.1 (c), new route via ModularInduction §4.6 | `S₃` over `𝔽₃`; `C₆`, `ℓ = 3`, `z` of order 2 | `C = [[2,1],[1,2]]`, `det = 3`, image of index 3 dividing `|S₃| = 6`; `C_z = (3)`, `C_k = diag(3,3)` | holds |
| 4.1, new sentence: `C_z` is the Cartan matrix of the blocks where `z − 1` is invertible | `C₆`, `ℓ = 3` | the block with `z = −1` is `𝔽₃[C₃]⊗χ`: one simple module, Cartan matrix `(3) = C_z` | holds |
| 4.2 (b) (untouched) | `n = 1`, `f = 1_{ϖK}` | `T_f v = π(ϖ)v`; right action of `h_{f^ι}` gives `π(ϖ)v`; without `ι` it would be `π(ϖ)⁻¹v` | holds |
| `Suggested.lean`, docstring of 1.2 | the binder `h_higman` | asks `φ P = 1` for `𝒞 P` with `∃ τ : P →+ P, Σ_g g•τ(g⁻¹•x) = x`, the trace form the docstring names | agrees |
| Description, table row for this folder | the folder's diff | 4.1 gains ModularInduction §1.3, §4.6; ModularCharactersAndBlocks: 6 mentions at the base, 0 at the head | C02 |

- Previous review (round 14): no finding; its N01 (Tamagawa without a locator) is not repaired and lies in untouched text, so it appears here as N02.
- Source locators checked against the text: 1 (Chenevier2014, equation (1.5), line 555, printed p. 14). Not readable: Amitsur 1980, Serre 1977 (see Not verifiable). Seeded sample: of the nine sections, 1.1, 1.2, 1.3, 2.2 and 4.1 fall in changed text and were checked as above; 2.1, 3.1, 3.2 and 4.2 are untouched, with one computed row each.
- Library declarations opened at the pins: `TauCeti.eq_of_comp_indK0_eq_of_cyclic_coprime` and `TauCeti.modularArtin_natCard_nsmul_mem_indCyclicCoprimeK0` (TauCeti/RepresentationTheory/Induction/Artin/Spanning.lean:96, :76; any field of characteristic `p`); `Rep.moduleProjective_of_id_mem_range_norm_linHom` (RepresentationTheory/NormSplit/Basic.lean:162); `TauCeti.cartanMatrix` (RepresentationTheory/GrothendieckGroup/CartanMatrix.lean:138, entry `[P j : S i]`, rows simple); `TauCeti.cartanMap` (Algebra/Category/ModuleCat/CartanMap/Basic.lean:414); `HeckeCosetModule.mul` (NumberTheory/HeckeRing/Multiplication.lean:97); `HeckeCoset.heckeSum` (NumberTheory/HeckeRing/Representation.lean:97, right cosets, coinvariants); Mathlib `HeckeRing` and `IsHeckeTriple.of_diagonal` (NumberTheory/HeckeRing/Defs.lean:189, :91); `Polynomial.lifts`, `Polynomial.lifts_iff_coeff_lifts` (Algebra/Polynomial/Lifts.lean:61, :73); `Finsupp.weight` (Data/Finsupp/Weight.lean:82); `LinearMap.eventually_isCompl_ker_pow_range_pow` (RingTheory/Artinian/Module.lean:307); `MonoidAlgebra.Submodule.exists_isCompl` (RepresentationTheory/Maschke.lean:159); `littleWedderburn` (RingTheory/LittleWedderburn.lean:169). That is 15 in all, and every one exists.
- Cross-roadmap citations resolved on main: IntegralHeckeAndGaloisDeterminants §0.2 (the determinant of a matrix representation), §0.5 (Amitsur's formula with Lyndon words; descent to the coefficient subring); RepresentationTheory/ModularInduction §0.4, §1.3, §4.6, §4.7 (headings as cited; §4.6 holds for every field of characteristic `ℓ` with multiplier `|G|`). Siblings at this head: CompositeThetaLiftsAndShortForms §1.4 (leading powers `P^{2r}` or `P`, weights `P^{−2r}` and `P^{−1}`); IdelicReciprocityCountsAndCyclotomicClassGroups 4.1 (5) and 4.4 (the trace form). No roadmap on main or in an open pull request links the old anchor of 1.1, or uses "integral for ρ".
- Dependency check: `depcheck: 50 roadmaps, 244 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both new suppliers are on main.
- Elaboration of `Suggested.lean`: 12 `sorry` warnings, no error and no other warning. The diff changes docstrings only and no declaration, so the elaborated signatures stand (none has lost a binder). All the automatic checks passed. Outside the folder, the pull request changes only the family index `TauCetiRoadmap/ShortGRH/README.md`, which is its own; the index entry for this roadmap is unchanged.
- Overlap check: read ShortGRH (the family index), GaloisRepresentationsOfUnitaryEigenforms and CongruencesOfTwistedThetaLifts. Shared objects: Amitsur's formula, owned by IntegralHeckeAndGaloisDeterminants §0.5 and cited by this roadmap (1.1) and by CongruencesOfTwistedThetaLifts 3.2; the trace-to-projective direction of Higman's criterion, owned by Tau Ceti `Rep.projective_of_id_mem_range_norm_linHom`, which GaloisRepresentationsOfUnitaryEigenforms 9.1 uses and this roadmap's 4.1 (a) extends to the equivalence. Nothing is owned twice, and no open pull request changes this roadmap or drops an id it cites.
- Downstream use: 1.2 as applied in IdelicReciprocityCountsAndCyclotomicClassGroups 4.4 (trace form, `Δ = G_K/U`), 4 clauses: the class `𝒞` → 1.2; multiplicativity of the count `#Triv/#W^{#ι+1}` → Idelic 4.3; `φ = 1` on modules satisfying the trace condition → Idelic 4.4 (a); the conclusion → the trace form of 1.2 (`eq_one_of_multiplicative_of_eq_one_of_higman`).

Source independence: changed passages only; 7 passages compared (the Origin and route of 1.1, the Origin, definitions and route of 1.2, the route of 4.1 (c), the new paragraph of 2.2, and the docstrings of 1.1 and 1.2 in `Suggested.lean`). They were compared with 1 source (Chenevier 2014, (1.4)–(1.5)) and with the supplier sections and library docstrings they draw on: no wording shared beyond forced formulas. Largest share: [ShortProof], 7 of 13 locators. The arrangement was not compared, since no layer is added, removed or reordered. Serre (1977) and Amitsur (1980) could not be read.

Research link: Layers 1–3 are auxiliary inputs of [ShortProof], the formal proof that ShortGRH follows, of a zero-free half-plane for Dirichlet L-functions; 1.1 rests on Amitsur's formula (Amitsur 1980; Chenevier 2014), 1.2 and 4.1 on the modular Artin theorem and Brauer's Cartan matrix (Serre 1977), 2.2 on Gelfand's trick (Tits 1979). Rests on the README and Chenevier.

## Not verifiable

- Amitsur, *On the characteristic polynomial of a sum of matrices* (1980), cited in the Origin of 1.1: the publisher's page refused access and there is no legal copy; the formula it names was checked in Chenevier (1.5) instead.
- Serre, *Linear Representations of Finite Groups* (1977), Theorem 35, cited in the Origins of 1.2 and 4.1: a paywalled Springer book, recorded as uncertified.
- Tits (1979, 3.3.3) and Tamagawa (1963), cited in the untouched Origins of 2.2 and 4.2: not read this round.

## Source issues

- none

## For the human reviewers

- **Not tested:** Serre (1977, Theorem 35), cited in the changed Origins of 1.2 and 4.1, and Amitsur (1980), cited in the changed Origin of 1.1, could not be read legally. Their wording was compared only through Chenevier (2014) and the supplier roadmaps.
