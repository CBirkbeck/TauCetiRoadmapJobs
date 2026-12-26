# Review of ExtractionOfGaussianFlagsPartIV (pull request #9337 at 82f4fb3)
**Verdict:** accepted

**Summary.** Accepted: no finding. Layer 0 (the valuation quotient modulo a convex subgroup, and the stop lemma over an ordered field), the sampled sections 2.3–6.20 and the supplier addition ProjectiveConfigurationTheorems §1.4 all hold when recomputed, including on the degenerate and counter-example instances of their Checks. Every manuscript and library locator I checked is where the README says it is, and all 134 cited supplier ids exist. There is one small correction: the description calls six supplier roadmaps that have no pull request yet "consumers". There are no format notes. Three points are left for the human reviewers: this pull request must wait for those six suppliers, and there are two licence questions.

## C01 — The description says every roadmap the README names that is not on main is a consumer, but six of them are suppliers

A reader of the description will take the merge-order paragraph as the full list of what this roadmap waits for. It is not. The description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite."

Six roadmaps break this: HyperfiniteLengthCategories, its Parts II, III, IV and VI, and ExtractionOfGaussianFlagsPartIII.
- They are suppliers of nearly every section. For example, the Dependencies of Layer 2 say "2.4 uses … ExtractionOfGaussianFlagsPartIII §§1.1, 2.11 and 2.17", and those of Layer 1 cite HyperfiniteLengthCategoriesPartVI §§4.13–4.16.
- None of them is on main or in an open pull request.
- None of them appears in the merge-order paragraph.

