# Review of ExtractionOfGaussianFlagsPartIV (pull request #9337 at 82f4fb3)
**Verdict:** accepted

**Summary.** Accepted: no finding. This second full review recomputed Layer 0 (the valuation quotient modulo a convex subgroup and the stop lemma), every sampled section from 2.2 to 5.18, the headlines 5.19(b) and 6.20 and the supplier addition ProjectiveConfigurationTheorems §1.4; all hold, on the degenerate and counter-example instances of their Checks as well. The earlier review had no finding; its one small correction, on the description, is not repaired (neither the head nor the description changed) and is repeated as C01. There is one format note. Three points are left for the human reviewers: six suppliers have no pull request yet, and there are two licence questions.

## C01 — The description says every roadmap the README names that is not on main is a consumer, but six of them are suppliers

A reader takes the merge-order paragraph as the full list of what this pull request waits for, and it is not. The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite."

HyperfiniteLengthCategories, its Parts II, III, IV and VI, and ExtractionOfGaussianFlagsPartIII are suppliers of nearly every section: the Dependencies of Layer 2 say "2.4 uses … ExtractionOfGaussianFlagsPartIII §§1.1, 2.11 and 2.17", and those of Layer 1 cite HyperfiniteLengthCategoriesPartVI §§3.10, 4.13, 4.14, 4.15 and 4.16. None of the six is on main or in an open pull request, and none is in the merge-order paragraph.

A sentence that would be right: "Roadmaps on main are cited by name. The README also rests on HyperfiniteLengthCategories and its Parts II, III, IV and VI and on ExtractionOfGaussianFlagsPartIII, which come before it in the merge order and have no pull request yet; this pull request merges after them. Everything else named in the README is a consumer."

## N01 — Most `*Needs:*` lines name their supplier sections only by pointing at the layer's Dependencies paragraph

