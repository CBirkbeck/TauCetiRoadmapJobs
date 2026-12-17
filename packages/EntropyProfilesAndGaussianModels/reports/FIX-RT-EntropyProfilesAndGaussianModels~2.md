# FIX-RT-EntropyProfilesAndGaussianModels~2: repair of red-team round 2

Both passes (RT-EntropyProfilesAndGaussianModels~2a and ~2b) accepted the package with no finding (no F item). They raise two small corrections and five format notes. Pass a also asks the author one question, answered under the maintainer notes below. I checked every item against the README, the suppliers at their current heads and the pins, found all of them right, and applied each. Only `packages/EntropyProfilesAndGaussianModels/README.md` changes. `Suggested.lean`, `additions.json`, `additions/`, `sources.toml`, `metadata.toml` and `design/plan.json` are unchanged.

## RT-EntropyProfilesAndGaussianModels~2a/C01 (small correction) — applied

The 10.4 Check now explains its example: μ_i = δ_(−1/i, 0) satisfies the second hypothesis, not the first. Its orthant masses tend to the indicator of {a₁ < 0, a₂ ≤ 0}, which is 1 along (−1/m, 0) ↑ (0, 0) and 0 there, so no finite measure has them. The route applies portmanteau only on null-boundary orthants.

## RT-EntropyProfilesAndGaussianModels~2a/N01 (format note) — applied

The dilation step of 10.3 now ends: "Since d is a metric on L² filtrations (ContinuousRankLatticesAndFiltrations 5.3), F(D_ξ x) = ξ·F x." 10.3's *Needs* adds ContinuousRankLatticesAndFiltrations 5.3 (found at the open head as "5.3 d is a metric", whose Separation step is the one used). The contract line "5.1, 5.2" becomes "5.1–5.3 … and that d is a metric (5.3)".

## RT-EntropyProfilesAndGaussianModels~2a/N02 (format note) — applied

The Layer 7 Dependencies sentence "7.1 uses ContinuousRankLatticesAndFiltrations 9.1–9.4, …" becomes "9.1, 9.2, 9.4, …". That matches 7.1's *Needs* and the contract list. Nothing in 7.1 uses 9.3, the section on morphisms, actions and congruence preorders at the supplier's open head. The same sentence now lists 7.1 for 7.3, as 7.3's *Needs* already did.

## RT-EntropyProfilesAndGaussianModels~2b/C01 (small correction) — applied

The equality case of relabelling leaves "Statements placed here whose natural home is elsewhere" (Layer 6 remains). "Stated elsewhere and used here, not restated" gains one bullet with its statement: EntropyAndSourceCoding §1.4, the last section of its Layer 1, used in 3.2. The repeated route is dropped. The "(Scope and ownership)" pointers still resolve.

## RT-EntropyProfilesAndGaussianModels~2b/N01 (format note) — applied

Applied by script across every section, not only the four named. The added *Needs* are 3.3 (1.1), 5.5 (4.5), 8.3 (2.1, 4.1), 10.3 (8.1, 8.4), plus 4.3 (1.2), 5.3 (4.2), 9.4 (9.3, a Check only) and 9.5 (7.1). The 8.3 Check marks 8.5 as a later section. The Dependencies sentences of Layers 3, 4, 5, 8, 9 and 10 follow.

## RT-EntropyProfilesAndGaussianModels~2b/N02 (format note) — applied

In 8.4 the list under "For every prime ℓ:" now ends with (le). It is followed by "PD(Q, J, Δ) also asks, for finitely many primes at once, (star): for every Q-admissible s, finite set P of primes and ε > 0, …", with the statement unchanged. The sentence on admissibility in (prime), (le) and (star) still applies.

## RT-EntropyProfilesAndGaussianModels~2b/N03 (format note) — applied

The route of 10.4 is shorter. The normalisation step is replaced by "Weak convergence", which says the integral hypothesis is convergence of finite measures (Mathlib `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto`). Portmanteau is now Tau Ceti `MeasureTheory.FiniteMeasure.tendsto_measure_of_null_frontier_of_tendsto`, which covers γ = 0. The *Needs*, Dependencies, Mathlib and Tau Ceti contracts and "Stated elsewhere" lines follow. Both names were confirmed with `#check`.

## Checks