A sentence that would be right: "Roadmaps on main are cited by name. The README also rests on HyperfiniteLengthCategories and its Parts II, III, IV and VI and on ExtractionOfGaussianFlagsPartIII, which come before it in the merge order and have no pull request yet; this pull request merges after them. Everything else named in the README is a consumer."

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.21 quotient | Λ = ℝ×ℝ lex, N = 0×ℝ, chain val (0,0),(0,1),(1,0) | rel(a,0) = (0,1) ∈ N, rel(b,a) = (1,−1) ∉ N: L_N is a 2-chain, v̄ = 0, 1 | holds | none |
| 0.21 convexity | Λ = ℤ, N = 2ℤ, chain val 0,1,2,3; N = Λ | rel(c,a) = 2 ∈ N, rel(a,b) = 0, rel(c,b) = 1 ∉ N: not transitive; N = Λ gives one point | Check true | none |
| 0.21 strict increase | general a, b with q a < q b | rel(a,b) ∈ N, rel(b,a) ∉ N; rel(b,a) ≤ rel(a,b) would put it in N, so val b − val a > 0, ∉ N | holds | none |
| 0.21 Lean | L = Submodule ℚ (Fin 2 → ℚ), Λ = ℤ, N = ⊥ | instance elaborates; OrdConnected ⊥ by simp; one-tactic probe fails | not padding | none |
| 0.22 stop lemma | bases (e₁,e₂₃,e₂), (e₂,e₁₃,e₃), (e₃,e₁₂,e₁), (e₂₃,e₁₃,e₁₂₃), (e₁₂₃,e₂₃,e₁₃) | all determinants ≡ 1 mod 2; 2·3/10 + 1/20 = 13/20 ≤ 8/10; 2/10 + 1/20 = 1/4 ≤ 3/10 | route closes | none |
| 0.22 Checks | 𝔽₂-lines in 𝔽₂^Trio; ℚ^256 with Φ = 0 for t ≥ 1/4 | Φ(e₁₂₃) = 𝔽₂e₁₂₃ ≠ 0 where Fano fails; ℚ model: (xor) only at t ≥ 1/4, conclusion 0 | consistent | none |
| 0.22 Lean | `decide` on the two bases of its Check; K = ℚ, L = subspaces | (e₂₃,e₁₃,e₁₂₃) basis, (e₁₂,e₁₃,e₂₃) not; instance elaborates | holds | none |
| 2.3 flex | n = 4 with n ↦ n²; flex(Q_i) | 10⁶·1 > 16; 4¹⁰ ≥ 10⁶; Qbits_(i+1)/Qbits_i = 2^(idx^(i+2) − idx^(i+1)) ≥ 4·wind | holds | none |
| 2.6 grids | A = K = on = {1}, B = {1,2}; Rect under block | write(read x) clears position 2; site(k,i) has the memberships of i, points off the sites none | holds | none |
| 2.7 bundle | sizes; drag of the zoom | extent·\|A\| ≤ β³; (extent+1)\|f\| ≤ 2β³ ≤ β^100; \|block{i}\| = \|S\| gives Loud by 2.5(c) | holds | none |
| 3.9 nests | n = 0, k = 2 | single slice (⊥,⊤); dim Nest = 2·dim V; d² doubles; Float fails at c = 1, holds at 2 | holds | none |
| 3.10 grounding | Ridge(water, 509999960); Loud | Q_509999962 is water-moderate; ex_Y(1) = 2(D_Y + dim W) − ex_Y(−1) ≥ prints·(ex_X(1) − 2B) | holds | none |
| 4.11 Fano in Sub V | ℤ³, 𝔽₂³, ℚ³ | right side has index 2 (det 2) and misses (1,1,1); 𝔽₂ dual gives line (1,1,1) ∉ X; over ℚ the meet is 0 | holds | none |
| 4.12 Shoal, marks | dim V = 1, one point, m = 1, const 1/2 and 3/8 | Lk(⊤,⊥) = 1; mark(const_½, 1) ≤ ⊥, at 1/4 not; at s = 1/2 > t/2 the cuts ⊥ against ⊤ fail | holds | none |
| 4.13 piers | braid at (1,1); non-basis q | (1,1) → (0,1) → (1,1); even-weight image has 4^\|R\| < 8^\|R\| tapes | holds | none |
| 4.14 pivot | thresholds; the atom bound | 2s + 9·strip = 0.209 ≤ 0.25; 0.1 − 0.004 = 0.096 ≥ 0.001; (x−1−y)₊² ≤ 2r² + 2(x−r−y)₊² | holds | none |
| 5.16 pivot sector | Ridge(wave, 509999930); 5.15 constants | Q_509999932 is wave-moderate; 0.000999² ≈ 9.98·10⁻⁷ ≥ 10⁻⁸; 0.000098² ≈ 9.6·10⁻⁹ ≥ 10⁻¹⁰ | holds | none |
| 5.17 sampling | EGF-III 2.16(a), η = m/res v(ledgerD); K a point | 1/val η = v(ledgerD)/val m is ledgerD-moderate; η/m ≈ 1/Q_510000000 is beach-tiny; with one sector, dim W = wt | holds | none |
| 5.19(b) Produces | constant cube λ\|S\| on U locPrice-moderate | quadGap = (x−y+z−w)² = 0 on Rect; growth λ⁴\|U\|⁴ ≼ (\|U\|+1)³ iff U locPrice-moderate; tails 0 below Q_102 | holds | none |
| 6.20 first half | EGF §2.7(f); library Equipped.fields | Fields = ledgerD ≤ G, G ≤ H, Produces, Writes, Carries; G < H gives G ≤ H; Gossip(O) through Stack.refl | holds | none |
| PCT §1.4 (addition) | x = a+b+d; dual witnesses | the three elements sum to 3x − x = 2x; y = 2x−a−b−d = w+z−a = v+z−b = v+w−d ∈ A∩B∩D | holds | none |
| description (C01) | suppliers against merge-order paragraph | 6 supplier roadmaps: not on main, no pull request, not listed | sentence false | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.21 | HyperfiniteLengthCategoriesPartIII §0.21 | yes | yes: 2.1, 3.1(a)–(b), 3.2 read in an ordered group; excludes 3.3 | board design |
| 0.21 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes: rel laws (b), (c), (d), (h) | open PR head |
| 0.21 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes | yes: strict increase gives a = b | open PR head |
| 0.21 | ContinuousRankLatticesAndFiltrationsPartIII §3.2 | yes | yes: positive valuation forces modularity | open PR head |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes: (d) averages | board design |
| 1.1 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | heading and contract agree; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartIV §2.5 | yes | heading and contract agree; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartIV §2.6 | yes | heading and contract agree; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartIV §2.7 | yes | heading and contract agree; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartIV §3.9 | yes | heading and contract agree; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartIV §3.10 | yes | heading and contract agree; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartVI §3.10 | yes | yes: (b) d² = pair + pair − 2pair, tail formula | board design |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess, Rect; (e) packets, tapes, pure | board design |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | heading and contract agree; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.15 | yes | yes: slicings; (b) excess, (c) loss edge bound, (d) loss bound | board design |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.16 | yes | yes: bins; (a) trim within center ± h; (c) moments | board design |
| 2.2 | HyperfiniteLengthCategories §3.6 | yes | heading and contract agree; clause not read | board design |
| 2.2 | HyperfiniteLengthCategories §3.8 | yes | heading and contract agree; clause not read | board design |
| 2.2 | HyperfiniteLengthCategories §4.9 | yes | heading and contract agree; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartII §1.1 | yes | heading and contract agree; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes: (d) tiny elements closed under sums, negation | board design |
| 2.2 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes: (a) val the inclusion, an ordered-field embedding | board design |
| 2.2 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes: (d) small types | board design |
| 2.2 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes: (d) averages | board design |
| 2.2 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes: (b)–(d) Qbits, Q_i, QS_i, Slackbits, Slack_i | board design |
| 2.2 | HyperfiniteLengthCategoriesPartIV §1.2 | yes | heading and contract agree; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartIV §3.9 | yes | heading and contract agree; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartVI §2.5 | yes | heading and contract agree; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartVI §2.7 | yes | heading and contract agree; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartVI §3.10 | yes | yes: (b) d² = pair + pair − 2pair, tail formula | board design |
| 2.2 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess, Rect; (e) packets, tapes, pure | board design |
| 2.2 | ExtractionOfGaussianFlagsPartIII §1.1 | yes | heading and contract agree; clause not read | board design |
| 2.2 | ExtractionOfGaussianFlagsPartIII §2.9 | yes | heading and contract agree; clause not read | board design |
| 2.2 | ExtractionOfGaussianFlags §2.7 | yes | yes: (a) located cube, (b) Produces, (f) Fields | open PR head |
| 2.3 | HyperfiniteLengthCategories §2.5 | yes | yes: transfer | board design |
| 2.3 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes: (b)–(d) Qbits, Q_i, QS_i, Slackbits, Slack_i | board design |
| 2.4 | HyperfiniteLengthCategoriesPartII §1.1 | yes | heading and contract agree; clause not read | board design |
| 2.4 | HyperfiniteLengthCategoriesPartII §3.8 | yes | heading and contract agree; clause not read | board design |
| 2.4 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes: (d) averages | board design |
| 2.4 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes: (b)–(d) Qbits, Q_i, QS_i, Slackbits, Slack_i | board design |
| 2.4 | ExtractionOfGaussianFlagsPartIII §1.1 | yes | heading and contract agree; clause not read | board design |
| 2.4 | ExtractionOfGaussianFlagsPartIII §2.11 | yes | heading and contract agree; clause not read | board design |
| 2.4 | ExtractionOfGaussianFlagsPartIII §2.17 | yes | yes: raw cube, (c) raw cube theorem | board design |
| 2.4 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes: (c) Gossip, (d) on every stack | open PR head |
| 2.4 | ExtractionOfGaussianFlags §2.4 | yes | yes: stacks, (b) closure | open PR head |
| 2.4 | ExtractionOfGaussianFlags §2.5 | yes | yes: (a)–(c) recipient, equipment, no port | open PR head |
| 2.5 | HyperfiniteLengthCategoriesPartII §1.1 | yes | heading and contract agree; clause not read | board design |
| 2.5 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | heading and contract agree; clause not read | board design |
| 2.5 | HyperfiniteLengthCategoriesPartVI §2.7 | yes | heading and contract agree; clause not read | board design |
| 2.5 | HyperfiniteLengthCategoriesPartVI §3.10 | yes | yes: (b) d² = pair + pair − 2pair, tail formula | board design |
| 2.5 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess, Rect; (e) packets, tapes, pure | board design |
| 2.5 | ExtractionOfGaussianFlagsPartIII §1.4 | yes | heading and contract agree; clause not read | board design |
| 2.5 | ExtractionOfGaussianFlagsPartIII §2.15 | yes | heading and contract agree; clause not read | board design |
| 2.5 | ExtractionOfGaussianFlagsPartIII §2.17 | yes | yes: raw cube, (c) raw cube theorem | board design |
| 2.6 | HyperfiniteLengthCategories §2.5 | yes | yes: transfer | board design |
| 2.6 | HyperfiniteLengthCategories §3.6 | yes | heading and contract agree; clause not read | board design |
| 2.6 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes: (d) averages | board design |
| 2.6 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess, Rect; (e) packets, tapes, pure | board design |
| 2.6 | SamplingFromExpandingNets §1.2 | yes | yes: (a) balanced maps keep averages | open PR head |
| 2.6 | ExtractionOfGaussianFlagsPartIII §2.17 | yes | yes: raw cube, (c) raw cube theorem | board design |
| 2.7 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes: (d) small types | board design |
| 2.7 | ExtractionOfGaussianFlagsPartIII §1.1 | yes | heading and contract agree; clause not read | board design |
| 2.7 | ExtractionOfGaussianFlagsPartIII §1.8 | yes | heading and contract agree; clause not read | board design |
| 2.7 | ExtractionOfGaussianFlagsPartIII §2.11 | yes | heading and contract agree; clause not read | board design |
| 2.7 | ExtractionOfGaussianFlagsPartIII §2.17 | yes | yes: raw cube, (c) raw cube theorem | board design |
| 2.7 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes: (c) Gossip, (d) on every stack | open PR head |
| 2.7 | ExtractionOfGaussianFlags §2.4 | yes | yes: stacks, (b) closure | open PR head |
| 2.7 | ExtractionOfGaussianFlags §2.5 | yes | yes: (a)–(c) recipient, equipment, no port | open PR head |
| 3.8 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes: (d) tiny elements closed under sums, negation | board design |
| 3.8 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes: (a) val the inclusion, an ordered-field embedding | board design |
| 3.8 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes: (d) small types | board design |
| 3.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes: (b)–(d) Qbits, Q_i, QS_i, Slackbits, Slack_i | board design |
| 3.8 | HyperfiniteLengthCategoriesPartIV §2.7 | yes | heading and contract agree; clause not read | board design |
| 3.8 | HyperfiniteLengthCategoriesPartIV §3.11 | yes | heading and contract agree; clause not read | board design |
| 3.8 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess, Rect; (e) packets, tapes, pure | board design |
| 3.8 | HyperfiniteLengthCategoriesPartVI §4.16 | yes | yes: bins; (a) trim within center ± h; (c) moments | board design |
| 3.9 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes: (d) small types | board design |
| 3.9 | HyperfiniteLengthCategoriesPartIII §4.17 | yes | yes: (d) dim of a product is the sum | board design |
| 3.9 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | heading and contract agree; clause not read | board design |
| 3.9 | HyperfiniteLengthCategoriesPartVI §4.11 | yes | heading and contract agree; clause not read | board design |
| 3.9 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess, Rect; (e) packets, tapes, pure | board design |
| 3.9 | HyperfiniteLengthCategoriesPartVI §4.15 | yes | yes: slicings; (b) excess, (c) loss edge bound, (d) loss bound | board design |
| 3.9 | HyperfiniteLengthCategoriesPartVI §4.16 | yes | yes: bins; (a) trim within center ± h; (c) moments | board design |
| 3.9 | ExtractionOfGaussianFlags §2.4 | yes | yes: stacks, (b) closure | open PR head |
| 3.10 | ExtractionOfGaussianFlags §2.4 | yes | yes: stacks, (b) closure | open PR head |
| 4.11 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes: (b) ⊓ = common elements, ⊔ = sums; (c) dim, leakage | board design |
| 4.11 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | yes: (a) injective or surjective with equal dims is bijective | board design |
| 4.11 | HyperfiniteLengthCategoriesPartIII §3.14 | yes | yes: (a) subobjects, quotients; (b) leakage | board design |
| 4.11 | HyperfiniteLengthCategoriesPartIII §4.15 | yes | heading and contract agree; clause not read | board design |
| 4.11 | ExtractionOfGaussianFlags §2.4 | yes | yes: stacks, (b) closure | open PR head |
| 4.11 | ProjectiveConfigurationTheorems §1.4 | yes | yes: both inclusions under halving | this PR's addition |
| 4.12 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes: (d) tiny elements closed under sums, negation | board design |
| 4.12 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes: (a) val the inclusion, an ordered-field embedding | board design |
| 4.12 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes: (d) averages | board design |
| 4.12 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | yes: leakage laws (a)–(b) | board design |
| 4.12 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes: (b) ⊓ = common elements, ⊔ = sums; (c) dim, leakage | board design |
| 4.12 | HyperfiniteLengthCategoriesPartIII §3.14 | yes | yes: (a) subobjects, quotients; (b) leakage | board design |
| 4.12 | HyperfiniteLengthCategoriesPartIV §1.2 | yes | heading and contract agree; clause not read | board design |
| 4.12 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | heading and contract agree; clause not read | board design |
| 4.12 | HyperfiniteLengthCategoriesPartIV §3.9 | yes | heading and contract agree; clause not read | board design |
| 4.13 | HyperfiniteLengthCategories §2.5 | yes | yes: transfer | board design |
| 4.13 | HyperfiniteLengthCategories §3.7 | yes | yes: ℝˢ a linearly ordered field | board design |
| 4.13 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess, Rect; (e) packets, tapes, pure | board design |
| 4.14 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | heading and contract agree; clause not read | board design |
| 4.14 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess, Rect; (e) packets, tapes, pure | board design |
| 5.15 | HyperfiniteLengthCategories §2.5 | yes | yes: transfer | board design |
| 5.15 | HyperfiniteLengthCategoriesPartIV §3.9 | yes | heading and contract agree; clause not read | board design |
| 5.15 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess, Rect; (e) packets, tapes, pure | board design |
| 5.15 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | heading and contract agree; clause not read | board design |
| 5.15 | HyperfiniteLengthCategoriesPartVI §4.15 | yes | yes: slicings; (b) excess, (c) loss edge bound, (d) loss bound | board design |
| 5.15 | HyperfiniteLengthCategoriesPartVI §4.16 | yes | yes: bins; (a) trim within center ± h; (c) moments | board design |
| 5.16 | HyperfiniteLengthCategoriesPartVI §4.16 | yes | yes: bins; (a) trim within center ± h; (c) moments | board design |
| 5.17 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes: (d) small types | board design |
| 5.17 | ExtractionOfGaussianFlagsPartIII §1.1 | yes | heading and contract agree; clause not read | board design |
| 5.17 | ExtractionOfGaussianFlagsPartIII §2.16 | yes | yes: (a) two-sided sampling | board design |
| 5.17 | HyperfiniteLengthCategoriesPartIII §4.17 | yes | yes: (d) dim of a product is the sum | board design |
| 5.17 | HyperfiniteLengthCategoriesPartVI §4.11 | yes | heading and contract agree; clause not read | board design |
| 5.17 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess, Rect; (e) packets, tapes, pure | board design |
| 5.17 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | heading and contract agree; clause not read | board design |
| 5.17 | ExtractionOfGaussianFlags §2.4 | yes | yes: stacks, (b) closure | open PR head |
| 5.18 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes: (d) small types | board design |
| 5.18 | ExtractionOfGaussianFlagsPartIII §2.10 | yes | heading and contract agree; clause not read | board design |
| 5.18 | ExtractionOfGaussianFlags §2.7 | yes | yes: (a) located cube, (b) Produces, (f) Fields | open PR head |
| 5.19 | HyperfiniteLengthCategories §2.5 | yes | yes: transfer | board design |
| 5.19 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes: (d) small types | board design |
| 5.19 | ExtractionOfGaussianFlags §2.5 | yes | yes: (a)–(c) recipient, equipment, no port | open PR head |
| 5.19 | ExtractionOfGaussianFlags §2.7 | yes | yes: (a) located cube, (b) Produces, (f) Fields | open PR head |
| 5.19 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes: (c) Gossip, (d) on every stack | open PR head |
| 6.20 | ExtractionOfGaussianFlags §2.4 | yes | yes: stacks, (b) closure | open PR head |
| 6.20 | ExtractionOfGaussianFlags §2.5 | yes | yes: (a)–(c) recipient, equipment, no port | open PR head |
| 6.20 | ExtractionOfGaussianFlags §2.7 | yes | yes: (a) located cube, (b) Produces, (f) Fields | open PR head |
| 6.20 | ExtractionOfGaussianFlagsPartII §3.11 | yes | yes: (b) Writes for equipped O | open PR head |
| 6.20 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes: (c) Gossip, (d) on every stack | open PR head |
| 6.20 | ExtractionOfGaussianFlagsPartII §5.26 | yes | yes: (c) Carries for equipped O | open PR head |

