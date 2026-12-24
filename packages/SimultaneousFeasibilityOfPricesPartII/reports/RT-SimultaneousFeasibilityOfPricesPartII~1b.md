<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44581#issuecomment-8028419722 -->
Red team round 1 pass b (claude) of 32ca443

Verdict: accepted

**Source independence:** 13 passages compared with 2 sources (6 with OAI26TSF, 7 with OAI26lib docstrings), none shared beyond three consecutive words; largest share OAI26lib, 36 of 48 locators; contents compared with the folder listing of OAI26lib (lean/OAI/NumberTheory/EllipticRank/Inv): Layers 3, 4, 5 draw on the folders Quote, Route, Execute and Layers 1–2 split the folder Lock, in an order the needs lines force (2.5–2.7 need 1.1–1.4, 3.8 needs 2.7, 5.13–5.17 need 2.7, 3.10 and 4.12), while Layer 0 gathers six folders and the sections do not map to files (1.2 draws on three files of two folders, Score.lean feeds 1.3 and 2.5): independent.

**Research link:** the inventory theorem (5.17(e)) is the Lean form of Theorem 9.9 "Simultaneous feasibility" of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, and is the hypothesis of the realization theorem that the collection's proofs of that finiteness and of two statements on elliptic L-functions use; rests on the README Summary and OAI26TSF §§9.2–9.3.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for OAI26lib (openai/math, Inv/Theorem.lean, Palette.inventory) and OAI26TSF, an unrefereed preprint. Field: mathematics (convex separation and a combinatorial pricing argument). No author of a source matches the pull request's author. Lowest rung: finite types, multisets and `Finset.expect` of Mathlib.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and two format notes, none blocking. I read every line of `README.md` (36 sections and the supplier unit), `Suggested.lean` (4 declarations) and the filed text, recomputed the inequalities and Checks listed in the table below, opened 24 files of the source library and the manuscript at every cited page, and resolved every supplier citation at its current head. I found no false statement, no missing hypothesis and no departure from the filed text.

Source independence: 13 passages compared with 2 sources (6 with OAI26TSF, 7 with OAI26lib docstrings), none shared beyond three consecutive words; largest share OAI26lib, 36 of 48 locators; contents compared with the folder listing of OAI26lib (lean/OAI/NumberTheory/EllipticRank/Inv): Layers 3, 4, 5 draw on the folders Quote, Route, Execute and Layers 1–2 split the folder Lock, in an order the needs lines force (2.5–2.7 need 1.1–1.4, 3.8 needs 2.7, 5.13–5.17 need 2.7, 3.10 and 4.12), while Layer 0 gathers six folders and the sections do not map to files (1.2 draws on three files of two folders, Score.lean feeds 1.3 and 2.5): independent.

Research link: the inventory theorem (5.17(e)) is the Lean form of Theorem 9.9 "Simultaneous feasibility" of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, and is the hypothesis of the realization theorem that the collection's proofs of that finiteness and of two statements on elliptic L-functions use; rests on the README Summary and OAI26TSF §§9.2–9.3.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for OAI26lib (openai/math, Inv/Theorem.lean, Palette.inventory) and OAI26TSF, an unrefereed preprint. Field: mathematics (convex separation and a combinatorial pricing argument). No author of a source matches the pull request's author. Lowest rung: finite types, multisets and `Finset.expect` of Mathlib.

## C01 — The unit added to ConvexAnalysisAndDuality carries the title and the expected id of a section that the board plans with two statements, and states only the first

A later roadmap that follows its brief and cites "statement (2)" of the section on alternatives for convex sets will find a section with one statement. The triage of SimultaneousNearMinimizers (`packages/SimultaneousNearMinimizers/target.md`, item G2) records that the section planned for ConvexAnalysisAndDuality Layer 1 under this title and the id 1.5 has a second statement, which its §11 is to cite: for ι finite and nonempty, a compact convex K ⊆ ℝ^ι with no point all of whose coordinates are ≤ 0 has a probability vector p with Σ p_i x_i > 0 on K, by `geometric_hahn_banach_compact_closed`. The unit in `additions/alternatives-for-convex-sets.md` has the open-orthant form alone, which is all that 0.17(d)(i) uses. Nothing stated in this package is affected, and the second form is true (I checked it: the functional separating K strictly from the closed nonpositive orthant is nonnegative on that cone and negative on K; normalise its negative). The unit would read as the supplier's own section, and serve both consumers under one id, if it stated both forms; otherwise the package report would say that the compact form is left to the roadmap that needs it, which then adds a unit of its own.

