# FIX-RT-EntropyProfilesAndGaussianModelsPartII~1

Repair of red-team round 1 (passes a and b). Three findings, all applied. Every small correction and format note of both passes was applied as well; none is disputed. Overlapping items share one section.

## RT-EntropyProfilesAndGaussianModelsPartII~1a/F01 (P2) — applied

Route of 9.4: "8.3 with F_ϱ(x) = F_m(L^K_ϱ x)" and the two bullets on one chain of F_m(F(π_K)) → maps F_n with F_n(zero) = const_0, built from graded images G_n, G′_n along chains of F_m(F(π_I)) and then F_m(F(π_(I′))). Their integrated ranks tend to J (the analytic lemma), and 8.3 applies with Q′ = filtrations on I or on I′.

Evidence: AAC26, SRI/InfiniteExistsNotMemFinset.lean (worker extraction lines 27–40, 46–58), SRI/GaussianSeedModelTop.lean lines 123–126 and 158–200, SRI/StepsClosed.lean lines 120–192, SRI/AtTopGe.lean line 62 and SRI/CardBound2.lean lines 93–118. The refuting instance holds: F_m(L^K_n zero) = n·F_m(F(π_K)) has step rank 1/2 at level 0, while (F zero)_0 = W has rank 1. The source line of 9.4 now also names SRI/GaussianSeedModelTop.lean and SRI/AtTopGe.lean, both already cited in 9.2.

Same pattern elsewhere: every other use of 8.3 (10.3, through 8.4 in 8.5 and 11.5) has F_i(zero) = const_0 (F_P(T_W zero) = F_P(zero), the label const_0 = F x_(a₀)). That refuting instance is now a negative-control Check of 9.4. The *Needs:* line of 9.4 adds 9.2 and base 4.3–4.5, 9.4 and 9.5, and the Layer 9 Dependencies paragraph follows.

## RT-EntropyProfilesAndGaussianModelsPartII~1a/F02, RT-EntropyProfilesAndGaussianModelsPartII~1b/F01 (P2) — applied

Second Check of 11.3: "a proportion 1/(v_2((i!)^i) + 1) ≤ 1/(i + 1)" → "…, which is at most 1/(i + 1) for i ≥ 2 (11.2(d)). At i = 1, D_1 = {1} and every piece is unmatched." Values: i = 1: 1 against 1/2; i = 2: 1/3 ≤ 1/3; i = 3: 1/4 ≤ 1/4.

## RT-EntropyProfilesAndGaussianModelsPartII~1a/C01, RT-EntropyProfilesAndGaussianModelsPartII~1b/C01 (small correction) — applied

Conventions ("Formal statements") and the module docstring of `Suggested.lean`: added that `generatedFamily`, `IsRankDense`, `IsRankPreservingAction`, `SubspaceWord` and `SubspaceWord.wordValue` formalise notions the suppliers state in prose only (ContinuousRankLatticesAndFiltrations 9.4, 12.5, 12.1; RealisationOfMatrixRankFunctionals 2.1), so they have no companion definition. No declaration changed.

## RT-EntropyProfilesAndGaussianModelsPartII~1a/C02 (small correction) — applied

Route of 6.3: "hence with sums and column spans" → "Hence they commute with sums A + B = [1 1](A ⊕ B) and with the truncated column spans v[U_N∘l] + O_φ^ρ = [v 1](⊕_i G(l_i, φ) ⊕ O_φ^ρ), since [v 1] has a right inverse." G(l_i, φ) replaces U_N(l_i), which need not be a lattice.

## RT-EntropyProfilesAndGaussianModelsPartII~1a/C03 (small correction) — applied

Scope, "Central limit theorems": added that `TauCeti.tendstoInDistribution_sum_smul_of_tendsto_vecMulVec` (`TauCeti/Probability/CentralLimitTheorem/Multivariate.lean`, line 263 at the pin) has real summands of one law and vector weights. For E = ℝ it is 1.2(a), but it gives neither (a) for vector-valued summands nor (b). Read at the pin.

## RT-EntropyProfilesAndGaussianModelsPartII~1a/N01, RT-EntropyProfilesAndGaussianModelsPartII~1b/N01 (format note) — applied

Exact supplier contracts: added "4.1: finite measures on ℝ² are determined by their quadrant masses; used in 4.3" under ContinuousRankLatticesAndFiltrations. Under LatticeSystemsWithRealScalingAndPlaces, "least closed upper bounds" → "greatest closed lower bounds of decreasing families" (5.1(a), as 7.2 step 3 uses).

## RT-EntropyProfilesAndGaussianModelsPartII~1a/N02 (format note) — applied

