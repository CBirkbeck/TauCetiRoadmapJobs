# Review of PairsOfFramesAtOnePlace (pull request #3533 at 619b15a)
Folder: `TauCetiRoadmap/ShortGRH/PairsOfFramesAtOnePlace/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 166 changed lines since `c5393aa`. I checked that this head repairs the one finding, the small correction and the format note of the previous review, and then recomputed every *In standard terms* paragraph the change adds, the reworded definition of a finite place in 2.1 (a) and the new sentence on `μ_l` in Layer 8 against the sections they cite in GanGrossPrasadUnitaryGroups, HolomorphicDiscreteSeriesOfUnitaryGroups, HermitianFormsAndLattices, BesselPoincareSeriesAndGramBounds, AutomorphicFormsOnReductiveGroups, AnalyticNumberTheoryPartII and Mathlib. All three earlier remarks are repaired and no statement of the change is false: accepted, with no finding, no small correction and no format note. One point is left for the human reviewers: the formal proof that the roadmap follows could not be opened, so its pointers were not compared with it.

## Verified sound

The previous review's remarks at this head:

- R01 (overview: Witt tower for every floor, relevant pair for every `z`): repaired. Lines 28–30 now read "the spaces `V_l` of the floors `l ≤ ϱ` belong to one Witt tower; when moreover `⟨z, z⟩` is a unit, the frame and the floor groups are the Bessel datum of a relevant pair". Both qualifiers are those of the Conventions (lines 91 and 95), and the base is now the quadratic étale algebra of the Conventions.
- C01 (big cell read as a union): repaired. Lines 407–408 now read "whose products `N_l w_l(c)⁻¹G^(l+1)N_l` with `G^(l+1)` make up the big cell".
- N01 (a list of sections in the overview): repaired; the parenthesis is gone.
- The code spans that wrapped across a line break (now at lines 68, 80, 385, 477–478, 742, 782) are each on one line.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Overview, *In standard terms* (l. 28–33) | `l = ϱ+1` at `ℂ`; isotropic `z`; split `E = F×F` | `V_l = V_ϱ ⊥ H^{ϱ−l}` for `l ≤ ϱ` only; `⟨z,z⟩ ∈ F^×` is GGP §1.1's `L = ⟨a⟩`; split case allowed there | holds | none |
| Conventions: `R^(ϱ+1) = 𝖴H`, `σ₀ = b` | `ϱ = 0`; `ϱ = 2` | `ϱ=0`: `Stab(z) = U(z^⊥) = H`, `b = 0`; `ϱ=2`: `h(ue₁,e*₀)+h(uz,e*₁)` with `h(x,y)=⟨y,x⟩` = superdiagonal sum | holds | none |
| Conventions: factors of `E_T` (7.1 cited) | `v` inert; `v` split | `T` conjugation-stable: `E⊗E⁺_v = E_w` or `E_w × E_w̄`, both quadratic étale over `E⁺_v` | holds | none |
| 1.2: lattices; leading minors (sample target) | finite place; `j = 2`, `p = (2,3)` | `α^i g⁻¹y ∈ O^r ⇔ y ∈ α^{−i}gO^r`; Gram `diag(2,3)`: minors `2, 6 = p₀, p₀p₁` (HDS §2.2 (c)) | holds | none |
| 1.2: denominators not from elementary divisors | `x ∈ K ∖ K(M)` | `xO^r = O^r`: divisors trivial; `(x−1)/M` not integral | holds | none |
| 2.1 (a) reworded | merge base against head | every listed condition identical; open units are assumed in 6.3 (line 1312), not in (a) | holds | none |
| 2.1: modulus is `distribHaarChar` | `n = 1`, `M = (u)`; `ℂ`, `u = 2` | push-forward `|u|⁻¹·vol` ⇔ `vol(uS) = |u|vol(S)`; at `ℂ`: `4 = |2|²` | holds | none |
| 2.1: `c_P = π²` at `ℂ` is the Plancherel constant | `ψ(z) = exp(z − z̄)` | `ψ(v̄z) = e^{2i(v₁z₂−v₂z₁)}`: `∫|f̂|² dz = (2π)²/4·‖f‖² = π²‖f‖²` | equality | none |
| 2.1: Witt decomposition iff unit form anisotropic | `ℂ`; field factor, `#ι ≥ 3` | `Σ|x_i|²` anisotropic; hermitian rank `≥ 3` over a local field isotropic | holds | none |
| 2.2: big cell (repaired) | `c` a unit; split `E` | `PwP = N·T·G^(l+1)·w·N`; `w_l(c)⁻¹ = w_l(c̄)`, so `{w_l(c)⁻¹} = w·T`; `G^(l+1)` commutes with `w_l(c)` | holds | none |
| 2.3 (e), 3.3, 3.4 (c) (sample targets) | head against previous head | formulas identical character for character; only the line breaks inside code spans moved | unchanged | none |
| 3.2: `J(uγu′)` law (sample target) | `u, u′ ∈ 𝖴`, `χ = ψ(σ₀(·)/M)` | `y = uy′` gives `χ(u)`; `conj χ(u′⁻¹) = χ(u′)`: factor `χ(u)χ(u′)` | holds | none |
| 3.2: `κ_j` as a root of densities | `j = 1`, `|p₀| = 2`, `|q₀| = 3` | `(2^{d₀}·3^{d₀})^{1/2} = 6^{d₀/2}` | holds | none |
| 4.3: mass `= c_𝖬³∫|⟨W♭,R(z)W♭⟩|²` | 4.1 (c): `𝖬 = c_𝖬·dz` | `|k₀|² = c_𝖬²|⟨⟩|²`, times `c_𝖬` from the measure: `c_𝖬³` | holds | none |
| 5.1: `ζ_O(m)` as Euler factors (sample target) | `T = {w}`, `q_w = 2`, `m = 1` | ideals `ϖ^kO`, index `2^k`: `Σ2^{−k} = 2 = (1−2⁻¹)⁻¹` | holds | none |
| 5.2: `χ_M` in the induced space; `ϰ(Z)` | `y = 1`; `u′ ∈ 𝖴` | `χ_M(1) = ψ(0) = 1`; `χ_M(u′y) = ψ(σ₀(u′)/M)χ_M(y)`; `ϰ = fl²∫|k₀(1,x)|² d𝖬` | holds | none |
| 6.2 (d): Schwartz–Bruhat (sample target) | `A = E_T`, `Φ = 1_{O^n}` | invariant under `v ∈ O^n`; compact support makes local constancy uniform | holds | none |
| Layer 8: `μ_l = Λ` (8.1 uses it; sample target) | `ε = (+,−)`, `l = (3,−1)` | `ρ = (½,−½)`, `ρ_c = 0`: both `(2,−1)`; in general `ρ − 2ρ_c = ρ_n − ρ_c` | holds | none |
| 8.6: `ψ(σ)⁻¹`; Bessel subgroup (sample target) | `σ = i`; `d = 0` | `exp(σ̄−σ) = e^{−2i} = ψ(i)⁻¹`; GGP §4.1 integrates `f·ν⁻¹`; `d=0`: `R_v = Stab(v₁) = U(W)`, `b = 0` | holds | none |
| 8.6 (c), headline | `d = 0` | `U(ε) ⊂ U(ε⊕1)`: ranks `#n`, `#n+1 = #n + 2·0 + 1` | consistent | none |

