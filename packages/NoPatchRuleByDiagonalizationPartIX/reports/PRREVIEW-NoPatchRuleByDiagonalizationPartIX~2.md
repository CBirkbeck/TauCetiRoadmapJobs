# Review of NoPatchRuleByDiagonalizationPartIX (pull request #8418 at e99fe8b)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated result and Check that was examined holds, the three exhaustive Checks (4.1, 4.3, 5.2) were recomputed independently with the README's counts, the 15 sampled sections agree with the formal library at the cited declarations, and `Suggested.lean` elaborates with five `sorry` warnings only. There are 2 small corrections and 2 format notes; the head is the one the previous review read, so that review's two corrections and one note stand unrepaired. Two questions (arrangement after the library's modules, reuse of Apache-2.0 declarations) are left to the human reviewers.

## C01 — The Numbering bullet of Conventions describes citations that no roadmap makes

The previous review's C01, not repaired (the head is unchanged). `README.md` line 31: "holds the statement that the other parts of this roadmap cite as Part IX §N(x), x being the m-th letter". No roadmap in the repository or in an open pull request writes "Part IX §": NoPatchRuleByDiagonalizationPartX cites NoPatchRuleByDiagonalizationPartIX §§1.3, 3.3, 4.1, 4.2 and 11.1 by these numbers, and the only place the lettered form survives is the filed text (board issue 40917, §§1–11). A reader who follows the bullet looks for citations that do not exist.

Smallest change: say that the lettered form is that of the filed text ("Section N.m of Layer N holds the statement filed as §N(x) …"), or drop the bullet down to the four places where the numbering departs from the layer order.

## C02 — The description says only the sparse-minor class "remains open", which the README does not say

The previous review's C02, not repaired. The pull request's description, last sentence of "Why Tau Ceti wants it": "Only the sparse-minor class remains open." In the README, (SR) is a hypothesis of 7.2, 7.3, 11.1 and 11.2 whose route is written elsewhere (Conventions, Classes: "the route of (SR) is NoPatchRuleByDiagonalizationPartII §4.3"), and the end goals are conditional on further named inputs of NoPatchRuleByDiagonalization §§4.1–4.3 besides the classes. The sentence reads as a claim that (SR) is an unsolved problem and that nothing else is assumed.

Smallest change: "Of the three classes, only the sparse-minor class remains a hypothesis here; NoPatchRuleByDiagonalizationPartII §4.3 gives its route."

## N01 — `Nat.testBit` and `Int.testBit` are listed under "From Mathlib" but are not Mathlib declarations

The previous review's N01, not repaired. `Nat.testBit` is in Lean core and `Int.testBit` in Batteries (`Batteries/Data/Int.lean`, line 19, at the pin); Mathlib only re-exports them. NoPatchRuleByDiagonalization §1.4 words it "Batteries' `Int.testBit`, through Mathlib"; the same wording fits here.

## N02 — Layer 0 counts 46 inequalities; 45 distinct ones are listed

`README.md` line 38 ("states the 46 such inequalities") and the description ("the 46 budget inequalities"). The layer lists 44 labelled items, of which (A6) is two inequalities: 45. The figure 46 = 14 + 32 counts goals of the library, (S2) closing two of them, as 0.4 itself says ("With (S2) counted twice"). "46 goals, 45 distinct inequalities" would be exact.

## Verified sound

