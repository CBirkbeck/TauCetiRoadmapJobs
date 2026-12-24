<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44581#issuecomment-8030673809 -->
Red team round 2 pass b (claude) of 735b4f7

Verdict: accepted

**Source independence:** 13 passages compared with 2 sources (8 docstrings of OAI26lib beside the definitions of 0.4, 2.5, 5.13, 5.15 and 5.16; 5 passages of OAI26TSF beside the Conventions and items 2, 3, 6 and 9 of the comparison), none shared beyond three consecutive words; largest share OAI26lib, 36 of 48 locators; contents compared with the folders of OAI26lib under lean/OAI/NumberTheory/EllipticRank/Inv: independent (Lock is divided between Layers 1 and 2, 1.2 draws on Lock and Execute, Layer 0 on six folders, and the needs lines force 1 → 2 → 3 → 5 and 4 → 5).

**Research link:** the inventory theorem (5.17(e)) is the closed Lean form, in the openai/math library, of Theorem 9.9 "Simultaneous feasibility" of OpenAI, Finiteness of Tate–Shafarevich groups of abelian varieties over number fields (2026 preprint), and the hypothesis of the realization theorem behind that finiteness and two statements on elliptic L-functions; rests on the README Summary and OAI26TSF §§9.2–9.3, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math; Lock/Mint.lean, Quote/Smooth.lean and Execute/Close.lean under Inv opened) and OAI26TSF, an unrefereed preprint. Field: mathematics (real inequalities on finite combinatorial data, convex separation). No source author matches the pull request's author. Lowest rung: Mathlib multisets and `Finset.expect`.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and three format notes, none blocking. Every remark of round 1 is settled at this head, and no repair introduced an error. I read every line of `README.md` (36 sections), `Suggested.lean` (4 declarations), the unit for ConvexAnalysisAndDuality and the filed text; recomputed the inequalities of every section and all 54 Checks; and opened 21 files of the source library that carry the definitions and statements of 0.4, 0.10, 0.20, 1.1, 2.5, 2.6, 3.9 and 5.13–5.17, which round 1 had compared with the filed text only.

Source independence: 13 passages compared with 2 sources (8 docstrings of OAI26lib beside the definitions of 0.4, 2.5, 5.13, 5.15 and 5.16; 5 passages of OAI26TSF beside the Conventions and items 2, 3, 6 and 9 of the comparison), none shared beyond three consecutive words; largest share OAI26lib, 36 of 48 locators; contents compared with the folders of OAI26lib under lean/OAI/NumberTheory/EllipticRank/Inv: independent (Lock is divided between Layers 1 and 2, 1.2 draws on Lock and Execute, Layer 0 on six folders, and the needs lines force 1 → 2 → 3 → 5 and 4 → 5).

Research link: the inventory theorem (5.17(e)) is the closed Lean form, in the openai/math library, of Theorem 9.9 "Simultaneous feasibility" of OpenAI, Finiteness of Tate–Shafarevich groups of abelian varieties over number fields (2026 preprint), and the hypothesis of the realization theorem behind that finiteness and two statements on elliptic L-functions; rests on the README Summary and OAI26TSF §§9.2–9.3, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math; Lock/Mint.lean, Quote/Smooth.lean and Execute/Close.lean under Inv opened) and OAI26TSF, an unrefereed preprint. Field: mathematics (real inequalities on finite combinatorial data, convex separation). No source author matches the pull request's author. Lowest rung: Mathlib multisets and `Finset.expect`.

## Round 1, finding by finding

Round 1 had no finding (P1 or P2); its remarks were small corrections and format notes. Each is checked at this head.