Second Check of 9.2: "L^I_ϱ zero = D_ϱ F(π_I), … for every ϱ" → "L^I_ϱ zero = D_ϱ F(π_I) for ϱ > 0 and L^I_0 zero = zero, … for every ϱ ≥ 0". At ϱ = 0 the value max(ϑ, 0) is base 9.3, Checks.

## RT-EntropyProfilesAndGaussianModelsPartII~1a/N03, RT-EntropyProfilesAndGaussianModelsPartII~1b/C02 (small correction) — applied

Sources paragraph: added that the labels (move), (normal), (add), (prod), (chain), (scale), (lift), (dist lift) and (power) are field names of the source's structures. Also added that the field name strict comes with the definition restated from ContinuousRankLatticesAndFiltrations. Checked in GM/BinaryGaussianModel.lean lines 58–65, GM/GaussianGeometry.lean lines 34–42 and SRI/RepresentedGaussianModel.lean lines 27–30.

## RT-EntropyProfilesAndGaussianModelsPartII~1b/C03 (small correction) — applied

4.3(c), (move): added that d controls the steps only on average over the level. The steps still converge at every level: F∞(x), x ≠ zero, has the atomless law of ‖x‖Z, so monotonicity in the level gives every level; pull_k zero = zero. (prod) now says "at every level … as in (move)".

## RT-EntropyProfilesAndGaussianModelsPartII~1b/C04 (small correction) — applied

Check of 9.4: "For x′ = zero … lie in every closed class" → "*An empty set.* For I′ = ∅ … W and 0 generate the least closed class (base 7.1, Checks), whose members are the V ⊗ W, and rank(S ⊠ (V ⊗ W)) = rank(S)·dim V at mass 1."

## RT-EntropyProfilesAndGaussianModelsPartII~1b/C05 (small correction) — applied

Check of 6.3: "K = E = ℚ, viewed over ℤ" → "R = E = ℚ, read over ℤ by restriction of scalars (4.5 there)". The *Needs:* line of 6.3 and the Dependencies paragraph add "4.5, 6.1, used by the Check only", and the contracts line reads "4.5, 6.1: restriction of scalars and the closed system …".

## RT-EntropyProfilesAndGaussianModelsPartII~1b/N02 (format note) — applied

Conventions ("Formal statements"): the "such as" sentence now names all 38 restated declarations with their supplier sections, from `relRank` to `columnScaled`. A grep confirms that every one of the 85 declarations of `Suggested.lean` now appears backticked in the README.

## RT-EntropyProfilesAndGaussianModelsPartII~1b/N03 (format note) — applied

Added a Check to 8.4, "*The zero pattern is needed*", for A = {a₀}, x_(a₀) = zero and x′_(a₀) = y ≠ zero. With one chain of labels, J(s′) = E J(s with shifts β + t) = J(s) + card(ρ)·m(F y) = J(s). Yet rank((F y)_0) = 1/2 against 1. The *Needs:* line adds base 9.4 (Check only).

## Checks run

