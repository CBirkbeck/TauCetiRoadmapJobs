# Review of AuxiliaryAlgebraAndAnalysisForThetaLifts (pull request #3533 at 67bfd4d)
Folder: `TauCetiRoadmap/ShortGRH/AuxiliaryAlgebraAndAnalysisForThetaLifts/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 405 changed lines since `c5393aa`. The folder is the same as at the head the previous review read, so the changed passages were checked again from the start: the route of 1.1 (b) from Amitsur's formula, the routes of 1.2 and 4.1 (c) from the modular Artin theorem, the restatement of 1.2 on projectivity over `𝔽_ℓ[Δ]`, the commensurator paragraph of 2.2, every supplier section and library declaration the change cites, and the `Suggested.lean` docstrings. Accepted with no finding. The previous review's two small corrections are not repaired and stand (2.2 attributes a Tau Ceti declaration to Mathlib; the description does not say that this folder drops a supplier), with two format notes, one on untouched text. For the human reviewers: Serre (1977) and Amitsur (1980) could not be read.

## C01 — The product of the Hecke ring that 2.2 attributes to Mathlib is Tau Ceti's

The library paragraph after 2.2 (c) (line 349) reads "(Mathlib `HeckeRing`, a Hecke pair by `IsHeckeTriple.of_diagonal`, with the product `HeckeCosetModule.mul`, …)". A reader who looks for the product in Mathlib finds none: Mathlib's `Mathlib/NumberTheory/HeckeRing/Defs.lean` at the pin defines `HeckeRing` as the finitely supported functions on double cosets and says the convolution product "is developed in later files", and it is the only file of that directory. `HeckeCosetModule.mul` is in Tau Ceti, `TauCeti/NumberTheory/HeckeRing/Multiplication.lean`, over any semiring, with Shimura's multiplicities as structure constants. Writing "with Tau Ceti's product `HeckeCosetModule.mul`" would make the sentence right.

## C02 — The description does not say that this folder no longer cites ModularCharactersAndBlocks

The description's table row "AuxiliaryAlgebraAndAnalysisForThetaLifts | 1.1: IntegralHeckeAndGaloisDeterminants; 1.2: ModularInduction" is right for the *Needs:* lines of the proof layers (at the merge base, 1.1 and 1.2 named Mathlib only). Three changes of this folder that a reader should know of are stated nowhere in the description:

- RepresentationTheory/ModularCharactersAndBlocks (§1.1, §2.3, §3.1) was a supplier at the merge base: it stood in the *Needs:* line of 4.1 and on seven lines of the README in all (in 1.2, in 4.1 and in the list of results taken from other roadmaps). At this head the README does not name it.
- 4.1 (c), in the comparison layer, now takes the non-singularity of the Cartan matrix from RepresentationTheory/ModularInduction §1.3 and §4.6.
- 1.1 has a new title, "Characteristic polynomials over the base ring: the adjugate and Amitsur's formula", with the same number and subject. No roadmap on main or in this pull request links the old heading's anchor.

One sentence after the table would do: "In AuxiliaryAlgebraAndAnalysisForThetaLifts, 4.1 (c) is derived from ModularInduction §1.3 and §4.6 as well, the roadmap no longer cites ModularCharactersAndBlocks, and 1.1 is retitled under the same number."

## N01 — The Origin of 1.1 would be clearer as "equation (1.5), p. 14" of Chenevier

"2014, (1.5)" (line 96) is Amitsur's formula, Chenevier's equation (1.5) on p. 14. Chenevier also has a section 1.5, and IntegralHeckeAndGaloisDeterminants §0.5 cites his §1.10 for the same formula, so the bare "(1.5)" can be read as a section.

## N02 — Untouched text: README, Origins of 2.2 (line 292) and 4.2 (line 553): Tamagawa (1963) is cited without a theorem or page

Carried over from the earlier rounds. A theorem or page number would let a reader find the commutativity statement that is meant. The change does not touch these lines.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 (a) | `B = ℤ`, `A = ℚ`, `Λ = ℤ[X]`, `ρ(X) = [[1,2],[3,4]]`; `n = 1`; `n = 0` | `χ = X² − 5X − 2` lifts; `v = 5 − X`, `F = −2`: `5M − M² = −2 = det M`; `n = 1`: `v = 1`, `F = ρ(w)`; `n = 0`: `F = 1` | holds |
| 1.1 (b), route by Amitsur's formula (IntegralHecke §0.5) | `s = [[1,2],[3,4]]`, `t = [[0,1],[1,0]]`, `i = 2`; `Λ = ℤ ⊕ ℤe`, `e = ½[[1,1],[1,1]]` | `Λ₂(s)+Λ₂(t)+Λ₁(s)Λ₁(t)−Λ₁(st) = −2−1+0−5 = −8 = det(s+t)`; word `st`: `m = 1 ≤ i/2`; `a + be` has eigenvalues `a`, `a+b` | route and formula agree |
| 1.1 Origin, Chenevier (1.5) | Chenevier2014 lines 552–560 | (1.5) is `Λ_i(t₁r₁+…+t_nr_n)` over Lyndon factorisations, on page 14 | locator right (N01) |
| 1.2, form with projectivity | `Δ = C₂ × C₃`, `ℓ = 3`, `z` of order 2, `S = sgn` over `𝔽₃` | modules of `𝒞` are `𝔽₃[C₃]`-modules twisted by `sgn`; projective cover of `S` has length 3; `φ(S)³ = 1` gives `φ(S) = 1` in `ℚ_{≥0}` | holds |
| 1.2, the two forms | `z = 1`; `|Δ|` prime to `ℓ`; `S` above | `z = 1`: `𝒞 = {0}`; prime to `ℓ`: `τ = |Δ|⁻¹·id`; on `S`: `Σ_g gτg⁻¹ = 2·Σ_{h∈C₃} τ = 6τ = 0 ≠ id`, and `S` is not projective | consistent |
| 1.2 route, steps (2)–(4) | `D ≤ Δ` of order prime to `ℓ`; `D = 1`; central idempotent `e` | `Σ_g g(|D|⁻¹π_N)g⁻¹`: each coset summand counted `|D|` times, total `id`; `Σ_g g(eτe)g⁻¹ = e`; `h·Σ_g g⊗g⁻¹m = Σ_g g⊗g⁻¹hm`, injective | holds |
| 1.2 route, last step | `TauCeti.eq_of_comp_indK0_eq_of_cyclic_coprime` at the pin | any field with `CharP k p`, target any torsion-free additive group, hypothesis on `D` cyclic with `p ∤ |D|`: fits `ℝ` and `log φ(N_z)` | fits |
| 1.3 | `ι = {u}`, `κ = 2`, `T = {0,1}`, `g = X`, `f = X² − X`, `d = 1`; `f²`, `d = 2`; control `T = {0}`, `g = 0`, `f = X` | `cost(X²) = 1 ≥ 1`; `cost(X⁴) = 2 ≥ 2`; control: `cost(X) = ½ < 1`, so `#T ≥ ∏κ` is needed | holds |
| 2.1 (untouched) | `K = L = ℝ`, `U = ℝ²`, forms `e₁*`, `e₂*`, `e₁*+e₂*` | every pair has determinant `±1`; with `z = (e₁, e₂)` the third form takes values `1, 1` | holds |
| 2.2 (a) | `O = ℤ_p`, `g = [[1,0],[p⁻¹,1]]` | entries generate `p⁻¹O`, `det = 1`: `g` and `ᵗg` both lie in `K·diag(p⁻¹,p)·K` | holds |
| 2.2, commensurator paragraph | `g` in the support of a Hecke function; `F = ℂ((t))`, `g = diag(t,1)` | `KgK` and (by `g ↦ ᵗg⁻¹`) `Kg⁻¹K` are finite unions of cosets `hK`, so both indices `[K : K ∩ g^{±1}Kg^{∓1}]` are finite; `KgK/K ≅ ℙ¹(ℂ)` infinite | holds (C01 on attribution) |
| 3.1 (b) (untouched) | `n = 1`, `A = 1 + i`, shift `a` | `∫ exp(−A|x|² + Aa·x̄) dx = π/A`: the terms in `x̄^m`, `m ≥ 1`, integrate to `0` | holds |
| 3.2 (untouched) | (a): `k = 1`, one row, `M = m`, `S = 1`, `r = 1`; (b): one row, `G = S = 1`, `c = 0` | (a): `∫_ℂ (m+|y|²)⁻² dy = π/m`, the bound with equality; (b): `π⁶/6! = 1.335 > 1`, `π⁷/7! = 0.599 ≤ 1` | holds |
| 4.1 (c), route by ModularInduction §4.6 | `S₃` over `𝔽₃` (the Check of §4.6); `C₂ × C₃`, `ℓ = 3` | induced classes `(2,1)`, `(1,2)`: determinant `3`, index 3 dividing `|S₃| = 6`; `C_z = (3)`, `C_k = diag(3,3)` | holds |
| 4.1, `C_z` as the Cartan matrix of the blocks where `z − 1` is invertible | `C₂ × C₃`, `ℓ = 3` | that factor is `𝔽₃[C₃]` twisted by `sgn`: one simple module, Cartan matrix `(3)` | holds |
| 4.2 (a) (untouched) | `n = 1`, `f = 1_{ϖK}`, `f′ = 1_{ϖ²K}` | `f ∗ f′ = 1_{ϖ³K} = f′ ∗ f`; `T_fT_{f′}v = π(ϖ³)v` | holds |
| Description, row for this folder | *Needs:* lines per section, merge base against head | 1.1, 1.2: Mathlib only at the base; 4.1: ModularCharactersAndBlocks at the base, ModularInduction at the head; 7 lines naming the former at the base, 0 at the head | C02 |

