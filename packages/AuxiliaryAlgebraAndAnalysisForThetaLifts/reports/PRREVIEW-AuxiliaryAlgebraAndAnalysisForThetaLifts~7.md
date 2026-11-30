# Review of AuxiliaryAlgebraAndAnalysisForThetaLifts (pull request #3298 at 7660caf)
Folder: `TauCetiRoadmap/ShortGRH/AuxiliaryAlgebraAndAnalysisForThetaLifts/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 289 changed lines since `30bd232`. Checked: the new Layer 4 (4.1, 4.2), the "In standard terms" paragraphs of 1.2 and 2.2, the rewritten summary, conventions and lists, and the repair of the previous review's remarks. The previous finding is repaired (the branch no longer changes any file outside the roadmap folders), and so are three of its four other remarks; the statements and proof routes of the change hold on every case computed, and every cited supplier section and library declaration is where it is cited and says what it is cited for. Accepted; two small corrections and one format note, none blocking. Left for the human reviewers: the cited texts of Layer 4 that could not be read legally.

## C01 — The docstring of `Suggested.lean` still says there are seven results, one for each section, but the README now has nine sections

Lines 8–9 of `Suggested.lean` say that the overview singles out "seven results, one for each section". At this head sections 4.1 and 4.2 have no counterpart in the file, and the docstring does not say why, so a reader cannot tell whether Layer 4 was left out on purpose. This was raised in the previous review and the file is unchanged. One sentence would do: the comparison sections of Layer 4 relate 1.2 and 2.2 to the standard theory and are not among the headline results ("one for each section of Layers 1–3"). The alternative is to state 4.1 (a), which is statable at the pins with Mathlib's `Module.Projective` over `MonoidAlgebra (ZMod ℓ) Δ`.

## C02 — The description does not say that this roadmap gains a supplier

The description lists the suppliers gained by eight other roadmaps, and for this one only the corrected sentence of 2.2. At the merge base this README cites no section of SmoothRepresentationsOfLocalGroups; at the head 2.2, 4.2 and the list of results taken from other roadmaps cite §SR.1.1, §SR.1.2 and §SR.4.1, and 4.1 cites two more sections of ModularCharactersAndBlocks (§1.1, §2.3) beside §3.1. A sentence in the style of the others would be right: "AuxiliaryAlgebraAndAnalysisForThetaLifts gains one supplier, on main: SmoothRepresentationsOfLocalGroups (§§SR.1.1, SR.1.2, SR.4.1), in its 2.2 and 4.2; its 4.1 also cites two more sections of RepresentationTheory/ModularCharactersAndBlocks (§§1.1, 2.3)."

## N01 — Tamagawa (1963) is cited in the Origin of 4.2 without a locator

The Origin line of 4.2 (line 502) gives Tits by section (3.3.3) but Tamagawa's article only by title and year, here and in the reference list. A theorem or page number would let a reader find the commutativity statement meant.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.1 (a), trace condition ⇒ projective | section `p ↦ Σ g ⊗ τ(g⁻¹p)` | `h·s(p) = Σ g′ ⊗ τ(g′⁻¹hp) = s(hp)`; composite `Σ gτ(g⁻¹p) = p` | holds |
| 4.1 (a), over `𝔽_ℓ` | `C₂`, `ℓ = 2`: regular and trivial module | regular: `τ` = coefficient of 1, sum = id; trivial: sum `= 2τ = 0 ≠ id`, not projective | iff both ways |
| 4.1 (a), over `k` | separability idempotent `Σ x_i ⊗ y_i`; `C₃`, `k = 𝔽₄` | `a·s(p) = Σ x_i ⊗ a y_i p = s(ap)`; composite `Σ x_i y_i p = p`; `τ = 3⁻¹ = 1` | holds |
| 4.1 (b) | `C₂ = ⟨z⟩`, `ℓ = 3`: sign, regular; `R = ℤ/6`, `C₃` on `𝔽₄` | sign: `z − 1 = −2` bijective; regular: `z` fixes `1 + z`; image of `R` in `End = 𝔽₄` is `𝔽₂` | holds |
| 4.1 (c), `det C_k ≠ 0` | `C₆`, `ℓ = 2`, `k = 𝔽₂, 𝔽₄`; `Res∘Ext` on `C₃` | `C_{𝔽₂} = diag(2,2)`, `C_{𝔽₄} = 2I₃`; `Res(Ext T₁) = 2T₁ = [𝔽₄:𝔽₂]T₁` | nonzero; route sound |
| 4.1 (c), the block | `C₆`, `z` of order 3, `ℓ = 2`, `k = 𝔽₂` | `Irr_z = {T₁}` (2-dim), `P_{T₁}` has factors `T₁, T₁`: `C_z = [2]`; trivial cover has only trivial factors | block diagonal |
| 4.1 (d), 1.2 from (a)–(c) | zero module; `C₆` example | `φ(0) = 1` as `0` satisfies the condition; `φ(T₁)² = φ(P_{T₁}) = 1` gives `φ(T₁) = 1` | holds |
| 4.1 (d), converse | hypothetical `det C_z = 0`, `v ≠ 0`, `vᵀC_z = 0` | `φ = ∏ 2^{v_S[M:S]}`: `φ(P_T) = 2^0 = 1`, `φ(S) = 2^{v_S} ≠ 1` | 1.2 would fail |
| 4.1, closing remarks | `z = 1`; `|Δ|` prime to `ℓ`; `𝔽₂[C₆] = 𝔽₂[C₂] × 𝔽₄[C₂]` | `𝒞 = {0}`; `Σ g(|Δ|⁻¹)g⁻¹ = id`; `z − 1` is 0 and the unit `ω − 1` on the two blocks | true |
| 1.2, "In standard terms" | `C₆`, `z` of order 3, `ℓ = 2`, `R = 𝔽₂` | `𝒞` = modules with all factors `T₁`; projective ones are sums of `P_{T₁}` | agrees with 4.1 |
| 4.2 (a) | `T_f T_{f′} v` regrouped by `x = gh`; `π` = left translation | `Σ_x (Σ_g f(g)f′(g⁻¹x))π(x)v = T_{f∗f′}v`; `T_f 1_K = Σ f(g)1_{gK} = f` | holds |
| 4.2 (b) | `F^×`, `χ(ϖ) = 2`, `f = 1_{ϖO^×}`; `GL₂(ℚ_p)` | `T_f v = 2v`; right action of `[Uϖ⁻¹U]` is `ρ(ϖ)v = 2v`, of `[UϖU]` is `v/2` (the supplier's Check) | agrees |
| 4.2 (b), `f ↦ h_f` multiplicative | matrix product at `(K, zK)` | `Σ_y f(y)f′(y⁻¹z) = (f∗f′)(z)`; `h_{1_{KgK}}(xK,yK) = 1` iff `x⁻¹y ∈ KgK` | holds |
| 4.2 (c) | `μ(K) = 1` | `∫ f π v dμ = Σ_{xK} μ(xK)f(x)π(x)v = T_f v` | holds |
| 4.2 (d) | structure constants; transpose route | constants in `ℕ`, `ℕ → ℤ[q⁻¹]` injective; `g = ᵗx·ᵗh⁻¹` gives `g⁻¹·ᵗx = ᵗh`, well defined on `hK` | holds |
| 4.2 (e) | `f = 1_{KgK}`, `σ` = conjugation | `f^∨(x) = conj f(x⁻¹) = 1_{Kg⁻¹K}(x) = f^*(x)` | holds |
| 4.2, example `ℂ((t))` | `n = 2`, `diag(t, 1)` | cosets in `KgK` ↔ lattices `tO² ⊂ L ⊂ O²` of colength 1 ↔ `ℙ¹(ℂ)`: infinite | true |
| 2.2 remark, characteristic 0 | AutomorphicFormsOnReductiveGroups §3.5 | stated at finite places of a number field; `𝔽_p((t))` is no such completion | restriction right |
| 1.1 (sample, unchanged) | `B = ℤ`, `A = ℚ`, `Λ = ℤ[C₂]`, `w = 1 + 2t` | `χ = X² − 2X − 3`, `F = −3`, `v = 1 − 2t`, `vw = 1 − 4 = −3` | holds |
| 1.3 (sample, unchanged) | `κ = 2`, `T = {0,1}`, `g = X`, `d = 1`, `f = X² − X` | monomial `X²` has cost `1 ≥ d` | holds |
| 2.1 (sample, unchanged) | `U = ℝ`, `𝒜 = {±1}` | `z₁ = 1`, `|ℓ₋₁(z₁)| = 1 ≤ 1` | holds |
| 3.1 (sample, unchanged) | `n = 1`, `Re a > 0` | `∫ exp(−a|x|²) = π/a` | holds |
| 3.2 (sample, unchanged) | `#κ = 6, 7` | `π⁶/6! ≈ 1.335 > 1`, `π⁷/7! ≈ 0.599 ≤ 1` | threshold 7 |
| `Suggested.lean` docstring (C01) | sections counted | README has 9 sections; docstring says 7, "one for each section" | out of date |