Nineteen sections write "the sections of … that the Dependencies of this layer list for this section" (for example 2.4, line 255), so a reader of one section must go to the end of its layer for the ids. The Dependencies paragraphs do carry every id, section by section, so nothing is lost; writing the ids on the line itself would save the step.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.21 quotient | Λ = ℝ×ℝ lex, N = 0×ℝ, chain val (0,0), (0,1), (1,0) | rel(a,0) = (0,1) ∈ N; rel(b,a) = (1,−1) ∉ N; L_N a 2-chain | holds | none |
| 0.21 convexity Check | Λ = ℤ, N = 2ℤ, chain val 0,1,2,3 | rel(c,a) = 2 ∈ N, rel(a,b) = 0, rel(c,b) = 1 ∉ N | Check true | none |
| 0.21 strict increase | q a < q b in general | val b − val a = rel(b,a) − rel(a,b); ≤ 0 or ∈ N would force rel(b,a) ∈ N | holds | none |
| 0.21 pentagon | 0 < a < c < 1, b; val 0,1,1,1,2 | (V1) forces val a = val c, rel(c,a) = 0: a, c identified, quotient modular | holds | none |
| 0.21 Lean | L = Submodule ℚ (Fin 2 → ℚ), Λ = ℤ; Λ trivial | instance elaborates; N = Λ gives q a ≤ q b always; simp, aesop, exact? fail | not padding | none |
| 0.22 stop lemma | l, μ, h = 1/10, 3/10, 8/10; seven bases | 2μ + 1/20 = 13/20 ≤ 8/10; 2l + 1/20 = 1/4 ≤ 3/10; e₂₃ ⊕ e₁₃ = e₁₂ | route closes | none |
| 0.22 Checks | 𝔽₂-lines in 𝔽₂^Trio; ℚ^256, Φ = 0 for t ≥ 1/4 | nonzero combination of a basis = nonzero linear form ∘ bijection; (xor) left side 0 | consistent | none |
| 0.22 Lean | `decide` on four triples | (e₂₃,e₁₃,e₁₂₃), (e₁,e₂₃,e₂), (e₁₂₃,e₂₃,e₁₃) bases; (e₁₂,e₁₃,e₂₃) not | matches README | none |
| 2.2(c), (d) | u = 1, r = ±1/2; sizes | 1/4 + 9/4 = 5/2 = 2(1 + 1/4); 1 ≤ 2·1/4 + 2·1/4; 2^60·β^1502·Slack ≤ β^1504 | holds | none |
| 2.3 flex | n = 4 with n²; n < 4; Q_i | 10⁶ > 16; flex(0) = 0; Qbits_(i+1)/Qbits_i = 2^(idx^(i+2) − idx^(i+1)) ≥ 4·wind | holds | none |
| 2.4 (read for 2.5) | i ∈ deck, n = 0 | echo({i},1) ≥ r·dim V/(4·10⁶); share ≥ 1/8; c₀ = 8·16·10¹²; n = 0 gives \|S\| + 1 < 1 | holds | none |
| 2.5 zoom | m = ⌊n/4⌋ = 0, 1; n′ = n·Q_(i+1) | (4m+3+1/Q₀)/(m+1/Q₀) ≤ 4 + 3Q₀, equality-near at m = 0; ratio ≤ 4(k+1)³/Q_(i+1)² | holds | none |
| 2.6 grids | A = K = on = {1}, B = {1,2} | write(read x) clears position 2; read∘write = id; \|block{i}\| = \|on\| | holds | none |
| 2.7 bundle | sizes | Slack₇₀₀₀₀₀₀₀₁·\|A\| ≤ β gives extent·\|A\| ≤ β³; (extent+1)\|f\| ≤ 2β³ ≤ β^100 | holds | none |
| 3.8 bins | Ridge(water, 509999960), (water, 509999990) | Q_509999962 water-moderate; Q_509999992 not; ex(X(u), trim X(s), r+2) ≤ 2ex + 2·0 | holds | none |
| 3.10 (read for 3.8) | Loud after grounding | ex_Y(1) ≥ 2·prints(D − B + dim V) − prints·ex_X(−1) = prints(ex_X(1) − 2B) | holds | none |
| 4.11 Fano in Sub V | ℤ³, 𝔽₂³, ℚ³; dual planes | meets (0,1,1), (1,0,1), (1,1,0): even-sum sublattice misses (1,1,1); dual meets in line (1,1,1) over 𝔽₂, 0 over ℚ | holds | none |
| 4.12 marks | dim V = 1; const 1/2; const 3/8 | Lk(⊤,⊥) = 1; mark(·,1) ≤ ⊥, mark(·,1/4) not; s = 1/2 > t/2 fails; atoms x ≥ t, x+y < s give y < −strip | holds | none |
| 4.13 piers | braid at (1,1); non-basis | (1,1) → (0,1) → (1,1); (e₁₂,e₁₃,e₂₃) takes 4 even-weight values, 4^\|R\| < 8^\|R\| | holds | none |
| 4.14 pivot | xor and ind thresholds; one atom | 2(s+strip) + 2strip ≤ t − 5strip iff 2s + 9strip ≤ t; 0.209 ≤ 0.25; 0.096 ≥ 0.001; (x−1−y)₊² ≤ 2r² + 2(x−r−y)₊² | holds | none |
| 5.15 sides | plus, minus; constants | l ≤ 2/10000 ≤ strip; (strip − grain)² ≈ 10⁻⁶ ≥ 10⁻⁸; (10⁻⁴ − grain − 10⁻⁶)² ≈ 9.6·10⁻⁹ ≥ 10⁻¹⁰ | holds | none |
| 5.16 pivot sector | Ridge(wave, 509999930) | Q_509999932 wave-moderate; QS_509999930 = beach; weight mild needs \|s\| pebble-moderate in (escape) | holds | none |
| 5.17 sampling | η = m/res v(ledgerD); K a point | 1/val η = v(ledgerD)/val m, ledgerD-moderate; η/m beach-tiny; one sector: dim W = wt | holds | none |
| 5.18 reset | change at (a, ∅); tails | change ≤ 3D/t + (2/t + t)·D(X(∅),0), t = v(wave); grain² wave-tiny, not water-tiny | holds | none |
| 5.19(b) Produces | const_(λ\|S\|) on dim 1 | quadGap of constants (x−y+z−w)² = 0 on Rect; λ⁴\|U\|⁴ ≼ (\|U\|+1)³ iff \|U\| locPrice-moderate; eight clauses of the located cube matched | holds | none |
| 6.20 first half | Fields against the library term | (coarse, fine.le, produces, writes, carries): ledgerD ≤ G, G ≤ H from G < H, Gossip through Stack.refl | holds | none |
| PCT §1.4 (addition) | x = a+b+d; dual witnesses | (x−a)+(x−b)+(x−d) = 2x; y = 2x−a−b−d = w+z−a = v+z−b = v+w−d | holds | none |
| description (C01) | suppliers against the merge-order paragraph | 6 supplier roadmaps: not on main, no pull request, not listed | sentence false | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.21 | HyperfiniteLengthCategoriesPartIII §0.21 | yes | yes: reads §§2.1, 3.1(a)–(b), 3.2 in an ordered group; excludes 3.3 | board design |
| 0.21 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes: (b), (c), (d), (h) as the route uses them | open pull request head |
| 0.21 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes | yes: (a), equal values on a ≤ b force a = b | open pull request head |
| 0.21 | ContinuousRankLatticesAndFiltrationsPartIII §3.2 | yes | yes: a positive valuation forces modularity | open pull request head |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | yes | heading agrees with the contract; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | heading agrees with the contract; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartIV §2.5 | yes | heading agrees with the contract; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartIV §2.6 | yes | heading agrees with the contract; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartIV §2.7 | yes | heading agrees with the contract; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartIV §3.9 | yes | heading agrees with the contract; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartIV §3.10 | yes | heading agrees with the contract; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartVI §3.10 | yes | heading agrees with the contract; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess from tails, Rect, flatness | board design |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | heading agrees with the contract; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.15 | yes | heading agrees with the contract; clause not read | board design |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.16 | yes | heading agrees with the contract; clause not read | board design |
| 2.2 | HyperfiniteLengthCategories §3.6 | yes | heading agrees with the contract; clause not read | board design |
| 2.2 | HyperfiniteLengthCategories §3.8 | yes | heading agrees with the contract; clause not read | board design |
| 2.2 | HyperfiniteLengthCategories §4.9 | yes | heading agrees with the contract; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartII §1.1 | yes | heading agrees with the contract; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartII §1.2 | yes | heading agrees with the contract; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartII §2.6 | yes | heading agrees with the contract; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartII §2.7 | yes | heading agrees with the contract; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartII §4.12 | yes | heading agrees with the contract; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes: (b) Qbits_i = 2^(idx^(i+1)), Q_i = 2^Qbits_i, gaps | board design |
| 2.2 | HyperfiniteLengthCategoriesPartIV §1.2 | yes | heading agrees with the contract; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartIV §3.9 | yes | heading agrees with the contract; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartVI §2.5 | yes | heading agrees with the contract; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartVI §2.7 | yes | heading agrees with the contract; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartVI §3.10 | yes | heading agrees with the contract; clause not read | board design |
| 2.2 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess from tails, Rect, flatness | board design |
| 2.2 | ExtractionOfGaussianFlagsPartIII §1.1 | yes | heading agrees with the contract; clause not read | board package |
| 2.2 | ExtractionOfGaussianFlagsPartIII §2.9 | yes | heading agrees with the contract; clause not read | board package |
| 2.2 | ExtractionOfGaussianFlags §2.7 | yes | yes: (a) LocStep and located cubes, (b) Produces, (f) Fields | open pull request head |
| 2.3 | HyperfiniteLengthCategories §2.5 | yes | heading agrees with the contract; clause not read | board design |
| 2.3 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes: (b) Qbits_i = 2^(idx^(i+1)), Q_i = 2^Qbits_i, gaps | board design |
| 2.4 | HyperfiniteLengthCategoriesPartII §1.1 | yes | heading agrees with the contract; clause not read | board design |
| 2.4 | HyperfiniteLengthCategoriesPartII §3.8 | yes | heading agrees with the contract; clause not read | board design |
| 2.4 | HyperfiniteLengthCategoriesPartII §4.12 | yes | heading agrees with the contract; clause not read | board design |
| 2.4 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes: (b) Qbits_i = 2^(idx^(i+1)), Q_i = 2^Qbits_i, gaps | board design |
| 2.4 | ExtractionOfGaussianFlagsPartIII §1.1 | yes | heading agrees with the contract; clause not read | board package |
| 2.4 | ExtractionOfGaussianFlagsPartIII §2.11 | yes | heading agrees with the contract; clause not read | board package |
| 2.4 | ExtractionOfGaussianFlagsPartIII §2.17 | yes | heading agrees with the contract; clause not read | board package |
| 2.4 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes: (c) Gossip, (d) on every stack of an equipped O | open pull request head |
| 2.4 | ExtractionOfGaussianFlags §2.4 | yes | yes: stacks; (b) closure, O a stack of O | open pull request head |
| 2.4 | ExtractionOfGaussianFlags §2.5 | yes | yes: (a)–(c) recipient, equipment (ledgerD ≤ G < H), no port | open pull request head |
| 2.5 | HyperfiniteLengthCategoriesPartII §1.1 | yes | heading agrees with the contract; clause not read | board design |
| 2.5 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | heading agrees with the contract; clause not read | board design |
| 2.5 | HyperfiniteLengthCategoriesPartVI §2.7 | yes | heading agrees with the contract; clause not read | board design |
| 2.5 | HyperfiniteLengthCategoriesPartVI §3.10 | yes | heading agrees with the contract; clause not read | board design |
| 2.5 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess from tails, Rect, flatness | board design |
| 2.5 | ExtractionOfGaussianFlagsPartIII §1.4 | yes | heading agrees with the contract; clause not read | board package |
| 2.5 | ExtractionOfGaussianFlagsPartIII §2.15 | yes | heading agrees with the contract; clause not read | board package |
| 2.5 | ExtractionOfGaussianFlagsPartIII §2.17 | yes | heading agrees with the contract; clause not read | board package |
| 2.6 | HyperfiniteLengthCategories §2.5 | yes | heading agrees with the contract; clause not read | board design |
| 2.6 | HyperfiniteLengthCategories §3.6 | yes | heading agrees with the contract; clause not read | board design |
| 2.6 | HyperfiniteLengthCategoriesPartII §4.12 | yes | heading agrees with the contract; clause not read | board design |
| 2.6 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess from tails, Rect, flatness | board design |
| 2.6 | SamplingFromExpandingNets §1.2 | yes | yes: (a) balanced maps keep averages | open pull request head |
| 2.6 | ExtractionOfGaussianFlagsPartIII §2.17 | yes | heading agrees with the contract; clause not read | board package |
| 2.7 | HyperfiniteLengthCategoriesPartII §2.7 | yes | heading agrees with the contract; clause not read | board design |
| 2.7 | ExtractionOfGaussianFlagsPartIII §1.1 | yes | heading agrees with the contract; clause not read | board package |
| 2.7 | ExtractionOfGaussianFlagsPartIII §1.8 | yes | heading agrees with the contract; clause not read | board package |
| 2.7 | ExtractionOfGaussianFlagsPartIII §2.11 | yes | heading agrees with the contract; clause not read | board package |
| 2.7 | ExtractionOfGaussianFlagsPartIII §2.17 | yes | heading agrees with the contract; clause not read | board package |
| 2.7 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes: (c) Gossip, (d) on every stack of an equipped O | open pull request head |
| 2.7 | ExtractionOfGaussianFlags §2.4 | yes | yes: stacks; (b) closure, O a stack of O | open pull request head |
| 2.7 | ExtractionOfGaussianFlags §2.5 | yes | yes: (a)–(c) recipient, equipment (ledgerD ≤ G < H), no port | open pull request head |
| 3.8 | HyperfiniteLengthCategoriesPartII §1.2 | yes | heading agrees with the contract; clause not read | board design |
| 3.8 | HyperfiniteLengthCategoriesPartII §2.6 | yes | heading agrees with the contract; clause not read | board design |
| 3.8 | HyperfiniteLengthCategoriesPartII §2.7 | yes | heading agrees with the contract; clause not read | board design |
| 3.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes: (b) Qbits_i = 2^(idx^(i+1)), Q_i = 2^Qbits_i, gaps | board design |
| 3.8 | HyperfiniteLengthCategoriesPartIV §2.7 | yes | heading agrees with the contract; clause not read | board design |
| 3.8 | HyperfiniteLengthCategoriesPartIV §3.11 | yes | heading agrees with the contract; clause not read | board design |
| 3.8 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess from tails, Rect, flatness | board design |
| 3.8 | HyperfiniteLengthCategoriesPartVI §4.16 | yes | heading agrees with the contract; clause not read | board design |
| 3.9 | HyperfiniteLengthCategoriesPartII §2.7 | yes | heading agrees with the contract; clause not read | board design |
| 3.9 | HyperfiniteLengthCategoriesPartIII §4.17 | yes | heading agrees with the contract; clause not read | board design |
| 3.9 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | heading agrees with the contract; clause not read | board design |
| 3.9 | HyperfiniteLengthCategoriesPartVI §4.11 | yes | heading agrees with the contract; clause not read | board design |
| 3.9 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess from tails, Rect, flatness | board design |
| 3.9 | HyperfiniteLengthCategoriesPartVI §4.15 | yes | heading agrees with the contract; clause not read | board design |
| 3.9 | HyperfiniteLengthCategoriesPartVI §4.16 | yes | heading agrees with the contract; clause not read | board design |
| 3.9 | ExtractionOfGaussianFlags §2.4 | yes | yes: stacks; (b) closure, O a stack of O | open pull request head |
| 3.10 | ExtractionOfGaussianFlags §2.4 | yes | yes: stacks; (b) closure, O a stack of O | open pull request head |
| 4.11 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes: (b) ⊓ = common elements, ⊔ = sums, modular; (c) dim has (V1), leakage | board design |
| 4.11 | HyperfiniteLengthCategoriesPartIII §3.13 | yes | heading agrees with the contract; clause not read | board design |
| 4.11 | HyperfiniteLengthCategoriesPartIII §3.14 | yes | heading agrees with the contract; clause not read | board design |
| 4.11 | HyperfiniteLengthCategoriesPartIII §4.15 | yes | heading agrees with the contract; clause not read | board design |
| 4.11 | ExtractionOfGaussianFlags §2.4 | yes | yes: stacks; (b) closure, O a stack of O | open pull request head |
| 4.11 | ProjectiveConfigurationTheorems §1.4 | yes | yes: both inclusions under halving | this pull request's addition |
| 4.12 | HyperfiniteLengthCategoriesPartII §1.2 | yes | heading agrees with the contract; clause not read | board design |
| 4.12 | HyperfiniteLengthCategoriesPartII §2.6 | yes | heading agrees with the contract; clause not read | board design |
| 4.12 | HyperfiniteLengthCategoriesPartII §4.12 | yes | heading agrees with the contract; clause not read | board design |
| 4.12 | HyperfiniteLengthCategoriesPartIII §2.8 | yes | heading agrees with the contract; clause not read | board design |
| 4.12 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes: (b) ⊓ = common elements, ⊔ = sums, modular; (c) dim has (V1), leakage | board design |
| 4.12 | HyperfiniteLengthCategoriesPartIII §3.14 | yes | heading agrees with the contract; clause not read | board design |
| 4.12 | HyperfiniteLengthCategoriesPartIV §1.2 | yes | heading agrees with the contract; clause not read | board design |
| 4.12 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | heading agrees with the contract; clause not read | board design |
| 4.12 | HyperfiniteLengthCategoriesPartIV §3.9 | yes | heading agrees with the contract; clause not read | board design |
| 4.13 | HyperfiniteLengthCategories §2.5 | yes | heading agrees with the contract; clause not read | board design |
| 4.13 | HyperfiniteLengthCategories §3.7 | yes | heading agrees with the contract; clause not read | board design |
| 4.13 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess from tails, Rect, flatness | board design |
| 4.14 | HyperfiniteLengthCategoriesPartIV §1.4 | yes | heading agrees with the contract; clause not read | board design |
| 4.14 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess from tails, Rect, flatness | board design |
| 5.15 | HyperfiniteLengthCategories §2.5 | yes | heading agrees with the contract; clause not read | board design |
| 5.15 | HyperfiniteLengthCategoriesPartIV §3.9 | yes | heading agrees with the contract; clause not read | board design |
| 5.15 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess from tails, Rect, flatness | board design |
| 5.15 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | heading agrees with the contract; clause not read | board design |
| 5.15 | HyperfiniteLengthCategoriesPartVI §4.15 | yes | heading agrees with the contract; clause not read | board design |
| 5.15 | HyperfiniteLengthCategoriesPartVI §4.16 | yes | heading agrees with the contract; clause not read | board design |
| 5.16 | HyperfiniteLengthCategoriesPartVI §4.16 | yes | heading agrees with the contract; clause not read | board design |
| 5.17 | HyperfiniteLengthCategoriesPartII §2.7 | yes | heading agrees with the contract; clause not read | board design |
| 5.17 | ExtractionOfGaussianFlagsPartIII §1.1 | yes | heading agrees with the contract; clause not read | board package |
| 5.17 | ExtractionOfGaussianFlagsPartIII §2.16 | yes | yes: (a) two-sided sampling with 1/val η moderate | board package |
| 5.17 | HyperfiniteLengthCategoriesPartIII §4.17 | yes | heading agrees with the contract; clause not read | board design |
| 5.17 | HyperfiniteLengthCategoriesPartVI §4.11 | yes | heading agrees with the contract; clause not read | board design |
| 5.17 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes: (d) excess from tails, Rect, flatness | board design |
| 5.17 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | heading agrees with the contract; clause not read | board design |
| 5.17 | ExtractionOfGaussianFlags §2.4 | yes | yes: stacks; (b) closure, O a stack of O | open pull request head |
| 5.18 | HyperfiniteLengthCategoriesPartII §2.7 | yes | heading agrees with the contract; clause not read | board design |
| 5.18 | ExtractionOfGaussianFlagsPartIII §2.10 | yes | heading agrees with the contract; clause not read | board package |
| 5.18 | ExtractionOfGaussianFlags §2.7 | yes | yes: (a) LocStep and located cubes, (b) Produces, (f) Fields | open pull request head |
| 5.19 | HyperfiniteLengthCategories §2.5 | yes | heading agrees with the contract; clause not read | board design |
| 5.19 | HyperfiniteLengthCategoriesPartII §2.7 | yes | heading agrees with the contract; clause not read | board design |
| 5.19 | ExtractionOfGaussianFlags §2.5 | yes | yes: (a)–(c) recipient, equipment (ledgerD ≤ G < H), no port | open pull request head |
| 5.19 | ExtractionOfGaussianFlags §2.7 | yes | yes: (a) LocStep and located cubes, (b) Produces, (f) Fields | open pull request head |
| 5.19 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes: (c) Gossip, (d) on every stack of an equipped O | open pull request head |
| 6.20 | ExtractionOfGaussianFlags §2.4 | yes | yes: stacks; (b) closure, O a stack of O | open pull request head |
| 6.20 | ExtractionOfGaussianFlags §2.5 | yes | yes: (a)–(c) recipient, equipment (ledgerD ≤ G < H), no port | open pull request head |
| 6.20 | ExtractionOfGaussianFlags §2.7 | yes | yes: (a) LocStep and located cubes, (b) Produces, (f) Fields | open pull request head |
| 6.20 | ExtractionOfGaussianFlagsPartII §3.11 | yes | yes: (b) Writes(O) for equipped O | open pull request head |
| 6.20 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes: (c) Gossip, (d) on every stack of an equipped O | open pull request head |
| 6.20 | ExtractionOfGaussianFlagsPartII §5.26 | yes | yes: (c) Carries(O, P) for equipped O | open pull request head |

