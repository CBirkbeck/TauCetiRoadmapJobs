# Review of SchrodingerOperatorsAndSpectralTypes (pull request #5316 at 9824995)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 47 changed lines since `d0f41ab`. Accepted: each of the three new citations (UO-A09 in the last law of 1.1, UO-D08 in 2.1, UO-C06 in 3.10) resolves to a unit this pull request adds to UnboundedOperators. Each unit states what the citing section uses, with hypotheses that cover the use. The Weyl-criterion locator (Teschl, Lemma 6.17, p. 145) matches the source. No layer, item or Lean declaration of the README on `main` is lost, and the dependency check and the elaboration are clean. There are three small corrections, all on text the change does not touch, and one format note, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: 1.6 still cites only UO-D06 for the form-domain clause of the min–max principle, which needs the form-core density that this change now cites from UO-D08 in 2.1

A reader who follows the Needs line of 1.6 (line 453) finds no item that makes `dom A` dense in the form domain. That is the same gap this change repairs in 2.1. The sentence at line 411 says the min–max values are unchanged when `dom A` is replaced "by the form domain `dom (A − γ)^{1/2}` with the form of UO-D06". UnboundedOperators §4.7 (UO-D06) states the representation theorem and the square-root identification. It mentions the density only inside the route of its Friedrichs extremality clause. The new UO-D08 (§4.10) states it as its first item. Would add UO-D08 at line 411 and to the Needs line of 1.6, in a separate pull request.

## C02 — Untouched text: the pinned Tau Ceti proves Layer 2's statements, which name no declaration, and `katoRellich_lowerBound_hasCore` restates 2.3 with `sorry` although it follows directly from two library lemmas

An implementer who reads 2.1–2.3 is asked to prove what the library already proves. In TauCeti/Analysis/InnerProductSpace/LinearPMap/Spectral/Bottom.lean:
- 2.1's variational characterisation over a core and over `dom A`, and `λ₀(A) ∈ σ(A)`, are `IsSelfAdjoint.isGLB_spectralBottom_of_hasCore`, `IsSelfAdjoint.spectralBottom_eq_sInf` and `IsSelfAdjoint.isLeast_spectralBottom`.
- Its shift and unitary bullets are `IsSelfAdjoint.spectralBottom_perturb_ofReal_smul_one` and `LinearPMap.spectralBottom_conj`.
- 2.2's bounds are `IsSelfAdjoint.spectralBottom_add_le_spectralBottom_perturb_bounded` and `IsSelfAdjoint.spectralBottom_perturb_bounded_le`.

2.2's core clause is `IsSelfAdjoint.hasCore_perturb_bounded`, and 2.3's core clause is `IsSelfAdjoint.hasCore_add_of_isRelativelyBounded` (both in TauCeti/Analysis/InnerProductSpace/LinearPMap/KatoRellich.lean). 2.3's lower bound is `IsSelfAdjoint.mul_norm_sq_le_re_inner_add_of_isRelativelyBounded` (TauCeti/Analysis/InnerProductSpace/LinearPMap/ProjValMeasure/Perturbation.lean). `katoRellich_lowerBound_hasCore` elaborates with no `sorry` when its proof pairs the last two lemmas, using the symmetry `inner_re_symm` of the real part. Only 2.1's form-domain clause is not in the library. Would add an `*In Tau Ceti:*` line naming these under each of 2.1–2.3, keeping the statements. Then either drop the restatement from `Suggested.lean` together with the sentence at README line 800, or mark it as a check against those declarations.

## C03 — Untouched text: the module docstring of `Suggested.lean` says that the spectral measure of a self-adjoint operator "is not a declaration at the pins", but the pinned Tau Ceti declares it

This sentence (line 27) misleads a reader about why the file works through the predicate `IsSpectralMeasureOf`. Tau Ceti has `LinearPMap.spectralPVM A hA : TauCeti.ProjValMeasure ℝ H` (TauCeti/Analysis/InnerProductSpace/LinearPMap/ProjValMeasure/Basic.lean). `IsSelfAdjoint.eq_spectralPVM_iff` characterises it by the resolvent formula on the upper half-plane. Would replace the sentence with one saying that `P_A` is Tau Ceti's `LinearPMap.spectralPVM`, and that the statements reach it through the equivalent predicate `IsSpectralMeasureOf`.

## N01 — Locators of the form "teschl line 6277–6281" point into a text extraction that readers do not have