- Previous review: the finding (files changed outside the roadmap folders) is repaired, the branch now changes only `TauCetiRoadmap/ShortGRH/`; the description names the 2.2 correction (repaired); 2.2 now reads "(b) and (c) are statements about the algebra" (repaired); the *Needs:* line of 4.1 names the five declarations (repaired); the docstring count is not repaired (C01).
- Source locators: Webb, *A Course in Finite Group Representation Theory* (author's page copy), Proposition 11.3.4 (6), p. 199, read: Higman's criterion is a statement on projectivity relative to a subgroup through the relative trace, as 1.2 now says. Serre Thm 35, Tits 3.3.3 and Tamagawa (1963) could not be read.
- Library declarations opened at the pins (13): `Rep.projective_of_id_mem_range_norm_linHom` (TauCeti/RepresentationTheory/NormSplit/Basic.lean:127), `TauCeti.exists_isProjectiveCover_of_finite` (Algebra/Module/ProjectiveCover/Existence.lean:195), `FGModuleCat.isLocalRing_end_of_indecomposable` (Algebra/Category/FGModuleCat/KrullSchmidt.lean:64), `RingHom.finiteProjectiveModulesK0Extend` (Algebra/Category/ModuleCat/CartanMap/ExtendScalars.lean:88), `RingHom.finiteModulesK0Restrict` (…/CartanMap/RestrictScalars.lean:91), `TauCeti.exists_indecomposable_iso_biproduct` (Algebra/Category/ModuleCat/KrullSchmidt.lean:73), `TauCeti.cartanMap` (…/CartanMap/Basic.lean:414), `HeckeCosetModule.mul_comm_of_antiInvolution` (NumberTheory/HeckeRing/Commutativity.lean:459), `HeckeRing.GLn.commSemiringHeckeRing`, `TauCeti.natCard_nsmul_eq_sum_artinCoeff_indK0_resK0`, `Matrix.exists_smith_normal_form_of_isDiscreteValuationRing`; Mathlib `littleWedderburn` (RingTheory/LittleWedderburn.lean:169), `CompositionSeries.jordan_holder` (Order/JordanHolder.lean).
- Cross-roadmap citations resolved on main (7 sections): ModularCharactersAndBlocks §1.1 (splitting system, residue field generated by `ζ_{e′}`), §2.3 (a field of characteristic `p` with a primitive `e′`-th root of unity splits `G`), §3.1 (`C = DᵀD`, `det C ≠ 0`); SmoothRepresentationsOfLocalGroups §SR.1.1, §SR.1.2 (matrix product, right action `Σ h(U, gU)ρ(g)⁻¹v`, the right action of `[UgU]` is the operator of `1_{Ug⁻¹U}`, structure constants Shimura's), §SR.4.1 (raw transform injective and multiplicative when `q` is a unit); AutomorphicFormsOnReductiveGroups §3.5 (finite places, hyperspecial level).
- The README as a record: the merge base has Layers 1–3 with seven sections; the head keeps every id, title and statement and adds Layer 4 (4.1, 4.2). Nothing is reduced to a declaration name.
- Duplication: the pins have one direction of Higman's criterion, the Cartan map but no non-singularity over a general finite field, and no Hecke algebra of `GL_n(O)` for a valuation ring; no other roadmap on main or open states 4.1 or 4.2.
- Overlap check: read ShortGRH (the family index), GaloisRepresentationsOfUnitaryEigenforms and CongruencesOfTwistedThetaLifts; nothing shared. The level algebra and Satake transform are owned by SmoothRepresentationsOfLocalGroups and the Cartan matrix over a splitting system by ModularCharactersAndBlocks, both cited; 4.1 and 4.2 own only the comparisons.
- Dependency check: `depcheck: 43 roadmaps, 364 edges, 0 problem(s)`; no UPWARD or CYCLE line. All suppliers of the change are on main.
- Elaboration of `Suggested.lean` (unchanged since the merge base): 12 `sorry` warnings, no error. The automatic checks all passed. The elaborated types of the 12 declarations were compared with their README statements at the previous head and neither side has changed.

Source independence: changed passages only; 6 passages compared with 4 texts (the note on Higman's criterion in 1.2 against Webb Prop. 11.3.4; the routes of 4.1 (c), 4.2 (b), (d) and the paragraphs "In standard terms" against ModularCharactersAndBlocks §2.3, §3.1, SmoothRepresentationsOfLocalGroups §SR.1.2, §SR.4.1 and AutomorphicFormsOnReductiveGroups §3.5), none shared beyond formulas and standard names; largest share [ShortProof], 7 of 13 locators; contents: Layer 4 has no counterpart in [ShortProof]'s list of files and follows no source's arrangement: independent. Serre (1977), Tits (1979) and Tamagawa (1963) could not be read.

Research link: Layers 1–3 are auxiliary inputs of [ShortProof], the formal proof of the Riemann hypothesis for Dirichlet L-functions that the ShortGRH family follows; Layer 4 relates 1.2 to Brauer's theory of the Cartan matrix (Serre 1977, Thm 35) and 2.2 to the spherical Hecke algebra and Gelfand's trick (Tits 1979; Tamagawa 1963). Rests on the README.

## Not verifiable

- Serre, *Linear Representations of Finite Groups* (1977), Theorem 35, cited in 1.2 and 4.1: paywalled; no legal copy in the sources cache.
- Tits, *Reductive groups over local fields* (Corvallis 1979), 3.3.3, cited in 2.2 and 4.2: no legal copy found in the sources cache.
- Tamagawa, *On the zeta functions of a division algebra* (Ann. Math. 1963), cited in 2.2 and 4.2: paywalled, and cited without a locator (N01).
- The sampled sections 1.1, 1.3, 2.1, 3.1 and 3.2 are untouched by the change; their sources were not opened, and their statements were checked by computation (table).

## Source issues

- none

## For the human reviewers

- **Not tested:** the cited sources of the new Layer 4 (Serre 1977, Thm 35; Tits 1979, 3.3.3; Tamagawa 1963) could not be read legally, so the wording of 4.1 and 4.2 was not compared with them.
- **Merge order:** the description makes this pull request depend on another one (the `exclude_layers` key of the umbrella generator) merging first; without it the comparison layers would enter the GRH umbrella's goal.