| round 1 remark | state at this head | witness |
| --- | --- | --- |
| pass a, C01: the depth of a fork was used but not defined | repaired | 0.2(b), line 63: "The *depth of a fork* is `depth(f) = 1 + max_j depth(a_j)`, the depth of both its children". The library agrees (OAI26lib, EllipticRank/Gems/Token.lean: `Catalog.Fork.depth` is the supremum of the argument depths plus one, and the depth of a child equals it by definition). Recomputed against its uses: 0.7(a), `precision(depth f − 1)` and `precision(depth f)` in 2.6(a), "a fork has depth at least 1" in 2.7(a). |
| pass a, C02, and pass b, C03: six headlines in the docstring, four in the Summary | repaired | Docstring of `Suggested.lean`, lines 13–14: "The four headline theorems of the README's Summary, and the two further results of Layer 0 on which they rest"; the Summary, line 16, now states the smoothing lemma in words. The two lists agree. |
| pass a, N01, and pass b, C02: the needs line of 0.17 cites the added section by its layer | partly repaired, settled | Line 348 now reads "ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets)"; the remark is gone. The §-form waits until the unit stands in the supplier, whose Layer 1 on main ends at 1.4 (opened). The reason given holds; not raised again. |
| pass a, N02, and pass b, N02: the locator of 5.16 describes a file instead of naming it | not changed, settled | Line 863 as before. The Conventions (line 29) say that the waypoints of 5.16 are the source's checkpoints, and the locator names the declarations of that file, so a reader can find it. Not raised again. |
| pass a, N03: "a roadmap whose module this file does not import" | repaired | Docstring, lines 15–16: "whose objects neither Mathlib nor Tau Ceti has at the pins". |
| pass a, N04: two Checks blocks in the supplier's Layer 1 after the port | no change was asked | The unit keeps its own block, now of five Checks. |
| pass b, C01: the unit stated only the first of the two planned statements | repaired | The unit's second bullet states the strict form for a compact convex set, with a route from `geometric_hahn_banach_compact_closed` and two Checks. I recomputed the route (below) and both Checks. |
| pass b, N01: 0.3 uses retiming without citing PressureLawsAndTaggedPackets §1.6 | repaired | Needs lines of 0.3, 0.4 and 0.7 (lines 108, 124, 179) cite §1.6; the Dependencies paragraph of Layer 0 (line 422) and the "Used in" list of the contract (line 959) agree with them. |

No repair introduced an error: the new definition of 0.2(b) agrees with every use; the new statement of the unit is true (table below); the three added citations resolve and state what is used (table below).

## C01 — The Check of 0.8 is headed "The volume bound is attained", which fails for a grid whose masses are all zero

A reader takes from the heading that the bound M^2 of 0.8(d) on the total volume of a good lot is sharp for every palette. It is not: 0.1(a) allows mass(c) = 0 for every colour, and then every shape has volume 0 and every good lot has total volume 0 < M^2. The body of the Check (line 203) is a true conditional, "a good lot of M seeds whose shapes have volume M each has total volume M^2", but no such lot need exist. With one colour of mass 1 it does: the standard shape on M slots of that colour has volume M, and 0.6(c) gives a key of that shape. The smallest change is to the Check: "when some colour has mass 1, the palette has a key whose shape has volume M (0.6(c)), and a good lot of M copies of its seed has total volume M^2". No stated result is affected.

## N01 — Three needs lines omit a section that only a Check or the wording uses: the Check of 0.4 uses 0.9(d) and 0.19(b), the Check of 0.19 uses the diag law of 0.12(d), and 5.13 speaks of the pools and jobs of a play (0.17(c)) while listing 4.11, which needs 0.17. Marking the first two "used by the Check only" and adding 0.17 to the third would make each visible; no cycle arises.

## N02 — The locator of 0.2 names `Catalog.Tok.depth` but not `Catalog.Fork.depth`, the declaration behind the definition that 0.2(b) now states; it is in the same file.

## N03 — The triage of the base part SimultaneousFeasibilityOfPrices plans the same section of ConvexAnalysisAndDuality (Layer 1, after 1.4, both statements). The unit here now carries both statements, so the roadmap written second cites this section and adds none.

## Verified sound

### Declarations of `Suggested.lean`

The file has no `variable`, `include` or `set_option`; every binder is in the declaration's own signature. The elaborated types (read from the elaboration of the file as it stands) agree with README 3.9(c).

