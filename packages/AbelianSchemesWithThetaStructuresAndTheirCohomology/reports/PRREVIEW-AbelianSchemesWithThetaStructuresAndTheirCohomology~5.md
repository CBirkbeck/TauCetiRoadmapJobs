# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3298 at 53ce722)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 682 changed lines since `30bd232`. I checked the new Layer 10 (twelve sections), the "In standard terms" paragraphs and the notes on names added to Layers 1–9, every cross-roadmap section the change cites, the record of the merge-base README, the dependency direction and the elaboration of the unchanged `Suggested.lean`. One mathematical finding: 10.1 (a) and the new paragraph in 3.7 give every matrix with a signed frame signature `(1, n − 1)` at `Φ_{v₀}`, but a totally definite matrix also has a signed frame in the sense of 3.1, and 10.9 uses exactly such frames. The second finding is that the pull request also changes the umbrella generator, its tests, its documentation and `umbrellas/GRH.toml`, which lie outside the roadmap folders. There is also one small correction and one format note; for the humans: the scope of [ShortProof], its licence, and the two sources I could not read.

## R01 (P2) — 10.1 (a) and the "In standard terms" paragraph of 3.7 give signature `(1, n − 1)` to every matrix with a signed frame, which is false for totally definite matrices when `n ≥ 2`

10.1 takes "`β ∈ M_n(E)` a matrix that has a signed frame (3.1)", and (a) then asserts that the unitary data of `β` have signature `(1, n − 1)` at `Φ_{v₀}`. A reader who applies (a), or the statement in 3.7 that relies on it, to the definite forms of 9.3 and 10.9 gets a false signature. Because the hypothesis does not exclude those matrices, the comparison with PELModuli §M5.5 is stated for objects it does not cover.

Here is why the statement fails. By 3.1 (line 468), `(x, J)` is a signed frame when `x` is a frame for some `β` that is positive definite at every `w ≠ v₀` and `Φ_{v₀}(β)J` is positive definite. `J` need not be a reflection; only a moduli point asks for that. So take `n = 2`, `β = 1`, `x = 1`, `J = 1`. Then `xᴴβx = 1` and `Φ_{v₀}(1)·1 = 1` is positive definite, so `(1, 1)` is a signed frame for `β = 1`. But `H_1(y, z) = zᴴy` has signature `(2, 0)` at `Φ_{v₀}`, not `(1, 1)`. The roadmap uses such frames itself: 10.9 (line 2517) applies 9.3 (c) "to the signed frames `(x, 1)`" of totally definite forms. The proof route of 10.1 (a) silently assumes a reflection `J` with `Φ_{v₀}(β)J` positive definite. For `n ≥ 2` none exists when `β` is definite at `v₀`, and then `h_J` in (a) and (b) is not defined either.

The smallest repair: in the paragraph of 10.1 that fixes `β`, read "a matrix that has a signed frame `(x, J)` with `J` a reflection (3.1)", that is, the form of a moduli point. Alternatively, keep the hypothesis and say in (a) that the signature is `(1, n − 1)` when such a `J` exists and `(n, 0)` when `β` is totally definite. In 3.7 (line 690), replace "For every matrix `β` with a signed frame `x`" with the same restriction.

## R02 (P2) — The pull request changes four files outside the roadmap folders: the umbrella generator, its tests, its documentation and the GRH umbrella file

These files are not roadmap content, so a review of the roadmap folders cannot accept them. Merging them with 22 roadmap revisions also ties a change of the project's tooling to the mathematics. The files are `.github/scripts/gen_umbrella.py` (129 lines), `.github/scripts/test_gen_umbrella.py` (146 lines, new tests), `.github/scripts/README.md` (22 lines) and `umbrellas/GRH.toml`. The last one gains `exclude_layers = ["Comparison with the standard theory"]` and new header comments. The roadmap text does not depend on them: no *Needs:* line of Layers 1–9 cites Layer 10. So the README stays correct whichever order the two changes merge in.

The smallest repair is to move the generator, its tests, its documentation and the umbrella file into a pull request of their own. That pull request can be ordered before this one, so the umbrella keeps its counts when the comparison layers arrive.