The README has 65 such locators, two of them in passages this change rewrites: 3.10, line 1304, and the UO-C06 contract, line 2006. Each already gives the theorem and the printed page, so the "line N" part can be dropped.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1, bare PVM law via UO-A09 | `δ₂` on `ℂ`, `z = i` | `A_P = 2`; `(i−2)⁻¹ = (−2−i)/5`; `(i−2)(−2−i) = 5`; `⟪1,R_i1⟫ = ∫(i−s)⁻¹dδ₂` | holds | none |
| 1.1, domain inclusion | coordinate PVM on `L²(ℝ)`, `f = (1+\|s\|)⁻¹` | `‖f‖² = 2`; `s²(1+\|s\|)⁻² → 1`, so `f ∉ dom`; `\|s/(i−s)\| ≤ 1`, so `R_i f ∈ dom` | holds | none |
| 1.1, degenerate case | zero Hilbert space; real `z` | both sides `0`; real `z` excluded by `Im z ≠ 0` | holds | none |
| UO-A09 bound `\|s/(z−s)\| ≤ 1+\|z\|/\|Im z\|` | `z=i,s=1`; `z=1+i,s=1`; `s→∞` | `0.707 ≤ 2`; `1 ≤ 2.414`; limit `1 ≤ 2` | holds | none |
| 2.1, form-domain infimum via UO-D08 at `K = H` | `diag(1,2,3,…)` on `ℓ²`, `V = {Σn\|u_n\|²<∞}` | `inf` over `dom A` is `1` (at `e₁`); `w = n^{−3/2} ∈ V∖dom A`, quotient `(π²/6)/ζ(3) ≈ 1.37 ≥ 1` | equal infima `1` | none |
| 2.1, same, Dirichlet `(0,1)` | `x(1−x) ∈ dom`; tent `∈ H¹₀∖dom` | quotients `(1/3)/(1/30) = 10`, `1/(1/12) = 12`, both `≥ π² ≈ 9.87` | holds | none |
| 2.1, wrong form (negative control) | Neumann form on `H¹(0,1)` with Dirichlet `A` | constant `1` gives `0 < π²` | excluded: UO-D08 needs `A` represented by `q` | none |
| 3.10, Weyl sequence via UO-C06 | `ψ ∈ C_c^∞(1,2)`, `u_n = y^{1/2+it}ψ((log y−n)/n)` | `‖u_n‖² = wn‖ψ‖²`; residual ratio `≤ (2\|t\|‖ψ′‖/n+‖ψ″‖/n²)/‖ψ‖ → 0` | holds | none |
| 3.10, orthonormality | `v_j = u_{2^j}/‖·‖` | supports `log y ∈ (2^{j+1}, 3·2^j)`; `3·2^j < 2^{j+2}` | disjoint | none |
| 3.10 computation | `Δ = −y²(∂_x²+∂_y²)` on `y^{1/2}g(log y)` | `y^{1/2}(g/4 − g″)`; `Δy^s = s(1−s)y^s`, `s(1−s) = 1/4+t²` | holds | none |
| UO-C06 contract, both directions | `diag(1/n)`: `λ=0`, `λ=1/m`, `λ=i` | `e_n` give `0 ∈ σ_ess`; `ε<1/(m(m+1))` window rank `1`; `‖(A−i)u‖² ≥ 1` | holds | none |
| UO-C06, weak-null clause | `A = 0` on `ℂ`, `u_n = 1` | residual `0`, `⟨1,u_n⟩ = 1`, `0 ∉ σ_ess` | needed, stated | none |
| UO-D08 contract | `ℓ²` model above; `K = H ≠ 0` | truncations of `w` converge in `V` (tail `Σ_{n>N}n^{−2} → 0`) | holds | none |
| teschl Lemma 6.17, p. 145 | read at the source | iff with weak-null unit sequence; "moreover" orthonormal choice | matches 3.10 and the contract | none |
| teschl Theorem 3.7, p. 96 | read at the source | uniqueness of `P_A` with `A = ∫λ dP_A` | supports `P_{A_P} = P` | none |
| teschl Theorem 4.10, p. 119 | read at the source, `n = 1` | `E₁ = inf σ(A)`; the remark right after allows `Q(A)` | supports 2.1 (source gap below) | none |
| `diag_spectralType_components` | `δ₀ ⊕ Leb\|[0,1]`, `f = (1,1)` | ac part `Leb\|[0,1]`, pp part `δ₀` = restriction to atom `{0}` | holds | none |
| `perfect_acSpectrum_and_mem_iff` | `M_x` on `L²[0,1]`; `diag(1/n)` | `σ_ac = [0,1]`, mass `2ε` near `1/2`; `σ_ac = ∅` | holds | none |
| `Icc_subset_acSpectrum_iff` | `M_x` on `L²[0,1]`, `[0,1]`; Cantor multiplier | both sides true; both false (no ac mass) | holds | none |
| `minMax_principle` | `diag(1,3,5)`, `c = 4` | `μ = 1,3,5,⊤`; count `2 = dim span(e₁,e₂)` | holds | none |
| `pearson_tendsto` | `J = id`, `C = 0`, `H₂ = H₁` | `U₂(t)U₁(−t)x = x` | converges | none |
| `katoRosenblum` | `V = 0` | limit `x`, `σ_ac` equal | holds | none |
| `katoRellich_lowerBound_hasCore` | `A=2`, `V=1` on `ℂ`, `a=1,b=0,γ=2` | bound `2−max(1,1) = 1 ≤ 3`; closes from Tau Ceti (C02) | holds | C02 |
| `gaffney_isSelfAdjoint_closure` | `X = ℝ`; `X = (0,1)` | `C_c^∞` core of `−d²/dx²`; incomplete, excluded by `CompleteSpace` | holds | none |
| `exists_mem_domain_closure_eq_zero_iff` | `S¹`; `ℝ` | kernel = constants; kernel `0` (constants not `L²`) | holds | none |
| `laplacian_add_potential_isSelfAdjoint_closure` | `V ≡ c` | closure `Δ_X + c ≥ c = ess inf V` | holds | none |
| `Ici_quarter_subset_essentialSpectrum` | `⟨z ↦ z+1⟩\ℍ`, `y > 1`, `w = a = 1` | rows for 3.10 above | holds | none |
| `essentialSpectrum_eq_Ici_quarter` | thrice-punctured sphere `Γ(2)\ℍ` (three cusps) | `σ_ess = [1/4, ∞)` (Lax–Phillips) | holds | none |
| `schrodinger_isSelfAdjoint_closure` | `V = 0`; `V = 1` | `σ_ess = [0,∞)`; decay fails, `σ_ess = [1,∞)` | holds; decay hypothesis needed | none |
| 1.6 form-domain clause (C01) | Dirichlet `(0,1)`, `n = 1` | `μ₁ = π²` over `dom A` and over `H¹₀` | needs form-core density | C01 |
| Suggested docstring (C03) | Tau Ceti at the pin | `LinearPMap.spectralPVM` and `IsSelfAdjoint.eq_spectralPVM_iff` exist | sentence out of date | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 (last law, Needs) | UnboundedOperators UO-A09 (§1.9) | yes | yes: (i)–(iii), `P_{id[P]} = P` for every normalized `P` on `ℝ` | added by this pull request |
| 1.1 | UnboundedOperators UO-A01–UO-A02 | yes | yes: `id[P]`, self-adjoint for real symbols | unchanged |
| 1.1 | SelfAdjointSpectralTheory SA-B44–SA-B45, SA-C25–SA-C28, SA-D18, SA-E01, SA-E05, SA-E44 | yes | yes: integral, matrix elements, conjugation, resolvent formula, uniqueness | unchanged |
| 2.1 (route, Needs) | UnboundedOperators UO-D08 (§4.10) | yes | yes: form core, then equal infima at `K = H ≠ 0` | added by this pull request |
| 2.1 | UnboundedOperators UO-D06 (§4.7) | yes | yes: closed form; Friedrichs `A_F = A` for self-adjoint `A` | unchanged |
| 2.1 | UnboundedOperators UO-C01; SelfAdjointSpectralTheory SA-C39, SA-D12, SA-D18, SA-D22, SA-E08, SA-E11, SA-E13 | yes | yes | unchanged |
| Layer 2 Dependencies | UnboundedOperators UO-C01, UO-D06, UO-D08 | yes | yes | UO-D08 added |
| 3.10 (route, Needs) | UnboundedOperators UO-C06 (§3.6) | yes | yes: orthonormal `u_n ∈ dom A` with `‖λu_n−Au_n‖ → 0` gives `λ ∈ essentialSpectrum A` | added by this pull request |
| 3.10 | UnboundedOperators UO-C02 (§3.2) | yes | yes: the `essentialSpectrum` object | unchanged |
| Layer 3 Dependencies | UnboundedOperators UO-C02, UO-C06, UO-D06 | yes | yes | UO-C06 added |
| Supplier contracts | UO-C06, UO-A09, UO-D08 entries | yes | yes: each entry matches its unit; UO-C06 is narrowed to real `λ` | replaces two gap contracts |