- Source locators: all 9 OAI26TSF locators (Theorem 13.5 p. 350, §13.2 p. 352, the four paragraphs of §13.2.5 and Definitions 13.11, 13.13 on pp. 361–365, printed pages read from the running heads) and all 37 OAI26lib file locators of the 22 sections, every declaration name they list present at commit 25d68c0; no `sorry` or `axiom` in those 34 files.
- Library declarations opened at the pins: Mathlib `IsModularLattice.sup_inf_le_assoc_of_le` and the `OrderDual` instance (Mathlib/Order/ModularLattice.lean), `Prod.instLattice` (Mathlib/Order/Lattice.lean; no modular instance on products), `Equiv.Perm.extendDomain` (Mathlib/Logic/Equiv/Basic.lean), `Antisymmetrization`, `Set.OrdConnected`, `LatticeHom`, `AddSubgroup.mem_sup`; Tau Ceti `TauCeti.ConvexSubgroup`, `quotientLinearOrder`, `quotientIsOrderedMonoid` (TauCeti/Algebra/Order/Group/ConvexSubgroup.lean).
- Cross-roadmap citations: 134 (section, id) pairs into 11 roadmaps all resolve (table above); 89 read at the cited clause, 45 checked by heading against the supplier contract.
- Automatic checks: the full gate is OK at 82f4fb3; dependency check 157 roadmaps, 844 edges, 0 problems; section check 0 findings; both this Suggested.lean and ProjectiveConfigurationTheorems/Suggested.lean elaborate with only `sorry` warnings.
- `#check @` of the 4 declarations: every binder is in its own signature and the generality matches README 0.21 and 0.22. The one-tactic probe (simp, rfl, infer_instance, decide) closes neither theorem.
- Supplier addition: ProjectiveConfigurationTheorems §1.4 stands after 1.3 and before Examples, takes the next free id, and leaves every old line unchanged. Its declaration is appended at the end of the file, and no other roadmap or Mathlib states the inclusion.
- Filed text: 20 sections and the 2 additions of board issue 42166 compared; departures: none (the §12 addition is 0.21 here, its supplier ContinuousRankLatticesAndFiltrationsPartIII being still a pull request).