| declaration | context | README | values computed |
| --- | --- | --- | --- |
| `spinBackground` | `{ι} [Fintype ι] {N : ℕ} (ρ) (m : ℕ) (β : ι → Fin N)` | 3.9(c), back(m, β) | Body `(∑ i, β i • {i}) + m • ρ`. ι = {i}, ρ = {i}, β = 1, m = 2: 3·{i}. Size at most #ι·(N − 1) + m·#ρ. |
| `smoothedMarginal` | `[Fintype ι] [DecidableEq ι] (c) (ρ) (N k : ℕ) (s)` | 3.9(c), marg(s) | Uniform average over `Fin k × (ι → Fin N)`. marg(0) = 0. For k = 0, or N = 0 with ι nonempty, the index type is empty and the value is 0, excluded by `hN`, `hk` in both theorems. |
| `abs_smoothedMarginal_sub_sum_le` | `hN : 0 < N`, `hk : 0 < k`, `hc`, `hs : #ι·(N − 1) + (k − 1)·#ρ + #s ≤ Z + 1` | 3.9(c)(i) | #s = 0: 0 ≤ K·0·(−1)/N = 0. #s = 1: 0 ≤ 0. ι = {i}, ρ = 0, N = k = 1, Z = 1, s = 2·{i}, c = (0, K, 0): left side 2K, bound 2K, attained. ι empty: both sides 0 for every real K. ι nonempty: `hc` at s = 0 forces K ≥ 0. The route needs increments bounded on bags of size up to D + #s − 1, which is `hs`. |
| `abs_nsmul_sum_smoothedMarginal_sub_le` | as above, with `h0 : c 0 = 0`, `hρ : #ι·(N − 1) + k·#ρ ≤ Z` | 3.9(c)(ii) | ρ = 0: left side \|c(0)\| = 0. #ρ = 1: first term of the bound is 0 and k·marg(ρ) is within 2·#ι·(N − 1)·K of c(k·ρ) by the two telescopes. ι = {i}, N = 1, ρ = {i}, k = 2, Z = 2: marg({i}) = c(2·{i})/2, left side 0. `hρ` gives D + #ρ ≤ Z, so (i) applies at s = ρ. |

Natural subtractions `N - 1` and `k - 1` are exact under `hN`, `hk`. Neither theorem follows from one library lemma, restates a definition or mirrors a Check. Headline theorems of the README: the inventory theorem 5.17(e), seals 2.7(e), seal against threat 5.17(d), doubling schedules 4.12(f). None is statable at the pins without the chain 0.1–0.12 on the tests of PressureLawsAndTaggedPackets §1.6, which neither library has; the docstring names each with what it lacks, and states nothing in their place.

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PressureLawsAndTaggedPackets §1.6 | yes, at the head of the open pull request that adds it | yes: ports, reads with real depths, exact maps and probe labels, tests as finite multisets | |
| 0.21 | PressureLawsAndTaggedPackets §1.6 | yes | yes: Can(T, r), S ≤ T, pull-back, shift, determination | "T determines f at depth d" is by the exact reads of T at depths ≥ d, which is what the Checks of 0.21 and 0.10 use |
| 0.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, clause (o), at its open head | yes: transitivity, 0 ≤ T, sums, shifts, exact(d, f) ≤ T iff T determines f at depth d | |
| 0.3 | PressureLawsAndTaggedPackets §1.6 | yes | yes: the order on tests and retiming (cold scaling of LocalCore) | added by the round 1 repair |
| 0.4 | PressureLawsAndTaggedPackets §1.6 | yes | yes: pull-back along projections, sums of tests, exact reads | added by the round 1 repair |
| 0.7 | PressureLawsAndTaggedPackets §1.6 | yes | yes: reads with depths (Clamp), ports of a mode (joints) | added by the round 1 repair |
| 0.9 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes: ≤ under pull-backs; transitivity for the relation Same | |
| 0.10 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes: retiming, shifts, exact reads at lower depths | |
| 0.17 | ConvexAnalysisAndDuality Layer 1, the section this package adds as §1.5 | Layer 1 on main ends at 1.4; the unit is `packages/SimultaneousFeasibilityOfPricesPartII/additions/alternatives-for-convex-sets.md`, id 1.5 | yes: its first statement, with ι the nonempty set of trades of a book and s the convex set of excess vectors | |

Both PressureLaws roadmaps are earlier in the merge order; ConvexAnalysisAndDuality, DiscreteTimeFinance (§1.4, compared only) and TateShafarevichFiniteness are on main; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are earlier in the merge order and are named in the Summary only. The roadmaps to which the Scope leaves statements (SimultaneousFeasibilityOfPricesPartIII and PartIV, SimultaneousArithmeticRealizationPartV, the ActivationOfProjectedProducts family) are packages on the board.

### The supplier addition (ConvexAnalysisAndDuality §1.5)

It belongs to Layer 1 (convex sets and cones), after 1.4, whose form it takes (a heading, bullets, a proof route, a needs line, Checks). It is general: any finite nonempty index type, any convex set. It is not stated elsewhere: the pinned Tau Ceti has alternatives for finite families of vectors and for subspaces only (TauCeti/Geometry/Convex/Cone/Alternative.lean, read), and no roadmap on main or open states it as a result. It has no source line and no record line; both statements follow from the two Mathlib theorems of its needs line, which are at the pin in Mathlib/Analysis/LocallyConvex/Separation.lean with the hypotheses the route uses (`geometric_hahn_banach_compact_closed` asks for a locally convex space, which ι → ℝ is). The route of the strict form: 0 ∈ C gives v < f(0) = 0, so u < 0; C is a cone, so v < t·f(y) for all t > 0 gives f ≥ 0 on C; at y = −e_i, h_i = −f(e_i) ≥ 0; Σ h_i = 0 would give f = 0 and 0 = f(x) < u < 0 on the nonempty K; then p·x = −f(x)/Σh > −u/Σh > 0.