- Source locators: all 9 OAI26TSF locators read in the text (Theorem 13.5 at OAI26TSF line 17455 on p. 350; §13.2 on p. 352; §13.2.5, its four paragraphs and Definitions 13.11, 13.13 on pp. 361–365, pages from the running heads); the 34 OAI26lib files of the 22 locator lines read at commit 25d68c0, 170 listed declaration names present, no `sorry` or `axiom`.
- Sampled sections against the library: Surf, Smooth, Loud, Ground, reed_card (2.2); flex_div, flex_bank, flex_Q (2.3); zoom_escape, zoom_tail, zoom_loud (2.5); Geo, block, read, write (2.6); furnish, bundle (2.7); Ridge, brake, Weir, arch (3.8); Two, Fano (4.11); Shoal, mark_* (4.12); Trio.stop, beam, xor (4.13); Silent, hush, ring_pivot (4.14); Pick, signal, mass_high (5.15); pivot (5.16); Roll.cool, Dock (5.17); Reset, Dock.locate (5.18): hypotheses and constants agree.
- Library declarations opened at the pins: Mathlib `IsModularLattice.sup_inf_le_assoc_of_le` and the `OrderDual` instance (Mathlib/Order/ModularLattice.lean), `Prod.instLattice` (Mathlib/Order/Lattice.lean; no modular instance on products found), `Equiv.Perm.extendDomain` (Mathlib/Logic/Equiv/Basic.lean), the files of `Antisymmetrization`, `Set.OrdConnected`, `LatticeHom`, `AddSubgroup`; Tau Ceti `TauCeti.ConvexSubgroup` (a `Subgroup` of a partially ordered group with order-connected carrier), `quotientLinearOrder`, `quotientIsOrderedMonoid` (TauCeti/Algebra/Order/Group/ConvexSubgroup.lean). Neither library states 0.21, 0.22 or the Fano inequality.
- Cross-roadmap citations: 134 (section, id) pairs into 11 roadmaps all resolve (table above); 44 read at the cited clause, 90 checked by heading against the supplier contract. CATZeroSpaces §1.1 (on main) is the CN inequality, as the classification of 1.1 says.
- Automatic checks, run again: dependency check 163 roadmaps, 884 edges, 0 problems; section check 0 findings; `Suggested.lean` elaborates with two `sorry` warnings and nothing else; nothing changes outside this folder and ProjectiveConfigurationTheorems.
- `#check @` of the 4 declarations: every binder is in its own signature; the generality equals README 0.21 and 0.22. The one-tactic probe closes neither theorem.
- Supplier addition: ProjectiveConfigurationTheorems §1.4 follows 1.3 and precedes Examples, takes the next free id, changes no old line; its declaration is appended after the namespace's end under its full name; its three Checks recomputed.
- Filed text: 20 sections and the 2 additions of board issue 42166 compared (§§1–7, 11–14 and 20 clause by clause, the rest by their constants, every one of which the README carries); departures: none. The addition of §12 is 0.21 here, its supplier still being a pull request; the addition "written in HLC-III §8" is followed to HyperfiniteLengthCategoriesPartIII §0.21.