- Previous review (round 15, at 8ccf5b3): no finding. The folder has not changed since that head (the only change of the pull request under `TauCetiRoadmap/ShortGRH/README.md` is in the family's own paragraph on comparison layers, not in this roadmap's entry). Its C01 and C02 are not repaired and stand as C01 and C02; N01 and N02 stand.
- Record against the merge base: the same 4 layers and 9 sections, the same lettered statements in every section (scripted comparison); one heading retitled (1.1) with number and subject kept. `Suggested.lean` differs in docstrings only, so the 12 elaborated signatures stand and none has lost a binder; the one-tactic probe was not repeated on unchanged declarations.
- Source locators checked against the text: 1 (Chenevier 2014, equation (1.5), page 14). Seeded sample: 1.1, 1.2, 2.2 and 4.1 fall in changed text; 1.3, 2.1, 3.1, 3.2 and 4.2 have one computed row each.
- Library declarations opened at the pins (20): `TauCeti.eq_of_comp_indK0_eq_of_cyclic_coprime`, `TauCeti.modularArtin_natCard_nsmul_mem_indCyclicCoprimeK0` (RepresentationTheory/Induction/Artin/Spanning.lean), `TauCeti.liftFDRepK0`, `TauCeti.indK0_of_indFDRep`, `Rep.moduleProjective_of_id_mem_range_norm_linHom` (it asks `Module.Projective k A.V`, automatic over `ZMod ℓ`), `TauCeti.cartanMatrix` (rows simple, columns projective), `TauCeti.cartanMap`, `TauCeti.exists_isProjectiveCover_of_finite`, `FGModuleCat.isLocalRing_end_of_indecomposable`, `TauCeti.exists_indecomposable_iso_biproduct`, `HeckeCosetModule.mul`, `HeckeCosetModule.mul_comm_of_antiInvolution`, `HeckeCoset.heckeSum`; Mathlib `HeckeRing`, `IsHeckeTriple.of_diagonal`, `Polynomial.lifts_iff_coeff_lifts`, `littleWedderburn`, `LinearMap.eventually_isCompl_ker_pow_range_pow`, `MonoidAlgebra.Submodule.exists_isCompl`, `Finsupp.weight`. All exist.
- Cross-roadmap citations resolved on main: IntegralHeckeAndGaloisDeterminants §0.2 (holds the item "The determinant of a matrix representation") and §0.5 (Amitsur's formula with Lyndon words and `Σ m_w|w| = i`; the descent to the subring of coefficients); RepresentationTheory/ModularInduction §0.4, §1.3, §4.6 (multiplier `|G|`, any field of characteristic `ℓ`), §4.7 (the torsion-free form). Siblings at this head that cite this roadmap: IdelicReciprocityCountsAndCyclotomicClassGroups 4.4 (§1.2 in the trace form), CompositeThetaLiftsAndShortForms 1.4 (§1.3), IntegralRepresentationsOfGeneralLinearGroups (§2.2 (b)), WeilRepresentationsOnBanachSpacesOfData (§2.2 (c)): each cited statement is present under its number.
- Dependency check: `depcheck: 51 roadmaps, 249 edges, 0 problem(s)`; no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 12 `sorry` warnings, no error, no other warning. Every automatic check passed. Outside the 25 folders and the family index the pull request changes nothing.
- Overlap check: read ShortGRH (the family index), CongruencesOfTwistedThetaLifts and GaloisRepresentationsOfUnitaryEigenforms; nothing shared is owned twice. Amitsur's formula is owned by IntegralHeckeAndGaloisDeterminants §0.5 and cited here; the modular Artin theorem by RepresentationTheory/ModularInduction §4.6–§4.7 and cited here; the trace-to-projective direction of Higman's criterion is the library's. No open pull request changes this roadmap or drops an id it cites.
- Downstream use: 1.2 as applied in IdelicReciprocityCountsAndCyclotomicClassGroups 4.4, 4 clauses: the class `𝒞` for `Δ = G_K/U` → 1.2; a function multiplicative in exact sequences → that roadmap's 4.3; value `1` on the modules with the trace condition → its 4.4; the conclusion `φ = 1` on `𝒞` → the trace form of 1.2.

Source independence: changed passages only; 7 passages compared (the Origin and route of 1.1, the Origin, definitions and route of 1.2, the route of 4.1 (c), the commensurator paragraph of 2.2, the docstring of 1.1 in `Suggested.lean`) with 1 source (Chenevier 2014, (1.4)–(1.5)) and with the supplier sections and library docstrings they draw on, none shared beyond forced formulas; largest share [ShortProof], 7 of 13 locators; the arrangement was not compared, no layer being added, removed or reordered. Serre (1977) and Amitsur (1980) could not be read.

Research link: the roadmap collects auxiliary inputs of [ShortProof], the formal proof of a zero-free half-plane for Dirichlet L-functions: 1.1 rests on Amitsur's formula (Amitsur 1980; Chenevier 2014), 1.2 and 4.1 on the modular Artin theorem and the Cartan map (Serre 1977), 2.2 on Gelfand's trick (Tits 1979). Rests on the README and on Chenevier.

## Not verifiable

- Amitsur, *On the characteristic polynomial of a sum of matrices* (1980), in the Origin of 1.1: paywalled and not in the sources cache; the formula was checked in Chenevier (1.5).
- Serre, *Linear Representations of Finite Groups* (1977), Theorem 35, in the Origins of 1.2 and 4.1: a paywalled book, not in the sources cache.
- Tits (1979, 3.3.3) and Tamagawa (1963), in the untouched Origins of 2.2 and 4.2: not in the sources cache, not read.

## Source issues

- none

## For the human reviewers

- **Not tested:** Serre (1977, Theorem 35), cited in the changed Origins of 1.2 and 4.1, and Amitsur (1980), cited in the changed Origin of 1.1, could not be read legally; their wording was compared only through Chenevier (2014) and the supplier roadmaps.