- Source locators checked against the text: 3 (teschl Theorem 3.7, p. 96, line 3983; Theorem 4.10 and the remark after it, p. 119, lines 5044–5054; Lemma 6.17, p. 145, lines 6277–6281), printed pages read from the running heads.
- Library declarations opened at the pin: Tau Ceti `TauCeti.ProjValMeasure` (Analysis/InnerProductSpace/ProjValMeasure/Basic.lean), `LinearPMap.spectralPVM`, `IsSelfAdjoint.eq_spectralPVM_iff`, `IsSelfAdjoint.spectralIntegral_ofReal_spectralPVM`, the eleven Layer 2 declarations of C02, `IsFormalAdjoint.norm_smul_sub_sq`, `range_formSolutionOperator_shiftedForm`, `denseRange_formSolutionMap`, `mul_norm_sq_le_re_inner_closedFormOperator`. A search found no Tau Ceti statement of `P_{id[P]} = P` or of Weyl's criterion for partial operators.
- Cross-roadmap citations resolved: 3 new UnboundedOperators ids at this head, 5 unchanged UnboundedOperators ids and 16 SelfAdjointSpectralTheory ids on `main`. A search of `main` and the open heads finds the new ids only in this pull request. #4172, #4355 and #4628 keep `main`'s text of this folder, and their hunks (lines 894–2049) do not overlap this change.
- The README at `d0f41ab` was compared with the head: no heading, layer, item or Check removed or renumbered. Lean declarations: none removed, added or changed; `Suggested.lean` is unchanged since the merge base.
- Automatic checks: all passed; the one note (bare `import Mathlib`) is about form and is not raised. Dependency check: `depcheck: 28 roadmaps, 129 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else. `#check @name` for all 20 declarations shows every binder in the declaration's own signature, with none lost.
- One-tactic probe: `katoRellich_lowerBound_hasCore` closes from two Tau Ceti lemmas (C02). The other headlines are deep statements with no single library match.
- Downstream use: `Ici_quarter_subset_essentialSpectrum`, 6 clauses: complete Riemannian `M` → Mathlib and Tau Ceti instances; initial operator → `complexLaplacian` (Tau Ceti `laplaceBeltrami`); self-adjoint closure → 3.6; cusp chart → `IsStandardCuspEnd` (Tau Ceti `IsLocalRiemannianIsometry`, `UpperHalfSpace`); `essentialSpectrum` → UO-C02's formula; Weyl direction → UO-C06.

