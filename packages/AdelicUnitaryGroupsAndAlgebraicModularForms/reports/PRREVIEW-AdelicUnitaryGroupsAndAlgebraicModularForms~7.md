# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #3298 at 7660caf)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 742 changed lines since `30bd232`. The review checked the new Layer 8 (8.1–8.8), the *In standard terms* paragraphs and the rewritten overview against computed instances, against the supplier sections on `main` and at this head, and against the pinned libraries; it also checked that this head repairs the earlier findings. Both earlier findings are repaired: 8.2 now takes the unitary group scheme from HermitianFormsAndLattices §0.1, and the pull request no longer changes files outside the roadmap folders. No finding remains, so the folder is accepted; there is one small correction (the description omits two suppliers this roadmap gains) and no format note. One point is left for the human reviewers: the stated merge order after the tooling pull request.

## C01 — The description does not say that this roadmap gains two suppliers

A reader of the description learns which suppliers five other roadmaps gain, but not that this one gains any. Against the merge base, the README names two roadmaps it did not name before, both on `main`: SmoothRepresentationsOfLocalGroups (§SR.1.2, in 1.4, 7.1 and 8.4) and ReductiveGroupsPartII (RG2.4.4, on the *Needs:* line of 8.7, line 2245). It also cites sections of existing suppliers that it did not cite before, among them HermitianFormsAndLattices §§0.1, 2.2, AdelicAlgebraicGroups §§1.1, 1.4, 3.1, 3.5 and AutomorphicFormsOnReductiveGroups §§0.6, 2.4, 4.2.

