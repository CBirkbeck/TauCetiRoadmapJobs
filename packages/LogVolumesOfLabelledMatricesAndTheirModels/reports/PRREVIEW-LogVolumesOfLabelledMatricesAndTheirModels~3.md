# Review of LogVolumesOfLabelledMatricesAndTheirModels (pull request #7653 at fe3a7a7)
**Verdict:** accepted

**Summary.** Accepted: the full review found no false, unsupported or unowned statement. Every statement of the eight layers was recomputed on degenerate and small instances, the sampled source locators and all supplier sections were read, and `Suggested.lean` elaborates with `sorry` as its only warning. There are four small corrections and one format note, none blocking. The scope rests on a maintainers' decision, and one licence fact is left for the human reviewers.

## C01 — The Conventions say "Paths are increasing", but the paths they cite are arbitrary maps ℝ → partitions

A reader takes monotonicity to be part of the notion of a path, and then cannot tell on what the symmetries of 3.4 act. The bullet **Paths** of the Conventions (line 33) says that paths "are those of EntropyProfilesAndGaussianModels" and then "Paths are increasing: their levels become coarser as the level t grows, from ⊥ to ⊤". EntropyProfilesAndGaussianModels §4.1 defines a path as any map x : ℝ → partitions; being increasing is condition (i) of a filtration, and reaching ⊥ and ⊤ conditions (iv) and (v). The statements "for every path x" of 3.3(b), 3.3(d), 3.4(a) and 3.5(a) hold for arbitrary maps (I checked each levelwise), and `Alphabet.Splitting.symmetries` is a submonoid of the maps of all functions ℝ → `Setoid`, as the Formal statements bullet says.

No stated result changes. The smallest repair is to say it of the right class: "Filtrations, and so coefficient paths (3.1(a)), are increasing: …".

## C02 — The Scope section does not name EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1, which states the order at the primes with another weight

A reader who knows that roadmap, on main, meets a second normalisation of the same prime-by-prime quantity with no dictionary. Its §2.1 takes ord_𝔭 to be Tau Ceti's `Valuation.ord` of the 𝔭-adic valuation, as 5.3 does, and states |x|_𝔭 = exp(−ord_𝔭(x)·step_𝔭) with step_𝔭 = (log p)/e(𝔭 | p) for the absolute value extending that of ℚ_p. The weight of 5.3 is w_𝔭 = n_v·step_𝔭: n_v = e·f/d and N𝔭 = p^f give (e·f/d)·(log p)/e = log N𝔭/d. At 𝔭 = (1 + i) of ℚ(i) both are (log 2)/2, as n_v = 1. So the first clause of the dictionary 5.4(a) is that formula multiplied by n_v.

No object has two owners: the order is the library's in both, and step and weight are different numbers. One line under "Neighbours" in the Scope section (lines 872–877) would settle it, for example: "EffectiveCountsOfNumberFieldsAndClassGroupTorsion (§2.1 there) states the order at the places with the step step_𝔭 = (log p)/e(𝔭 | p); the weight here is w_𝔭 = n_v·step_𝔭."

## C03 — "PrimePowerFiltrationSystems works with uniform variables" speaks of a roadmap that has no text on main or in an open pull request

A reader who looks for that roadmap finds nothing to check the sentence against. The second bullet of Downstream consumers (line 848) is in the present tense. No folder of that name is on main, and no open pull request adds one; the other roadmaps that name it (EntropyProfilesAndGaussianModels, Downstream consumers, for one) write "is planned to use". The same holds for "PrimePowerFiltrationSystems needs uniform variables on the mixed alphabet" in the description's summary block.

Would "PrimePowerFiltrationSystems is planned to work with uniform variables on the mixed alphabet; …" do?

## C04 — The Summary does not open with what the roadmap serves

This roadmap is the first of two parts, and its opening two sentences name only what it builds. What it is for stands in the last sentence of the Summary's last paragraph (line 12) and in Downstream consumers: LogVolumesOfLabelledMatricesAndTheirModelsPartII, which builds the lattice system at a place of a convex log volume on the realisation of Layer 8 and, from it, the steps of labels. The files name no result beyond that Part (the Scope section says that Gaussian and adelic models are stated by no roadmap), so that is the end the opening can state.

