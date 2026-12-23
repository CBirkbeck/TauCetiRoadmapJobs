<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43657#issuecomment-7985276031 -->
Red team round 1 pass a (claude) of e7a89e0

Verdict: accepted

**Source independence:** 12 passages compared with 1 source (12 files of OAI26lib), none shared beyond forced formulas and four-word standard phrases; largest share OAI26lib, 25 of 25 locator lines (213 declaration names); contents compared with OAI26lib's file list: independent (Layers 1–2 split one file, Layer 7 merges two, 4.1 has no counterpart; Layers 4, 5, 6 each match one file, in the order the needs lines force: 5.3 needs 4.2, 6.1 needs 4.2, 7.1 needs 5.3 and 6.2).

**Research link:** the classes (NS), (PC) and (CS) are the local-certificate inputs of the diagonal argument in OpenAI's formal library (OAI26lib, 2026), through which NoPatchRuleByDiagonalization reaches the divisor-class and Ш statements named in the README Summary. Rests on the README Summary and on OAI26lib D/SeparatorSpec.lean, which I read; no refereed article is cited.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, commit 25d68c0, unrefereed; twelve files read, no `sorry`), the only source. Field: combinatorics, a mathematical subject. The forms for every constant C (4.2, Layer 5) and 4.1 are this roadmap's generalisations, routed in full. Lowest rung: finite involutions and `Finset` sums, already in Mathlib.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; six small corrections and two format notes, none blocking. Every statement of the README and every declaration of `Suggested.lean` was instantiated on degenerate cases and recomputed (tables below); the panel criterion 3.2 was re-run exhaustively against an independent test and agrees in all 51,812 cases. All supplier citations resolve at the suppliers' current heads and state what is used. No finding (P1 or P2) survived verification.

Source independence: 12 passages compared with 1 source (12 files of OAI26lib), none shared beyond forced formulas and four-word standard phrases; largest share OAI26lib, 25 of 25 locator lines (213 declaration names); contents compared with OAI26lib's file list: independent (Layers 1–2 split one file, Layer 7 merges two, 4.1 has no counterpart; Layers 4, 5, 6 each match one file, in the order the needs lines force: 5.3 needs 4.2, 6.1 needs 4.2, 7.1 needs 5.3 and 6.2).

Research link: the classes (NS), (PC) and (CS) are the local-certificate inputs of the diagonal argument in OpenAI's formal library (OAI26lib, 2026), through which NoPatchRuleByDiagonalization reaches the divisor-class and Ш statements named in the README Summary. Rests on the README Summary and on OAI26lib D/SeparatorSpec.lean, which I read; no refereed article is cited.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, commit 25d68c0, unrefereed; twelve files read, no `sorry`), the only source. Field: combinatorics, a mathematical subject. The forms for every constant C (4.2, Layer 5) and 4.1 are this roadmap's generalisations, routed in full. Lowest rung: finite involutions and `Finset` sums, already in Mathlib.

## C01 — The Summary lists the panel criterion among the headline theorems, but the Lean file does not state it and says every headline is stated

A reader who matches the Summary's list "The headline theorems" against `Suggested.lean` finds the second sentence of the bullet *Panels* (a connected map with exactly one terminal 0 and distinct names is a panel exactly when the stub clause, the count and the order condition hold: sections 3.2 and 3.3(b)) nowhere in the file, while the module docstring says "Every headline theorem of the README is statable at the pins" and puts 3.1–3.3 among "the other targets". The Conventions paragraph *Formal statements* lists 2.2, 2.3, 3.4, 4.4, 5.3(a), 7.3, 7.4 only, so the file agrees with the Conventions and disagrees with the Summary.

Either would do: reword the bullet so that the criterion reads as the route of the certificate and not as a headline of its own ("its test reads at radius one the criterion of 3.2: …"), or state 3.2 in the file (it needs the run structure of NoPatchRuleByDiagonalizationPartII §2.4 restated: step, root, orderedness; all have real bodies on `PortMap`).

