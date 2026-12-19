# Repair of REV-DESIGN-ArakelovDegreesOnArithmeticGaussianGeometriesPartII (round 2)

One review, with 2 findings (F01, F02), 7 small corrections (C01–C07) and 2 format notes (N01, N02). Every item was checked against the sources and the suppliers, and all of them hold. All were applied. Files changed: `packages/ArakelovDegreesOnArithmeticGaussianGeometriesPartII/design/README.md`, `design/plan.json` and `sources.toml`.

## F01 (P2) — applied

1.5 old: (a) had the projection lemma and d(p, P_K p) ≤ d(p, q) + d(q, P_K q); (b) had its own m = 2 route. New: (a) keeps the second inequality only; (b) follows by induction from ContinuousRankLatticesAndFiltrationsPartII §5.3, cited as the case m = 2. Its home is now that roadmap's Layer 5.

## Evidence for F01, and the other places repaired

ContinuousRankLatticesAndFiltrationsPartII at the head of #7002 has §5.3 "Projections onto three sets". It states d(y, C)² ≤ d(y, A)² + d(y, B)² when C ⊇ proj_A(B), and its family-form Check is exactly the case m = 2. AAC26 CG/DistLePow.lean has the lemma (line 42) and the two-set form (line 37).

Updated in the same way: the 1.5 Needs line (CATZeroSpaces §1.3 dropped, §5.3 added), the Layer 1 Dependencies, 7.3 (now "1.5(a)"), the Scope line, and the contracts for ContinuousRankLatticesAndFiltrationsPartII and CATZeroSpaces. In `plan.json`: the 1.5 statement and prerequisites, and the gap record `compatible-projections-in-hadamard-spaces` (detail, needs, and section "Layer 5: Three inequalities").

## F02 (P2) — applied

Old route of 5.1: a one-cell bound at every grid point, false next to m. New: one-cell bounds for a_k ≤ a − δ and a_k ≥ a + 2δ (a ≤ m < a + δ), and the pair together: δ·(f(a) + f(a + δ)) ≤ ∫_a^(a+δ) f + δ·f(m). Checks: the failing cell, and the constant attained.

## Evidence for F02

∫_a^(a+δ) f ≥ (m − a)·f(a) + (a + δ − m)·f(a + δ), because f increases on [a, m] and decreases on [m, a + δ]. Adding (a + δ − m)·f(a) + (m − a)·f(a + δ) ≤ δ·f(m) gives the pair bound. On the tent (δ = 1, θ = 0, a = 0): 1 ≤ η/4 + 1. On the indicator of [−1/2, 1/2] (θ = 1/2): 2 = 1 + 1, with equality.

## C01 (small correction) — applied

Locator of 4.1: "(AAC26, FH/Swap.lean.)" → "(AAC26, FH/PowLeAdd.lean for the statement, FH/Swap.lean for the bounds on the block projections that the route uses.)". Checked in the source: AAC26 FH/PowLeAdd.lean lines 97–102 have the constant card κ·log N + 3λ(card ι + 2·card κ), with N ≥ 1 and s disjoint from supp ν. The `plan.json` locator was updated to match.

## C02 (small correction) — applied

1.4: the sentence "The statement for every set, metric space and map π is this roadmap's" became "(AAC26, FH/MetricSpaceMemElimFixData.lean, which states it for every set, metric space and map π.)". Checked in AAC26 at lines 17–45 of that file: arbitrary types F and X. The same claim was repaired in the `version_note` of `sources.toml`.

## C03 (small correction) — applied

In the route of 2.4(b), "2.2(c) bounds δ_ℚ(K₀, G) by λ(…)" now uses the first inequality of 2.2(c) with N = 1 and counts the nonzero entries. This gives cost(G) ≤ card ι·log(2 + card ι′) + card ι′·log 2 ≤ λ(card ι + card ι′). The other uses of 2.2(c) were checked: 2.4(c) already counts its entries.

## C04 (small correction) — applied

In the 1.1 join identity, "the extra term S_0 ⊓ S′_(2i+1) … lies below S_0 ⊓ S′_(2i)" → "the two extra terms S_0 ⊓ S′_(2i+1) and S_(2i+1) ⊓ S′_0 … lie below S_0 ⊓ S′_(2i) and S_(2i) ⊓ S′_0, which are terms of c^even_i".

## C05 (small correction) — applied

8.1 *Boundedness*: 2.3(a) above; below, 2.4(a) with W^ρ first, the scaling law and 2.2(b) give ≥ card ρ·log e_J(−φ) − (M_J + card ρ)·log 2, and the text says why 2.3(b) fails. *(r8)*: 2.4(b) with g = [e_J(−φ)⁻¹·t_J | 1] and that bound give r_φ((1), (l)) = 0 for φ ≤ −c.

## C06 (small correction) — applied