## C02 — The needs line of 0.17 cites the added section by its layer and a description, where the rest of the README cites ConvexAnalysisAndDuality §1.5

A reader who matches the needs line of 0.17 (line 348) with the Dependencies paragraph of Layer 0 (line 422), the route of 0.17(d), the Scope section and the supplier contracts sees two forms of one citation, and the needs line carries a remark ("which this roadmap adds at the end of that layer") that belongs to the contracts. The unit carries the id 1.5 and the supplier's Layer 1 ends at 1.4 with no mention of 1.5 (I opened `TauCetiRoadmap/ConvexAnalysisAndDuality/README.md` on main). Once the unit is applied, the needs line should read `ConvexAnalysisAndDuality §1.5` like the others.

## C03 — The Summary lists four headline theorems, the module docstring of `Suggested.lean` six, and the two theorems the file states are in neither list

A reader who takes the Lean file as the acceptance test finds the smoothing lemma of 3.9(c) there and nowhere among the headline theorems of the README (lines 9–12), while the docstring counts the reduction to books (0.14(d)) and the threat of an unsolved book (0.17(d)) as headlines that the Summary does not list. The six are correctly reported as not statable: each needs the chain of Layer 0 on the tests of PressureLawsAndTaggedPackets §1.6. The two stated theorems are true as typed (table below) and are not padding. The lists would agree if the Summary named the same six, and said in one sentence that the smoothing lemma (3.9(c)) is the one general result statable at the pins.

## N01 — 0.3(c) uses the retiming of tests of PressureLawsAndTaggedPackets §1.6, which its needs line (§§0.1 and 0.21) reaches only through 0.1 and 0.21; naming §1.6 there would make the use visible.

## N02 — The locator of 5.16 describes the file that holds the waypoints ("the file of Execute named after the source's checkpoints") instead of naming it; the file is Execute/Checkpoint.lean and the one-step lemma of Execute/Run.lean is Checkpoint.step (both opened). If the name cannot be written, the sentence of the Conventions on waypoints is what a reader has.

## Questions for the author

- Layer 0 states the vocabulary that the filed text assigns to the base part SimultaneousFeasibilityOfPrices, which has no README on the board and is absent from the merge order, so I could not compare the two texts. When the base part is written, does it cite Layer 0 here, or do these sections move to it? Each section already names its layer there, and the layers named agree with the base part's filed layers (1 vocabulary, 2 bookkeeping, 3 wallets and banks, 4 books and threats, 5 price lemmas).

## Verified sound

