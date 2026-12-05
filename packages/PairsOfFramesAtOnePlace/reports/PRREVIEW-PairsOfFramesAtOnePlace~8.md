# Review of PairsOfFramesAtOnePlace (pull request #3533 at 8ccf5b3)
Folder: `TauCetiRoadmap/ShortGRH/PairsOfFramesAtOnePlace/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 139 changed lines since `c5393aa`. I checked every new *In standard terms* paragraph, the rewritten definition of a finite place in 2.1 (a) and the new sentence on `μ_l` in Layer 8 against the sections they cite in GanGrossPrasadUnitaryGroups, HolomorphicDiscreteSeriesOfUnitaryGroups, HermitianFormsAndLattices, BesselPoincareSeriesAndGramBounds, AutomorphicFormsOnReductiveGroups, AnalyticNumberTheoryPartII and Mathlib, and recomputed their identities. All of them hold except one: the new paragraph of the opening overview leaves out two qualifiers that the Conventions paragraph it summarises states, and as written it is false for the top floor `V_{ϱ+1}` and for an isotropic `z`. There is also one small correction and one format note, neither of them blocking. One point is left for the human reviewers: the formal proof the roadmap follows could not be opened this round.

## R01 (P2) — The overview's new summary says that every floor space `V_l` lies in one Witt tower and that the frame always gives a relevant pair; the first fails for `V_{ϱ+1}` and the second for an isotropic `z`

The overview is the part a mathematician reads first, and this sentence tells them something false about the top floor. The overview paragraph (lines 28–30) reads: "over a field the frame and the floor groups are the Bessel datum of a relevant pair and subgroups of the parabolic subgroups of its isotropic flag, the spaces `V_l` of the floors belong to one Witt tower". The Conventions define floors `0, …, ϱ + 1` and `V_l` for all of them (lines 72–74). Here is why it fails:

- At `ℂ`, with the middle block of SecondMomentsOfPoincareSeries §3.1 (the `x_i` orthonormal, `z ⊥ x_i`, `⟨z, z⟩ = −1`), `V_ϱ` has signature `(k, 1)` and an anisotropic kernel of dimension `k − 1`. `V_{ϱ+1} = ℂ^κ` is anisotropic of dimension `k`, so it lies in another Witt tower.
- In the lattice basis of 5.1 (b), the vector `v` has floor `ϱ + 1` and `⟨v, v⟩ = ⟨x_i, v⟩ = 0`. So `v` lies in the radical of `V_{ϱ+1}`, which is degenerate.
- A relevant pair in the sense of GanGrossPrasadUnitaryGroups §1.1 needs the line `L = ⟨a⟩` with `a ∈ F^×`. The Conventions allow any invertible hermitian middle block, for example `⟨x, x⟩ = ⟨z, z⟩ = 0` and `⟨x, z⟩ = 1`, and then `⟨z⟩` is not such a line.

The Conventions paragraph says both things correctly: "For `l ≤ ϱ`" at line 90 and "When `⟨z, z⟩` is a unit" at line 94. The smallest repair is to put those two qualifiers back in the overview: "over a field, and when `⟨z, z⟩` is a unit, the frame and the floor groups are …; the spaces `V_l`, `l ≤ ϱ`, belong to one Witt tower".

## C01 — In the new paragraph of 2.2, "which together with `G^(l+1)` make up the big cell" can be read as a union, and as a union it is not the big cell

At line 406, the sets `N_l w_l(c)⁻¹N_l` together with `G^(l+1)` are said to make up the big cell of `G^(l)` for the stabiliser `P` of `⟨e_l⟩`. The big cell is `P w P = ⋃_c N_l w_l(c)⁻¹ G^(l+1) N_l`, which is a product with `G^(l+1)`. The group `G^(l+1)` itself lies in `P`, the closed cell, so it is not part of the big cell. The rest of the paragraph is right: `w_l(c) = w_l(1)·diag(c, c̄⁻¹)` on `(e_l, e*_l)`, and the Levi subgroup is that torus times `G^(l+1)`. One possible wording: "whose products `N_l w_l(c)⁻¹G^(l+1)N_l` with `G^(l+1)` make up the big cell".

## N01 — The new overview paragraph carries a list of sections, "(Conventions, 2.1, 2.2, 3.2)" (line 28); the house style keeps locators out of the overview, and the sections themselves carry these paragraphs.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Overview, *In standard terms* (l. 28) | `l = ϱ+1` at `ℂ`; lattice basis 5.1 (b); isotropic `z` | `V_ϱ`: `(k,1)`, kernel dim `k−1`; `V_{ϱ+1}`: `(k,0)`; lattice: `v ∈ rad V_{ϱ+1}`; `⟨z,z⟩ = 0` allowed | false as written | R01 |
| Conventions: `σ₀` is the map `b` of GGP §1.2 | `ϱ = 0`; `ϱ = 2` | `ϱ=0`: `N=1`, `b=0`, no superdiagonal; `ϱ=2`: `b = ⟨e*₀,ue₁⟩+⟨e*₁,uz⟩ = u_{e₀e₁}+u_{e₁z} = σ₀(u)` | holds | none |
| Conventions: `R^(ϱ+1) = 𝖴H`, `U_(<l)` a unipotent radical | `ϱ = 0`; `l = 0` | `R^(1) = Stab(z) = U(z^⊥) = H`; `U_(<0)` trivial, the radical of reductive `G` | holds | none |
| Conventions: rule for roadmap names | the 41 folders of RiemannHypothesisForDirichletLFunctions | GGP, AFRG, ANT II absent there (0 of 3); HFL and BPS present | holds | none |
| Table row: `η_l` a Haar measure of `N_l` | `l < ϱ`; `l = ϱ` | HDS §3.5 (a) gives two-sided invariance; `𝒩_ϱ = H_ϱ ∩ 𝖴 = 1`, `η_ϱ = δ₁` | holds | none |
| 1.2: lattices and leading minors | `j = 2`, `p = (2, 3)`; `x ∈ K` | `⟨f_a, w_p f_b⟩ = diag(2,3)`: minors `2, 6`; `x ∈ K` has trivial divisors; `(x−1)/M` integral iff `x ∈ K(M)` | holds | none |
| 2.1 (a) rewritten | merge base against head; `E_T` | every condition identical; 6.3 assumes open units; RemainingAndMainTerms §7.2 (d) supplies `E_T` | holds | none |
| 2.1: modulus is `distribHaarChar` | `ℂ`, `u = 2` | `vol(2S) = 4·vol(S)`, modulus `|2|² = 4`; Mathlib `Δ(u)·μ(s) = μ(u•s)`; a test file elaborated | holds | none |
| 2.1: `c_P` is the Plancherel constant | `ℂ` (Lebesgue, `ψ(z) = exp(z − z̄)`); finite place | `∫|f̂|² = ¼(2π)²‖f‖² = π²‖f‖²`; annihilator of `O` for `ψ(v̄z)` is `Ō = O`, `vol O = 1`: constant `1` | equality holds | none |
| 2.1: Witt decomposition exactly when anisotropic | `ℂ` with `m = 0`; field factor of `E_T`, `#ι ≥ 53n` | `Σ|x_i|²` anisotropic; local hermitian rank `≥ 3` isotropic, so not a Witt decomposition | holds | none |
| 2.1: HFL §6.1 (f) fibre measures | `y ≠ 0` over a field; split `y = (1,0)` | differential `w ↦ Tr⟨y,w⟩` onto `F` iff `y ≠ 0`; `(1,0)` spans a non-free line (HFL §1.2 Check) | holds | none |
| 2.2: Levi subgroup and `w_l(c)` | `c ∈ A^×` | `w_l(1)·diag(c, c̄⁻¹)`: `e_l ↦ ce*_l`, `e*_l ↦ c̄⁻¹e_l`; `⟨ce_l, c̄⁻¹e*_l⟩ = 1` | holds; wording | C01 |
| 2.2: floor modulus as `η_l(N_l ∩ K(g))` | 5.1 (d) with `S = {1}` | `r_l = dim V_{l+1} = r − 2l − 2 = k+1+2(ϱ−l−1)`; value `|g|^{r_l+1/2}` | holds | none |
| 3.2: `J(uγu′)` law | `u, u′ ∈ 𝖴` | `y = uy′`; `σ₀(u′⁻¹) = −σ₀(u′)`, `conj ψ(−t) = ψ(t)`: factor `ψ(σ₀(u)/M)ψ(σ₀(u′)/M)` | holds | none |
| 3.2: `κ_j` as a square root of densities | `j = 1`, `p₀ = 2`, `q₀ = 3` | `κ₁ = 6^{d₀/2} = (2^{d₀}·3^{d₀})^{1/2}` | holds | none |
| 4.3: mass is `c_𝖬³∫|⟨W♭,R(z)W♭⟩|²` (sample target) | 4.1 (c), 3.2 (c) | `k₀(1,z) = c_𝖬⟨W♭,R(z)W♭⟩`; squared against `𝖬 = c_𝖬·dz`: `c_𝖬³` | holds | none |
| 4.3 (c), (d), headline | `c_form` times the mass | `(vol U(k)/vol U(r))·c_𝖬·∫|⟨⟩|²/#I² ≤ ∫|⟨⟩|²/#I² ≤ 1/deg` when `W♭ = W` | consistent | none |
| 5.1: `K`, `K(g)`, `ζ_O` | `T = {w}`, `q_w = 2`, `m = 1` | `g` integral gives `g⁻¹ = J⁻¹g*J` integral; `ζ = Σ2^{−k} = 2 = (1−2⁻¹)⁻¹` | holds | none |
| 5.2: `ϰ(Z) = fl²·` mass of `W_Z` | second identity of 5.2 (d) | `|∫_Z χ_M(yxy⁻¹)| = fl·|k₀(1,x)|`, so `ϰ = fl²∫|k₀(1,x)|² d𝖬` | holds | none |
| 5.4 (d), headline | `Z = K(M)` | inner integral `𝖬(K(M))` on `K(M)`, contribution `𝖬(K(M))³ = 𝖬(Z)𝖬(K(M))𝖬(Z)` | main term exact | none |
| 5.4 (b), headline | `ξ` a unit of `O` | `[O : O∩ξ⁻¹O] = 1`, `|ξ| = 1`: no decay, as expected | consistent | none |
| 6.2: Schwartz–Bruhat functions (sample target) | `A = E_T` | invariance under `ϖ^kOⁿ` iff locally constant; ANT II §5.3g has the same `S(V)` at finite places | holds | none |
| 6.3 (c), headline (sample target) | `R = (1)` | `J^Z_top(ω,ω) = |π|⁻¹∫FP dμ_t`, `FP = ∫‖𝒪‖² dμ_H ≥ 0` | holds | none |
| 7.2 (b), headline | `𝔖g = ∅`, `Z = K_T` | `ϰ(K_T)𝖬(K_T) ≤ ϰ(K_T)𝖬(K_T)`: equality | holds | none |
| Layer 8: `μ_l` is `Λ` (8.1 uses it) | `ε = (+,−)`, `l = (3,−1)` | `2ρ = (1,−1)`, `ρ_c = 0`: `λ+ρ−2ρ_c = (2,−1) = λ+ρ_n−ρ_c` | holds | none |
| 8.6: `R_v = N ⋊ U(W)`, `σ = b` | `d = 0`; `d = 1` | `d=0`: `R_v = Stab(v₁) = U(W)`, `σ = 0`; `d=1`: `b = h(uv₂, v₁*)` = coefficient of `v₁` = `σ` | holds | none |
| 8.6: `exp(σ̄ − σ) = ψ(σ)⁻¹` | `σ = i` | both `exp(−2i)`; GGP §4.1 integrates `f·ν⁻¹` | holds | none |
| 8.6 (c), headline; 8.5 positions (sample target) | `d = 0` | `#n = #m + 2d + 1` is GGP's `rank V = rank W + 2r + 1` with `r = d` | consistent | none |
| 4.1, cited (sample target) | volume exponent | `#ι = k−1`, `p = 2`: `dim X′ = k−5`, `s = k−5−(3n+1) = k−3n−6` | holds | none |
| 1.3 (c), cited (sample target) | `x = 1` | `(x−1)/ρ = 0` has every size | holds | none |