A sentence in the list under "What changes" would do: "AdelicUnitaryGroupsAndAlgebraicModularForms gains two suppliers, both on main, which only its Layer 8 and the paragraphs *In standard terms* use: SmoothRepresentationsOfLocalGroups (§SR.1.2) and ReductiveGroupsPartII (RG2.4.4); it cites further sections of HermitianFormsAndLattices (§§0.1, 2.2), AdelicAlgebraicGroups (§§1.1, 1.4, 3.1, 3.5), ArithmeticLocallySymmetricSpaces (ALS.F.6) and AutomorphicFormsOnReductiveGroups (§§0.6, 2.4, 4.2), and the sections this pull request adds to HolomorphicDiscreteSeriesOfUnitaryGroups (§§9.3–9.5)."

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| Earlier R01: 8.2 defined `U(J)` itself | line 1892: "is the group scheme `U(V)` of HermitianFormsAndLattices §0.1 for `V = (E^n, h_J)`" | §0.1 on main: closed subgroup of `Res_{E/F}GL_E(V)` preserving `h_R`; §0.1 on *Needs:* and in *Results taken from other roadmaps* | repaired | none |
| Earlier R02: files outside the roadmap folders | diff against `main` outside `TauCetiRoadmap/ShortGRH/` and of the family index | 0 files in each | repaired | none |
| Earlier C01: inputs missing from *Needs:* of 8.1, 8.2, 8.7 | the three *Needs:* lines | Suslin (Mathlib), §0.1, §2.2, `TauCeti.map_normUnits_unitFiltration`, RG2.4.4 now named | repaired | none |
| Earlier C02 (optional), N01 | 8.4; overview line 56 | 8.4 unchanged over `ℂ` (an option, not taken up); headline paragraph now one sentence per headline | N01 repaired | none |
| 8.1 (a), (b) | `G = ℝ`, `H = ℤ`, `β = 1_[0,1)`; `H = {1}`; `H = G` compact | `∫₀¹F̄` on both sides, volumes 1 and 1; `∫_G F` both; `β = 1/ν(H)`, value `F̄(pt)·μ(G)/ν(H)` both | holds | none |
| 8.1 hypotheses vs §5.3k | right Haar, modular characters agree on `H` | both trivial for unimodular `G`, `H`; §5.3k extends to Borel `f ≥ 0`; `G(s)` unimodular by 1.1 (d) with 4.3 (c) | holds | none |
| 8.2 (a) `θ_V` | `h = xgx⁻¹`, `g*σ_sg = σ_s` | `h*Jh = x^{-*}g*σ_sgx⁻¹ = x^{-*}σ_sx⁻¹ = J`; `θ_V(K₀)` fixes `x_fÔ^n` | holds | none |
| 8.2 (c) unramified places | split place; inert place; dyadic inert | `(1, a)(a, 1) = (a, a)`; norm onto units by the pinned lemma at `i = 0` (no restriction on `p`); `x_v*Jx_v = diag(ū_i⁻¹a_iu_i⁻¹) = 1_n` | holds | none |
| 8.2 (c) negative control | `E = ℚ(i)`, `n = 1`, `J = (3)` | needs `N(x_3) = 1/3` at the inert prime 3: odd valuation, no frame | holds | none |
| 8.3 (a) | `y` in compact `C` | `MΛ_{V·g} ⊂ Λ_{V·gy}`, lengths `≤ MD`; `λ(V·gy) ≤ MD·λ(V·g)` and the same for `y⁻¹` at `gy` | holds | none |
| 8.3 (b) | product formula for `ξ_i ≠ 0` | `1 ≤ ∏ max(1, ‖(xg)_v‖)·∏(‖(xg)_w‖‖ξ‖)²`, so `ht_V ≤ H₁(xg)^{1/(2f)}`; `H₁` submultiplicative | holds | none |
| 8.3 (c) | Minkowski 4.1 (a), `n = 1`; root types `C_r`, `BC_r` | `|y|_𝔸 = d₀^{2f}∏|χ_w|²/N(𝔞) = 2(2rd_E)^f > (2rd_E)^f`; `2e₁ = 2Σ(e_i − e_{i+1}) + c·β_r`, `c = 1` or `2` | holds | none |
| 8.3 (d) and the remark | `h = γh′`, `h′ ∈ 𝔖₀`; `γ = (3+4i)/5` | both directions from (b), (c) and invariance; `ht_V(γ) = ht_V(1)`, `‖γ^k‖` unbounded | holds | none |
| 8.4 (a), (b) | `S₃`, `K = ⟨(12)⟩`; convolution with `vol K = 1` | `a = (13)`: `(12)(13)K ≠ (13)K`, not in `𝔄(K)`; `1_{gK} ∗ f = f(g⁻¹·)`, so `(a⋆1_K)∗(b⋆1_K) = (ab)⋆1_K` | holds | none |
| 8.5 setup and (a) | Schur at `ζ_l`; unipotent radical of `Stab(A)` | `⟨ζ_l, π_l(z)ζ_l⟩ = d_l·d_l⁻¹c_l(z)`; trivial on `A` and `A^⊥/A` forces trivial on `V/A^⊥` | holds | none |
| 8.5 (d) | `n = 1`, `U(1)` | `𝒜(V, e_l, K)` = span of Hecke characters with `χ_∞ = c_l`, `χ_f` trivial on `K`; each `m_cusp = 1`, `dim Π_f^K = 1` | holds | none |
| 8.5 vs suppliers | HDS §4.1 (c), §9.3 (a), (d), §9.4 (a), (b); ALS.F.6 (iii), (iv) | large gap `A` = gap `500n³ + A`, so `A = 0`; (iv) gives cusp forms = smooth, `K_∞`-finite, `Z(𝔤)`-finite, level-fixed vectors | consistent | none |
| 8.6 (a) | invariance; Hecke image | `φ_ι(γh) = ρ_ι(h)⁻¹ρ_ι(γ)⁻¹ρ_ι(γ)ι(φ(h))`; `ρ_ι(h)⁻¹ι(φ(hg_i)) = ρ_ι(g_i)φ_ι(hg_i)` | holds | none |
| 8.6 (a) vs AFORG §7.4 | hypotheses of §7.4 for `U(1_n)` | `G_∞` compact; `Z(E⁺) ∩` compact open = norm-one units = roots of unity, discrete; covariance `f(γgu) = u⁻¹f(g)` as in 8.6 | consistent | none |
| 8.6 (b) | `ξ = 0`; coordinate `c₀` of largest absolute value | min is `0` at `c = 0`; `ι(ξ) ∈ c·ρ_ι(h)W_ι°` iff `|c| ≥ |c₀|` | holds | none |
| 8.7 (a) | `n = 2`, `T = {1}`; general count | kernel of `Z ↦ p_TZ(1 − p_T)` has `q^{n² − |T|(n − |T|)}` elements (`q³`); `ℓ(Z₀)` ranges over all of `GL_n(𝒪_w)` | holds | none |
| 8.7 (b), (c) | `n = 2`, `h = diag(ϖ, 1)` | `z = rk`, `ynrk = yr(r⁻¹nr)k`; cuspidality of the translate by `h` needs invariance under `h⁻¹K_w(1)h`, which contains `1 + bE_{21}`, `b` a unit, not in `K_w(1)`; for all `h`: `SL_n(E_w)`-invariance | holds | none |
| 8.8 (a), (b) | `a = 1`; orders | `tr = Σ m·dim Π_f^{K_V}`; 7.7 (b): `vol(K)·tr T = J^V`, `vol(K) = [K₀:K]⁻¹`; gap `513n³` gives order `13n³` by 5.2 (a) | holds | none |
| 3.3 In standard terms | `a*Ja = J′`, `γ ∈ U(J′)` | `(aγa⁻¹)*J(aγa⁻¹) = a^{-*}γ*J′γa⁻¹ = J`; 3.3 assumes the 5040 condition, as the paragraph says | holds | none |
| 4.4, 5.2, 5.3 In standard terms | all signs equal; `x` general; isotropic `X` | definite at every real place, `U(J)` anisotropic; `conj e_l(x)/e_l(1) = c_l(x)`; stabiliser of one isotropic subspace is maximal parabolic | holds | none |
| Headlines 7.13, 5.4, 3.3 (a), 4.4, 6.4 (a) | overview against the layers | hypotheses of 7.13 repeated (5040, even number of places, `n ≥ 2`, gap `500n³ + 10n⁵`); statements of the layers unchanged; `Suggested.lean` unchanged | holds | none |
| The description | folder change against `main` | two roadmaps newly named as suppliers, not mentioned in the description | incomplete | C01 |