## C02 — The convention "Reading the library" says every statement under a locator with declarations is proved in the library, and 4.2(o) is not

In Conventions, *Reading the library* (README line 31), the exceptions named are "the forms for every constant C in 4.2 and Layer 5, and 4.1". Section 4.2(o), that merging steps with constant C are exactly the merging rounds of EdgeSeparatorsOfMinorSparseGraphs §8.1 and that only the identity is a step when Q = 0 or C = 0, stands under the locator of 4.2 (D/SeparatorProgress.lean, with declarations), yet the library has no multigraph rounds: I read `Step` in that file (OAI26lib SeparatorProgress line 97) and nothing compares it with another notion. The same holds for the last sentence of 5.3(a). A reader would take the comparison for a library theorem. Add "4.2(o) and the comparison with rounds in 5.3(a)" to the list of what is written here.

## C03 — Section 4.1 says it belongs beside NoPatchRuleByDiagonalization §2.2, a roadmap that comes before EdgeSeparatorsOfMinorSparseGraphs and does not cite it

The sentence after 4.1(d) (README line 361), repeated in Scope and ownership (line 731), names the future home of the section. Parts (b)–(d) are stated in the vocabulary of EdgeSeparatorsOfMinorSparseGraphs §§1.1 and 8.1 (e(P), connected labelled partitions, (100, k)-sparseness), and that roadmap stands after NoPatchRuleByDiagonalization in the merge order; NoPatchRuleByDiagonalization at its open head names it nowhere (0 occurrences). Moved as written, the section would give NoPatchRuleByDiagonalization a supplier later than itself. NoPatchRuleByDiagonalizationPartII already cites both, and its §4.3 Comparison states the same dictionary in one sentence. Would "belongs in NoPatchRuleByDiagonalizationPartII, Layer 4, beside the Comparison of its §4.3" be meant? Or keep ownership here and drop the sentence about another home.

## C04 — The first half of 4.1(d) is NoPatchRuleByDiagonalization §2.2(b), which the section proves again without citing

