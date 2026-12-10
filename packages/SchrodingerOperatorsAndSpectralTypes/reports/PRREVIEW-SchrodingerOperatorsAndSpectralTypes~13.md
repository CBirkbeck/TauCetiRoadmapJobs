# Review of SchrodingerOperatorsAndSpectralTypes (pull request #5316 at 9824995)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 47 changed lines since `d0f41ab`. Accepted: the change replaces two declared supplier gaps and one mis-aimed citation by citations of three units this pull request adds to UnboundedOperators (UO-A09 in the last law of 1.1, UO-D08 in 2.1, UO-C06 in 3.10). Each unit exists at this head and states what the citing section uses, the Teschl locators of the changed passages match the source, no layer, item or Lean declaration of the README on `main` is lost, and the dependency check and the elaboration are clean. The head is the one the previous review read; that review had no finding, and its three small corrections and one format note, all on text this change does not touch, still stand and do not block. Nothing is left for a human to decide.

## C01 — Untouched text: 1.6 cites only UO-D06 for the form-domain clause of the min–max principle, which needs the form-core density that 2.1 now takes from UO-D08

A reader who follows the Needs line of 1.6 (line 453) finds nothing that makes `dom A` dense in the form domain, the same missing input this change supplies in 2.1. The sentence at line 411 says the min–max values are unchanged when `dom A` is replaced "by the form domain `dom (A − γ)^{1/2}` with the form of UO-D06"; UnboundedOperators §4.7 (UO-D06) states the representation theorem and the square-root identification, while the density of the operator domain in the form domain is the first item of the new §4.10 (UO-D08). Would add UO-D08 at line 411 and to the Needs line of 1.6, in a separate pull request.

## C02 — Untouched text: the pinned Tau Ceti proves the statements of 2.1–2.3, which name no declaration, and `katoRellich_lowerBound_hasCore` is stated with `sorry` although two library theorems give it