- Source locators: the change adds no locator of `[ShortProof]` or of a published work. Its 19 cross-roadmap locators were opened and match: GGP §§1.1, 1.2 (and §4.1 for the period); HDS §2.1 (e), (f), §2.2 (c), §2.3, §2.3 (d), §2.4, §3.4 (a), §3.5 (a), §4.1 (c); HFL §§1.2, 4.7, 6.1 (f); SM §3.1, §3.3; BPS §5.15a; AFRG §2.4; ANT II §5.3g.
- Cross-roadmap citations were resolved on main (GGP, HFL, BPS, AFRG, ANT II, and RemainingAndMainTerms §7.2 (d)) and at this head (HDS, SM). BPS §5.15a is unchanged at the head of its open revision #3027.
- Library declarations opened at the pin: `MeasureTheory.distribHaarChar` and `MeasureTheory.distribHaarChar_mul` (`Mathlib/MeasureTheory/Measure/Haar/DistribChar.lean`), and `Units.continuousConstSMul` (`Mathlib/Topology/Algebra/ConstMulAction.lean`). A test file elaborated `distribHaarChar ℂ u` for `u : ℂˣ` and the direction `Δ(u)·μ(s) = μ(u • s)`.
- The record against the merge base: no layer, heading or lettered statement is removed, renumbered or retitled; 2.1 (a) keeps every condition; `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 50 roadmaps, 238 edges, 0 problem(s)`. The new citations are of roadmaps on main and make no `*Needs:*` edge.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message. The file declares nothing, so there were no declarations to `#check`.
- Automatic checks: one failed, the TeX-syntax scanner, and all ten of its hits are false positives (below). The downstream-use check belongs to a full review and was not run.
- Ownership against open work: the change adds no construction, only identifications with objects of roadmaps on main, so it creates no new ownership.