Downstream use: 6.20 Fields(O, P), 8 clauses: scales G, H → HyperfiniteLengthCategoriesPartII §1.2; length categories C, E and object O → HyperfiniteLengthCategoriesPartIII §§2.4, 3.9; recipient, equipment, no port → ExtractionOfGaussianFlags §2.5(a)–(c); ledgerD ≤ G, G ≤ H → ExtractionOfGaussianFlags §2.5(b); Produces → 5.19(b); Writes → ExtractionOfGaussianFlagsPartII §3.11(b); Carries → ExtractionOfGaussianFlagsPartII §5.26(c); Gossip(O) → ExtractionOfGaussianFlagsPartII §4.15(d) with ExtractionOfGaussianFlags §2.4(b).
Downstream use: 5.19(b) Produces(V), 7 clauses: ledgerD → ExtractionOfGaussianFlags Conventions; Gossip(V) → ExtractionOfGaussianFlagsPartII §4.15(c); no port → ExtractionOfGaussianFlags §2.5(c); stack → ExtractionOfGaussianFlags §2.4; located cube → ExtractionOfGaussianFlags §2.7(a) through 5.18(c); rows ≤ rowCap → 2.2(d); raw cube → ExtractionOfGaussianFlagsPartIII §2.17(c) through 2.4(b).
Downstream use: 0.21 in Lean, 6 clauses: lattice, linearly ordered abelian group, convex subgroup (`AddSubgroup`, `Set.OrdConnected`), lattice homomorphism, modular lattice → Mathlib; quotient → `exists_valuationQuotient`; a test instance at Λ = ℤ, N = ⊥ elaborates.
Downstream use: 0.22 in Lean, 5 clauses: linearly ordered field, modular lattice with ⊥, antitone family → Mathlib; forms and bases → `Trio`, `IsFormBasis`; a test instance over ℚ with subspace lattices elaborates.