Downstream use: 6.20 Fields(O, P), 8 clauses: scales G, H → HyperfiniteLengthCategoriesPartII §1.2; length categories and O → HyperfiniteLengthCategoriesPartIII §§2.4, 3.9; recipient, equipment, no port → ExtractionOfGaussianFlags §2.5(a)–(c); ledgerD ≤ G, G ≤ H → ExtractionOfGaussianFlags §2.5(b); Produces → 5.19(b); Writes → ExtractionOfGaussianFlagsPartII §3.11(b); Carries → ExtractionOfGaussianFlagsPartII §5.26(c); Gossip(O) → ExtractionOfGaussianFlagsPartII §4.15(d) with ExtractionOfGaussianFlags §2.4(b).
Downstream use: 5.19(b) Produces(V), 7 clauses: ledgerD → ExtractionOfGaussianFlags Conventions; Gossip(V) → ExtractionOfGaussianFlagsPartII §4.15(c); no port → ExtractionOfGaussianFlags §2.5(c); stack → ExtractionOfGaussianFlags §2.4; located cube, its eight conditions → ExtractionOfGaussianFlags §2.7(a) through 5.18(b)–(c); rows ≤ rowCap → 2.2(d); raw cube → ExtractionOfGaussianFlagsPartIII §2.17(c) through 2.4(b).
Downstream use: 0.21 in Lean, 6 clauses: lattice, linearly ordered abelian group, convex subgroup (`AddSubgroup`, `Set.OrdConnected`), lattice homomorphism, modular lattice → Mathlib; quotient → `exists_valuationQuotient`; a test instance at Λ = ℤ elaborates.
Downstream use: 0.22 in Lean, 5 clauses: linearly ordered field, modular lattice with ⊥, antitone family → Mathlib; forms and bases → `Trio`, `IsFormBasis`; a test instance over ℚ with a subspace lattice elaborates.