- Source locators: the change adds no literature locator. Of the seeded sample, 3.3, 4.1, 5.1, 5.4, 6.6, 7.13, 8.5, 8.6 and 8.7 fall in changed or affected text and were checked there; 1.2, 1.3, 6.3, 6.5, 7.9 and 7.11 are untouched and unaffected.
- Cross-roadmap citations resolved on `main`: AnalyticNumberTheoryPartII §5.3k; HermitianFormsAndLattices §§0.1, 2.2 (and headings of 1.2, 3.1, 3.5); ReductiveGroupsPartII RG2.4.4 (Iwasawa decomposition for an arbitrary parabolic); ArithmeticLocallySymmetricSpaces ALS.F.6 (i), (iii), (iv); AutomorphicFormsOnReductiveGroups §§0.6, 2.4, 4.2, 7.4, 7.5; AdelicAlgebraicGroups §§1.1, 1.4, 3.1, 3.4, 3.5; SmoothRepresentationsOfLocalGroups §SR.1.2. At this head: HolomorphicDiscreteSeriesOfUnitaryGroups §§4.1 (c), 6.1, 9.3, 9.4, 9.5; AbelianSchemesWithThetaStructuresAndTheirCohomology §10.5.
- Library declarations opened at the pins: `TauCeti.map_normUnits_unitFiltration` (`TauCeti/NumberTheory/LocalField/Norm/Unramified/Basic.lean`, line 126: `N(U(L,i)) = U(K,i)` for every `i` in an unramified extension); `MeasureTheory.AnalyticSet.measurableSet_of_compl` (`Mathlib/MeasureTheory/Constructions/Polish/Basic.lean`, line 524).
- `[ShortProof]` at its pinned commit: `Lib/Adelic/QuotientMeasure/Basic.lean`, `Subgroup.quotMeasure` is a `Measure G` (an orbit measure for counting measure), as the last sentence of 8.1 says.
- Automatic checks: all pass. Dependency check: `depcheck: 44 roadmaps, 369 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file has no declarations (it names the five headlines as not statable), so there is neither a `#check` comparison nor a one-tactic probe to make; it is unchanged from `main`.
- Record check: the 7 layers of the README at `30bd232` keep their ids and titles; the diff removes 31 lines, each a sentence reworded in place, and no item or statement. Layer 8 is new.
- Overlap check: read HermitianFormsAndLattices, AdelicAlgebraicGroups, ThetaLiftsForDefiniteUnitaryGroups, ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities (open revisions; none drops an id cited here), and DeterminantsOfThetaLiftChains, SiegelWeilAndRallisFormulasOnUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData (main). Shared objects: the unitary group scheme `U(J)`, owner HermitianFormsAndLattices §0.1, cited by 8.2; `G(s) ≅ U(J)(𝔸_{E⁺})`, owner this roadmap (8.2), cited by SiegelWeilAndRallisFormulasOnUnitaryGroups; the comparison of group-algebra level algebras with Hecke algebras, owner this roadmap for `𝔄(K)` (8.4), with the analogue for another algebra in AbelianSchemesWithThetaStructuresAndTheirCohomology §10.5, each naming the other.

Source independence: changed passages only; 8 passages (8.1, 8.2, 8.4, 8.5, 8.6, 8.7, 8.8 and the last sentence of 8.1) compared with 7 supplier sections and one file of `[ShortProof]`, none shared beyond formulas and standard names; the change adds no literature locator; largest share `[ShortProof]`, one line in every section of Layers 1–7 and none in Layer 8; contents: the added Layer 8 follows the roadmap's own Layers 1–7, which `[ShortProof]` does not contain: independent.

Research link: Layer 8 states the route's objects in the standard theory named on the README's Origin lines and references: cusp forms with a discrete series at infinity (Harish-Chandra 1966; Borel 2007), algebraic modular forms (Gross 1999), and the trace comparison for unitary inner forms (Labesse 2011; Harris–Labesse 2004; Arthur–Clozel 1989) that 7.13 adapts. Rests on the README.

## Not verifiable

- `New.Space.quotMeasure` of `[ShortProof]` was not opened: the file read at the pinned commit has `Subgroup.quotMeasure` only, and the declaration for a space, which 4.3 names, lies in another file.
- The remaining `[ShortProof]` declarations are named by untouched text and were not opened.

## Source issues

- none

## For the human reviewers

- The description gives the merge order "#3225 → this pull request" (the umbrella key `exclude_layers`). This review did not read #3225; whether that order is kept is for whoever merges.