In 7.3, the Hadamard property is now cited from LatticeSystemsWithRealScalingAndPlaces §§2.2 and 2.4. It was ContinuousRankLatticesAndFiltrationsPartII §7.2(a), which says that roadmap is the one consumers cite. LS §2.4 covers every continuous rank lattice. ContinuousRankLatticesAndFiltrationsPartII §7.2 was dropped from 7.3's Needs and stays for the cone and pairing (Conventions, 1.3). The LS contract, the Scope, the Dependencies and `plan.json` were updated.

## C07 (small correction) — applied

5.2 cites ‖x‖ as the norm of EntropyProfilesAndGaussianModels §5.4, and the Summary says "of norm ‖x‖". The step ranks and the Check now cite EntropyProfilesAndGaussianModels §§8.5 and 10.3 through the clause (chain). EntropyProfilesAndGaussianModelsPartII §5.3 is marked "on the mixed alphabet", since its Layer 5 fixes that alphabet.

## N01 (format note) — applied

The 1.2 Check used χ ≡ 1. It now uses χ = 1 off ⊥ and 0 at ⊥, which keeps χ(⊥) = 0, and it says where the integral diverges (a ≤ −R, where y_a = ⊤). The `plan.json` test was updated to match.

## N02 (format note) — applied

The 7.3 Check "One class" now reads: "y_∅, a near-maximiser of the 𝒢-invariant function −D − (Λ/2)·‖(·)°‖²". The `plan.json` test was updated to match.

## Questions for the author (answered; not findings)

- *Layer 8 on every alphabet.* The only alphabet-dependent inputs of 8.1–8.2 are the action of 𝒢 on words and on L² filtrations. Layer 8 does not use constant invariant filtrations or the copies on the mixed alphabet, and EntropyProfilesAndGaussianModelsPartII §6.3 does not depend on the alphabet. The action is now read on every coordinate alphabet through ContinuousRankLatticesAndFiltrationsPartII §8.2(d) (Conventions).
- *(r8).* As C05 says, (r8) now comes from 2.4(b) together with the lower bound, not from 2.3(b).

## The same pattern elsewhere (EntropyProfilesAndGaussianModelsPartII Layer 5)

EntropyProfilesAndGaussianModelsPartII Layer 5 opens with "paths are paths on the mixed alphabet". This roadmap cited its §5.2 on every alphabet, so the cited statements did not cover the use.

- The Conventions bullet for g·y now cites §5.2 on the mixed alphabet, and ContinuousRankLatticesAndFiltrationsPartII §8.2(d) on every alphabet, as ArithmeticGaussianGeometriesPartII (Conventions) reads it.
- The Needs and Dependencies of 2.1, 3.1, 7.2 and 7.3 cite §8.2(d) and the step family of ArakelovDegreesOnArithmeticGaussianGeometries (Conventions).

## Checks

The dependency check gives the same output on the unedited README (a scratch copy of HEAD) and on the edited one:

    candidate: ArakelovDegreesOnArithmeticGaussianGeometriesPartII is not in the merge order yet; checked as if placed after ArakelovDegreesOnArithmeticGaussianGeometries (the intake inserts it when its design is accepted)
    depcheck: 47 roadmaps, 163 edges, 0 problem(s)

- The dependency check prints no UPWARD and no CYCLE line, and the edge count does not change: every new citation names a supplier the design already had.
- `validate_plan` returns `[]`. The design summary reads: 8 layers, 30 targets, 77 tests (one new, the attained constant of 5.1), 5 gaps. `plan.json` keeps the `json.dumps(indent=1)` form; the round-trip was checked before editing.
- The worker's sign check (`depgraph.sign_problems`) reports no problem in the changed lines or in the whole file.
- `roadmaps resolve` lists the same three items as before: the base roadmap §2.1, ArithmeticGaussianGeometries §2.1 and RealisationOfMatrixRankFunctionalsPartII §§4.2. They are designs on the board, which the reviewer also set aside.
- A scan comparing Needs lines, `plan.json` prerequisites and the Dependencies paragraphs agrees for every section.
- `sources.toml` parses, and its `version_note` has 919 characters.
- This is a design, so there is no `Suggested.lean`: nothing was elaborated and no `#check` comparison ran.