| target | probe | README | computed or read in the source | result |
| --- | --- | --- | --- | --- |
| 0.2 (L1), (L2) | exponents of 2 on both sides | (L1) left ≤ N·2^(1+(peak+10^20)T); (L2) left ≤ N·2^(3+(peak−3gap/2+1)T) | 1+10^20·T ≤ (gap/2)·T; 3 ≤ (gap/2−1)·T; `sparse_result` leaves two such goals | holds |
| 0.3 (A1)–(A6) | exponents; goal count in the source | A1, A2 written; A3–A6 implicit, A6 two goals | 2·B(peak+10^6) ≤ B(peak+10^10); 81·B(4·10^1200) ≤ B(10^1300); `arity_bound`, `calls`, two goals in `host_slab` | holds |
| 1.3 (GA), headline | costs at the least fuel f = 4096 | each cost ≤ 1024·f² ≤ f³ ≤ f(n+1) | 33,587,206; 234,987,532; 33,591,305; 33,591,306; 33,579,012; all < 17,179,869,184 < 68,719,476,736 | holds |
| 2.2 grades | ledgers (i), (ii), (iii), (v), (viii) recomputed | grades 8, 23, 28, 14, 14, 19, 24, 18, 24, 31, 34 | same eleven grades in the source; ledger (ii) reaches 22 against the stated bound 23 | holds |
| 3.2 budget | closure f(n)^32 ≤ f(n+1), f(0) ≥ 4096 | fuel f(n) = B(10^24·32^n) | f(n)^32 = B(10^24·32^(n+1)), equality; f(0) = 2^(10^24·T); source `budget`, `fuel_low` | holds |
| 3.3 (MS), headline | size of K; fields of `MSClass` | K = 1025^(4096b)(4Q+1) ≤ B(10^950) | 4096·log₂ 1025 ≈ 40965.77; fields equal those of the source's scheme; one-tactic probe fails | holds |
| 4.1 Checks | all multisets of ≤ 4 records, my script | 577,135 balanced; 453,879 pairs neither alone | 21,533,203 multisets; 577,135; 453,879; 495 single balanced records | agrees |
| 4.3 Checks | all maps on ≤ 3 vertices, 2 labels, 3 keys, my script | 30,015,468 cases; 22,473,516 equal; 17,978,760; 7,541,952; 20,997,816 | 30,015,468; 0 violations; 22,473,516; 17,978,760; 7,541,952; 20,997,816 | agrees |
| 5.1 definitions | clause by clause against the source | neat, regular, checks | `Neat`, `Regular`, `Checks`, `soup_valid_iff` carry the same clauses | agrees |
| 5.2 | all connected maps on ≤ 3 vertices, κ into 3 values | 10, 664, 119,232 connected maps; 914,214 equalities | 10/10, 664/764, 119,232/140,152; 3,225,270 cases; 0 violations; 914,214 | agrees |
| 5.4 (ii), (iii), headlines | sparsity bound against (L2) | (cross+1)(1+#Δ) + 2N + 2·cross ≤ N·B(peak−gap) | source `sparsity_le` has this left side; (L2) at c = cross, d = #Δ; probe fails | holds |
| 6.2 buses | bridge and bonus clauses | slot (j₁, k) to (j₁, n−1−k), equal bits, self-reverse socket | source: reversed index, equal bits, a dart fitting itself; bonus only at the marked record at o | agrees |
| 6.4 deals | bounds of "bounded" | ≤ N·B(peak+10^20) records, exponent in [−D, 0] | same two bounds and both clauses of `Correct` in the source | agrees |
| 6.5 | (i) against gate acceptance | charge cost(δ) − g(δ)·i − l(δ) ≤ 0 | equals cost(δ) + g(δ)·(−i) ≤ l(δ), acceptance of (−i, cost); source `accepted_iff` | holds |
| 7.1 | chain of steps (i)–(v) | five steps ending in (extract) | source chain from `Snapshot` to `extract` in that order; ν(p, j) ≠ p as one coordinate flips | agrees |
| 8.2 | statement against the source | F_φ(x) = Σ_calls ω_φ(−i)·Π_p S(query) | source `sum_host` under `Works`, any reading | agrees |
| 9.2 | constants | #Δ ≤ B(1); loom budget | source `Loom.Fast`; `loomBudget` = B(10^20) | agrees |
| 11.1 (I3_φ), headline | hypotheses of the Lean statement | (SR), (MS), CP_φ ⟹ PA_φ, any reading | `phaseA_of_compressionProperty`: same three hypotheses; one-tactic probe fails; dyadic default instance in the source | holds |
| 11.2 | what the final assembly takes | (GA), (MS), (I3_φ) supplied | source `no_patch` takes exactly these three steps from this part | agrees |
| Layer 0 count (N02) | labelled items | 46 | 8 + 2 + 6 + 17 + 11 = 44 items; 45 with (A6) as two; 46 with (S2) twice | N02 |
| Conventions, Numbering (C01) | search of all roadmaps for "Part IX §" | cited so by other parts | one hit, this README's line 31 | C01 |

- Source locators: every declaration named in the 15 sampled sections and in 0.1, 0.4, 0.5, 11.1 opened in 17 files of OAI26lib at commit 25d68c0; all present with the stated hypotheses.
- Goal counts in the source: 8 for 0.1, 18 for 0.4 (17 lines, one closing two), 11 for 0.5 (1 + 2 + 8), as the README says.
- Mathlib at the pin: `Combinatorics/SimpleGraph/Acyclic.lean:468`, `Algebra/Group/Finsupp.lean:63`, `Data/Multiset/Fintype.lean:194`, `Data/Nat/Log.lean:336` and `:444`, `Data/Nat/Bitwise.lean:161`; Batteries `Data/Int.lean:19`.
- Cross-roadmap citations: 129 resolved at the heads of #7807, #7992, #7654, #8230, #8049, #6991, #8160, #7944, #8014 (table below); `sections: 0 finding(s) against 5006ff29e224`.
- Dependency check: `depcheck: 107 roadmaps, 490 edges, 0 problem(s)`; no UPWARD, no CYCLE; outside-folder diff empty; every automatic check of the worker passed.
- Elaboration of `Suggested.lean`: five `sorry` warnings (lines 752, 773, 900, 908, 921), nothing else; `first | rfl | trivial | (simp; done) | infer_instance | decide` closes none of the five.
- Restated definitions compared mechanically with the Lean of NoPatchRuleByDiagonalization (46 identical), NoPatchRuleByDiagonalizationPartX (52 identical, 3 differ by bound names or a wrapper) and NoPatchRuleByDiagonalizationPartIII (9 identical, 3 by field names).
- Filed text: 12 sections compared; departures: none.

Downstream use: (I3_φ) of 11.1, 5 clauses: reading φ → `Reading` (NoPatchRuleByDiagonalization §1.1); (SR) → `SparseMinorClass` (NoPatchRuleByDiagonalization §4.1); (MS) → `MSClass` (3.3); CP_φ → `CompressionProperty` (NoPatchRuleByDiagonalization §3.4); PA_φ → `PhaseA` (NoPatchRuleByDiagonalization §4.2).
Downstream use: (GA) of 1.3, 4 clauses: cubic budget → Conventions (Grades), `IsCubicBudget`; digits of x, y derivable → NoPatchRuleByDiagonalization §1.4; bound 2^(f(n)) → 1.1; conclusion at f(n+1) → `GradedArithmeticAt` (1.1).
Downstream use: (MS) of 3.3, 4 clauses: (GA) → `GAClass` (1.1, 1.3); scale → NoPatchRuleByDiagonalization §1.3; separator scheme → NoPatchRuleByDiagonalizationPartIII §7.3 with 2.1, 2.2; budget → 3.2 with 0.1.
Downstream use: soup of a cut, 5.4(ii) and (iii), 4 clauses: regular loom → 5.1; separator scheme for (M, a, K) → PlanarPricesInPositiveCharacteristic §2.2(e); injection of labels → 5.3; value and smallness → NoPatchRuleByDiagonalization §§3.1, 3.5 and ArithmeticTensorPricesPartII §8.1.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: T, B(i), L, N, n, D, processors, neighbours |
| 0.1 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials at a scale |
| 0.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: T, B(i), L, N, n, D, processors, neighbours |
| 0.2 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials at a scale |
| 0.3 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: T, B(i), L, N, n, D, processors, neighbours |
| 0.3 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials at a scale |
| 0.4 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: T, B(i), L, N, n, D, processors, neighbours |
| 0.4 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials at a scale |
| 0.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: T, B(i), L, N, n, D, processors, neighbours |
| 0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials at a scale |
| 1.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 1.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets and the classes (SR), (GA), (MS) |
| 1.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | tests, sparse maps, panels, cuts, amounts; classes (b), (e), (f), (g) |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | gate k+1; connectives k+l+1; selector k+l+m+1 |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | quantifiers over I at #I·(k+1) |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | equality len c·(k+l+2); one gate on short codes; lookup |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product k+l+1, family #I·(k+1), short code len c+1 |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | easy maps into products and families, componentwise |
| 1.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | sum, product, comparison, difference of digit functions with costs |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | [m] fast at 3(⌈log₂ m⌉+3); numerals |
| 1.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets and the classes (SR), (GA), (MS) |
| 1.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | tests, sparse maps, panels, cuts, amounts; classes (b), (e), (f), (g) |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | presentations by juxtaposition, options, sums, subsets |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product k+l+1, family #I·(k+1), short code len c+1 |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | easy maps into products and families, componentwise |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 2.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | tests, sparse maps, panels, cuts, amounts; classes (b), (e), (f), (g) |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §1.2 | yes | yes | parent labels [M]×[4] and the parent test |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §2.2 | yes | yes | sum scheme for (M, B), 4M(MB+1)² letters |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §7.1 | yes | yes | headers, 3074 statistics, round system |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §7.2 | yes | yes | round labels, round test, merge key |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | certified separator scheme with its constants |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §1.2 | yes | yes | parent labels [M]×[4] and the parent test |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §2.1 | yes | yes | rows and the row, sum checks |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §2.2 | yes | yes | sum scheme for (M, B), 4M(MB+1)² letters |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §5.1 | yes | yes | quantile predicate Hit_C |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §6.1 | yes | yes | masked environments, block sums |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §6.2 | yes | yes | systems in block totals and their test |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §7.1 | yes | yes | headers, 3074 statistics, round system |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §7.2 | yes | yes | round labels, round test, merge key |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | certified separator scheme with its constants |
| 3.1 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | certified separator scheme with its constants |
| 3.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: T, B(i), L, N, n, D, processors, neighbours |
| 3.2 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets and the classes (SR), (GA), (MS) |
| 3.3 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | certified separator scheme with its constants |
| 3.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets and the classes (SR), (GA), (MS) |
| 3.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | tests, sparse maps, panels, cuts, amounts; classes (b), (e), (f), (g) |
| 4.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, reverse, balance, realisation, kits, assembly condition |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | easy maps into products and families, componentwise |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §4.2 | yes | yes | emissions: single entries, sums at k+k′ |
| 4.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 4.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, reverse, balance, realisation, kits, assembly condition |
| 4.3 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | loads subadditive; fast soups widen |
| 4.3 | NoPatchRuleByDiagonalizationPartVIII §0.1 | yes | yes | environment sockets; realisation by environments |
| 5.1 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, their checks, validity and values; hands this route to this roadmap |
| 5.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | tests, sparse maps, panels, cuts, amounts; classes (b), (e), (f), (g) |
| 5.2 | NoPatchRuleByDiagonalization Layer 2 | yes | yes | port maps, darts, flip, stubs, connectedness, induced maps |
| 5.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | tests, sparse maps, panels, cuts, amounts; classes (b), (e), (f), (g) |
| 5.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts of shrink a and block size K |
| 5.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, reverse, balance, realisation, kits, assembly condition |
| 5.3 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, their checks, validity and values; hands this route to this roadmap |
| 5.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets and the classes (SR), (GA), (MS) |
| 5.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, smallness and fastness of types A and B, fast hosts |
| 5.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | tests, sparse maps, panels, cuts, amounts; classes (b), (e), (f), (g) |
| 5.4 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts of shrink a and block size K |
| 5.4 | NoPatchRuleByDiagonalization §3.1 | yes | yes | soup values, hosts, wirings, pin counts, F_φ |
| 5.4 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, reverse, balance, realisation, kits, assembly condition |
| 5.4 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, their checks, validity and values; hands this route to this roadmap |
| 5.4 | NoPatchRuleByDiagonalizationPartVIII §0.1 | yes | yes | environment sockets; realisation by environments |
| 5.4 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | multiset facts (M1)–(M5) |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, smallness and fastness of types A and B, fast hosts |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | loads subadditive; fast soups widen |
| 6.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: T, B(i), L, N, n, D, processors, neighbours |
| 6.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 6.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | soup values, hosts, wirings, pin counts, F_φ |
| 6.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | presentations by juxtaposition, options, sums, subsets |
| 6.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, reverse, balance, realisation, kits, assembly condition |
| 6.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates, bundle values, slabs, compressions, CP_φ |
| 6.3 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, their checks, validity and values; hands this route to this roadmap |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates, bundle values, slabs, compressions, CP_φ |
| 6.5 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates, bundle values, slabs, compressions, CP_φ |
| 6.5 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, their checks, validity and values; hands this route to this roadmap |
| 6.5 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | multiset facts (M1)–(M5) |
| 6.5 | NoPatchRuleByDiagonalizationPartVII §1.3 | yes | yes | nonzero balanced multiset with one root: one bit vector |
| 7.1 | NoPatchRuleByDiagonalization Layer 2 | yes | yes | port maps, darts, flip, stubs, connectedness, induced maps |
| 7.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, reverse, balance, realisation, kits, assembly condition |
| 7.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates, bundle values, slabs, compressions, CP_φ |
| 7.1 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | cable assembly on the cube; (a) constancy |
| 7.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | tests, sparse maps, panels, cuts, amounts; classes (b), (e), (f), (g) |
| 7.1 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | multiset facts (M1)–(M5) |
| 7.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, reverse, balance, realisation, kits, assembly condition |
| 7.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates, bundle values, slabs, compressions, CP_φ |
| 7.2 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets and the classes (SR), (GA), (MS) |
| 7.2 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | cable assembly on the cube; (a) constancy |
| 7.2 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | multiset facts (M1)–(M5) |
| 7.2 | NoPatchRuleByDiagonalizationPartVII §1.1 | yes | yes | realisations of configurations are panels |
| 7.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets and the classes (SR), (GA), (MS) |
| 8.1 | NoPatchRuleByDiagonalizationPartIV §6.4 | yes | yes | slab theorem: size (b+k+6)⁴, width w+10 |
| 8.1 | NoPatchRuleByDiagonalizationPartV §0.1 | yes | yes | presentations of headers and host arguments with their costs |
| 8.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, smallness and fastness of types A and B, fast hosts |
| 8.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 8.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates, bundle values, slabs, compressions, CP_φ |
| 8.2 | NoPatchRuleByDiagonalization §3.1 | yes | yes | soup values, hosts, wirings, pin counts, F_φ |
| 8.3 | NoPatchRuleByDiagonalization §1.2 | yes | yes | nearness in a reading, clause (b)(ii) |
| 8.3 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates, bundle values, slabs, compressions, CP_φ |
| 9.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates, bundle values, slabs, compressions, CP_φ |
| 9.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 9.2 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, their checks, validity and values; hands this route to this roadmap |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | gate k+1; connectives k+l+1; selector k+l+m+1 |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | quantifiers over I at #I·(k+1) |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | equality len c·(k+l+2); one gate on short codes; lookup |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product k+l+1, family #I·(k+1), short code len c+1 |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | sum, product, comparison, difference of digit functions with costs |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | [m] fast at 3(⌈log₂ m⌉+3); numerals |
| 9.3 | NoPatchRuleByDiagonalizationPartV §0.1 | yes | yes | presentations of headers and host arguments with their costs |
| 9.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 10.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | soup values, hosts, wirings, pin counts, F_φ |
| 10.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets and the classes (SR), (GA), (MS) |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §1.5 | yes | yes | composition with easy maps, len c·l + k |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product k+l+1, family #I·(k+1), short code len c+1 |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | easy maps into products and families, componentwise |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | [m] fast at 3(⌈log₂ m⌉+3); numerals |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | number of a code, for m ≥ 2^(len c) |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §4.2 | yes | yes | emissions: single entries, sums at k+k′ |
| 10.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, smallness and fastness of types A and B, fast hosts |
| 11.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates, bundle values, slabs, compressions, CP_φ |
| 11.1 | NoPatchRuleByDiagonalization §4.2 | yes | yes | phase A, PA_φ |
| 11.1 | NoPatchRuleByDiagonalization §4.3 | yes | yes | input (I3_φ), its route assigned to this roadmap |
| Conventions | NoPatchRuleByDiagonalizationPartII §4.3 | yes | yes | route of (SR) |
| Conventions | NoPatchRuleByDiagonalizationPartIV Layers 1–4 and 8 | yes | yes | cost calculus; monomials at a scale |
| 11.1 | PlanarPricesInPositiveCharacteristic §2.4 | yes | yes | input (d_m), the same implication modulo m |
| 11.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | input (d), the dyadic form |

Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartX, NoPatchRuleByDiagonalizationPartIV, NoPatchRuleByDiagonalizationPartVIII, NoPatchRuleByDiagonalizationPartV; looms, kits, the classes and PA_φ are owned by NoPatchRuleByDiagonalization (§§3.3–4.3) and cited here; the routes of (GA), (MS), (I3_φ), regular looms and socket charges are owned here, as NoPatchRuleByDiagonalization §§3.5, 4.1 and 4.3 assign; nothing owned twice.

Source independence: 23 passages compared with 1 source (15 sampled sections and 8 module docstrings), none shared; largest share OAI26lib, 34 of 34 locators; contents compared with OAI26lib: Layers 1–11 follow its modules in import order, an order the Dependencies force; Layer 0 is the README's own; reported to the human reviewers.

Research link: The roadmap writes the routes of (I3_φ), (GA) and (MS) in the diagonal argument against the patch rule of the OpenAI Math Release formal library (OpenAI, 2026), whose `no_patch` feeds conditional statements on divisor classes of surfaces over finite fields and on Ш over function fields; rests on the README's Summary and on OAI26lib (PhaseA, Final), both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics, importance and fit: all headlines are carried by openai/math, Tensor/Diagonal (PhaseA, PhaseALoom, SeparatorNumeric, SeparatorMeso), read at 25d68c0. Field: combinatorics of port maps and circuit costs, mathematics. No cited author is the pull request's author.

## Not verifiable

- The exact goal forms of the reconstructed cost inequalities (C1)–(C10) of 0.4 and (D1)–(D7) of 0.5: the library closes them without printing them; each inequality was checked as stated and the goal counts match, but the forms were not recomposed step by step from the suppliers' cost formulas.
- OAI26lib files SeparatorConstruction, DiskCable and DiskSpec, named in the References, were not opened; no sampled section cites a declaration of theirs.

## Source issues

- none

## For the human reviewers

- **Arrangement.** Layers 1–11 follow OAI26lib's modules (SeparatorGraded/Numeric, SeparatorFast, SeparatorMeso, SocketCharge, PhaseALoom, PhaseABus, PhaseAWeave, PhaseA, PhaseALoomHost, PhaseASpeed) in import order; the Dependencies force that order, and no wording is shared.
- **Licence.** OAI26lib is Apache-2.0, its copyright placeholder unfilled. `Suggested.lean` definitions `Loom.Weavable`, `Loom.Valid`, `Loom.Neat`, `Loom.Regular`, `Receipt`, `ticket`, `money`, `socketCharge` share names and content with PhaseALoom.lean and SocketCharge.lean of openai/math; encodings differ.