## C01 — The overview still says that the roadmap does not use PELModuli, but Layer 10 now needs it

The opening overview (lines 17–20) reads "PELModuli builds the moduli problem of unitary PEL data and its smooth models; this roadmap does not use it, and … Layer 10 say how their objects relate". That was true before the change. Now the *Needs:* lines of 10.1, 10.2, 10.3 and 10.6 cite PELModuli §§M0.5, M0.7, M0.10, M1.2, M1.4, M2.2, M3.4 and M5.5. "the route does not use it" (the wording the Conventions already use for étale cohomology) would be accurate.

## N01 — Two edited passages keep ragged line breaks: "say how their" alone on line 19 of the overview, and "sense of" alone on line 128 of the Conventions

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 10.1 (a), signature | `n = 2`, `β = 1`, signed frame `(1, 1)` (3.1) | claimed `(1, 1)` at `Φ_{v₀}`; `H_1` has `(2, 0)` | fails | R01 |
| 10.1 (a), positivity of `h_J` | `β` of signature `(1, n−1)`, `J` reflection, `Im Φ_v(ξ) > 0` | `ψ_β(y, h_J(i)y) = Σ_v 2 Im Φ_v(ξ)·y_vᴴΦ_v(β)(J at v₀)y_v > 0` | holds | none |
| 10.1 (b), `L_x^#/L_x ≅ T` | `x = 1`, `β = 1` | `L^# = (ξ⁻¹𝔇⁻¹)ⁿ`; `T = (ξ⁻¹𝔇⁻¹/𝓞_E)ⁿ`; quotients equal; index `#T` odd by 3.2 | holds | none |
| 10.1 (c), positive multiplier | `zᴴβz = cβ`, `c = −1` | `Φ_w(β)` definite at `w ≠ v₀` forces `c > 0` | holds | none |
| 10.2 (a), (b), injectivity | `γ ∈ G_β(ℚ)` between image points | `ν(γ) ∈ ℚ_{>0} ∩ Ẑ^× = {1}`; `ν = 2` is not a unit at 2 | holds | none |
| 10.3 (a), cocycle `c = e^{(#H+1)/2}` | `H = (ℤ/3)²`, `Λ ≅ ℤ/3` | `c = e⁵ = e²`, `c² = e`; commutator `e^{10} = e`; `Σ_{Λ} ζ^k = 0` | holds | none |
| 10.4 (b), lift is linear | `γ̃(u+v) − γ̃(u) − γ̃(v)` | continuous into discrete `Λ`, `0` at `0`, `W` connected: `0` | holds | none |
| 10.5, kernel of `h` | `a = [g] − [gk]`, `k ∈ K` | coset function `0`, `h(a) = 0`, acts by `0` on `π^K`; `a ≠ 0` | holds, as remarked | none |
| 10.6, neatness implication | `𝔑 = (2)` | `−1 ∈ K(2)` fixes `ℓ`: not neat (8.1); eigenvalue `−1` torsion at all `p`: not §M2.2-neat | consistent | none |
| 10.7 (c), shape | `|n| = 2` | `(1×F²)_*T₀ − (1×F)_*T₁ + q·T₂ = 0`, i.e. `X² − T₁X + qT₂` at `F` | holds | none |
| 10.7, counterexample | two `𝔽_q`-points over one `y`, `u₂` the swap | `(c,u₁)_* = (y,P)+(y,Q) = (c,u₂)_*`; pointwise `[P] − [Q] ≠ 0` | holds | none |
| 10.8 | `a = 1` | no idempotent `≠ 0, 1`: every `(J, χ)` cuspidal type; every irreducible of `GL₁` cuspidal | consistent | none |
| 10.9 (a), (b) | `z = 2`, `z = −1`; Hecke translate | `4β`: `4 ∉ Ẑ^×`; `−1 ∈ U_β`; `R_g` maps summand `β` to `c⁻¹β`, `c = q_w^{±j}` | holds | none |
| 10.10, 10.12, range of `k` | `k > 2d` | `H^k_ét(Z_Ω) = 0` for `dim Z_Ω = d`: `⊕_{k≤2d}` equals `⊕_k` of 9.8 | holds | none |
| 10.11 (b), (c), conventions | `ρ = ℚ_ℓ(−1)` (`H²(ℙ¹)`) | geometric Frobenius `q_w`; `φ^{f_w}` on `D_cris` is `q_w`; `ℂ_ℓ(−1)` occurs: `h = 1`; §7.3 (b) weight `−1` | holds | none |
| 10.12 (b) | `r` of rank `a`, char. poly `P_w` | Cayley–Hamilton: `P_w(r(s)) = 0`, `P_w(φ^{f_w}) = 0` | holds | none |
| Sample 2.1, new sentence | 2.1 against 3.4 | 3.4 asserts only the analytic condition; no target gives an abelian scheme over `O_v` | holds | none |
| Sample 3.1, new sentence | multiplier group | `ℚ_{>0}·Ẑ^× = 𝔸_{ℚ,f}^×`; matches `c·gᴴg = ε·1` | holds | none |
| Sample 3.7, In standard terms | `β = 1`, `n = 2` | claimed `(1, 1)`; actual `(2, 0)` | fails | R01 |
| Sample 6.1, new sentences | §A3.8 (line 1221) | §A3.8 is a basis of `A[N]`; 6.1 is a labelling of all torsion by `T_n` | accurate | none |
| Sample 9.3, In standard terms | 10.9 (a), (b) | `⊕_{β ∈ 𝓑_def} M_β`, `M_β = ⊕_j` functions on `U_β(𝔸_f)` | agrees | none |
| Sample 9.5, new note | 9.8 hypotheses | `J` = weights in which `θ` occurs; 9.8 (c) makes each a jump | agrees | none |
| Sample 9.8, In standard terms | PotentialAutomorphyInfrastructurePartII §3.6 (i) | there `Σ_j (−1)^j Nw^{j(j−1)/2} t_j X^{n−j}`; here `P_w` same shape | agrees | none |
| Sample 10.7 | rows above | see 10.7 rows | holds | none |
| Samples 5.4, 6.2 (used by 10.3 (b)) | model on `Y`, classes killed by `m` | `c = e(m E_B(a,b))`, `E_B = ψ_{β_Y}` on `Eⁿ` (10.1 (d)): `ε_φ = ε_g` | consistent | none |
| Samples 3.5, 3.6, 4.3, 6.3, 6.6 | untouched, not cited by the change; `T = {0}` in 3.5, 3.6; `[N]` on an elliptic curve in 4.3 | 3.5 reduces to `P_q(0)P_p(z) = P_p(0)P_q(z)`; 3.6 (b) `u = 0`; `[N]` finite flat of degree `N²` | hold | none |
| Headline (1), 1.2 | `L = ℤ + iℤ`, form of degree `d` | `dim Θ = d`, `[L^⊥ : L] = d²` | holds (unchanged) | none |
| Headline (2), 7.4 | relative dimension | `n − 1 = dim` of the `U(1, n−1)` ball | holds (one sentence added) | none |
| Headline (3), 8.4 with 10.7 (c) | `|n| = 1` | `(1×F)_*T₀ − T₁ = 0` | holds | none |
| Headline (4), 9.8 with 10.12 | `J = ∅` | `ρ_ét` may be `0`, as stated; weight `−1` for the cyclotomic character, as 10.11 (c) | holds | none |