New cross-roadmap citations, each checked at the head named:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | ContinuousRankLatticesAndFiltrationsPartII §5.3 (#7002) | yes | yes | C only needs to contain proj_A(B), so B = K(J′) qualifies |
| Conventions, 3.1, 7.2, 7.3 | ContinuousRankLatticesAndFiltrationsPartII §8.2 (#7002) | yes | yes | (d): rank-preserving actions act by isometries fixing const_0 and commuting with dilations and ∗ |
| 7.3 | LatticeSystemsWithRealScalingAndPlaces §§2.2, 2.4 (#7030) | yes | yes | 2.4 holds for every continuous rank lattice |
| 5.2 | EntropyProfilesAndGaussianModels §§5.4, 8.5, 10.3 (#7099) | yes | yes | 10.3 gives F(zero) = const_0, ‖F x‖ = ‖x‖ and the step ranks |
| 5.2 | ArithmeticGaussianGeometriesPartII §5.1 and Conventions (#7255) | yes | yes | (chain) read on every coordinate alphabet |
| 2.1, 3.1, 7.2 | ArakelovDegreesOnArithmeticGaussianGeometries (Conventions), board package at 07cb61c | yes | yes | step family stable under 𝒢 on every coordinate alphabet |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.5(a) | K = {k}; p = q; ℝ, K = [0, 1], p = 3, q = 2 | triangle inequality d(p, k) ≤ d(p, q) + d(q, k); d(p, K) ≤ d(p, K); 2 ≤ 1 + 1 | holds | first inequality removed (F01) |
| 1.5(b) | m = 1; ℝ³ coordinate family, p = (1, 1, 1), m = 2 and m = 3; two lines at θ = π/3 | m = 1 equality; 2 ≤ 1 + 1; 3 ≤ 1 + 1 + 1; lines: abs(p)² = 1 > 2·sin²(π/6) = 1/2 | holds; compatibility needed | m = 3 added to the Check |
| 7.3 neighbour step | p = y_s̄°, q = y_(s̄∖{i})°, K = X_(I_(s̄∖{i})) | (2a/Λ + 4(ε/Λ)^(1/2)) + 4(ε/Λ)^(1/2) = 2a/Λ + 8(ε/Λ)^(1/2) | holds | reference now "1.5(a)" |
| 5.1 route | tent, η = 1/2, δ = 1, θ = 0; indicator of [−1/2, 1/2], θ = 1/2; a = m | tent: pair 1 ≤ 1/8 + 1, total 1 ≤ 1.25; indicator: pair 2 ≤ 1 + 1, total 2 = ∫ f + f(0); a = m: ∫_m^(m+δ) f ≥ δ·f(m + δ) | holds, sharp | F02; new Check |
| 2.4(b) cost(G) | ι = ι′ = 1, g = (1); card ι = 0 | log 3 + log 2 ≈ 1.79 ≤ λ(2) ≈ 2.77; card ι′·log 2 ≤ λ(card ι′) | holds | C03 |
| 1.1 join identity | i = 1 | c^odd_2 = S_0⊓S′_3 ⊔ S_1⊓S′_1 ⊔ S_3⊓S′_0; c^even_1 = S_0⊓S′_2 ⊔ S_2⊓S′_0; join = c_2 | holds | C04 |
| 8.1 lower bound | κ empty; base word with ρ = 1, φ = 0 | M_J = 0 gives equality card ρ·log e; [1 \| 1] on W² gives ≥ −2·log 2, as in the 2.4 Check | holds | C05 |
| 8.1 (r8) | base word (c = 0), φ ≤ 0; t_J = (⌈exp(2s_J)⌉), φ = −3 | base: log e − 2·log 2 ≤ δ ≤ log e + 2λ(3), so r_φ = 0 = max(0, φ); second: entries of g = ⌈exp(2s_J)⌉/⌈exp(3s_J)⌉ ≤ 1, so r_φ = 0 | holds | C05 |
| 7.3 Hadamard space | 𝔏 = Sub(1), total rank 1 | LS 2.4(b): L² points = L² filtrations with the distance of CRLF §5.1; 2.2(a): complete and CAT(0) | holds | C06 |
| 5.2(b) ranks | x = zero; x = F(π_I), I one coordinate of size 2 | ‖zero‖ = 0, so F(zero) = const_0; ‖F x‖² = ‖x‖² = log 2, step rank at 0 is 1/2 | holds | C07 |
| g·y on every alphabet | binary alphabet; const_c | CRLF2 8.2(d): isometry fixing const_0; levelwise, so it commutes with shift_c and fixes const_c | holds | Conventions |
| 1.2 Check (N01) | y = 1_S on the grid (1, 1), S ≠ 0 | ∫ over a ≤ −1 of χ(⊤) = ∞; Σ over −1 < i ≤ 1 = χ(S) + χ(⊥) = 1 | Check true | N01 |

## For the maintainer

- No name of this roadmap changed, and all section ids keep their subjects. 1.5(a) lost the lemma d(u, P_K y)² ≤ d(u, P_K u)² + d(u, y)². Its only internal consumer was the old route of 1.5(b), and the planned downstream roadmaps do not cite it.
- The gap record `compatible-projections-in-hadamard-spaces` now names ContinuousRankLatticesAndFiltrationsPartII Layer 5 and the m-set bound only. The board's gap list should follow `plan.json`.
- Ownership against open pull requests was checked at their heads: ContinuousRankLatticesAndFiltrationsPartII (#7002), LatticeSystemsWithRealScalingAndPlaces (#7030), EntropyProfilesAndGaussianModels (#7099) and its Part II (#7129), ArithmeticGaussianGeometriesPartII (#7255) and RealisationOfMatrixRankFunctionals (#7014). No new object is owned here.
- The board's accepted base design (as opposed to its later package) still cites EntropyProfilesAndGaussianModelsPartII §§5.2–5.3 on every alphabet. Its package at 07cb61c no longer does.
- I found no suspicious instructions in the review text.