**Declarations of `Suggested.lean`** (4 read; no `variable`, `include` or `set_option`; every binder is in the declaration's own signature; the elaborated types agree with the README).

| declaration | context | README | instances and values |
| --- | --- | --- | --- |
| `spinBackground` | `{ι} [Fintype ι] {N}`, ρ, m, β : ι → Fin N | 3.9(c), back(m, β) | ι = {i}, ρ = {i}, β = 1, m = 2: 3·{i}. Size ≤ #ι(N−1) + m·#ρ |
| `smoothedMarginal` | `[Fintype ι] [DecidableEq ι]`, c, ρ, N, k, s | 3.9(c), marg(s) | k = 0 or N = 0 with ι nonempty: average over an empty type, value 0 (junk, excluded by hN, hk in the theorems); marg(0) = 0 |
| `abs_smoothedMarginal_sub_sum_le` | hN : 0 < N, hk : 0 < k, hc, hs | 3.9(c)(i) | ι = {i}, ρ = 0, k = N = 1, Z = 1, s = 2·{i}, c = (0, K, 0): left side 2K, bound K·2·1/1 = 2K. Z = 2, s = 3·{i}, c = (0, K, 0, −K): left side \|c₃ − 3c₁\| = 4K, bound K·3·2 = 6K. N = 2, Z = 2, s = 2·{i}: left side ½·|(c₃−c₂)−(c₁−c₀)| ≤ K = K·2·1/2. ι empty: both sides 0 for any K. The hypothesis D + #s ≤ Z + 1 is exactly what the last step of the induction uses (D + #s − 1 ≤ Z) |
| `abs_nsmul_sum_smoothedMarginal_sub_le` | hN, hk, h0, hc, hρ | 3.9(c)(ii) | ι = {i}, N = 1, ρ = {i}, k = 2, Z = 2: marg({i}) = c₂/2, left side \|c₂ − c₂\| = 0, bound 0. ι empty: 0 ≤ 0. hρ gives D + #ρ ≤ Z, so (i) applies at s = ρ; noise has at most #ι(N−1) members, two telescopes give 2·#ι(N−1)·K |

Natural subtraction `N - 1`, `k - 1` is exact under hN, hk. When ι is nonempty, hc at s = 0 forces K ≥ 0; when ι is empty both bounds are 0 = 0. Neither theorem follows from one library lemma (no match for the constants in the pinned Mathlib or Tau Ceti); neither restates a definition.

**Adversarial pass** (statement; instances; values; result). No change was needed in any row.

| statement | instance | values computed | result |
| --- | --- | --- | --- |
| 0.5(a)–(b), Sizes | J = l = 2^30, L = 2^960, G = 2^30720, M = 2^1966080 | l^32 = 2^960; L^32 = 2^30720; G^64 = 2^1966080 ≤ 2^(2^30) | a scale |
| 0.5 Check | J = 10^6 | 65536·log₂(10^6) ≈ 1.306·10^6 > 10^6 | no scale |
| 0.5 Check | M = J = 2 | T = 4, F = 16, R = 256, R² = 65536 = 2^16 | H = R^J |
| 0.6 Check | roll {0,1,2}, β = (1,0,0), f = 1_{1} | 2·(1/3) = 2/3 against 1 | not fair |
| 0.7 Checks | s = ∅; reset(nil, nil) | h = 0 capped; Honest reads −2L·diff(nil,nil) ≤ slack(0) = 1/M | as stated |
| 0.14(c)–(d) | n ≤ M arguments | n·(M²)^d + 2 ≤ (M²)^(d+1); T·M^(2J) = T³; M·M^5 = M^6 ≤ T; M + 1 ≤ M² | holds |
| 0.17(a) | Blanket, Cap | rebate ≤ l·2M·M^20 ≤ M^24; reset payoff ≤ L(2M^20 + 2M^21); Σ h ≤ M·G³M ≤ M^4 | excess ≥ −M^30 |
| 0.17(d) | weights (1/3, 2/3), T = 3; (1/2, 1/2) | (1, 2), total 3; (2, 2), total 4 | in [T, 2T] |
| 0.17(d)(ii)–(iii) | m_t = ⌈T w_t⌉ | loss < M^30 per trade, ≤ M² trades; (count/M)(1 − 1/G²) ≥ T/(2M) ≥ M^32 | threat margin bulk/G² |
| 0.20(b) | x = y = one(s) | delta ≥ 9(we x + we y) = 18ε; rebate exchange ≤ (Σ wt)·B·delta ≤ l² delta | holds |
| 0.20(d) | G = 11, 12 | coefficients (G²−2G), (G²−2G+10), (G²−2G−10), (G²−12G): fee coefficient −11, 0 | as in the Check |
| 0.21 Check | Ω = {0,1}, X = ex(a, id), Y = ex(b, id) | a nonconstant map is determined by X only at depths ≤ a, by Y at depths ≤ b | ex(a+b+1, id) not stitched |
| 1.1 Check | shelf 5 → 3, #l = 2, s = 5, t = 5 − d, d < 2 | t > 3 = shelf′ | no gap below 2 |
| 1.2(b), Check | start wallet, void bill | pot = −claim ≤ 0 and pot ≥ 0 | claim = 0, pot = 0 |
| 1.3(a) from (b) | D = d/4, δ = d/F³, N = F², ε = 1/F, C = T^20 | Nδ = d/F ≤ d/4; Nε = F > 2T^20 | applies |
| 1.3 Check | S = ℕ, f(n) = −n | D < 1: N = 0, 0 > 2C false; D ≥ 1: C ≥ ⌊D⌋ ≥ D/2, ε > 2C/N ≥ 1 | hypotheses fail |
| 1.4(c) | m = n−2, n−1 | two inequalities with 1/F each | loss ≤ 2/F |
| 2.5 | depth J | precision(J) = M^(4J)/F = T⁴/F ≤ 1/T^500 (J ≥ 504) | holds |
| 2.6(a) | fines | G(2/F + Mπ + dust) ≤ G(M+3)π ≤ M⁴π | precision(depth f) |
| 2.7(c), Check | d_n = F^5·(F^5)^(J−n) | d_J = F^5 ≥ T^300; d_0 = F^(5+5J) ≤ R^6 ≤ R^20; pot_(n+1) + d_(n+1) ≤ pot_n + d_n | holds |
| 2.7(d) | radii | F^5/F³ = F²; T^300 + F^5/4 ≤ F^5; R^20 + F^5/4 ≤ R^30 | a seal |
| 3.9(a), (b) from (c) | K = M^24, N = T^7, Z = T^60 | D ≤ M³T^7 + 2T^31 ≤ T^34; 4M^24/T^5 ≤ 2/T³; 4kM^24/T^5 + 2M^27T^7 ≤ k/T² as k ≥ T^12 | holds |
| 3.9 Check | c(s) = K·min(#s, 1), ι = ρ = {i} | marg({i}) = marg(2·{i}) = K/(Nk); defect −K/(Nk) against −K unsmoothed | as stated |
| 4.11 Check | m = ⌈T/3⌉, resets s→t (2m), t→u (m) | demand = 2m{s} + m{t}; out = l(2m{t} + m{u}); deficit = 2ml{s}; burden = 2m·credit(s) | truncated |
| 4.11(d) | h = credit on a ∸ b | Σ_a h − Σ_b h = Σ_(a∸b) credit = l·burden = l·debts(h) | holds |
| 4.12(a)–(e) | q, n | (c): counters (q, q, 1); (d): l·q·gain = q·seed_fast; (e): u′ + l = l·2^(n+1) | holds |
| 4.12(f), Check | witness scale | n = 245760 ≤ 2^30; u = 2^30(2^245760 − 1) ∈ [G^8, G^9]; runs < 2^48 ≤ 2^60 | a schedule |
| 5.13(b) | fork | risk − 2proj_z ≤ 4vol/G^60 + 6/T^400 | 0-priced |
| 5.14(c)–(d) | threat | fast ≥ target + bulk/(2G²) − 2/T^200; \|k·fast − rebate\| ≤ 2lk/T² ≤ k/T | holds |
| 5.15(b), Check | n ≤ l² | L − l⁴ ≥ L·l/(l+1) as l⁴(l+1) ≤ l^32 ≤ L; weight(l^30) ≤ 0 at L = l^32 | holds |
| 5.16(e) | (u, u, runs) | allowance = pot(x_0) + mass·proceeds + tank(1/G⁴ − 1/(2G²)) + (u+runs)tank/G^40 | ≤ … − tank/G³ |
| 5.17(d) | tank ≥ T^12 | tank/G³ ≤ 3 + 2tank/G^64 is false once tank > 6G³ | contradiction |
| 5.17 Check | E(m) = ∅ | convexHull ∅ = ∅, Prices fails for {menu(m)} | no wallet bank |
| ConvexAnalysisAndDuality §1.5 | s = {(−1, 0)}; {(−2,1), (1,−2)}; ι empty; s = range A | p = (0,1), value 0; p₂ ≥ 2p₁ ≥ 4p₂ forces p = 0; no p sums to 1; Aᵀp = 0 | statement and three Checks hold; the route from `geometric_hahn_banach_open` is complete |

**Targets.** 36 sections and 1 supplier unit read. Checks tested: 49 in the README and 3 in the unit, all true, none vacuous (each names the variant it excludes or a hypothesis that fails).

**Sources.** OAI26TSF: 12 locators verified at the printed pages (Theorem 9.9, p. 238, line 11824; Section 9.2, p. 237; the hypothesis on several demands, p. 241; Section 9.3, p. 242; Definitions 9.17, 9.18, 9.23, 9.25, 9.26 at pp. 242, 243, 248, 249, 257; the conclusion of the proof, pp. 259–260; Theorem 8.40, p. 196; Definition 8.3, p. 168), and items 2, 3, 4, 9 of the comparison read against lines 12085–12139 and 12441–12469. OAI26lib: every file named in a Locator line is in the cache; the 663 declarations named in the Locator lines were each found in the file named; 24 files read and compared with the README: Scale, Spacing, Palette, Contract, Bank, Book, Theorem, Gems/Shape, Gems/Token, Gems/Laws, LEX/Stitch, Game/Play, Game/Basket, Game/Sep, Game/Draft, Lock/State, Lock/Seal, Quote/Smooth, Route/Route, Route/Deficit, Route/Schedule, Execute/Close, API/Scene, Gate/Curtain. The definitions of 0.3, 0.5, 0.6, 0.7, 0.12, 0.14, 0.17, 0.21, 1.2, 2.7, 3.9, 4.11 and 4.12 agree with them clause by clause, constants included.

**Library.** Mathlib names of the contracts found at the pin (`pow_le_pow_right₀`, `Finset.expect_product`, `Finset.abs_expect_le`, `Finset.expect_sub_distrib`, `Finset.card_biUnion_le`, `Convex.sum_mem`, `Nat.ceil_lt_add_one`, `Multiset.card_nsmul`, `Multiset.induction`, `Multiset.count_sub`, `le_tsub_add`, `tsub_le_self`, `geometric_hahn_banach_open`; `Finset.sum_range_sub`, `exists_lt_of_csInf_lt` by their uses). Tau Ceti: `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist` is in TauCeti/Topology/MetricSpace/Ekeland.lean. The pinned Tau Ceti has Gordan's and Stiemke's theorems for finite families (TauCeti/Geometry/Convex/Cone/Alternative.lean) and no statement for a general convex set, so the supplier unit duplicates nothing; the supplier's own bullets without a bold name carry no declaration in its `Suggested.lean`, and the unit is such a bullet.

**Supplier citations** (8 citations on 5 needs lines checked).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PressureLawsAndTaggedPackets §1.6 | yes, at the head of its open pull request | yes: ports, reads, tests, exact reads | |
| 0.21 | PressureLawsAndTaggedPackets §1.6 | yes | yes: Can, ≤, pull-back, shift | |
| 0.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, clause (o), at its open head | yes: transitivity, sums, shifts, ex(d, f) ≤ T iff T determines f at depth d | |
| 0.9 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes: ≤ on tests and its preservation by pull-backs | |
| 0.10 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes: retiming, monotonicity of exact reads in the depth | |
| 0.17 | ConvexAnalysisAndDuality Layer 1, the unit this package adds as §1.5 | Layer 1 on main ends at 1.4; the unit is in `additions/` | yes: 0.17(d)(i) uses exactly its statement, ι the nonempty set of trades | C01, C02 |

DiscreteTimeFinance §1.4 (compared, not used) exists on main and states the first fundamental theorem through Stiemke's lemma. Both suppliers that are not on main are earlier in the merge order; ConvexAnalysisAndDuality and DiscreteTimeFinance are on main.

**Gates.** Dependency check: `depcheck: 112 roadmaps, 508 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s)`, with the two suppliers that are not on main read at the heads of the open pull requests that add them.

**Policy.** The change is the package folder alone (README, Suggested.lean, metadata, sources manifest, additions, report). No pull-request number, process narrative, machine path, `lemma` or `set_option` in the README, the unit or the Lean file. Every section has a locator and a needs line.

Filed text: 17 numbered sections, the scope, status, notation, comparison and §18 paragraphs compared (board issue 41541); departures: none. Every statement of §§1–17 is carried with its hypotheses and constants, T1 throughout and T2 for §8, as filed; 1.2(i), 1.3(b), 2.5(d)–(e), 3.9(c) and 4.11(f) stand beside the filed statements. The filed citations of Part I, which no check can resolve, are carried as Layer 0, each section naming its layer in the base part. The separation that the filed comparison calls Part I §16 is general convex analysis and is carried as the unit for ConvexAnalysisAndDuality; I did not count this as a re-pointed citation, since the statement is stated, not replaced by an existing section of another roadmap.

## Not verifiable

- The base part SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartIII and PartIV, SimultaneousArithmeticRealizationPartV and the ActivationOfProjectedProducts family are filed targets without a README: the README's pointers to "the section that family numbers 20" and "numbers 1, clause (a)/(d)" were checked against their filed texts only.
- The 80 source files I did not read line by line were checked for the presence of the named declarations, not for their statements; Layers 1–5 were compared with the filed text, which gives the same statements.
- Nothing was elaborated in this pass; the types are those of the worker's elaboration of the file as it stands.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib and OAI26TSF are machine-written texts under Apache-2.0 whose copyright line is not filled in (the filed text says so); Layers 0–5 restate the library's definitions in prose, structure by structure.
- Arrangement: Layers 1–5 follow the folders Lock, Quote, Route, Execute of OAI26lib in order; I judged the order forced by the needs lines and the sections not file-by-file (see the line Source independence).
- Ownership: Layer 0 holds the base part's vocabulary because the base part is not yet a roadmap; a maintainer decides whether it moves back when the base part arrives.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "32ca4430caa85bafbe2a893e6ff459cb796afb42", "job": "RT-SimultaneousFeasibilityOfPricesPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