A clause in the first or second sentence would do, for example "…, on which LogVolumesOfLabelledMatricesAndTheirModelsPartII builds the lattice system at a place of a convex log volume and the steps of its labels".

## N01 — The *Needs:* line of 3.1 omits EntropyProfilesAndGaussianModels §4.4

3.1(a) concludes that every coefficient path g·x_ξ is a finitely supported filtration; that renamings preserve finite support is §4.4 there, which the line (line 321) does not list. The clause also follows from the listed §§2.1, 2.2(d) and 4.1, so nothing is unowned; naming §4.4 saves the rederivation.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.1 uniform variables | binary: ω(0) vs ω(0)·ω(1) on Ω_({0,1}); empty type | fibres 2, 2 against 3, 1; Ω nonempty so no variable into ∅ | (c) needs uniformity; Check true | none |
| 2.2 independence | (ω(0), ω(0)+ω(1)); (ω(0), ω(0)); 3-element type on binary | bijection of (ℤ/2)²; fibres 1, 0, 0, 1; 3 ∤ 2^n | true both ways | none |
| 2.3 moving and combining | (b) with fresh copy J of I; one coordinate of size 2; Z constant; N empty | g·(g·Z) = f∘(g·E) = Z; pair takes 2 of 4 values; g = 1 serves | true; fresh coordinates needed | none |
| 2.3(b) in Lean | N empty: Ω one point, γ = δ = `PUnit` | Block ∅ → PUnit × PUnit bijective, so Z independent of itself | statement holds | none |
| 2.4(b) | ℤ/12 with (Λ, Λ′) generated by (2,3), (4,6), (2,4), (6,6), (1,3), (0,4) | #A/(Λ∩Λ′) = image of ψ = #υ·#A/Λ′: 6, 12, 4, 6, 3, 12 | ψ bijective each time | none |
| 2.5 copies | binary, τ_a(n) = 2n + a, X = ω(0) | X∘h_0 = ω(0), X∘h_1 = ω(1); swap of 0, 1 carries one to the other | true | none |
| 2.6 comparison (headline) | size-8 coordinate with h, h′ of the Check; null point; N empty | cells 1, 3, 1, 3 = n_a·m_b/8; ×8: 8, 24, 8, 24; law = dirac iff α one point | true; `Finite α` redundant but true | none |
| 3.1 coefficient paths | ξ = 1_n; 1_m − 1_n; c = 0 in meet formula; size-1 coordinate | ⊥/π_({n})/⊤; ⊥, π^({n}), π_({m}), ⊤ at −1, 0, 1; meet over all s = ⊥, empty meet = ⊤ | true; injectivity needs s(n) ≥ 2 | N01 |
| 3.2 variance | 1_n at size 2; (3/2)·1_m − 2·1_n, sizes 2, 3; coefficients 1, 1 | log 2; (9/4)·log 2 + 4·log 3 = 5.954; log 6 | equals ‖x_ξ‖² via quantiles ±1 on (0, log s(n)] | none |
| 3.3(c) rotation (Lean) | t > 0, t ≤ 0, c = (1, 0), c = (1, 1) | both sides: agree at τ_a(n) when t ≤ c_a·ξ_n; var ×(c_0² + c_1²) = 1; 2 for (1,1) | identity for all c ≥ 0, variance needs unit pair | none |
| 3.4 symmetries | copy_0∘copy_1 vs copy_1∘copy_0 on x_(1_n); rot_c(zero); N empty | x_(1_m), m = τ_0τ_1(n) ≠ τ_1τ_0(n); zero + zero = zero; one path | not commutative, not a group for N ≠ ∅ | C01 |
| 3.5 relabelling | C_e C_(e′) at t ≤ 0; binary exchange n ↦ n + 1 − 2(n mod 2); all y at once | agree off e(e′(N)) on both sides; 0 ↔ 1; x_(1_(2n)) fixed by k but ≠ x_(1_(2n+1)) | true; finiteness needed | none |
| 4.1 labels | (1) from (x, 0) to (x, 1) and back; 0·(x, β); zero ring | increasing, not increasing; (zero, 0); (1) = (0) | true | none |
| 4.2 frames, Check 2 | ω(0) against majority of three bits | cells 3, 1, 1, 3 of 8; a common frame forces 4, 0, 0, 4 or 2, 2, 2, 2 | no common frame | none |
| 4.3 exponential value | coin; family of the Check at t = 10⁻⁵ | e^β·√2; slope 1.5000629 (n of size 2) or 1.5000649 (size 3), limit 1.5 | true | none |
| 5.1 row masses | (12, −5); (1 + i, 1); (1/2) over ℚ | 17; √2 + 1; 1/2 < 1 | true; integrality needed | none |
| 5.3 weights and orders | ℚ at 2: 12, 3/4; ℚ(i) at (1 + i): 2 | ord 2, −2; w = (log 2)/2, ord 2 | sign as stated | C02 |
| 5.4 product inequality (headline) | 12 over ℚ; 1 + i; 1 + √2; 2/3; z = 0; dictionary at 1 + i | log 12 = log 12 = log 12; (log 2)/2 thrice; 0 = 0 < 0.881; log 2 > log(2/3); −(log 2)/2 and +(log 2)/2 | true; fails off 𝓞_K | none |
| 6.1 Check, Δ_ℓ and J₀ are log-volume functions | random integer matrices, ℓ = 2, 3 and no ℓ, two paths, real shifts | (V1) 117 surjective cases, (V2) 819, (V3) 4500: 0 violations | Check true | none |
| 6.1(b) zero ring | (V1) with v = l = θ = (1) = (0) | would give 1 ≤ 0 | no convex log volume | none |
| 6.2 raising (headline) | F(b) = max(b, 0), w = γ = 1; zero 1 × 1 matrix for J₀; no rows | F(−1 + 1) = 0 ≠ 1; J₀ = 0 for all β; both sides equal | true; both signs of t and surjectivity needed | none |
| 6.3 pair values and orders | Δ_ℓ((a 1)) for ℓ = 2, 3, 0 < abs(a) ≤ 40, e = −3..5; unit; a = 0 | = max(−ord_ℓ(a), −e) in all 1440 cases; Δ_2((1 1), (0, −1)) = 0 ≠ −1; −e | true | none |
| 6.4 homogeneity | Δ_ℓ((ℓ 1)) with shifts (0, −1), (0, −2); J₀ at var = 12 | −1 and −1 ≠ −2; difference 0 < e^(−5) | Checks true | none |
| 7.1 (B) for J₀, Δ_ℓ | J₀ attained on I | loss ≤ ord_ℓ(det v_I); Σ log ℓ·ord_ℓ ≤ log abs(det v_I) ≤ Σ_j log mass(v_j) | true | none |
| 7.2 product inequality from a family | a = 12, R = 2; a = 8, R = 1; R = −1 | J₀ = 0, Δ_2 = −2, Δ_3 = −1, sum log 12 < log 13; Δ_2 = −1 > −3; J₀ = 1 ≠ 0 | true; R ≥ 0 and R ≥ ord needed | none |
| 8.1 realisation (headline) | J₀: U(x, β) against U(zero, β); val U(zero, β) | d = 2β − β − β = 0; β unbounded below | true; no least subspace | none |
| 8.3 action (headline) | (c, φ)·((c′, φ′)·p); v = (1); d = −c | (c + c′, φφ′)·p; f((1), (φx, β + c)) = β + c; β − c fails | hypothesis of the supplier's §13.5 holds with d = c | none |
| Lean `vol_one` probe | f.vol (1 : Unit × Unit) of a raised label | elaborates to shift + c by the field and `simp` | (C1) usable as stated | none |