- Record: the README at the merge base has 9 layers, all kept with ids and titles; 0 headings removed; the 26 deleted lines are all rewordings; no item removed.
- No *Needs:* line of Layers 1–9 cites Layer 10. Layer 10's internal order is acyclic (10.2 ← 10.1; 10.3 ← 10.1, 10.4; 10.9 ← 10.2; 10.12 ← 10.10, 10.11).
- 31 cross-roadmap section citations of the change were resolved, all present: PELModuli 9 (main), AbelianSchemesAndArithmeticModuli 8 (main), SmoothRepresentationsOfLocalGroups 3 (main), AutomorphicFormsOnReductiveGroups 2 (main), EtaleCohomologyFoundations 2 (main), ComplexComparisonPartII 1 (main), ArithmeticGaloisRepresentations 1 (main), PotentialAutomorphyInfrastructurePartII 1 (main), CohomologyOfFunctorsOnTestRings §8.3 (this head), CrystallineRepresentationsAndKisinModules §§7.2–7.4 (this head). 20 of them were read against their use (§§M0.4–M0.7, M1.2, M1.4, M2.2, M3.4, M5.5, A0.1, A3.6, A3.8, A5.1, 0.6, 7.4, SR.3.2, 3.6, 8.3, 7.2–7.4).
- Library declarations opened at the Mathlib pin: `Mathlib/NumberTheory/HeckeRing/Defs.lean` lines 75 (`IsHeckeTriple`), 157 (`HeckeCoset`) and 189 (`HeckeRing`).
- Dependency check: `depcheck: 45 roadmaps, 393 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean`, which the change leaves unchanged, gives one warning, `declaration uses 'sorry'` at line 46. The elaborated type of `finrank_thetaFunctions_sq_eq_relIndex_dualLattice` keeps all its binders and matches README 1.2 (a), (c).
- Automatic checks: one failed, files changed outside the roadmap folders; it is real (R02).