Overlap check: read BesselPoincareSeriesAndGramBounds (main and its open revision), HolomorphicDiscreteSeriesOfUnitaryGroups, RemainingAndMainTermsOfSecondMoments and SecondMomentsOfPoincareSeries. The objects they share with this roadmap and their owners are:
- the Bessel subgroup `𝖴H` and `σ`: SecondMomentsOfPoincareSeries §3.1 and HDS §§2.1–2.3;
- Eichler elements and Heisenberg measures: HDS §§2.3, 3.5;
- the relative orbital integral and its Schur bound: BPS §5.15a, cited here for its shape only;
- place data, the Bessel vector and scaled orbital integrals: owned here, and both scope sections agree.

Source independence: changed passages only. I compared 9 passages with 9 texts (GGP §§1.1–1.2 and §4.1, HDS §§2.3 and 4.1, HFL §§4.7 and 6.1, BPS §5.15a, AFRG §2.4, ANT II §5.3g, and the Mathlib docstring of `distribHaarChar`). Nothing is shared beyond formulas and standard terms, except a 21-word clause of the Layer 8 sentence that repeats HDS §4.1 (c), which is project text in the same pull request and not a source. The largest share of locators is `[ShortProof]`'s, 31 of 44, and the change adds none. Contents were not compared, because no layer is added, removed or reordered.