- Source locators: every declaration the README cites in the 20 cached LSABC26 files it names (about 190 names, sections 1.1–8.3) is declared there; statements and docstrings read for the 15 sampled sections (for example LSABC26 Independent.lean lines 47, 115, 249, 268, 282, 289, 296, 309; Copies.lean lines 1576–1608, 1750, 1986, 2008; LogVolume/Basic.lean lines 73, 81, 101, 120, 142; ProductFormula/Defs.lean lines 126–157; Realization.lean lines 62–78; Prime/Weight.lean lines 34, 89, 98).
- Library declarations: the Mathlib and Tau Ceti names of the supplier contracts that carry a file (about 75) are all found in those files at the pins; statements opened for `Valuation.ord`, `Valuation.ord_zero`, `Valuation.ord_pow`, `Valuation.ord_mul`, `Valuation.valuation_eq_exp_neg_ord`, `ConvexOn.eq_of_bddAbove`, `NumberField.abs_norm_le_pow`, `TauCeti.GlobalNumberFields.normAbs_inl`, `normAbs_inr`, `TauCeti.house_map`, `TauCeti.house_eq_numberField_house`, `NumberField.house_pow`, `house_nat_mul`, `one_le_house_of_isIntegral`, `Measure.infinitePi`, `infinitePi_map_restrict`. No pinned declaration states a target of this roadmap.
- Cross-roadmap citations (table below): all resolve, at the open heads of the four suppliers and on main for ArithmeticTensorPrices. The 16 definitions restated in `Suggested.lean` from the suppliers agree with the suppliers' own, token for token.
- Dependency check: `depcheck: 65 roadmaps, 232 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, the four suppliers not on main read at the heads of the pull requests that add them. No path outside the folder changes.
- Elaboration: `Suggested.lean` elaborates, nine `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `constructor <;> simp`) on a copy of the file: none of the nine theorems closes. `#check` of the elaborated types against the README: no binder lost.
- Headlines: counting and measure (2.6), product inequality (5.4(b)), raising (6.2(b)), realisation with action (8.1, 8.3) are all stated; the uniqueness clause of 8.3 is named in the module docstring as not statable, and the reason holds (the supplier's formula values need a least subspace of arity one, which Ĉ_f lacks).
- Downstream use: the realisation consumed by LogVolumesOfLabelledMatricesAndTheirModelsPartII, 8 clauses: convex log volume → 6.1; labels → 4.1; strict calculus complete in every arity → DimensionModulesAndDefinableSubspacesPartII §10.2; U(p) → 8.1; value formula → 8.1(b); monoid ℝ × S → 3.4, 4.1(a); exact maps → DimensionModulesAndDefinableSubspaces §7.3; Φ(c, φ)U(x, β) = U(φx, β + c) and the shift of values → 8.3(a), (b). In Lean: `ConvexLogVolumeFunction.exists_realisation`.
- Downstream use: uniform variables on the mixed alphabet, 3 clauses: mixed alphabet → EntropyProfilesAndGaussianModels §1.1; uniform by counting → 2.1; uniform law under the product measure → 2.6(a). In Lean: `Alphabet.isCountingUniform_iff`.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | EntropyProfilesAndGaussianModels §§1.1, 2.1, 2.2 | yes | yes | restriction splits; renamings; 2.2(a), (b) |
| 1.3 | EntropyProfilesAndGaussianModels §§1.1, 2.1, 2.2, 2.4 | yes | yes | 2.4(a), (b) give σ and r_σ |
| 2.1 | EntropyProfilesAndGaussianModels §§1.1, 2.2, 2.3 | yes | yes | 2.3: f′∘g = f for equal fibre counts |
| 2.2 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | |
| 2.3 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | |
| 2.6 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | Check uses §3.1, which defines H_I as said |
| 3.1 | EntropyProfilesAndGaussianModels §§1.2, 1.3, 2.1, 2.2, 4.1, 4.2, 4.5 | yes | yes | §4.4 also used (N01) |
| 3.2 | EntropyProfilesAndGaussianModels §§5.2, 5.4, 5.5 | yes | yes | quantiles 1 and −1; additivity on disjoint sets |
| 3.3 | EntropyProfilesAndGaussianModels §§4.2, 4.5, 4.7 | yes | yes | T_W asks for weights > 0, as 3.3(c) says |
| 3.4 | EntropyProfilesAndGaussianModels §§4.5, 4.7 | yes | yes | |
| 3.5 | EntropyProfilesAndGaussianModels §§2.4, 4.3, 4.5, 4.7 | yes | yes | |
| 4.1 | RealisationOfMatrixRankFunctionals §1.1 | yes | yes | columns' labelling first |
| 5.4 | ArithmeticTensorPrices §2.1 | yes (main) | yes | product formula and the integral inequality in log₂ |
| 6.1 | DimensionModulesAndDefinableSubspacesPartII §13.1 | yes | yes | (V1)–(V3), (c) |
| 6.2 | DimensionModulesAndDefinableSubspacesPartII §13.1 | yes | yes | (b) with θ = v |
| 6.3 | DimensionModulesAndDefinableSubspacesPartII §13.1; RealisationOfMatrixRankFunctionals §1.1 | yes | yes | (e) |
| 7.2 | DimensionModulesAndDefinableSubspacesPartII §13.1; RealisationOfMatrixRankFunctionals §1.1 | yes | yes | |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII §§10.2, 13.3, 13.4 | yes | yes | 13.4(a)–(d) |
| 8.1 | DimensionModulesAndDefinableSubspaces §§3.1, 3.2, 4.1 | yes | yes | 3.1(a), 4.1(c) |
| 8.3 | DimensionModulesAndDefinableSubspacesPartII §13.5 | yes | yes | no condition relating action and preorder is asked |
| 8.3 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | |

Overlap check: read LogVolumesOfLabelledMatricesAndTheirModelsPartII, DimensionModulesAndDefinableSubspacesPartII, DimensionModulesAndDefinableSubspaces, LatticeSystemsAtAPlaceAndIntegralStructures, EntropyProfilesAndGaussianModels (open) and EffectiveCountsOfNumberFieldsAndClassGroupTorsion (main); the third list is empty. Shared: the order at a prime of a number field, which is the library's `Valuation.ord` in this roadmap and in EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1; that roadmap owns the step normalisation and this one the weights w_𝔭 = n_v·step_𝔭 (C02). Balanced maps, counting uniformity and independence, coefficient paths, convex log volumes, row masses and Hadamard sizes occur in no other roadmap on main or open.

Source independence: 18 passages compared with 1 source (definitions of 2.1, 2.2, 3.1, 6.1, 6.3 and 7.1, statements 2.3(a), 2.3(d), 3.4(c), 5.1(a), 5.2, 6.2(b), 7.2(a), 8.1(b), 8.3, the Summary, two docstrings of `Suggested.lean`), none shared beyond formulas and runs of at most six words that the mathematics forces; largest share LSABC26, 30 of 30 section locators; contents compared with the file tree of LSABC26: independent (its Profile/Copies.lean is spread over 1.3, 2.5 and 3.3–3.5, Layer 5 draws on six of its files, 2.6 has no counterpart, and the order of Layers 3, 4, 6, 8 is forced by their *Needs:* lines).

Research link: the objects are those of the Gaussian-model step of LSABC26 (Sernau with Claude, 2026, a rewriting of the Lean proofs of Alpöge et al.) towards abc and related statements; 5.4 is the product formula with the house bound of Liouville's inequality. Rests on LSABC26's file headers, which I read, and the README's Sources convention.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"), which the maintainers have applied to this pull request, meets the tests of published mathematics, personal mathematics and importance and fit for LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, unrefereed). Field: mathematics (counting probability, convexity, number fields). No cited author or owner matches CBirkbeck.

## Not verifiable

- LSABC26, New/Model/Adelic/Lattices/BuiltFrom.lean, cited in 5.2 for the matrix a_f: not among the texts I could read; 5.2 is outside the sample, and its statement (b) was checked by computation only.
- LSABC26, Lib/NumberField/House/Bounds.lean, cited in 5.1 for the house as a norm on 𝓞_K: the file was found, its statements were not compared one by one; the inequalities 5.1 uses were opened in Mathlib instead.

## Source issues

- none

## For the human reviewers

- Licence: the definitions of `Suggested.lean` state the same mathematics as declarations of LSABC26 (for example its `ConvexLogVolume`, `Symmetry`, `siteVariance`, `HasOrderGE`), under other names and binders; the manifest records that repository as Apache-2.0, machine-written and unrefereed.