### Adversarial pass

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| Conventions, witness scale | J = l = 2^30, L = 2^960, G = 2^30720, M = 2^1966080, B = 1 | l^32 = 2^960; L^32 = 2^30720; G^64 = 2^1966080 ≤ 2^(2^30) | a scale |
| Conventions, Sizes | J ≥ 10^6 | T^4/F = T^(4−J) ≤ T^(−500) iff J ≥ 504; R^100·T^300 ≤ R^101 ≤ H/2 | hold |
| 0.5 Checks | J = 10^6; M = J = 2 | 65536·log₂(10^6) ≈ 1.306·10^6 > 10^6; T = 4, F = 16, R = 256, R^2 = 2^16 | as written |
| 0.6 Check | roll {0, 1, 2}, β = (1, 0, 0) | 2·(1/3) against 1 | not fair |
| 0.7 Checks | s = ∅; reset(nil, nil) | zero table blanket iff \|rate(a)\| ≤ 1/M; honest iff −2L·diff ≤ slack(0) = 1/M | as written |
| 0.8(d), Check | masses all 0; one colour of mass 1 | total volume 0; M·M | bound true, "attained" not in general: C01 |
| 0.10(c), Check | c, d one slot, f(u) = u₁, h = id, a > 0 | the left scene reads u₂ at depth 0 only, the right one at depth −a: generators separating points with equal u₁ have depth ≤ −a < 0 | not stitched, as written |
| 0.14(c), (d) | n ≤ M arguments, depth d | n·(M^2)^d + 2 ≤ (M^2)^(d+1); T·M^(2J) = T^3; M·M^5 ≤ T; M + 1 ≤ M^2 | hold |
| 0.15(b) | counts | M^2 + M·M = 2M^2 ≤ M^3 | holds |
| 0.17(a) | Blanket, Cap | rebate ≤ l·2M^21 ≤ M^24; Σ h ≤ M·G^3·M ≤ M^4; excess ≥ −M^24 − M^3 − 1/M − M^2/G | ≥ −M^30 |
| 0.17(d) | m_t = ⌈T·w_t⌉; weights (1/3, 2/3), T = 3 | T ≤ Σ m_t ≤ T + M^2; loss < M^30 per trade; (count/M)(1 − 1/G^2) ≥ T/(2M) ≥ M^32; (1, 2) | a threat |
| 0.18(c)–(e) | a = −1; Clamp(B, a) | upper bound −r + ε; lower bound from step(a), step(−a) stitching to step(0) | hold |
| 0.20(b) | x = y | delta ≥ 9·(we x + we y); rebate exchange: B·(2diff − wr x − wr y + we x + we y)·Σwt ≤ l^2·delta | holds |
| 0.20(d) | G = 11, 12 | coefficients G^2 − 2G, G^2 − 2G + 10, G^2 − 2G − 10, G^2 − 12G: −11 and 0 for fee | as in the Check |
| 0.21 Check | Ω = {0, 1}, X = ex(a, id), Y = ex(b, id) | nonconstant maps: generator depth ≤ a + b | ex(a + b + 1, id) not stitched |
| 1.1(b)–(d), Check | shelf 5 → 3, #l = 2 | criterion t + needs(l, k) ≤ shelf; t = 5 − d > 3 for d < 2 | gap exactly 2 |
| 1.2(b), (h), Check | N ≥ 0, N < 0; start wallet | N/(1 + disc) ≤ spent in both cases; pot = −claim ≤ 0 and ≥ 0 | hold |
| 1.3(b), (a), Check | N = 0; D = d/4, δ = d/F^3, N = F^2 | N = 0 forces C < 0, vacuous; N·δ = d/F ≤ d/4; N·ε = F > 2T^20; on ℕ, ε > 2C/N ≥ 1 | hold |
| 1.4(c) | m = n − 2, n − 1 | two inequalities with 1/F each | loss ≤ 2/F |
| 2.5(a)–(c) | depth J; probe | precision(J) = T^4/F; G·(err + fee) ≤ vol/G^60 + 1/T^400; \|value\| ≤ M·M^5·M^5; decreases nonnegative with sum ≤ 1/F | hold |
| 2.6(a), (b) | d′ = u·M^2, n = 2u, r = u·T | 2u·M ≤ u·M^2; u·M^7 ≤ u·T; fines ≤ G·(M + 3)·π ≤ M^4·π; T^5·u ≤ r/2; r ≤ d/8; (n + 1)·u·T ≤ r | hold |
| 2.7(c), (d), (f) | d_n = F^5·(F^5)^(J−n) | pot + d_(n+1) ≤ pot + d_n/2 + d_n/F^5; d_0 ≤ R^6; F^5/F^3 = F^2 ≥ T^300; T^150·M^5 ≤ T^170; T^150/F ≤ 1/T^400 | hold |
| 3.8(a), (c) | Cut from witnesses; pre-table off small lists | errors ≤ 2/T^400 + vol/G^60 ≤ 1/M + vol/G; value 0 keeps Invariant and the bound d·M^20 | hold |
| 3.9(c), (a), (b) | shift, step, linearise, telescope | #(s + N·{j}) ≤ D + 1; step needs D + n ≤ Z; Σ_(j<#s) 2jK/N = K·#s·(#s − 1)/N; 4M^24/T^5 ≤ 2/T^3; 4k·M^24/T^5 + 2M^27·T^7 ≤ k/T^2 for k ≥ T^12 | hold |
| 3.9 Check | c = K·min(#s, 1), ι = ρ = {i} | background empty with probability 1/(N·k): marg({i}) = marg(2·{i}) = K/(N·k) | as written |
| 4.11(d), Check | m = ⌈T/3⌉ | deficit = 2ml·{s}; Σ_a h − Σ_b h = Σ_(a∸b) credit = l·burden | holds |
| 4.12(a)–(f), Check | q, n; witness scale | counters (q, q, 1), (lq, lq, l), (u, u, nl); u = l·(2^n − 1) ∈ [G^8, G^9]; n = 245760, runs < 2^48 | a schedule |
| 5.13(a), (b) | fork; carry | risk − 2·proj_z ≤ 4·vol/G^60 + 6/T^400; delta(port, port) ≤ 2·vol/G^60 + 2/T^400 + 20/T^500 | priced |
| 5.14(a), (c), (d) | threat | 2 + 20 + 1 = 23 terms of L/T^400; fast ≥ target + bulk/(2G^2) − 2/T^200; \|k·fast − rebate\| ≤ 2lk/T^2 | hold |
| 5.15(b), (d) | n ≤ l^2; n′ = n + 1 | L ≥ l^4·(l + 1); earned ≤ rebate_x(a) + l^2·delta; G^2·tank/G^48 = tank/G^46 | hold |
| 5.16(a), (c), (e) | native stock; slow and fast step | delta ≤ wr + wr′ + 12·(we + we′); allowance changes by stride·L·resets + tank/G^40 or −m·stride·target + tank/G^40; 1/G^4 + 1/G^30 + 1/G^3 ≤ 1/(2G^2) | hold |
| 5.17(a)–(d) | redemption | numerators differ by ≤ L·delta; pad face ≥ −2L·we; tank/G^3 ≤ 3 + 2·tank/G^64 fails for tank > 6·G^3 | contradiction |
| 5.17 Check | E(m) = ∅ | convexHull ∅ = ∅ | no wallet bank |
| ConvexAnalysisAndDuality §1.5 | {(−1, 0)}; {(−2, 1), (1, −2)}; segment (1, −1) to (−1, 2); {x₁ > 0} ∪ {x₁ = 0, x₂ > 0}; ι empty | p = (0, 1) with value 0; p₂ ≥ 2p₁ ≥ 4p₂; positive iff 1/2 < p₁ < 2/3, (3/5, 2/5) gives 1/5 twice; a < 1 against a = 1; no p | both statements and five Checks hold |

### Counts and gates

- **Declarations read:** 4, all with their elaborated types.
- **Targets read:** 36 sections and 1 supplier unit; every needs line set beside its route (the three omissions of N01 aside, each cited section is on the line).
- **Checks tested:** 49 in the README and 5 in the unit; 53 true as written and able to fail for a named variant; one heading too strong (C01).
- **Locators verified:** OAI26TSF, 11 at the printed pages (Definition 8.3, p. 168, line 8296; Theorem 8.40, p. 196, line 9738; Theorem 9.9, p. 238, line 11824; the hypothesis on several demands, p. 241, line 11984; Section 9.3 from p. 242, line 12032; Definitions 9.17, 9.18, 9.23, 9.25, 9.26 at lines 12055, 12078, 12333, 12420, 12795; the conclusion of the proof, pp. 259–260, lines 12897–12952); items 2, 3, 6 and 9 of the comparison read at lines 12085–12139 and 12944. OAI26lib, 21 files opened: Bundle, Gems/Token, API/DPI, Price/Discrepancy, Price/Risk, Lock/Geometry, Lock/Score, Lock/Ready, Lock/Mint, Quote/Smooth, and in Execute the files Split, Hold, Move, Equity, Target, Face, Redeem, Stock, Run, Close and the file of waypoints. The definitions of 0.4(c), 2.5, 5.13, 5.15 and 5.16 and the statements of 0.10(c), (e), 0.20(b)–(d), 1.1, 1.3(a), 2.5(b)–(d), 2.6(a), 5.14(c)–(d), 5.15(c)–(d), 5.16(a)–(e) and 5.17(a)–(d) agree with them, constants and hypotheses included.
- **Library at the pins:** every Mathlib name of the contracts is there (among them `pow_le_pow_right₀`, `Finset.sum_range_sub`, `Finset.sum_le_card_nsmul`, `exists_lt_of_csInf_lt`, `csInf_le`, `Multiset.induction`, `geometric_hahn_banach_open`, `geometric_hahn_banach_compact_closed`), and both imports of `Suggested.lean` are modules of the pinned Mathlib. Tau Ceti's `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist` is in TauCeti/Topology/MetricSpace/Ekeland.lean with the hypotheses 1.3 names (lower semicontinuous, bounded below, complete metric space).
- **Sibling citations checked:** 11 citations on 8 needs lines (table above), and DiscreteTimeFinance §1.4.
- **Ownership:** no roadmap on main or open states the objects of Layers 0–5 or the smoothing lemma (searched by object: the open negative orthant, smoothed marginals, wallet banks); no declaration of `Suggested.lean` shares a qualified name with another roadmap's.
- **Policy:** the change is the package folder alone; no pull-request number, process narrative, machine path, `lemma` or `set_option` in the README, the unit or the Lean file; every section has a locator and a needs line.
- **Dependency check:** `depcheck: 113 roadmaps, 508 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- **Section check:** `sections: 0 finding(s)` (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED block), with PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV read at the heads of the open pull requests that add them.

Filed text: 17 numbered sections and the scope, status, notation, comparison and §18 paragraphs compared (board issue 41541); departures: none. Statements and constants of §§1–17 are carried as filed, T1 throughout and T2 for §8; the general forms 1.2(i), 1.3(b), 2.5(d)–(e), 3.9(c) and 4.11(f) stand beside the filed statements; the end goal of the filed "Why it matters" is the Summary's. The filed citations of Part I are carried as Layer 0, each section naming its layer in the base part. The separation that the filed comparison cites as Part I §16 follows that text to ConvexAnalysisAndDuality §1.5, where the board's triage of the base part places it; it is not re-pointed.

## Not verifiable

- The base part SimultaneousFeasibilityOfPrices, Parts III and IV, SimultaneousArithmeticRealizationPartV and the ActivationOfProjectedProducts family have no README yet: the pointers "the section that family numbers 20" and "numbers 1, clause (a)" and "(d)" were read against their filed texts only.
- The files of OAI26lib that neither round opened line by line were checked for the declarations named, not for their statements.
- Nothing was elaborated in this pass; the types are those of the elaboration of the file as it stands.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib and OAI26TSF are machine-written, Apache-2.0, with the copyright line of the licence not filled in (`packages/SimultaneousFeasibilityOfPricesPartII/sources.toml`); the README restates the library's definitions in prose, structure by structure.
- Licence: the two theorems of `Suggested.lean` generalise `Window.additive` and `Window.batch` of openai/math, lean/OAI/NumberTheory/EllipticRank/Inv/Quote/Smooth.lean; names, binders and constants differ.
- Arrangement: Layers 1–5 follow the library's folders Lock, Quote, Route, Execute in that order; the filed text prescribes these layers, and I judged the order forced by the needs lines.
- Ownership: Layer 0 holds the vocabulary of the base part, which is not yet a roadmap; a maintainer decides whether it moves there later.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "735b4f793ad8a087a59c1ddcf4fde6a36f54292e", "job": "RT-SimultaneousFeasibilityOfPricesPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