Overlap check: read ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, SamplingFromExpandingNets (closest open; SamplingFromExpandingNetsPartII and ObstructionToMixingPartIII by their headings); no roadmap on main or by results listed. Nothing shared: stacks, located cubes and the fields are owned by ExtractionOfGaussianFlags, gossip, Writes and Carries by ExtractionOfGaussianFlagsPartII, balanced maps by SamplingFromExpandingNets, the real-valued quotient by ContinuousRankLatticesAndFiltrationsPartIII §3.3, all cited here.

Source independence: 11 passages compared with 2 sources: the Comparison paragraphs of 2.4, 2.7, 3.10, 4.14, 5.16, 5.18 and 6.20 against OAI26TSF pp. 352 and 361–365, and the statements of 0.22, 2.2, 4.12 and 5.15 against Reef/Trio, Reef/Surf, Reef/Mark and Reef/Side; none shared beyond quoted paragraph titles and runs of about six words of technical description (OAI26TSF lines 18069, 18206). Largest share: OAI26lib, 37 of 46 locators. Contents compared with OAI26lib (a tree of files, no chapters) and OAI26TSF §13.2.5: independent; the sections are the filed text's, in the order the needs force (1.1 → 3.8 → 3.9 → 3.10; 2.2, 2.3 → 2.4 → 2.5 → 2.7; 4.11 → 4.12 → 4.14; 5.15 → 5.16 → 5.17 → 5.18 → 5.19 → 6.20).
Research link: Layers 1–6 prove the first half of the extraction theorem for Gaussian flags (OpenAI 2026, OAI26TSF Theorem 13.5), which that collection's formal proofs apply toward zeros and ranks of elliptic L-functions and finiteness of Tate–Shafarevich groups. 1.1(a) is the CN inequality of CAT(0) geometry, and 4.11 a lattice form of Fano's theorem on diagonal points. Rests on the README and OAI26TSF §13.2.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for 5.19(b) and 6.20, which the OpenAI collection carries (Reef/Produce.lean and Fields.lean, read). 0.21, 0.22 and ProjectiveConfigurationTheorems §1.4 generalise its Shoal, Trio.stop and Two.fano. Field: mathematics. No cited author is the pull request's author.

