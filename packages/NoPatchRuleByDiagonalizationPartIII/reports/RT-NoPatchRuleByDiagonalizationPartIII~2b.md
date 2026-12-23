<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43657#issuecomment-7988390630 -->
Red team round 2 pass b (claude) of 85235f7

Verdict: accepted

**Source independence:** 16 passages compared with 1 source (module docstrings and declaration docstrings of D/SeparatorTree, SeparatorSpec, SeparatorProgress, SeparatorRound, DiskPanel, SeparatorConstruction of OAI26lib), none shared beyond three consecutive words; largest share OAI26lib, 25 of 25 locator lines; contents compared with OAI26lib's files: independent (one file is split over Layers 1 and 2, two are merged in Layer 7, 4.1 has no counterpart, and the order of Layers 4 to 7 is forced by the needs of 5.3, 6.1, 7.1 and 7.3).

**Research link:** The classes (NS), (PC) and (CS) are the local-certificate inputs of the failure of the patch rule in NoPatchRuleByDiagonalization, which the formal development of OpenAI (2026) uses for its statements on divisor classes and on Ш; rests on the README's Summary and on the library files read (D/SeparatorSpec.lean, D/SeparatorConstruction.lean).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib (openai/math at commit 25d68c0, unrefereed), whose files carry every headline (declarations opened, no `sorry`). Field: combinatorics, mathematics. Fit: finite involutions and `Finset` sums of Mathlib; Mathlib's `Graph` and Tau Ceti's graph connectivity in 4.1.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). One small correction and two format notes, none blocking. All nine remarks of round 1 are repaired at this head, and no repair introduced an error. The full pass was run again: every section of the README and all 33 declarations of `Suggested.lean` were read; the supplier sections were opened again at the suppliers' current heads; the library files were opened at their locators; and the statements of 2.3, 4.2, 5.1 and 5.3 were re-run by program (results in the tables below).

Source independence: 16 passages compared with 1 source (module docstrings and declaration docstrings of D/SeparatorTree, SeparatorSpec, SeparatorProgress, SeparatorRound, DiskPanel, SeparatorConstruction of OAI26lib), none shared beyond three consecutive words; largest share OAI26lib, 25 of 25 locator lines; contents compared with OAI26lib's files: independent (one file is split over Layers 1 and 2, two are merged in Layer 7, 4.1 has no counterpart, and the order of Layers 4 to 7 is forced by the needs of 5.3, 6.1, 7.1 and 7.3).
Research link: The classes (NS), (PC) and (CS) are the local-certificate inputs of the failure of the patch rule in NoPatchRuleByDiagonalization, which the formal development of OpenAI (2026) uses for its statements on divisor classes and on Ш; rests on the README's Summary and on the library files read (D/SeparatorSpec.lean, D/SeparatorConstruction.lean).
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib (openai/math at commit 25d68c0, unrefereed), whose files carry every headline (declarations opened, no `sorry`). Field: combinatorics, mathematics. Fit: finite involutions and `Finset` sums of Mathlib; Mathlib's `Graph` and Tau Ceti's graph connectivity in 4.1.

## Round 1: each remark against this head