- Source locators: the change adds no locator of `[ShortProof]` or of a published work. Its cross-roadmap locators were opened and match: GanGrossPrasadUnitaryGroups §§1.1, 1.2, 4.1; HolomorphicDiscreteSeriesOfUnitaryGroups §2.1 (e), (f), §2.2 (c), §2.3 (d), §2.4, §3.4 (a), §3.5 (a), §4.1 (c); HermitianFormsAndLattices §§1.2, 4.7, 6.1 (f); SecondMomentsOfPoincareSeries §§3.1, 3.3; BesselPoincareSeriesAndGramBounds §5.15a; AutomorphicFormsOnReductiveGroups §2.4; AnalyticNumberTheoryPartII §5.3g.
- Cross-roadmap citations resolved on main (the general roadmaps and the two of the family `RiemannHypothesisForDirichletLFunctions`) and at this head (the roadmaps of `ShortGRH`, unchanged since the previous review's head). The rule of the Conventions for roadmap names agrees with the folders on main.
- Library declaration opened at the pin: `MeasureTheory.distribHaarChar` (`Mathlib/MeasureTheory/Measure/Haar/DistribChar.lean`).
- The record against the merge base: no layer, heading or lettered statement is removed, renumbered or retitled; `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 51 roadmaps, 245 edges, 0 problem(s)`. The new citations are of roadmaps on main and add no `*Needs:*` edge.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message. The file declares nothing, so there is nothing to `#check` and nothing to probe for padding.
- Automatic checks: all passed at this head. The pull request's text: the description's general statements (paragraphs *In standard terms* create no dependency; no section or lettered statement removed; this folder's `Suggested.lean` unchanged) agree with this folder, and the family index names this roadmap as one without a comparison layer, as the head shows.
- The downstream-use check belongs to a full review and was not run. The change adds no construction, so it creates no ownership against open work.

Overlap check: read BesselPoincareSeriesAndGramBounds (main; its open revision leaves §5.15a in place), HolomorphicDiscreteSeriesOfUnitaryGroups, RemainingAndMainTermsOfSecondMoments and SecondMomentsOfPoincareSeries. Shared objects and owners: the Bessel subgroup `𝖴H` and `σ`, SecondMomentsOfPoincareSeries §3.1 and HolomorphicDiscreteSeriesOfUnitaryGroups §§2.1–2.3; Eichler elements and Heisenberg measures, HolomorphicDiscreteSeriesOfUnitaryGroups §§2.3, 3.5; the relative orbital integral with its Schur bound, BesselPoincareSeriesAndGramBounds §5.15a (cited here for its shape only); place data, the Bessel vector and scaled orbital integrals, owned here.

Source independence: changed passages only; 9 passages compared with 9 texts (GanGrossPrasadUnitaryGroups §§1.1–1.2 and §4.1, HolomorphicDiscreteSeriesOfUnitaryGroups §§2.3 and 4.1, HermitianFormsAndLattices §§4.7 and 6.1, BesselPoincareSeriesAndGramBounds §5.15a, AutomorphicFormsOnReductiveGroups §2.4, AnalyticNumberTheoryPartII §5.3g, the Mathlib docstring of `distribHaarChar`), nothing shared beyond formulas and standard terms; largest share `[ShortProof]`, the 31 pointer lines of the 31 sections, none added by the change, and its text could not be read; contents not compared, since no layer is added, removed or reordered.

Research link: the headline targets are the local estimates behind the spanning theorem of the ShortGRH route to GRH for Dirichlet L-functions (`[ShortProof]`, unpublished). The change places the frame and the period of 8.6 in Gan–Gross–Prasad's Bessel data; Layer 8 adapts Nelson–Venkatesh (2021) and He (2017). Rests on the README's Summary and Origin lines.

## Not verifiable

- The `[ShortProof]` pointers of the sampled sections (files under `New/Spanning/Frames` and `New/Appendix/DiscreteSeries` at commit `72fead1`): the sources service has no licence class for the host of the repository and no copy is held locally. The change touches none of these pointers.
- The published works of the Origin lines (Knapp, Helgason, Jacquet–Ye, Weil, Nelson–Venkatesh, He, Sun) are untouched by the change and cited without locators; they were not read.

## Source issues

- none

## For the human reviewers

- Not tested: `[ShortProof]`, the source with the largest share of the locators (every section's pointer line; References, line 1724), could not be opened: the sources service has no licence class for its host. Wording and arrangement were not compared with it.