An implementer who reads Layer 2 is asked for what the library has. In TauCeti/Analysis/InnerProductSpace/LinearPMap/Spectral/Bottom.lean: `IsSelfAdjoint.isGLB_spectralBottom_of_hasCore`, `IsSelfAdjoint.spectralBottom_eq_sInf` and `IsSelfAdjoint.isLeast_spectralBottom` (2.1's infimum over a core and over `dom A`, and `λ₀(A) ∈ σ(A)`), `IsSelfAdjoint.spectralBottom_perturb_ofReal_smul_one` and `LinearPMap.spectralBottom_conj` (its two bullets), `IsSelfAdjoint.spectralBottom_add_le_spectralBottom_perturb_bounded` and `IsSelfAdjoint.spectralBottom_perturb_bounded_le` (2.2). The core clauses of 2.2 and 2.3 are `IsSelfAdjoint.hasCore_perturb_bounded` and `IsSelfAdjoint.hasCore_add_of_isRelativelyBounded` (LinearPMap/KatoRellich.lean), and 2.3's bound is `IsSelfAdjoint.mul_norm_sq_le_re_inner_add_of_isRelativelyBounded` (LinearPMap/ProjValMeasure/Perturbation.lean).

On a copy of `Suggested.lean`, `katoRellich_lowerBound_hasCore` elaborates without `sorry` from the last two theorems and the symmetry `inner_re_symm` of the real part (the file then has 12 `sorry` warnings instead of 13). Only the form-domain clause of 2.1 is not in the library. Would add an `*In Tau Ceti:*` line under each of 2.1–2.3, keeping the statements, and either drop the restatement from `Suggested.lean` together with the sentence at README line 800, or mark it as a check against those declarations.

## C03 — Untouched text: the module docstring of `Suggested.lean` says the spectral measure of a self-adjoint operator "is not a declaration at the pins", and the pinned Tau Ceti declares it

The sentence (lines 27–28) gives a wrong reason for working through `IsSpectralMeasureOf`. Tau Ceti has `LinearPMap.spectralPVM (A) (hA : IsSelfAdjoint A) : TauCeti.ProjValMeasure ℝ H` and `IsSelfAdjoint.eq_spectralPVM_iff`, which characterises it by the resolvent formula with kernel `(z − s)⁻¹` on the upper half-plane (TauCeti/Analysis/InnerProductSpace/LinearPMap/ProjValMeasure/Basic.lean). Would say instead that `P_A` is `LinearPMap.spectralPVM` and that the statements reach it through the equivalent predicate.

## N01 — Locators of the form "teschl line 6277–6281" point into a text extraction that readers do not have

The README has 65 such locators, two of them in passages this change rewrites (3.10, line 1304; the UO-C06 entry, line 2006). Each already gives the theorem and the printed page, so the "line N" part can go.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1, bare PVM law via UO-A09 | `P = δ₂` on `ℂ`, `z = i` | `A_P = 2`; `R_i = (i−2)⁻¹ = (−2−i)/5`; `(i−2)(−2−i) = −2i+1+4+2i = 5`, so `(z−A_P)R_z = 1` | holds | none |
| 1.1, sign of kernel | same, kernel `(s−z)⁻¹` | `(2−i)⁻¹ = (2+i)/5`, `Im = +1/5` vs `Im (i−2)⁻¹ = −1/5` | wrong kernel excluded by SA-E05 as cited | none |
| 1.1, domain inclusion | `M_s` on `L²(ℝ)`, `f = (1+\|s\|)⁻¹`, `z = i` | `‖f‖² = 2∫₀^∞(1+s)⁻² = 2`; `∫s²f² = ∞`; `\|s/(i−s)\|² = s²/(1+s²) ≤ 1` | `R_i f ∈ dom`, `f ∉ dom` | none |
| UO-A09 bound `\|s/(z−s)\| ≤ 1+\|z\|/\|Im z\|` | `z=i,s=1`; `z=1+i,s=1`; `z=i/10,s=1` | `0.707 ≤ 2`; `1 ≤ 2.414`; `0.995 ≤ 2` | holds; from `s/(z−s) = z/(z−s) − 1` | none |
| 1.1, degenerate cases | `ℋ = 0`; `z` real | both sides `0`; excluded by `Im z ≠ 0` (`z = 2` for `δ₂`: `z − A_P = 0`) | holds; hypothesis needed | none |
| 2.1, form-domain infimum via UO-D08 | `diag(1,2,3,…)` on `ℓ²`, `V = {Σn\|u_n\|² < ∞}` | `dom A` infimum `1` at `e₁`; `w_n = n^{−3/2} ∈ V∖dom A`: quotient `ζ(2)/ζ(3) ≈ 1.368 ≥ 1` | infima equal, `1 = λ₀` | none |
| 2.1, Dirichlet `(0,1)` | `x(1−x)`; tent function in `H¹₀∖H²` | `(1/3)/(1/30) = 10`; `4/(1/3) = 12`; both `≥ π² ≈ 9.87` | holds | none |
| 2.1, wrong form | Neumann form on `H¹(0,1)` against Dirichlet `A` | constant gives `0 < π²` | excluded: the form must represent `A` (UO-D08's hypothesis) | none |
| 2.1, `ℋ = 0` | zero space | `σ(A) = ∅`, `inf` undefined | excluded by "nonzero `ℋ`"; UO-D08 has `K ≠ 0` | none |
| 3.10, Weyl sequence via UO-C06 | `u_n = y^{1/2+it}ψ((log y−n)/n)` | `‖u_n‖² = w∫\|ψ((r−n)/n)\|²dr = wn‖ψ‖²`; ratio `≤ (2\|t\|‖ψ′‖/n + ‖ψ″‖/n²)/‖ψ‖ → 0` | holds | none |
| 3.10, orthonormality | `v_j = u_{2^j}/‖·‖` | supports `r ∈ [2^{j+1}, 3·2^j]`; `3·2^j < 2^{j+2}`: `j=1`: `[4,6]`, `[8,12]` | disjoint | none |
| 3.10, eigen-computation | `Δ = −y²∂_y²` on `y^s`, `s = 1/2+it` | `−s(s−1) = (1/2+it)(1/2−it) = 1/4+t²` | holds | none |
| UO-C06 entry, both directions | `diag(1/n)`; `A = 0` on `ℂ`, `u_n = 1` | `‖Ae_n‖ = 1/n → 0`, `0 ∈ σ_ess`; `⟨1,u_n⟩ = 1 ↛ 0`, `0 ∉ σ_ess` | holds; weak-null clause needed and stated | none |
| UO-C06 entry vs unit | real `λ` here, `λ ∈ ℂ` in §3.6 | `λ = i`: `‖iu − Au‖² = 1 + ‖Au‖² ≥ 1` | entry is a special case | none |
| UO-D08 entry | `ℓ²` model, truncations of `w` | tail `Σ_{n>N} n·n^{−3} = Σ_{n>N} n^{−2} → 0` | `dom A` dense in `V` | none |
| teschl Lemma 6.17, p. 145 | read (teschl line 6277–6281) | iff with unit, weakly null sequence; orthonormal choice in a further sentence | matches 3.10 and the entry | none |
| teschl Theorem 3.7, p. 96 | read (line 3983–3992) | unique `P_A` with `A = ∫λ dP_A`; proof via resolvent determining `μ_{φ,ψ}` | supports `P_{A_P} = P` | none |
| teschl Theorem 4.10, p. 119 | read (line 5044–5055), `n = 1` | `E₁ = inf` of `⟨ψ,Aψ⟩`; next sentence allows `Q(A)` | supports 2.1 | none |
| teschl proof of Lemma 3.19, p. 106 | read (line 4399–4411) | `dμ_{f(A)ψ} = \|f\|²dμ_ψ`; additivity over orthogonal cyclic subspaces | supports the 1.1 laws | none |
| `katoRellich_lowerBound_hasCore` | `A = 2`, `V = 1` on `ℂ`, `a=1, b=0, γ=2` | bound `2 − max(1,1) = 1 ≤ 3`; closes from two Tau Ceti theorems | holds | C02 |
| `Ici_quarter_subset_essentialSpectrum` | `⟨z ↦ z+1⟩\ℍ` above `y = 1` | rows for 3.10 above | holds | none |
| 1.6 form-domain clause | Dirichlet `(0,1)`, `n = 1` | `μ₁ = π²` over `H²∩H¹₀` and over `H¹₀` | needs form-core density | C01 |
| `Suggested.lean` docstring | Tau Ceti at the pin | `LinearPMap.spectralPVM`, `IsSelfAdjoint.eq_spectralPVM_iff` exist | sentence out of date | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 (last law, Needs) | UnboundedOperators UO-A09 (§1.9) | yes | yes: `R_z` maps into `dom A_P`, two-sided inverse, `P_(A_P) = P` for every normalized `P` on `ℝ` | added by this pull request |
| 1.1 | UnboundedOperators UO-A01–UO-A02 | yes | yes: `id[P]`, self-adjoint for real symbols | unchanged |
| 1.1 | SelfAdjointSpectralTheory SA-B44–SA-B45, SA-C25–SA-C28, SA-D18, SA-E01, SA-E05, SA-E44 | yes | yes | unchanged; on `main` |
| 2.1 (route, Needs) | UnboundedOperators UO-D08 (§4.10) | yes | yes: form core; equal Rayleigh infima at `K = H ≠ 0`, `𝕜 = ℂ` | added by this pull request |
| 2.1 | UnboundedOperators UO-D06 (§4.7) | yes | yes: closed form, represented operator, form domain `dom((A−γ)^(1/2))` | unchanged |
| 2.1 | UnboundedOperators UO-C01; SelfAdjointSpectralTheory SA-C39, SA-D12, SA-D18, SA-D22, SA-E08, SA-E11, SA-E13 | yes | yes | unchanged |
| Layer 2 Dependencies | UnboundedOperators UO-C01, UO-D06, UO-D08 | yes | yes | UO-D08 added |
| 3.10 (route, Needs) | UnboundedOperators UO-C06 (§3.6) | yes | yes: an orthonormal sequence in `dom A` with `‖λu_n − Au_n‖ → 0` gives `λ ∈ essentialSpectrum A` | added by this pull request |
| 3.10 | UnboundedOperators UO-C02 (§3.2) | yes | yes: the essential spectrum | unchanged |
| Layer 3 Dependencies | UnboundedOperators UO-C02, UO-C06, UO-D06 | yes | yes | UO-C06 added |
| Scope bullet; supplier contracts | UO-A09, UO-C06, UO-D08 | yes | yes: each entry agrees with its unit | replaces two gap contracts |

- Source locators checked against the text: 4, all teschl (Theorem 3.7, p. 96; proof of Lemma 3.19, p. 106; Theorem 4.10, p. 119; Lemma 6.17, p. 145), printed pages read from the running heads. Of the seeded sample, 1.1 and 2.1 fall in changed passages and were checked; the other thirteen targets lie in untouched, unaffected text.
- Library declarations opened at the pin (Tau Ceti): `LinearPMap.spectralPVM`, `IsSelfAdjoint.eq_spectralPVM_iff`, the ten Layer 2 declarations of C02, `ContinuousLinearMap.range_formSolutionOperator_shiftedForm`, `InnerProductSpace.denseRange_formSolutionMap`, `TauCeti.ProjValMeasure.diag_integral`, `TauCeti.ProjValMeasure.spectralIntegral_apply_spectralIntegral_apply`, `LinearPMap.resolvent_eq_of_isResolventAt`. No Tau Ceti file states Weyl's criterion for partial operators.
- Cross-roadmap citations resolved: the three new UnboundedOperators ids at this head, the unchanged UnboundedOperators ids of the changed passages, and the SelfAdjointSpectralTheory ids on `main`; none found nowhere. No `gap:` token and no "must provide" contract remains in the folder.
- README at `d0f41ab` against the head: no heading, layer, item or Check removed or renumbered; `Suggested.lean` unchanged. Outside the folder the pull request changes only the READMEs of UnboundedOperators and QuasiregularMaps, both its own.
- Previous review (same head): no finding to repair; its C01–C03 and N01 re-verified and kept.
- Automatic checks: all passed; the one note (bare `import Mathlib`) is about form and is not raised. Dependency check output: `depcheck: 28 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else. The elaborated types of the 20 declarations carry every binder in their own signatures; the file is unchanged, so nothing changed.
- Pull request text: the description's sentences on this folder (two gaps become citations of new units, 2.1 re-aimed from UO-D06 to UO-D08, Scope bullet and supplier entries to match, no section removed) agree with the head.
- Downstream use: `Ici_quarter_subset_essentialSpectrum` (3.10), 6 clauses: complete Riemannian `X` → Mathlib and Tau Ceti instances; `Δ₀` on `C_c^∞` → `complexLaplacian` over Tau Ceti `laplaceBeltrami`; self-adjoint closure → 3.6; cusp chart → `TauCeti.IsLocalRiemannianIsometry`, `TauCeti.UpperHalfSpace`; essential spectrum → UO-C02; orthonormal sequence forces membership → UO-C06.

Overlap check: read UnboundedOperators (on `main`, at this head, and in the open revisions #4355 and #4628), SelfAdjointSpectralTheory and VariationalMethods. The resolvent and spectral measure of `id[P]` (UO-A09), Weyl's criterion (UO-C06) and form cores with equal Rayleigh infima (UO-D08) are owned by UnboundedOperators, whose units say so, and are cited here; `P_A`, the resolvent formula and the form-bound equivalence are owned by SelfAdjointSpectralTheory and cited; VariationalMethods' compact min–max is distinct from 1.6. The overlap report lists no dropped id, no id two pull requests add, and no conflict inside this folder; the shared-folder order (this pull request, then #4172, then #4628) is stated in the description.

Source independence: changed passages only; 6 passages compared with 1 source (the 1.1 law, the 2.1 route, the 3.10 sentence and the three new contract entries against teschl Theorem 3.7, Theorem 4.10 and Lemma 6.17), at most 3 consecutive words shared, as the statement forces; largest share teschl, 41 of 120 source-key mentions; contents not compared, since the change adds, removes or reorders no layer.

Research link: Layer 1's Kato–Rosenblum and Pearson theorems are the trace-class scattering results of Kato (1957), Rosenblum (1957) and Pearson (1978); 3.10–3.11 give the essential spectrum `[1/4, ∞)` of cusped surfaces (Lax–Phillips 1980), the setting of the spectral-gap results of Hide–Magee (2023). Rests on the README Summary and its sources.

## Not verifiable

- none

## Source issues

- **Gap** in teschl at Theorem 4.10, p. 119: the min–max theorem is stated for every self-adjoint operator; it should assume the operator bounded below (for the diagonal operator with entries `−n` there is no lowest eigenvalue); affects a stated result.
- **Misprint** in teschl at §4.4, p. 118: the text sends the reader to Section 6.2 for the essential spectrum; it should be Section 6.4 (p. 145, (6.27)–(6.28)); affects nothing.

## For the human reviewers

- none