Research link: the headline targets are the local estimates behind the spanning theorem of the ShortGRH route to GRH for Dirichlet L-functions (`[ShortProof]`, unpublished). The change places the frame and the period of 8.6 in Gan–Gross–Prasad's Bessel data (2012), and Layer 8 adapts Nelson–Venkatesh (2021) and He (2017). This rests on the README's Summary and Origin lines.

## Not verifiable

- The `[ShortProof]` pointers of the sampled sections (files under `New/Spanning/Frames` and `New/Appendix/DiscreteSeries` at commit `72fead1`) could not be opened: the sources service has no licence class for `raw.githubusercontent.com`, and none of these files is in the operator's cache. The change does not touch these pointers.
- The published works of the Origin lines (Knapp, Helgason, Jacquet–Ye, Weil, Nelson–Venkatesh, He, Sun) are untouched by the change and are cited without locators. They were not read.

Automatic checks set aside as false positives: the scanner for TeX-only syntax flagged ten subscripts and superscripts at lines 67, 79, 384, 475, 738, 739 and 778. Each sits inside a code span that wraps across a line break, which Markdown allows, and all of them are in text that predates the change.

## Source issues

- none

## For the human reviewers

- Not tested: `[ShortProof]`, the source with the largest share of the locators (31 of 44; References, line 1724), could not be opened this round. The sources service has no licence class for its host, `raw.githubusercontent.com`. So the wording and the arrangement of the changed passages were not compared with it.