NoPatchRuleByDiagonalization §2.2(b) states: for a partition into connected blocks and a finite set s of blocks, the simple graph on the nonempty blocks of s has at most 100·(#s + k) edges when G is k-sparse. With s = T⁺ this is the bound 100·(#T⁺ + k) of 4.1(d), and the route of 4.1(d) (README line 367) repeats its halving argument ("half the ordered pairs counted by k-sparseness on s = T⁺"). The statement is correct (two parallel edges u–w in singleton blocks: 2 ordered arcs, 1 joined pair ≤ 100·2). Cite §2.2(b) in the route and on the *Needs:* line of 4.1, so that the fact has one owner.

## C05 — "assumed as stated there" in the supplier contract of PlanarPricesInPositiveCharacteristic reads as if (c), (d), (e) were hypotheses of 2.4, 3.4 and 7.4

In Exact supplier contracts, under PlanarPricesInPositiveCharacteristic (README line 765), "the statements (c), (d) and (e), assumed as stated there (2.4, 3.4, 7.4)". Sections 2.4, 3.4 and 7.4 prove these statements; they take from §2.2 only their wording. As written a reader could conclude that the routes rest on the statements they establish. "whose wording is taken from there and whose routes are 2.4, 3.4 and 7.4" says what is meant.

## C06 — Section 5.2 no longer says that the filed picks are its case C = 1024

The filed text, §7(b) (board issue 40844), states picks for q : [1024] → [M]. The README states them for q : [C] → [M], which contains the filed statement; 5.1 says "At C = 1024 this is the condition Hit of the library" and 5.3(b) keeps the filed rule, but 5.2 names 1024 only inside its locator. One sentence ("At C = 1024 these are the picks of the library") keeps the filed form visible beside the general one, as in 5.1. No statement changes.

## N01 — The first two bullets of Downstream consumers name suppliers

NoPatchRuleByDiagonalization and PlanarPricesInPositiveCharacteristic are cited on *Needs:* lines here and precede this roadmap; the bullets describe statements of theirs whose routes are written here, not a use of this roadmap by them. A phrase such as "statements of suppliers whose routes are written here" would keep a reader from seeing a cycle.

## N02 — "for #s ≤ 6" in the Check of 7.3 (and "which are 0-sparse" in 4.3) bounds the wrong number

A set s of labels may have more than six members when blocks are empty; the bound holds anyway, since at most 6·5 = 30 ordered pairs of nonempty blocks exist and 30 ≤ 200·#s for #s ≥ 1. Say "at most six nonempty blocks".

## Declarations of Suggested.lean (33 read)

Context: `module`, three `public import` lines, `@[expose] public section`, `noncomputable section`, `open Classical`, namespace `TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIII`; the only `variable` lines are `{V : Type*} (G : PortMap V)` in the three `namespace PortMap` blocks. No `set_option`, no `lemma`, no sorry'd data, no line over 100 characters. Elaborated types were compared with the README for every declaration; no binder is lost.

| Declaration | Binders in its own signature | Instance computed | Result |
| --- | --- | --- | --- |
| `PortMap` | V | one vertex, ports 0–1 paired: `partner` is an involution with stubs (v, 2), (v, 3) | Conventions |
| `wedge`, `area`, `totalArea` | `[Fintype V]` on the last | unit square (1,0),(0,1),(−1,0),(0,−1): area 2; x, y, −x, −y: 2·wedge(x, y) | twice the signed area, as NoPatchRuleByDiagonalization Conventions |
| `PortMap.Connected` | G | empty V: true; two vertices with stubs only: false | README |
| `PortMap.env` | G, Λ | stub at port 2: entry (c v, 2) | PlanarPricesInPositiveCharacteristic §2.2 |
| `PortMap.IsFlow`, `IsDisk`, `IsPanel` | `[Fintype V]`, b | one vertex, four stubs, terminal 0, b = 1: only flow 0, both areas 0, a panel; b = 2 with terminal 1 absent: no `r 1`, not a panel | NoPatchRuleByDiagonalization §2.1 |
| `PortMap.IsConnectedPartition` | I | path u–v–w: blocks {u, w}, {v} fail; {u, v}, {w} pass; empty fibres pass | README |
| `PortMap.SparseUpTo` | k; `I : Type` unrestricted | two parallel edges, singleton blocks: 2 arcs ≤ 200·2; for finite V the unrestricted I agrees with "I finite" (restrict to range p ∪ s) | §2.2 |
| `PortMap.IsCut` | `[Fintype V]`, I, a, K, ν, κ | ν = κ injective, a = 0: connected singletons, leader v itself, 1 ≤ K, 0 ≤ #V + K·k | NoPatchRuleByDiagonalization §2.3; same four clauses as OAI26lib SeparatorSpec line 74 |
| `NameScheme`, `SumScheme`, `PanelCertificate`, `SeparatorScheme` | M (B, b, a, K); `V : Type` | M = 0: `Fin 0`-valued names force an empty alphabet whenever a root exists; all clauses vacuous or true on the empty map | clauses of §2.2(c)–(e), bounds 10, 10, 1000 |
| `exists_sumScheme` | M, B | 4M(MB + 1)²: (1, 1) gives 16 ≤ 4^7; (0, B) gives 0; M ≤ X, MB + 1 ≤ X² for X = M + B + 2 | true |
| `exists_nameScheme` | M | 4M²(M + 1): M = 1 gives 8 ≤ 243; M = 0 gives 0 | true |
| `exists_panelCertificate` | M, b, `1 ≤ b` | exponent 10 + 4·(4 + 4 + 1) + 2·40 = 126; M = b = 1: tags 2^28 ≤ 4^36; b = 0 would contradict validity on the stub vertex against rootedness | true; hypothesis needed |
| `vol`, `PortMap.wt`, `degree`, `load` | `[Fintype V]`, `[Fintype I]` where used | path a–b–c, Q = 1: wt(0, 1) = 1, wt(1, 1) = 0, degrees 1, 2, 1, loads 2, 3, 2 | 4.2 |
| `PortMap.IsMergingStep` | C, Q, p, f | path: f ≡ 1 at C = 4 (2 < 4); at C = 2 heavy clause fails (2 < 2); Q = 0: only the identity | 4.2 |
| `PortMap.isCut_of_mergingSteps` | n injective, a, b, Q, K with the three inequalities, p, f, steps for t < 4096b | b = 0 forces Q = a = 0, K ≥ 1, p 0 = n a cut; constants below | true |
| `below`, `Hit`, `Picked` | C explicit in `Hit`; C, M implicit in `Picked` | w = (1, 3), C = 4: k·d = 0, 4, 8, 12 fall in [0, 4), [4, 16), [4, 16), [4, 16); P false everywhere picks i | 5.1, 5.2 |
| `PortMap.Precedes`, `FollowsRule` | Q, p; q quantified over `Fin C → Fin M` | path, C = 4: targets of b are 0, 0, 2, 2, of a and c are 1, 1, 1, 1; `Precedes` irreflexive | 5.3; clause for clause OAI26lib SeparatorDecision lines 135, 148–153 at C = 1024 |
| `PortMap.existsUnique_followsRule` | C, Q, `1 ≤ C`, p | path: f = (1, 1, 1) at C = 4, identity at C = 2 and at Q = 0; M = 0: the empty map | true |
| `exists_separatorScheme` | a, b, Q, K, three inequalities, M | t = 4096b: M^(t+1)·(M + 2)^(93248t) ≤ (M + 2)^(t + 1 + 93248t); b = 0: exponent 1 | true |
| `exists_separatorScheme_shrink` | a, M | Q = 2a, b = 8a: 8a ≤ 2^(8a); 4096·8a = 32768a; 93249·32768 = 3,055,583,232 | true; it is the class (CS) with its constants, kept as a headline |

## README targets (25 sections read): the adversarial pass

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 | I = ℕ with i depending on i + 1; A empty | constants 0 and 1 both solve; no f | holds; both hypotheses needed | none |
| 1.2 (i)–(iv) | two parallel edges r, v; path r–u–w with M = 2; no root | (1, 0) only by the least-port clause; depth 2 ∉ [2]; a non-root needs δ ≥ 1 and a walk to a root, so no valid labelling | holds | none |
| 1.2 Check counts | involutions of 0, 4, 8, 12 darts | 1 + 10 + 764 = 775; 1 + 20 + 3056 = 3,077; 10 + 2·664 = 1,338; 140,152·8 = 1,121,216; 119,232·3 = 357,696 | counts right | none |
| 1.3 | stub receiving; edge r–u with all peers summed; path | δ(v) = δ(v) + 1 impossible; 2s(r) + s(u) + 1 = 0; totals 3, 2, 1 | holds | none |
| 1.4 | star with leaves at ports 1 and 3 | start = 1 and 1 + 1 = 2; numbers 0, 1, 2; cases 10 + 1,328 + 357,696 = 359,034 | holds | none |
| 2.1 (a)–(d) | one vertex, four stubs | sum rows ((0, 0), w, w), name row ((0, 0), 1, 0); σ = w + 4σ unsolvable for w ≥ 1; 4 ≤ X² gives X^7 | holds | none |
| 2.2 | M = B = 1; M = 0; weight B + 1 | 16 letters; empty alphabet; σ = B + 1 ∉ [B + 1]; Check: 61 + 27,504 = 27,565 cases, 20 + 5,312 = 5,332, 20 + 664·2·6 = 7,988 | holds; counts right | none |
| 2.3 | M = 1 on two vertices | τ injective into [1] impossible: 764·2 = 1,528 cases with none passing | holds | none |
| 2.4 | sizes | 16 ≤ 4^7, 8 ≤ 3^5 | holds | none |
| 3.1 | M = b = 1; no shift; equal names | keys 0, 5, 6, 7; maximum 8M − 1; marked key 4 above unmarked key 0 without the shift | holds | none |
| 3.2 | every connected map on 1 and 2 vertices, b ≤ 2, M = #V; M = 3, b ≤ 3; the two counterexamples by hand | my own run, panels decided by NoPatchRuleByDiagonalizationPartII §2.3(c): 20 cases, 4 panels; 3,984 cases, 406 panels; 47,808 cases; 0 disagreements; 138 non-panels pass count and order at b = 2; stub example 3 + 2 = 4 + 1, roots (0,0), (1,0), (0,1); torus vertex 2 + 2 = 3 + 1 with area 2·wedge(x, y) | holds; every number of the Checks reproduced | none |
| 3.3 | one vertex, terminal 0 | left = 2, right = 1, 2 = 1 + 1; left ≤ 5, right ≤ 4 | holds | none |
| 3.4 | count; b = 0; M = 0 | 126 as above; (M + 7) ≤ u^4 and 8M ≤ u^4 for u ≥ 3 | holds | none |
| 4.1 | loop; two parallel edges | no non-loop incidence; e(P_u, P_w) = 2, cross = 4 = 2·2; non-loop edges ≤ 4·#V/2 | holds | C03, C04 |
| 4.2 (o), (a)–(c) | path at C = 2, 4; non-idempotent map; Q = 0; empty block | loads 2, 3, 2; merged load 3 ≤ 5·3; block named 1 is {a}; load < 0 impossible; empty blocks fixed since wt = 0 | holds | C02 |
| 4.3 | constants; Q = 0; identity step | (2^20 − 824)/256 = 130969/32 = 4092.78125; 100/128 = 25/32; x = Q·cross = 2·(Q·e(P)); identity gives x ≤ #V + m·k | holds | none |
| 4.4 | Q = 0; a = 1, Q = 2, b = 3; labels outside n(V) | λ^4096 = e^(−3.2200) = 0.03995, 16λ^4096 = 0.639; 4a·16^(−b) ≤ 2^(b−1)/16^b ≤ 1/2; 25/206 = 0.1214; sum below 1; labels outside n(V) keep empty blocks | holds | none |
| 5.1 | w = (1, 3), C = 4; closed intervals; heavy x | trials 0 ↦ 0 and 1, 2, 3 ↦ 1; k = 1 would hit both; k = ⌊(Ct − 1)/d⌋ gives C·below < k·d < C·t; Check: 340 vectors, 1034·1252 = 1,294,568 cases | holds | none |
| 5.2 | P true at 0 and 1; P false | pick q(0) = 2; pick i | holds | C06 |
| 5.3 | path; C = 1; Q = 0; centre i with a heavy preceding centre j | load < C·Q·wt gives degree < C·wt, so j is a quantile and the pick is not i | holds | none |
| 6.1 | two joined singletons, weights 1, 2 | masked totals 1 and 2; unmasked τ = 1 ≠ 2 across the edge | holds | none |
| 6.2 | χ(1, ·, ·) false with block 1 absent; V empty | a labelling passes with no solution; exactly one (empty) labelling | holds | none |
| 7.1 | absent block; θ_k = i; M = 0 | header (i, 0, 0, (i, …, i)); eligible total 0 so the predicate load < 0 fails; 2 + 3·1024 = 3074 | holds | none |
| 7.2 | count | M(M + 1)(4M + 1)M^1024 ≤ (M + 2)^(1 + 1 + 2 + 1024); (M + 6) ≤ (M + 2)³ at M = 0: 6 ≤ 8; 1028 + 30·3074 = 93,248 | holds | none |
| 7.3, 7.4 | a = 0; a = 1; shrink 12a | K = 1, e = 1; log₂(9·1025^32768) = 327,726.1 + 3.17 = 327,729.3; 4·24a = 96a, 4096·96a = 393,216a | holds | N02 |

## Supplier citations

Each roadmap was read at its current open head (none of the four is on main).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.2, 2.2, 2.3, 2.4, 3.4, 4.1, 4.2, 4.3, 6.1, 7.3, 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | tests, connected partitions, arcs, 200(#s + k), crossing number; (c) bounds ^10 with the three clauses; (d) b ≥ 1, ^1000; (e) K ≥ 1, (M + 2)^e, "one may take K = 1025^(32768a)·(8a + 1)" |
| 3.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | panels with b terminals, disk along ((r_i, 0))_i, area twice the signed area |
| 4.4, 7.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | four clauses of a cut; names and keys not asked to be injective |
| 2.4, 3.4, 7.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (NS), (PC) given (NS), (CS) with K > 0; each assigned to this part |
| 3.1, 3.2, 3.3 | NoPatchRuleByDiagonalizationPartII §2.4 | yes | yes | run structures (injective keys, marked keys first), (a) roots, (b) unique checks, (c) each mark once, orderedness |
| 3.2 | NoPatchRuleByDiagonalizationPartII §2.5 | yes | yes | criterion by labels for a boundary net with m(d) = i exactly at t_i |
| 4.1 | EdgeSeparatorsOfMinorSparseGraphs §1.1 | yes | yes | connected labelled partitions with T⁺; labelled form and its converse |
| 4.1, 4.2, 5.3 | EdgeSeparatorsOfMinorSparseGraphs §8.1 | yes | yes | e(P), ℓ(i), rounds for C, Q ≥ 1, (L) for distinct centres, greedy round (a) |
| 4.2 | EdgeSeparatorsOfMinorSparseGraphs §8.2 | yes | yes | (b) connectivity; (c) (C + 1)·ℓ(i) at centres, no connectivity assumed |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §8.3 | yes | yes | C²y ≤ (C² − C + 2c)x + c(n + M·k) for (c, k)-sparse p |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §9.1 | yes | yes | p₀ the labelling by vertices, K = (C + 1)^R(QΔ + 1), bound on e(P_R); needs C > 2c |

The package adds nothing to a supplier: its one record of additions names 4.1 as a section of this roadmap (C03 is about the sentence saying where it belongs). No gap token and no "must provide" line occurs.

Dependency check:

```
depcheck: 89 roadmaps, 362 edges, 0 problem(s)
```

Section check:

```
sections: 0 finding(s) against 8615f7161593 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Headline theorems and padding

Headlines of the README: the sum scheme (2.2) and the name scheme (2.3), giving (NS); the panel certificate (3.4), giving (PC); iteration (4.4); the C-rule (5.3(a)); the certified separator (7.3) and (CS) with its constants (7.4). All seven are stated; the criterion sentence of the Summary is C01. No declaration is padding: the 26 definitions are each used by a stated theorem (flows, areas and disks by `PanelCertificate`; `vol` to `IsMergingStep` by 4.4 and 5.3; `below`, `Hit`, `Picked`, `Precedes`, `FollowsRule` by 5.3), no `example`, no boundary-case theorem. `exists_separatorScheme_shrink` is the instance Q = 2a, b = 8a of `exists_separatorScheme`, but it is the named class (CS) of the filed §10 and of PlanarPricesInPositiveCharacteristic §2.2(e), so it stays.

## Ownership

Searched by object (name and sum schemes, panel certificates, separator schemes, merging rounds and steps, masked environments, subtree totals, parent labels, preorder numbers, locally checkable labellings) over main and the open roadmap heads: the only hits are the four suppliers and the consumer NoPatchRuleByDiagonalizationPartVIII, which cites this roadmap's §§2.4, 3.4 and 7.4 as planned. LocalCertificationOfGraphProperties, NoPatchRuleByDiagonalizationPartIX and NoPatchRuleByDiagonalizationPartX exist on the board as filed targets only, so "planned" is right. The pinned Tau Ceti and Mathlib have none of the objects; the ten pinned declarations named in the supplier contracts exist in the files named (`Graph.nonloopIncidenceCount`, `Graph.Connected`, `Graph.connected_iff_toSimpleGraph_connected`, `Graph.edgeCut`, `Graph.induce`, `Finite.wellFounded_of_trans_of_irrefl`, `Finset.min'`, `WellFounded.fix_eq`, `Nat.div_lt_iff_lt_mul`, `Nat.lt_two_pow_self` opened at the pins).

## Verified sound

- 33 declarations read and compared with their elaborated types and README statements; 25 README sections (targets) read in full, with every Check; 53 Checks read and evaluated (all numbers of the exhaustive Checks recomputed arithmetically, 3.2 re-run in full).
- Locators: 25 locator lines, 213 declaration names, all found as declarations in the twelve cached files of OAI26lib; none of the twelve files contains `sorry`, `admit` or `axiom`. Statements read against the text: `Cut`, `Sparse` (200), `SepScheme`, `HasSeparator`, `NameScheme`, `SumScheme` (SeparatorSpec lines 46–137); `mark`, `key`, `criterion`, `Generate`, `left`, `right`, `Verify`, `card` (DiskPanel lines 26–205); `Led`, `wt`, `Step`, `Step.load_le`, `Step.progress`, `iterates` (SeparatorProgress lines 42–398); `Hit`, `Pick`, `Before`, `Ok`, `Rule`, `heavy_quantile`, `Rule.step` (SeparatorDecision lines 33–214); `Header`, `counts`, `weight`, `Check`, `expn`, `card` (SeparatorRound lines 26–205); `System`, `Solution`, `Test` (SeparatorBlock lines 114–138); `HasSeparator.assemblyStep` with Q = 2a (SeparatorConstruction lines 97–101).
- Sibling citations: 11 checked (table above), all found and stating what is used.
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option` or gap in the README or the Lean file; every section has a locator and a *Needs:* line.
- Filed text: 10 sections compared; departures: none. The citations of LocalCertificationOfGraphProperties in the filed §§1–3 and 8 are carried as statements of this roadmap with routes in full, that roadmap having no text; the filed section numbers of the three cited roadmaps follow those texts to their present ids; the constants 1024 of the filed §§6–7 are kept beside the forms for every C (4.2, 5.1, 5.3(b); 5.2 is C06). Statuses are carried by the convention "Reading the library" and "Route detail: in full".

## Not verifiable

- The outcomes of the random-sample Checks (4.2: 770 steps; 4.3: 369 steps; 5.3: 600 cases; 7.1: 5,728 evaluations; 7.3: 200 and 100 maps) cannot be reproduced without the seeds; each is an instance of a statement verified above.
- The outcomes, as opposed to the case counts, of the exhaustive runs of 1.2, 1.4, 2.2, 2.3 and 5.1 were not re-run; the counts are right and the statements they test were checked by hand.
- The library was read as text; nothing was built, and `Suggested.lean` was not elaborated in this pass (the elaborated types supplied with the package were read).
- Göös and Suomela's article on locally checkable proofs, named in the package report as the classical background of 1.2–1.4, is not cited in the README and was not read.

## Source issues

- **Error** in OAI26lib at D/SeparatorSpec.lean, module docstring (OAI26lib SeparatorSpec lines 16–18): the source says the block size K is polynomial in the shrink parameter; it should be exponential, the proved constant being 1025^(32768a)·(8a + 1); affects nothing.

## For the human reviewers

- **Licence.** The structures `NameScheme`, `SumScheme`, `SeparatorScheme` and the definitions `Hit`, `below`, `PortMap.SparseUpTo` of `Suggested.lean` agree in name, fields and statement with OAI26lib D/SeparatorSpec.lean and D/SeparatorDecision.lean (repository openai/math, Apache-2.0).
- **Licence.** The module docstring of OAI26lib D/SeparatorSpec.lean names an unpublished write-up as the model of the separator; the README does not cite it and states nothing from it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e7a89e0f83d30adfe92be6c07f604d1181bb734f", "job": "RT-NoPatchRuleByDiagonalizationPartIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