Overlap check: read ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, SamplingFromExpandingNets, SamplingFromExpandingNetsPartII and ObstructionToMixingPartIII (closest open); no roadmap on main or by results listed. Nothing is shared: stacks, located cubes and the fields are owned by ExtractionOfGaussianFlags, gossip, Writes and Carries by ExtractionOfGaussianFlagsPartII, and balanced maps by SamplingFromExpandingNets, all cited here. The marks of SamplingFromExpandingNets §2.12 and the rotor of ObstructionToMixingPartIII are other objects.

Source independence: 12 passages compared with 2 sources: the Comparison paragraphs of 2.4, 2.7, 3.10, 4.11, 4.14, 5.16, 5.18 and 6.20 against OAI26TSF pp. 352 and 361–365, and the statements of 0.22, 4.11, 4.12 and 6.20 against Reef/Trio, Reef/Two, Reef/Shoal and Fields. The longest shared run is six words of technical description, in 5.16 (OAI26TSF line 18206) and 3.10 (line 18069). Largest share: OAI26lib, 37 of 46 locators. Contents compared with OAI26lib (a tree of files, no chapters) and OAI26TSF §13.2.5: independent. The sections are the filed text's, in the order the needs force (1.1 → 3.8 → 3.9 → 3.10; 2.2, 2.3 → 2.4 → 2.5 → 2.7; 4.11 → 4.12 → 4.14; 5.15 → 5.16 → 5.17 → 5.18 → 5.19 → 6.20).
Research link: Layers 1–6 prove the first half of the extraction theorem for Gaussian flags (OpenAI 2026, OAI26TSF Theorem 13.5), which that collection's formal proofs apply toward zeros and ranks of elliptic L-functions and finiteness of Tate–Shafarevich groups. 1.1(a) is the CN inequality of CAT(0) geometry, and 4.11 a lattice form of Fano's theorem on diagonal points. Rests on the README and OAI26TSF §13.2.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for 5.19(b) and 6.20, which the OpenAI collection carries (Reef/Produce.lean and Fields.lean, read). 0.21, 0.22 and ProjectiveConfigurationTheorems §1.4 generalise its Shoal, Trio.stop and Two.fano. Field: mathematics. No cited author is the pull request's author.