Overlap check: read ProjectiveModelsAndPeriodBoundsOnShimuraVarieties, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties, GaloisRepresentationsOfUnitaryEigenforms (and AdelicUnitaryGroupsAndAlgebraicModularForms §8.4 at this head); nothing shared. Layer 10 owns only comparisons of this roadmap's own objects. The standard objects are cited to their owners (PELModuli, AbelianSchemesAndArithmeticModuli, AutomorphicFormsOnReductiveGroups, SmoothRepresentationsOfLocalGroups, EtaleCohomologyFoundations). The double-coset comparison of AdelicUnitaryGroupsAndAlgebraicModularForms §8.4 concerns that roadmap's level algebras, and names 10.5 as the comparison for `𝓗(𝔑)`.

Source independence: changed passages only. 10 passages of Layer 10 and of the new paragraphs were compared with the supplier texts they rest on (PELModuli §§M0.5, M3.4, M5.5; AbelianSchemesAndArithmeticModuli §A3.6; AutomorphicFormsOnReductiveGroups §§0.6, 7.4; CohomologyOfFunctorsOnTestRings §8.3; CrystallineRepresentationsAndKisinModules §§7.2–7.4); none shares wording beyond notation. The two external sources the change cites (Mumford 1966, Shimura 1971) could not be read. The largest share of the locators is [ShortProof], with 50 closing lines, one per route section and none in Layer 10. Contents: Layer 10 follows the order of the route sections it compares, not any source; independent.

Research link: Layers 8–10 state, for a moduli-free construction, the Eichler–Shimura congruence relation and the Galois representations in the cohomology of Kuga–Sato varieties over unitary Shimura varieties. These are the subject of Deligne (1969, Bourbaki 355), Kottwitz (1992), Wedhorn (2000) and Harris–Taylor (2001), and Layer 10 compares them with the standard objects. This rests on the README's 8.3 and 9.8 origins.

## Not verifiable

- Mumford, *On the equations defining abelian varieties I* (1966), §§1–2, cited in the Origin of 10.3: the DOI resolves only to the publisher's paywall, and the sources service found no legal copy.
- Shimura, *Introduction to the Arithmetic Theory of Automorphic Functions* (1971), ch. 3, cited in the Origin of 10.5: the sources service found no legal copy.
- In 10.3 (b), the order conventions between the commutator of 5.4 (b) and the pairing of §M1.4 were checked only at `ι = id`, through `ε_φ = ε_g` for models, not at every ring map `ι : ℂ → ℂ`.

## Source issues

- none

## For the human reviewers

- Scope: Layers 1–9 follow [ShortProof] (References, README line 2714), a Lean repository at commit `72fead10` presenting a formal proof of GRH for Dirichlet L-functions. It is not a refereed publication. Layer 10 rests on published theory through the general roadmaps.
- Licence: the licence of [ShortProof], whose file paths and declaration names close every route section, was not checked in this review.
- Not tested: [ShortProof], the source with the largest share of locators, was not read here. Its closing lines are untouched by the change, and none occurs in Layer 10.