Overlap check: read UnboundedOperators (on `main` and at #4172, #4355 and #4628), SelfAdjointSpectralTheory and VariationalMethods. The resolvent and spectral measure of `id[P]` (UO-A09), Weyl's criterion (UO-C06), and form cores with equal Rayleigh infima (UO-D08) are owned by UnboundedOperators, which says so in each unit; they are cited here, and this roadmap's Scope section agrees. `P_A`, the resolvent formula and the form-bound equivalence are owned by SelfAdjointSpectralTheory and cited. The compact-pair min–max is owned by VariationalMethods and is distinct from 1.6, whose index shift a Check records. Ownership against the 30 sibling checkouts: none share these objects.

Source independence: changed passages only. 6 passages were compared with 1 source: the 1.1 law, the 2.1 route, the 3.10 sentence and the three new contract paragraphs, against teschl Theorem 3.7, Theorem 4.10 with its remark, and Lemma 6.17. At most 3 consecutive words are shared ("be chosen orthonormal"), as the statement forces. The largest share is teschl, with 41 of 120 source-key mentions. Contents were not compared, since the change adds, removes or reorders no layer.

Research link: Layer 1's Kato–Rosenblum and Pearson theorems are the trace-class scattering results of Kato (1957), Rosenblum (1957) and Pearson (1978). 3.10–3.11 give the essential spectrum `[1/4, ∞)` of cusped surfaces (Lax–Phillips 1980), the setting of the spectral-gap results of Hide–Magee (2023). This rests on the README Summary and hm23 §1.

## Not verifiable

- none

## Source issues

- **Gap** in teschl at Theorem 4.10, p. 119: the min–max theorem is stated for every self-adjoint operator, but it needs the operator to be bounded below (for `−diag(n)` on `ℓ²` there is no lowest eigenvalue and every min–max value is `−∞`); affects a stated result.
- **Misprint** in teschl at §4.3, pp. 117–118: the text twice refers the reader to Section 6.2 for the essential spectrum; it should be Section 6.4 (p. 145, (6.27)–(6.28)); affects nothing.

## For the human reviewers

- none