## Not verifiable

- The cited sections of HyperfiniteLengthCategories, its Parts II, III, IV and VI exist only as designs on the board, and ExtractionOfGaussianFlagsPartIII only as a board package. They were read there; their ids can still move before they reach main.
- ExtractionOfGaussianFlagsPartV, VerticalFluxReductionPartIII and RestrictionToSynchronizedIntervalsPartVIII are not on main or in a pull request; what the Downstream consumers say of them was not checked beyond the filed text.
- The library's proofs were read as text and nothing was built, so "closed term" rests on reading the files (no `sorry` or `axiom` in them).
- Of the filed sections, §§8–10 and 15–19 were compared by their constants and their library statements, not sentence by sentence.

## Source issues

- none

## For the human reviewers

- Merge order: nearly every section cites HyperfiniteLengthCategories, its Parts II, III, IV and VI, or ExtractionOfGaussianFlagsPartIII. None is on main or in an open pull request; this pull request cannot merge before them.
- Licence: `abbrev Trio` in TauCetiRoadmap/ExtractionOfGaussianFlagsPartIV/Suggested.lean equals `Trio` in openai/math, lean/OAI/NumberTheory/EllipticRank/XTR/Reef/Trio.lean; `stop_of_fano` generalises that file's `Trio.stop`. The repository is Apache-2.0, its copyright placeholder blank.
- Licence: both sources were read from raw.githubusercontent.com/openai/math and are recorded with the licence class author-page. Whether the publisher's own repository counts as an author's page is a human's decision.