- **Elaboration.** `lake env lean` on `packages/EntropyProfilesAndGaussianModels/Suggested.lean`, run from the content checkout, exited 0. It printed 0 errors and 9 warnings "declaration uses `sorry`", one for each of the nine theorems. The file is unchanged this round, so no declaration's type changed. The elaborated signatures supplied with the job show 0 lost section binders. The file has no `variable`, `include` or `set_option`. The unit `additions/entropy-coarsening-equality.lean` is unchanged since round 1. It names the supplier's own `labelEntropy` and is elaborated by the worker inside the supplier's file.
- **Library names.** A scratch file with `#check @MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto`, `@MeasureTheory.FiniteMeasure.tendsto_measure_of_null_frontier_of_tendsto`, `@MeasureTheory.Measure.countable_meas_level_set_pos` and `@MeasureTheory.ext_of_generate_finite` elaborated at the pins. The Tau Ceti lemma needs `HasOuterApproxClosed`, which every pseudo-metrizable space has (Mathlib `MeasureTheory/Measure/HasOuterApproxClosed.lean`), so ℝⁿ qualifies. It needs no measurability of the set.
- **Dependency check**, as run:

      depcheck: 39 roadmaps, 131 edges, 0 problem(s)

  There is no UPWARD or CYCLE line. The new citations (ContinuousRankLatticesAndFiltrations 2.2 and 5.3) name a supplier this README already cites, so the edge count is unchanged.
- **Gate on a scratch copy** (README, Suggested.lean, metadata.toml): `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`.
- **Citations resolver**: the only lead is EntropyAndSourceCoding §1.4, which is this package's own supplier addition (`additions.json`). `roadmaps overlaps ContinuousRankLatticesAndFiltrations` reports no open pull request that drops one of its ids, 2.2 and 5.3 included.
- **Gate failures listed in the brief**: none were listed.

## Supplier citations of the changed sections

