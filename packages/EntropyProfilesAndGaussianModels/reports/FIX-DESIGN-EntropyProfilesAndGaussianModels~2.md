# FIX-DESIGN-EntropyProfilesAndGaussianModels~2

Repair of the design review `REV-DESIGN-EntropyProfilesAndGaussianModels` (of 17f357d). Files changed:
`packages/EntropyProfilesAndGaussianModels/design/README.md` and `design/plan.json`. `sources.toml` needed no
change: SRI/AtTopGe.lean, the file added to the locator of 9.2, is already one of the 20 AAC26 files the entry covers.
At the design stage there is no `Suggested.lean`, so no elaboration and no `#check` pass were run.

## F01 (P2) — applied

8.4 now opens with one sentence: as in 8.3, s is Q-admissible in (prime), (le), (star), (unit), (scale) and (convex), and so is the modified system in (prime) and (unit). (star) reads "for every Q-admissible s". A new Check gives the v = (0) witness. plan.json 8.4 matches (statement, hypothesis, test).

## Evidence for F01

AAC26, PP/PartitionPathsAndColumnAxioms.lean: `PrimeDefectAxioms.prime` requires that s and the modified system be admissible (line 180 of the worker's text). `le` and `star` require s admissible (lines 181–185). `GaussianFunctionalAxioms.unit` requires s and the modified system (line 194), and `scale` and `convex` require s (lines 195–198). `pair` has no such hypothesis (line 199). 8.4 now says the same. Witness: one row, v = (0). A row allocation w satisfies w = 0 where v = 0 and has row sum 1, so none exists, and unrestricted (star) has no model. Now (0) is not the unit column (1). Under the unit-column condition no row vanishes, and (star) is satisfiable. For J = Δ_ℓ = icr_F with F ≡ const_0 at Id(x, β): sh = (1, …, 1), w = 1 and E = 0, so 0 ≤ ε.

Pattern sweep: 8.3 already restricts its systems, 8.6 and 8.7 say "Q-admissible", and 9.6 is stated "on Q-admissible systems". No other axiom quantifies over all systems.

## F02 (P2) — applied

5.6 now takes any strict chain π_I = Y_0 < ⋯ < Y_r = ⊤ supported on I containing every restricted level of x and x′ (one exists), with ξ_i = sup {t : x^I_t ≤ Y_i}. Then the Gram formula holds. The route uses membership. Added a coarse-chain negative Check; Summary, Needs (4.1) and plan updated.

## Evidence for F02

AAC26, PP/AntitoneCastSucc.lean: the data relating x to the chain require that, for t > 0, x_t equal some member c.Y m (worker's text line 124). The existence statement constructs a chain containing every restricted level of x and x′ (lines 222–233). The source treats nonnegative filtrations. The roadmap allows negative times, so its chain must contain the restricted levels at all t. The proof: every x^I_t = Y_m and H_I is strictly decreasing along the chain (3.2), so on (H_I(Y_(i+1)), H_I(Y_i)] h_x(t) ≥ h iff m ≤ i iff t ≤ ξ_i. Then q_x = ξ_i there.

Recomputed:
- On I = {0, 1}, the chain π_I < π_({0}) < ⊤ gives log 2 and −log 2, as before.
- The finer chain π_I < Y_1 < π_({0}) < ⊤, with Y_1 of trace {00, 01}, {10}, {11}, has H_I(Y_1) = (3/2) log 2. Then e = (½ log 2, ½ log 2, log 2) and ξ = (0, 0, 1), which again give ⟨x, x⟩_I = log 2.
- The coarse chain π_I < ⊤ gives 0, which is wrong; it is now excluded and kept as a Check.

No other section uses a chain with times ξ_i (swept with a search for `ξ_i`, `Y_i`, "one chain").

## C01 (small correction) — applied

The equality case is cited as "EntropyAndSourceCoding 1.4", a new unit at the end of that roadmap's Layer 1: in the Conventions, 3.2 (route, Needs, Dependencies), Scope and the contracts. The plan's gap record names Layer 1 and unit 1.4. Its prerequisite and supplier entry say §1.4, and the `gap:` token is kept.

## Evidence for C01

Layer 1 of EntropyAndSourceCoding on main ends with `### 1.3 Fano's inequality`. The worker's `additions.next_ids` on that README gives `['1.4']`. The open revision of that roadmap keeps 1.1–1.3. `roadmaps grep --fixed 'EntropyAndSourceCoding 1.4'` finds nothing on main or in any open pull request. No board package adds to EntropyAndSourceCoding. The pinned `TauCeti/InformationTheory/LabelEntropy.lean` has `labelEntropy_comp_of_injective` and no converse.

## C02 (small correction) — applied

The Summary headline now assumes the closure conditions of 8.5 in words: Q implies finite support, holds for zero, and is stable under dilations, renamings and disjoint sums. The chain law is asked only for Q-pairs on a common chain, and F is "an isometry for the profile distance on such pairs", as in 10.3.

## C03 (small correction) — applied

Added a Check *Wasserstein form* to 5.3: for I ≠ ∅, d_I = H(I)^(1/2)·W₂(μ^I_x/H(I), μ^I_(x′)/H(I)). It is checked through u = 1 − h/H(I), the quantile Check of 5.2 and `TauCeti.WassersteinSpace.isometry_quantileLp`, with the computed value 2(log 2)^(1/2). The contract line now says "used in a Check of 5.3 … for I ≠ ∅". Plan test `wasserstein_form` added.

## C04 (small correction) — applied

The 2.3 negative control now takes I ≠ ∅, f ≡ 0 and f′ the indicator of {ω : ω|_I = a}. Both kernels are supported on I, the fibre counts are (#Ω_I − 1, 1) against (#Ω_I, 0), and f′ ∘ g takes the value 1 for every permutation g. Plan test updated.

## C05 (small correction) — applied

The locator of 9.2 now adds "SRI/AtTopGe.lean for the inequality under lax morphisms". I checked it: the second theorem of that file (worker's text lines 30–33) is icr(v, (φ∘y_i), β) ≤ icr(v, y, β) for a lax morphism. Plan locator updated.

## C06 (small correction) — applied

The locators now name the roadmap's own clauses, in the form ContinuousRankLatticesAndFiltrations uses at 4.1 and 13.3. 2.4: (b) is this roadmap's. 6.2: the source has the split of (b) inside a proof; (a), and deriving (b) from it, are this roadmap's. 8.6: the no-rows clause is. Plan locators match.

## C07 (small correction) — applied

Planned consumers are now worded as plans: in the Summary ("is planned to build"), the numbering paragraph, every Downstream line ("is/are planned to use"), Scope ("planned for later roadmaps") and the 8.4 remark (the representation theorem "planned for" Part II "is to use only …"). None of these roadmaps is on main, open or on the board with text.

## N01 (format note) — applied

The table header "Filed numbering" became "Numbering cited by the planned consumers". The sentence about "the filed statements of §§5–7" now reads "Where those citations take §§5–7 over a field K, they use the instance R = K." The table itself stays: the target requires it for the consumers already filed.

## N02 (format note) — applied

Each of the four Checks now marks its forward reference "(a later section, used by this Check only)": 2.4 → 4.7, 4.7 → 5.5, 8.3 → 9.6 and 8.4 → 9.3. Adding these sections to the `*Needs:*` lines would create cycles (2.4 ↔ 4.7, 4.7 ↔ 5.5, 8.3 ↔ 9.6), so the Needs lines and plan prerequisites are unchanged.

## N03 (format note) — applied

Removed ContinuousRankLatticesAndFiltrationsPartII 7.2 from 7.3's Needs, from the plan prerequisites and from the contract line ("used in … 6.2, 9.5 and Layer 10"). 7.3 uses only base 4.3(a) and 5.1. The Sheppard Check of 10.3 (README and plan) now opens "For ‖x‖, ‖x′‖ > 0".

## Questions for the author (no finding; answered by one-clause edits)

- 7.4: yes. The first class now reads "the frames fr(S) of the families with all S_j ∈ 𝒲(ι)". At n = 1, fr(S) = S_0, so the class is 𝒲.
- 9.7: joint continuity is enough, and the absence of atoms gives it. The route now says so. Each b ↦ z(a)_b is rank-distance continuous, since rank = μ_(z(a))([b, ∞)) (ContinuousRankLatticesAndFiltrations 4.2). Column images and sums do not increase rank distance (1.2(c), 10.2 there). So ranks of column spans in N are jointly continuous in the levels. 1.2 is added to 9.7's Needs, plan and contract lines.

## Supplier citations of the changed sections

ContinuousRankLatticesAndFiltrations was read at the head of its open pull request (it is earlier in the merge order). EntropyAndSourceCoding and GaussianTailsAndOrthantProbabilities were read on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.2 | EntropyAndSourceCoding 1.4 | planned addition | yes, by the planned unit | next free id of Layer 1 on main (`next_ids` → 1.4); the unit is written from the plan's gap record at the package stage |
| 5.6 | (none; Needs 5.2, 5.3, 4.1, 3.2 are internal) | — | — | 4.1 added |
| 7.3 | ContinuousRankLatticesAndFiltrations 1.3, 4.1–4.3, 5.1, 6.4, 7.1, 7.2 | yes | yes | Part II 7.2 removed (N03); 4.3(a) and 5.1 give ∫ (s − t) dν and d² |
| 9.7 | ContinuousRankLatticesAndFiltrations 1.2 | yes | yes | 1.2(c): joint Lipschitz bound, rd(a, b) = val(b) − val(a) for a ≤ b |
| 9.7 | ContinuousRankLatticesAndFiltrations 4.2 | yes | yes | μ_x([a, ∞)) = val(x_a) |
| 9.7 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | A ↦ tA does not increase rank distance; rank–nullity |
| 10.3 (Check) | GaussianTailsAndOrthantProbabilities 2.4 | yes | yes | Sheppard; now with nonzero norms |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 8.4 (star), restricted | v = (0); Id(x, β) with J = Δ_ℓ = icr_F, F ≡ const_0 | v = (0): no allocation, not admissible; Id: sh = 1, w = 1, E = 0, left side 0 ≤ ε | holds, not vacuous | F01 |
| 8.4 (prime)/(unit) | (1 1) → (1 2) and Id → (2) | (1 2) admissible (column 1 = e_1), so prime and unit apply; (2) not admissible, so no conflict with diag | consistent | F01 |
| 5.6 | chains π_I<π_({0})<⊤, π_I<Y_1<π_({0})<⊤, π_I<⊤ on I = {0, 1} | log 2 and −log 2; e = (½, ½, 1)·log 2, ξ = (0, 0, 1), sum log 2; coarse chain gives 0 ≠ log 2 | holds for chains containing the levels | F02 |
| 5.6 nonnegativity | F(π_({0})), N_I(⊤) | ξ_0 = 0 (nonnegative), ξ_0 = −1 (not) | holds | none |
| 2.3 Check | I = {0} binary | f ≡ 0: counts (2, 0); f′ = [ω_0 = 0]: (1, 1); ker f′ = π_({0}) | correct control | C04 |
| 5.3 Wasserstein | I = {0}: F(π_I), N_I(⊤); I = {0, 1}: F(π_({0})), zero | δ_1, δ_(−1): W₂ = 2, d_I = 2(log 2)^(1/2); ½δ_0 + ½δ_1 vs δ_0: H·W₂² = 2 log 2·½ = log 2 = d_I² | holds | C03 |
| Summary chain law | Q = finitely supported filtrations | satisfies 8.5 (4.4); d(F x, F x′) = d_I only on common chains (10.3) | matches 10.3 | C02 |
| 10.3 Sheppard | x = x′; x = F(π_I), x′ = N_I(⊤) on {0}; x = zero | ρ = 1: 1/4 + 1/4 = 1/2; ρ = −1: 0; zero: 0/0, now excluded | holds | N03 |
| 9.7 continuity | μ without atoms; z = const_0 (atom at 0) | rd(z_b, z_b′) = μ([b, b′)) → 0; const_0 jumps at 0, but only enters icr hypotheses | holds | question |
| 7.4 frames | n = 1 | fr(S) = S_0 ∩ W + 0 = S_0 | class = 𝒲 | question |
| ESC 1.4 (cited) | X uniform on 3 values, g merging two; g injective on support | (2/3) log(3/2) + (1/3) log 3 ≈ 0.637 < log 3; equality | holds | C01 |

## Gate (dependency check)

    candidate: EntropyProfilesAndGaussianModels is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartII (the intake inserts it when its design is accepted)
    depcheck: 42 roadmaps, 153 edges, 0 problem(s)

No UPWARD or CYCLE line. The review saw 147 edges. The unedited README, gated now, also gives 153, so the difference is drift in the corpus, not this repair.

## Other checks

- `design.validate_plan` on the edited plan: `[]`. Summary: 10 layers, 47 targets, 71 tests (+3), 2 gaps (2 for suppliers). plan.json keeps its `indent=1` format with a trailing newline.
- `roadmaps resolve` on the edited README: no cross-roadmap citation and no Lean name found nowhere. It does not flag the planned id EntropyAndSourceCoding 1.4, which exists only as the plan's addition.
- No machine path in the README or the plan.
- Ownership against open pull requests: checked through `roadmaps grep` and the overlap report (no change since the review). No new carrier was introduced.

## For the maintainer

- At the package stage, the gap `entropy-coarsening-equality` should become a supplier addition to EntropyAndSourceCoding with the id 1.4. The README already cites 1.4. If main takes 1.4 first, the port renumbers.
- No name that another roadmap cites changed. The planned consumers cite this roadmap through the numbering table, which is kept.
- Nothing in the review was suspicious as an instruction.