- **Elaboration.** `lake env lean packages/EntropyProfilesAndGaussianModelsPartII/Suggested.lean`, run from the content checkout: no errors, 9 warnings `declaration uses 'sorry'` (the 9 theorems). Only the module docstring changed.
- **Signatures.** A scratch copy with `#check @<name>` for all 85 declarations elaborated without error. All 85 elaborated types are identical, after whitespace normalisation, to those recorded in the job's signature file. No binder was lost, and none changed.
- **Dependency check** (the brief's command): `depcheck: 39 roadmaps, 132 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line. The unedited README gives the same 132 edges today; the reviews' 133 was measured against an earlier state.
- **Scratch gate** (README, Suggested.lean and metadata.toml in a scratch repository, `gate . EntropyProfilesAndGaussianModelsPartII --base HEAD~1`): `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`.
- **Citations** (`roadmaps resolve`): no cross-roadmap citation and no Lean name found nowhere.
- No gate failures were listed for this round.

## New or changed supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3 (Check) | LatticeSystemsWithRealScalingAndPlaces 4.5 | yes | yes | restriction of scalars; its own Check reads the 6.1 system with R = E = ℚ over ℤ |
| 6.3 (Check) | LatticeSystemsWithRealScalingAndPlaces 6.1 | yes | yes | closed system of real filtrations of a module of finite length |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 10.1 | yes | yes | e commutes with A ↦ tA for right-invertible t, A ∩ t⁻¹B, ⊕ |
| 8.4 (Check) | EntropyProfilesAndGaussianModels 9.4 | yes | yes | raise adds card(ρ)·c |
| 9.4 | EntropyProfilesAndGaussianModels 4.3, 4.4, 4.5 | yes | yes | filtrations on larger sets, the only filtration on ∅; lifts eventually nonnegative; sum law of lifts |
| 9.4 | EntropyProfilesAndGaussianModels 7.1, 7.4 | yes | yes | least closed class (7.1, Checks); graded systems along a chain give independent classes |
| 9.4 | EntropyProfilesAndGaussianModels 9.4, 9.5 | yes | yes | Lipschitz bound; decrease clause with m(T) = 0 and independence |
| 9.4 | EntropyProfilesAndGaussianModels 10.3 | yes | yes | F(zero) = const_0, μ of F(F(π_I)) is the law of H(I)^(1/2)Z |
| 9.4 | ContinuousRankLatticesAndFiltrations 12.4, 13.3 | yes | yes | lax morphisms and graded systems; independence |
| 4.3 (contracts) | ContinuousRankLatticesAndFiltrations 4.1 | yes | yes | bivariate survival functions determine finite measures |

The base was read at its board submission (`aa92b37f4`). LatticeSystemsWithRealScalingAndPlaces and ContinuousRankLatticesAndFiltrations were read at their open heads.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.4, maps F_n | word (zero, 0); I′ = ∅; n → ∞ | rank 1 at F_n(zero) = const_0 and at F; fresh coordinate makes I′ nonempty; error 2(card κ + card ρ)/(n + 1) → 0 | consistent with 8.3's hypotheses | route rewritten |
| 9.4, integrated ranks | s = Id((x), (β)), x on I | J(s) = β (diag); icr_(F_n)(s) within 2/(n + 1) + 2/(n + 1) of the seed value β | consistent | none |
| 9.4, analytic lemma | μ_z atomless, ϱ → ∞ | μ_z([g − 2ξ/ϱ, g + 2ξ/ϱ)) → μ_z({g}) = 0 | true | none |
| 9.4 Check, empty set | V = 0, V = ℚ^κ, κ = 1 and S = W | 0 = 0; card(κ)·rank S; mass = mass² = 1 | true | Check rewritten |
| 9.4 Check, lifted maps | K one coordinate of size 2, n = 1; n = 0 | P((log 2)^(1/2)Z ≥ 0) = 1/2 against 1; n = 0 gives const_0, excluded | true | Check added |
| 11.3 Check | i = 1, 2, 3, 4 | 1 against 1/2 (no claim now); 1/3 ≤ 1/3; v_2(216) = 3: 1/4 ≤ 1/4; v_2(24⁴) = 12: 1/13 ≤ 1/5 | true for i ≥ 2 | restricted |
| 6.3 route, truncated spans | κ empty; v = (2), ρ = 1 | O_φ^ρ on both sides; [2 1](G ⊕ O_φ) = 2U + 2O_φ + O_φ = 2U + O_φ, right inverse (0, 1)ᵀ | true | rewritten |
| 6.3 Check | v = (1), φ = 0, x = −1 and x = 2 | ind 0 = r_0 = 0; ind 2 = r_0 = ∫_(−2)^0 dt = 2 | true | wording |
| 4.3 (move), every level | x = zero; continuity level a of F∞(x) | pull_k zero = zero; rd(y_(k,a), y_a) ≤ averaged errors + rank y_b − rank y_c for b < a < c | true | sentence added |
| 8.4 Check, zero pattern | v = (1), β = 0; v = (1 1), β = (0, ϑ) | 0 = m(F y) = 0; max(0, ϑ) = m(F y) + max(0, ϑ); ranks at level 0: 1/2 against 1 | hypothesis needed | Check added |
| 9.2 Check | ϱ = 0; ϱ = 1 | L^I_0 zero = zero, value max(ϑ, 0); m(F_m(F(π_I))) = 0 gives max(ϑ, 0) | true | restricted to ϱ > 0 |
| CLT boundary sentence | κ = Fin 1; E = ℝ²; (b) | Σ w_c² = 1 gives N(0, Var μ) = 1.2(a) on ℝ; vector summands not covered; convergence in distribution only | true | added |
| Contracts lines | CRLF 4.1; LSRSP 5.1(a), 4.5 | each read at its open head | true | added or corrected |

## Notes for the maintainer

- No Lean statement and no README target statement changed. No name that another roadmap cites changed, and no supplier addition changed: `additions.json`, `design/plan.json` and `sources.toml` are untouched.
- The planned addition `closed-system-realisation` stays as 6.4 of this roadmap. RealisationOfMatrixRankFunctionalsPartII, where it belongs, is neither on main nor an open pull request.
- Ownership: no new construction was introduced. The repaired route of 9.4 uses only sections already cited.
- No text of the reviews asked for anything outside this package.