ContinuousRankLatticesAndFiltrations and its Part II were read at the heads of their open pull requests. EntropyAndSourceCoding was read on main (§1.4 is this package's addition, after 1.3).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 7.3 | ContinuousRankLatticesAndFiltrations 1.3 | yes (open head) | yes | (b) val of directed joins and codirected meets; (d) meets distribute over directed joins |
| 7.3 | ContinuousRankLatticesAndFiltrations 2.2 | yes (open head) | yes | new: for decreasing chains in a modular lattice with ⊥, finite joins of meets form a distributive image of finite unions of quadrants |
| 7.3 | ContinuousRankLatticesAndFiltrations 4.1–4.3 | yes (open head) | yes | uniqueness from quadrants; ν_(x,y); marginals and m |
| 7.3 | ContinuousRankLatticesAndFiltrations 5.1 | yes (open head) | yes | ∫ (s − t) dν = m(y) − m(y′) through 4.3(a) |
| 7.3 | ContinuousRankLatticesAndFiltrations 7.1, 7.2 | yes (open head) | yes | the formula with n_c and N_c; 7.1's own route takes its finite unions from 2.2 |
| 9.4 | ContinuousRankLatticesAndFiltrations 1.2, 1.3, 3.3, 5.2, 7.1, 7.2, 8.1 | yes (open head) | yes | citations unchanged; only the in-roadmap 9.3 (Check) was added |
| 9.5 | ContinuousRankLatticesAndFiltrations 3.3, 3.4, 7.1, 7.2, 8.1, 10.2, 10.3 | yes (open head) | yes | citations unchanged; only the in-roadmap 7.1 was added |
| 10.3 | ContinuousRankLatticesAndFiltrations 4.3, 5.1, 10.2 | yes (open head) | yes | moments; d² = ∫ (s − t)² dν; strict monotonicity of rank |
| 10.3 | ContinuousRankLatticesAndFiltrations 5.3 | yes (open head) | yes | new: d is a metric; Separation: d(x, y) = 0 gives x = y |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 7.2 | yes (open head) | yes | ⟨a·x, b·y⟩ = ab⟨x, y⟩; ⟨x, y⟩ = M(x, y), ‖x‖² = M(x, x) |
| 10.4 | ContinuousRankLatticesAndFiltrations 4.1 | yes (open head) | yes | quadrant functions determine finite measures on ℝ² |
| Scope and ownership | EntropyAndSourceCoding §1.4 | added by this package after 1.3 (main) | yes | the equality case of relabelling; the unit `additions/entropy-coarsening-equality.md` |

## The adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 3.3(a), route via 1.1 | binary, I = {0} ⊆ I′ = {0, 1} | uniform law on the 4 points of Ω_(I′) restricts to mass 2/4 = 1/2 on each point of Ω_I, the uniform law | holds | *Needs* + 1.1 |
| 4.3, intersections via 1.2 | binary, I = {0, 1}, I′ = {1, 2}, J = {1} | π_I ⊔ π_(I′) = π_({1}) by the third bullet of 1.2 | holds | *Needs* + 1.2 |
| 5.3, lifts via 4.2 | I = {0}, x = F(π_I), ϱ = −1 | q_x = 1, q_(L_(−1) x) = 0 = 1 + (−1); restricted levels shifted by −1 | holds | *Needs* + 4.2 |
| 5.5, disjoint sums via 4.5 | binary, x = F(π_({0})), x′ = F(π_({1})) | h_(x+x′) over {0, 1}: 2 log 2 for t ≤ 1, 0 after = log 2 + log 2; ‖x + x′‖² = 2 log 2 = ‖x‖² + ‖x′‖² | holds | *Needs* + 4.5 |
| 7.3(a), finite joins with 2.2 | measure algebra, y = y′ = [X ≥ ·], z = z′ = [U ≥ ·], X, U independent; F = {(0, 1), (1, 0)}, F′ = {(1, 1)} | n_F ⊓ n′_(F′) = [X ≥ 1, U ≥ 1] by 2.2 (max of indices), rank P(X ≥ 1)·P(U ≥ 1) = product mass of Q(1, 1) × Q(1, 1) under the diagonal measures | holds | 2.2 named in the route and *Needs* |
| 7.3(a), one pair each | y = y′, z = z′, F = {(b, c)}, F′ = {(b′, e)} | y_(max(b,b′)) ∩ z_(max(c,e)); rank = μ_y[max(b, b′), ∞)·μ_z[max(c, e), ∞) = (ν_(y,y) ⊗ ν_(z,z))(Q(b, b′) × Q(c, e)) | holds | none |
| 8.3, move and context | g ∈ 𝒢 (2.1); x′ a filtration on I′ (4.1) | the axioms name both objects | consistent | *Needs* + 2.1, 4.1 |
| 8.4, (star) placement | P = {2, 3}; J = Δ_ℓ for every ℓ | one inequality over P: 0 ≤ E(s.v, w) + ε, true since E ≥ 0 when every nonzero entry has abs ≥ 1; read per ℓ it would be the weaker P = {ℓ} case | statement unchanged | moved after the list |
| 9.4, Check via 9.3 | identity matrix, raise by c | Σ_j (m(y_j) + β_j + c) − Σ_j (m(y_j) + β_j) = card(ρ)·c | holds | *Needs* + 9.3 (Check only) |
| 9.5, equality clause via 7.1 | z = const_c | steps W and 0 lie in every closed class (7.1); both sides icr + card(ρ)·c | holds | *Needs* + 7.1 |
| 10.3, dilation via 5.3 | ξ = 2, ‖x‖² = log 2 | d² = 4 log 2 + 4 log 2 − 2·4 log 2 = 0; separation gives F(D_2 x) = 2·F x | holds | separation named |
| 10.3, third item via 8.1, 8.4 | x = x′ | T(x, x, ϑ) is 8.1's test; G(0, ϑ) = max(−ϑ, 0), so ϑ + G = max(ϑ, 0) = icr of (1 1) on const_0, const_0 with shifts (0, ϑ) (9.3) | holds | *Needs* + 8.1, 8.4 |
| 10.4, new route | γ = 0 | the Tau Ceti lemma's zero branch: μ_i(Q(a)) → 0 for every a, so ν = 0 on orthants, and ν(ℝⁿ) = lim ν(Q(a)) = 0 | holds | route shortened |
| 10.4, new route | μ_i = δ_(−1/i, 0), γ = δ_0, a = (−1/2, −1/2) | 0 ∉ ∂Q(a); μ_i(Q(a)) = 1 for i ≥ 2 → 1 = γ(Q(a)) | holds | none |
| 10.4, excluded orthants | same, a = (0, 0) and a = (−1/2, 0) | 0 lies on {x₁ = 0}, resp. {x₂ = 0}; μ_i(Q(0, 0)) = 0 ≠ 1, μ_i(Q(−1/2, 0)) = 1 = γ: excluded, then recovered by continuity from above | holds | none |
| 10.4, Check | the orthant limit L(a) = 1 if a₁ < 0 and a₂ ≤ 0, else 0 | L(−1/m, 0) = 1 for every m, L(0, 0) = 0, and Q(−1/m, 0) ↓ Q(0, 0) | no finite measure has these orthant masses | clause added |
| Scope, §1.4 bullet | 3.2's route | still cites EntropyAndSourceCoding §1.4; "(Scope and ownership)" pointers resolve to the new bullet | consistent | moved |

## Notes for the maintainer

- **Question of pass a (7.3(a), finite joins).** Pass a asked whether ContinuousRankLatticesAndFiltrations 2.2 is an input. It is. The inclusion–exclusion needs joins of meets of the two chains y, y′ in 𝒲(1), and of z, z′ in 𝒲′(1), to form distributive lattices matching finite unions of quadrants. That is 2.2, which the supplier's own 7.1 uses for its finite unions. The route of 7.3(a) now says so, and 2.2 is added to the *Needs*, the Layer 7 Dependencies and the contract list. The step stays an outline, as the Conventions say.
- No Lean name changed, and no id of this roadmap changed, so no other roadmap's citation is affected. The supplier addition (EntropyAndSourceCoding §1.4) and its record in `additions.json` are unchanged.
- No new source was cited and none was needed. No `needs-references.toml` was written.
- The "For the human reviewers" sections of both passes (scope of AAC26, licence, the ownership of Layer 6) list no finding, and nothing was changed because of them.
- Ownership: the repairs add no construction. The new citations go to a supplier this roadmap already uses, and neither id is dropped by an open pull request.