## Not verifiable

- The cited sections of HyperfiniteLengthCategories, its Parts II, III, IV and VI, and ExtractionOfGaussianFlagsPartIII exist only as board designs. They were read there, and their ids can still move before they reach main.
- ExtractionOfGaussianFlagsPartV exists only as a filed target. What the Downstream consumers say of it was checked against that filed text.
- The library's proofs were read as text and nothing was built, so "closed term" rests on reading the files (no `sorry` or `axiom` in them).

## Source issues

- none

## For the human reviewers

- Merge order: almost every section cites HyperfiniteLengthCategories, its Parts II, III, IV and VI, or ExtractionOfGaussianFlagsPartIII. None of these is on main or in an open pull request; they are board designs. This pull request cannot merge before them.
- Licence: `abbrev Trio` in TauCetiRoadmap/ExtractionOfGaussianFlagsPartIV/Suggested.lean is the same as `Trio` in openai/math, lean/OAI/NumberTheory/EllipticRank/XTR/Reef/Trio.lean. `stop_of_fano` generalises that file's `Trio.stop`. The repository is Apache-2.0, with its copyright placeholder left blank.
- Licence: the package's sources.toml gives both sources, fetched from raw.githubusercontent.com/openai/math, the licence class author-page. Whether the publisher's own repository counts as an author's page is for a human to decide.