| Round 1 remark | Repaired passage at this head | Status |
| --- | --- | --- |
| pass a C01, pass b C01 (the Summary listed the panel criterion as a headline and omitted 4.4) | Summary, *Panels* (line 8): "The test works by reading at radius one an intermediate criterion of the build: …"; *A deterministic merging rule* (line 10) ends "any 4096b merging steps with constant 1024, applied in turn starting from distinct names, end in a partition into connected blocks with all the properties of the separator's keys" | repaired; the added definition of a merging step is clause for clause `PortMap.IsMergingStep`, and the iteration sentence has the hypotheses of `PortMap.isCut_of_mergingSteps` |
| pass a C02, pass b C02 (what is written here and not in the library) | Conventions, *Reading the library* (line 31): "the exponent 10 in the bounds of 2.1(d), 2.2 and 2.3, and 1000 in that of 3.4 … Written here are: the forms for every constant C in 4.2 and Layer 5; 4.2(o) …; the sharper exponents 7 of 2.1(d) and 2.2, 5 of 2.3 and 126 of 3.4(a); and 4.1" | repaired; checked against the library: `row_card` concludes X^10 with X^7 inside its proof (OAI26lib line 375 and line 381), `NameScheme.card` and `SumScheme.card` have 10 (SeparatorSpec lines 105 and 124), `PanelChecker.card` has 1000 (DiskPanel line 189), `Step` has 1024 fixed (SeparatorProgress lines 97–100) |
| pass a C03, pass b C03 (where 4.1 belongs) | 4.1 (line 361): "This section belongs in NoPatchRuleByDiagonalizationPartII, Layer 4 (sparse minors), beside its §4.3, whose comparison reads k-sparseness as minor-sparseness of the same multigraph …"; Scope and ownership (line 733) likewise | repaired; NoPatchRuleByDiagonalizationPartII at its head has "Layer 4: Sparse minors" and the Comparison of its §4.3 says this; that roadmap stands after EdgeSeparatorsOfMinorSparseGraphs and NoPatchRuleByDiagonalization in the merge order, so the section could stand there (N01 below is about the shorthand only) |
| pass a C04 (4.1(d) proved NoPatchRuleByDiagonalization §2.2(b) again) | 4.1 route (line 367): "By (b), these are the edges of the simple graph on the nonempty blocks of s = T⁺ in NoPatchRuleByDiagonalization §2.2(b) …"; `*Needs:*` of 4.1, the Dependencies of Layer 4 and the supplier contracts name §2.2 | repaired; §2.2(b) at its head states the bound 100·(#s + k) for a finite set s of blocks of a partition into connected blocks |
| pass a C05 ("assumed as stated there") | Exact supplier contracts (line 767): "the statements (c), (d) and (e), taken as worded there, whose routes are 2.4, 3.4 and 7.4" | repaired |
| pass a C06 (5.2 and the filed case C = 1024) | 5.2 (line 502): "At C = 1024 these are the picks of the library." | repaired; the library's `Pick` takes `Trial → Fin M` with 1024 trials (SeparatorRound line 62 uses it so) |
| pass a N01 (suppliers under Downstream consumers) | lines 721–722: "a supplier whose named statements receive their routes here", "statements of a supplier whose routes are written here" | repaired |
| pass a N02 ("for #s ≤ 6") | 7.3 Check (line 690): "the joined ordered pairs of blocks of s lie among its m ≤ 6 nonempty blocks, so there are at most m(m − 1) ≤ 200·m ≤ 200·#s of them"; 4.3 Check (line 433) with m ≤ 5 | repaired; m(m − 1) ≤ 200·m for m ≤ 201 and m ≤ #s |
| pass b N01 (`PortMap.SparseUpTo` over every type of labels) | docstring of `PortMap.SparseUpTo`: "The labels range over every type `I`, where the README takes `I` finite; for a finite `V` the two agree, since passing to the finite set of the values of `p` and the members of `s` keeps the blocks, `s` and the arcs." | repaired; the argument is right (corestrict p to range p ∪ s) and the definition is used only under `[Fintype V]` |

No repair introduced an error: the new sentences were each evaluated (rows "Summary", "4.1(d)", "4.3 Check", "7.3 Check" of the adversarial table).

## Findings

None.

## C01 — The rule of 5.3(a) has exactly one solution for C = 0 as well, so the hypothesis `1 ≤ C` of `PortMap.existsUnique_followsRule` is not needed for its truth

With no trial, `Picked` leaves only its first alternative, so the identity is the one map that follows the 0-rule, and the identity is a merging step with constant 0 (the third clause reads 0 ≤ load(i)); 4.2(o) says the same of C = 0. The hypothesis is harmless and agrees with the README's "number C ≥ 1 of trials", so nothing is false; if it is kept as the README's convention, a half sentence in the docstring would say so, and otherwise it can go.

## N01 — "its §4.3" and "its §5.2" stand for sections of other roadmaps in a roadmap that has a §4.3 of its own

In 4.1 (line 361, two lines above this roadmap's own 4.2 and 4.3) and in the first bullet of Downstream consumers (line 721), "its §4.3", "its §4.1" and "its §5.2" mean NoPatchRuleByDiagonalizationPartII §4.3 and NoPatchRuleByDiagonalization §§4.1, 4.3 and 5.2. They are prose, not `*Needs:*` lines, and the section check reads them correctly today; written with the roadmap's name they cannot be taken for this roadmap's sections.

## N02 — The picks of 5.3 and 7.1 do not name their fallback

5.2 defines a pick from a fallback i, a list q and a predicate P. 5.3 ("f(i) is picked (5.2) from the targets of i") and the check of 7.1 ("κ(h) is picked (5.2) from θ(h)") leave the fallback to the reader; it is i in both (`Picked i q …` in the Lean file, and the library's check at SeparatorRound line 62). "with fallback i" would say it.

## Declarations of Suggested.lean (33 read)

Context: `module`, three `public import` lines of Mathlib modules that exist at the pin, `@[expose] public section`, `noncomputable section`, `open Classical`, namespace `TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIII`; the only `variable` lines are `{V : Type*} (G : PortMap V)` in the three `namespace PortMap` blocks. No `set_option`, no `lemma`, no data with body `sorry`, no line over 100 characters. The elaborated types supplied with the package were compared with the README, declaration by declaration; none lost a binder.

| Declaration | Binders of its own signature | Instance computed | Result |
| --- | --- | --- | --- |
| `PortMap` | V | ports 0 and 1 of one vertex paired, 2 and 3 stubs: an involution | Conventions |
| `wedge`, `area`, `totalArea` | `[Fintype V]` on the last | (1,0),(0,1),(−1,0),(0,−1): area 2; x, y, −x, −y: 2·wedge(x, y) | twice the signed area, as NoPatchRuleByDiagonalization Conventions |
| `PortMap.Connected` | G | V empty: true; two vertices with stubs only: false; the relation is symmetric because the partner map is an involution | README |
| `PortMap.env` | G, Λ | stub at port 2: entry (c v, 2) | PlanarPricesInPositiveCharacteristic §2.2 |
| `PortMap.IsFlow`, `IsDisk`, `IsPanel` | `[Fintype V]`, b | one vertex, four stubs, terminal 0, b = 1: the only flow is 0, a panel; V empty with b ≥ 1: no `r`, not a panel | NoPatchRuleByDiagonalization §2.1 |
| `PortMap.IsConnectedPartition` | I | path u–v–w: fibres {u, w}, {v} fail, {u, v}, {w} pass; empty fibres pass | README |
| `PortMap.SparseUpTo` | k; `I : Type` | two parallel edges in singleton blocks: 2 arcs ≤ 200·2; s with empty labels: the count is unchanged and #s grows | §2.2; same body as the library's `Map.arcs` and `Map.Sparse` (SeparatorSpec lines 38–48), which asks `[Finite I]` |
| `PortMap.IsCut` | `[Fintype V]`, I, a, K, ν, κ | ν = κ injective, a = 0, K = 1: connected singletons, leader v itself, 0 ≤ #V + k | four clauses of NoPatchRuleByDiagonalization §2.3 and of the library's `Cut` (SeparatorSpec lines 74–78) |
| `NameScheme`, `SumScheme`, `PanelCertificate`, `SeparatorScheme` | M (B, b, a, K); `V : Type` | M = 0: names in `Fin 0` force an empty alphabet; `valid` and `sound` are vacuous (a root needs a vertex), `rooted` holds (no labelling of a nonempty V) | clauses of §2.2(c)–(e); bounds 10, 10, 1000 as SeparatorSpec lines 105, 124 and DiskPanel line 189 |
| `exists_sumScheme` | M, B | 4M(MB + 1)² at (1, 1): 16 ≤ 4^7; at (2, 2) with X = 6: 200 ≤ 6^7; M = 0: 0 | true |
| `exists_nameScheme` | M | 4M²(M + 1) at M = 2: 48 ≤ 4^5 = 1024, and the scheme run exhaustively (below) | true |
| `exists_panelCertificate` | M, b, `1 ≤ b` | 10 + 4·(4 + 4 + 1) + 2·40 = 126; (M + 3)^4 ≥ 8M and ≥ M + 7 from M = 0 (81 ≥ 7) | true; `1 ≤ b` needed (NoPatchRuleByDiagonalization §4.1, Check) |
| `vol`, `PortMap.wt`, `degree`, `load` | `[Fintype V]`, `[Fintype I]` on the last two | path a–b–c, Q = 1: wt(0, 1) = 1, wt(1, 1) = 0, degrees 1, 2, 1, loads 2, 3, 2 | 4.2 |
| `PortMap.IsMergingStep` | C, Q, p, f | path: f ≡ 1 at C = 4 (2 < 4), not at C = 2 (2 < 2 fails); Q = 0 or C = 0: only the identity (also by program, below) | 4.2 |
| `PortMap.isCut_of_mergingSteps` | n injective, a, b, Q, K, three inequalities, p, f, steps for t < 4096b | b = 0: Q = a = 0, K ≥ 1, p 0 = n is a cut; labels outside n(V) have load 0 and are fixed by every step | true; the library's `iterates` (SeparatorProgress lines 393–398) has the same hypotheses |
| `below`, `Hit`, `Picked` | C explicit in `Hit` | w = (1, 3), C = 4: k·d = 0, 4, 8, 12 in [0, 4), [4, 16), [4, 16), [4, 16) | 5.1, 5.2 |
| `PortMap.Precedes`, `FollowsRule` | Q, p; q existentially bound, unique by 5.1(a) | path, C = 4: targets of b are 0, 0, 2, 2, of a and of c all 1 | 5.3 |
| `PortMap.existsUnique_followsRule` | C, Q, `1 ≤ C`, p | 1,600 random cases: exactly one follower in each, a merging step in each; M = 0: the empty map; C = 0: the identity | true (C01) |
| `exists_separatorScheme` | a, b, Q, K, three inequalities, M | M^(t+1)·(M + 2)^(93248t) ≤ (M + 2)^(t + 1 + 93248t); b = 0: alphabet [M], M ≤ M + 2 | true; the library's `scheme` and `card` (SeparatorConstruction lines 73–92) |
| `exists_separatorScheme_shrink` | a, M | Q = 2a, b = 8a: 8a ≤ 2^(8a); 4096·8 = 32768; 93249·32768 = 3,055,583,232 | true; the library's `HasSeparator.assemblyStep` takes Q = 2a and b = 4Q (lines 97–104) |

## README targets (25 sections read): the adversarial pass

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Summary (repaired bullets) | path a–b–c at C = 4 and 2; b = 0 in the iteration | 2 < 4·1·1 and 2 < 2 fails; b = 0 forces Q = a = 0, no step, singletons, K ≥ 1 | agrees with 4.2, 4.4 and the Lean types | none |
| 1.1 | r(j, i) iff j = i + 1 on ℕ, A = {0, 1}; A empty | two constant solutions; no function | both hypotheses needed, as the Checks say | none |
| 1.2 | stub as a parent; two parallel edges; path with M = 2; counts | δ = δ + 1 impossible; (1, 0) and (1, 1) both pass without the last clause; depth 2 ∉ [2]; involutions of 4, 8, 12 points: 10, 764, 140,152; 1 + 10 + 764 = 775; 1 + 20 + 3,056 = 3,077; 10 + 2·664 = 1,338; 140,152 − 1,000 − 3·6,640 = 119,232 connected | holds; counts right | none |
| 1.3 | path with weights 1; one edge summed over all peers; two ports receiving one child | totals 3, 2, 1; 2s(r) + s(u) + 1 = 0; impossible, since flip(v, i) = (u, π(u)) fixes i | holds | none |
| 1.4 | star with leaves at ports 1 and 3 | start 1 and 1 + 1 = 2; numbers 0, 1, 2; 10 + 1,328 + 357,696 = 359,034 | holds | none |
| 2.1 | one vertex with four stubs; X = 2 | rows ((0, 0), w, w) and ((0, 0), 1, 0); 4·2·4·4 = 128 = 2^7, so 7 is sharp | holds | none |
| 2.2 | M = 0; weight B + 1; counts of the Check | empty alphabet; σ = B + 1 ∉ [B + 1]; 61 + 27,504 = 27,565; 20 + 5,312 = 5,332; 20 + 664·2·6 = 7,988 | holds; counts right | none |
| 2.3 | all 764 two-vertex maps, M = 2, the 48 rows, every set of roots, by program | one root and connected: exactly one passing labelling in 1,328 of 1,328 cases; one root and not connected: none; no root: none; equal names in a passing labelling: 0 | holds; the Check reproduced | none |
| 2.4 | sizes | 16 ≤ 4^7, 8 ≤ 3^5 | holds | none |
| 3.1 | M = b = 1; M = 2 with two terminals | keys 0, 5, 6, 7; keys 0, 4 marked and 9, 10, 11, 13, 14, 15 unmarked, all distinct, marked below 8 | holds | none |
| 3.2 | the two counterexamples of the Checks, by hand | stub example: face cycle (0,0), (0,2), (1,1), (1,0), (0,3), (1,3), (1,2) and the fixed dart (0,1); roots (0,0), (1,0), (0,1); 3 + 2 = 4 + 1; labels of φ(0,0) and φ(1,0) carry 1 and 0. Torus vertex: one face cycle of four darts at w, roots 2, 2 + 2 = 3 + 1 | holds; both counterexamples are as stated | none |
| 3.3 | one vertex, b = M = 1 | left 2, right 1, 2 = 1 + 1; 0 + 1 = 0 modulo 1 | holds | none |
| 3.4 | count; validity read component by component | 126 as above; weights left ≤ 5, right ≤ 4 within B = 5 | holds | none |
| 4.1 | loop; two parallel edges; T with an empty label | no non-loop incidence; e = 2, cross = 4; the joined pairs lie in T⁺ and are the edges of the simple graph of NoPatchRuleByDiagonalization §2.2(b) at s = T⁺ | holds | none |
| 4.2 | 1,160 merging steps on 200 random maps, C ∈ {0, 1, 2, 4, 1024}, Q ≤ 2, by program; path; non-idempotent map | (b): 0 violations of (C + 1)·load; Q = 0 or C = 0: only the identity, 0 violations; merged load 3 ≤ 15; block named 1 is {a} | holds | none |
| 4.3 | constants; Q = 0; identity step; the 0-sparse remark | (2^20 − 824)/256 = 4092.78125; 100/128 = 25/32; x = y = 0; x ≤ #V + m·k; m(m − 1) ≤ 200·m at m = 5: 20 ≤ 1,000 | holds | none |
| 4.4 | Q = 0; decay; transport of labels | λ^4096 = 0.0399544, 16·λ^4096 = 0.63927 (exact rational arithmetic); 4a·16^(−b) ≤ 2^(b−1)/16^b ≤ 1/2; 25/206 = 0.1214; f_t(i) ≠ i forces wt > 0, so the image is a nonempty block | holds | none |
| 5.1 | every weight vector on at most four names with entries at most 3, C ∈ {1, 2, 3, 4, 1024}, by program | 340 vectors, 1,294,568 cases: one quantile in each; every heavy name among the quantiles; 0 failures | holds; the Check reproduced | none |
| 5.2 | P true at 0 and 1; P false everywhere | pick q(0); pick i | holds | N02 |
| 5.3 | 400 random maps × C ∈ {1, 2, 5, 1024}, by program; path at C = 4 and 2 | 1,600 cases: exactly one of the M^M maps follows the rule, each a merging step, 379 with a merge; targets of b: 0, 0, 2, 2; f = (1, 1, 1) and the identity | holds | none |
| 6.1 | two joined singleton blocks, weights 1 and 2 | masked totals 1 and 2; unmasked τ = 1 ≠ 2 across the edge | holds | none |
| 6.2 | χ(1, ·, ·) false with block 1 absent; V empty | a labelling passes with no solution; exactly one (empty) labelling | holds | none |
| 7.1 | absent block; a target that is not a centre; M = 0 | header (i, 0, 0, (i, …, i)), predicate load < 0 fails; z(eligible_k) = 0; one empty solution; 2 + 3·1024 = 3,074 | holds | N02 |
| 7.2 | count | M(M + 1)(4M + 1)M^1024 ≤ (M + 2)^(1 + 1 + 2 + 1024); M + 6 ≤ (M + 2)³ at M = 0: 6 ≤ 8; 1028 + 30·3074 = 93,248 (the library's `expn`, SeparatorRound line 188) | holds | none |
| 7.3 | b = 0; shrink 12a; the 0-sparse remark | exponent 1; 4·24a = 96a ≤ 2^(96a), 4096·96 = 393,216; 30 ≤ 1,200 at m = 6 | holds | none |
| 7.4 | a = 0; a = 1; the exponent | K = 1, e = 1; log₂(9·1025^32768) = 327,729.31; 93,249·32,768 = 3,055,583,232 | holds | none |

## Supplier citations

Each cited roadmap was read at the head of its open pull request (none of the four is on main).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | port maps, environments, tests |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (c): the two clauses of a sum scheme, bound (M + B + 2)^10 |
| 2.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (c): the three clauses of a name scheme, bound (M + 2)^10 |
| 2.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (NS), assigned there to this part |
| 2.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (c) |
| 3.1 | NoPatchRuleByDiagonalizationPartII §2.4 | yes | yes | run structures: injective keys, marked keys below unmarked ones |
| 3.2 | NoPatchRuleByDiagonalizationPartII §§2.4 and 2.5 | yes | yes | §2.4(c) each mark once; §2.5 for a boundary net (opening of its Layer 2) with m(d) = i exactly at t_i |
| 3.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | panels with b terminals, disks along a list |
| 3.3 | NoPatchRuleByDiagonalizationPartII §2.4 | yes | yes | (a) roots, (b) unique local checks, the run check, orderedness |
| 3.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (PC), b ≥ 1, given (NS) |
| 3.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (d), bound (M + b + 2)^1000 |
| 4.1 | EdgeSeparatorsOfMinorSparseGraphs §§1.1 and 8.1 | yes | yes | labelled partitions with empty parts, (c, k)-sparse with T⁺, the labelled form and its converse; e(P) |
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | sparse up to k with 200(#s + k) arcs; the crossing number |
| 4.1 | NoPatchRuleByDiagonalization §2.2 | yes | yes | (b): at most 100·(#s + k) edges of the simple graph on the nonempty blocks of s |
| 4.2 | EdgeSeparatorsOfMinorSparseGraphs §§8.1 and 8.2 | yes | yes | rounds with (H) and (L) for C, Q ≥ 1; 8.2(b) connectivity; 8.2(c) (C + 1)·ℓ(i) at centres, no connectivity assumed |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | partitions into connected blocks |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §8.3 | yes | yes | C²·y ≤ (C² − C + 2c)·x + c(n + M·k) with x = Q·e(P), for a (c, k)-sparse labelled partition |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | sparse up to k, crossing number |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §9.1 | yes | yes | K = (C + 1)^R·(QΔ + 1), the bound on e(P_R), C > 2c, start from the labelling by vertices |
| 4.4 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts for names and keys in any set, all a, K ∈ ℕ |
| 5.3 | EdgeSeparatorsOfMinorSparseGraphs §8.1 | yes | yes | rounds; (a) the greedy round by non-increasing load |
| 6.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | sum schemes of (c), induced maps |
| 7.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts |
| 7.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (e): the clauses of a separator |
| 7.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (CS): K > 0 and e for every a |
| 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (e) with "one may take K = 1025^(32768a)·(8a + 1)" |

The package adds nothing to a supplier: its one record of additions is section 4.1 of this roadmap, which says in which roadmap and layer it belongs. No gap token and no "must provide" line occurs in the README or the Lean file.

Dependency check (output):

```
depcheck: 91 roadmaps, 376 edges, 0 problem(s)
```

Section check (output):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
sections: 0 finding(s) against bd89d79495fb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Headline theorems and padding

Headlines of the README (Summary and Conventions, *Formal statements*): the sum scheme (2.2) and the name scheme (2.3), giving (NS); the panel certificate (3.4), giving (PC); iteration (4.4); the C-rule (5.3(a)); the certified separator (7.3); (CS) with its constants (7.4). Each is stated in `Suggested.lean`, at the README's generality. None is absent and none goes through a stand-in. No declaration is padding by the one-tactic probe: every definition is mentioned by one of the seven theorems (flows, areas and disks through `PanelCertificate`), there is no `example` and no boundary-case theorem. `exists_separatorScheme_shrink` is an instance of `exists_separatorScheme` with arithmetic on the exponent and on K, but it is the class (CS) with the constant that PlanarPricesInPositiveCharacteristic §2.2(e) records, so it stays.

## Ownership

Searched by object over main, the open roadmap heads and the board's packages: no other text states the parent test, the sum and name schemes with these alphabets, merging steps on port maps, the round system or the certified separator. NoPatchRuleByDiagonalization and NoPatchRuleByDiagonalizationPartII declare `PortMap` and its flows in their own namespaces, so no fully qualified name is declared twice. NoPatchRuleByDiagonalizationPartVIII at its head cites §§2.4, 3.4 and 7.4 of this roadmap as planned, with the constant the consumers paragraph gives. LocalCertificationOfGraphProperties, NoPatchRuleByDiagonalizationPartIX and NoPatchRuleByDiagonalizationPartX are filed targets on the board with no roadmap text, so "planned" is right. Pinned declarations opened and found with the meaning used: `Graph`, `Graph.induce`, `Graph.edgeCut`, `Finite.wellFounded_of_trans_of_irrefl`, `Finset.min'` (Mathlib); `WellFounded.fix_eq`, `Nat.div_lt_iff_lt_mul`, `Nat.lt_two_pow_self` (Lean core); `Graph.nonloopIncidenceCount`, `Graph.Connected`, `Graph.connected_iff_toSimpleGraph_connected` (Tau Ceti).

## Verified sound

- 33 declarations read and compared with their elaborated types and README statements; 25 README sections read in full with every Check; 53 Checks read, 44 recomputed by hand or by program (2.3, 4.2, 5.1 and 5.3 by program); the other 9 are the random-sample and exhaustive runs listed under "Not verifiable".
- Locators: 25 locator lines; 204 declaration names matched by pattern in the twelve files of OAI26lib, none missing; none of the twelve files contains `sorry`, `admit` or `axiom`. Statements opened: `triangular`, `Test`, `sends`, `child`, `Totals`, `start`, `Prefix`, `Prefix.numbering`, `row_card`, `Check`, `CountCheck`, `NameCheck`, `count`, `sumScheme`, `nameScheme` (OAI26lib lines 27–460); `Led`, `vol`, `wt`, `Step`, `load_singleton`, `Step.load_le`, `Step.progress`, `iterates` (SeparatorProgress lines 42–398); `arcs`, `Sparse`, `cross`, `Cut`, `SepScheme`, `HasSeparator`, `NameScheme`, `SumScheme` (SeparatorSpec lines 38–135); `mark`, `key`, `runs`, `CountEq`, `criterion`, `Generate`, `left`, `right`, `Verify`, `card`, `Fill`, `Accept` (DiskPanel lines 26–224); `Header`, `counts`, `weight`, `Check`, `solved`, `valid`, `step`, `expn`, `card` (SeparatorRound lines 26–205); `Label`, `Test`, `key`, `scheme`, `card`, `HasSeparator.assemblyStep` (SeparatorConstruction lines 15–104).
- Sibling citations: 26 rows checked (table above), all found and stating what is used.
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option` or gap in the README or the Lean file; every section has a locator and a `*Needs:*` line; the pull request changes only the package's folder.
- Filed text: 10 sections compared (with the scope, statuses, notions and conventions paragraphs of board issue 40844); departures: none. The filed citations of LocalCertificationOfGraphProperties in the routes of §§1–3 and 8(a) name a roadmap with no text and no place in the merge order; the statements stand in this roadmap with routes in full, as a citation the checks refuse is to be carried. The filed section numbers of Part I, Part II and EdgeSeparatorsOfMinorSparseGraphs follow those texts to their present ids. The filed forms at the constant 1024 are kept beside the forms for every C (4.2 "a merging step", 5.1, 5.2, 5.3(b)).

## Not verifiable

- The outcomes of the README's own random-sample Checks (4.2: 770 steps; 4.3: 369 steps; 5.3: 600 cases; 7.1: 5,728 evaluations; 7.3: 200 and 100 maps) cannot be reproduced without their seeds; independent samples of 4.2 and 5.3 agree with the statements they test.
- The exhaustive runs on three-vertex maps (1.2, 1.4) and the runs of 2.2 and 3.2 were not repeated in this pass; their case counts were recounted, and round 1 re-ran 3.2.
- The library was read as text; nothing was built, and `Suggested.lean` was not elaborated in this pass (the elaborated types supplied with the package were read).

## Source issues

- **Error** in OAI26lib at D/SeparatorSpec.lean, module docstring: the source says the block size K is polynomial in the shrink parameter; it should be exponential, the constant proved in D/SeparatorConstruction.lean being 1025^(32768a)·(8a + 1); affects nothing.

## For the human reviewers

- **Licence.** `PortMap.SparseUpTo`, `NameScheme`, `SumScheme`, `SeparatorScheme`, `Hit`, `below`, `vol`, `wt`, `degree`, `load` of `Suggested.lean` follow, in names and bodies, openai/math `lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/SeparatorSpec.lean`, `SeparatorProgress.lean`, `SeparatorDecision.lean` (Apache-2.0; no copyright line).
- **Licence.** The module docstring of D/SeparatorSpec.lean of OAI26lib names, by title, a write-up as the model of the separator; the README neither cites it nor states anything from it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "85235f747e4762acb1c97c9d9d067ec28a95ed25", "job": "RT-NoPatchRuleByDiagonalizationPartIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
