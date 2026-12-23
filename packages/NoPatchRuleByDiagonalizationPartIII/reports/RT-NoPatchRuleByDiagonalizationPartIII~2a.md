<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43657#issuecomment-7987579879 -->
Red team round 2 pass a (claude) of 85235f7

Verdict: accepted

**Source independence:** 11 passages compared with 1 source (docstrings and definitions of eight files of OAI26lib), none shared beyond a four-word phrase forced by a structure's fields; largest share OAI26lib, 25 of 25 locator lines; contents compared with OAI26lib's file list: independent (one file is split over Layers 1–2, two are merged in Layer 7, 4.1 has no counterpart; the order of Layers 4–7 is forced by the needs of 5.3, 6.1 and 7.1).

**Research link:** The classes (NS), (PC) and (CS) are the local-certificate inputs of the failure of the patch rule in OpenAI's formal library (OAI26lib, 2026), through which NoPatchRuleByDiagonalization reaches the divisor-class and Ш statements of the README's Summary. Rests on the README's Summary and on the library files read; no refereed article is cited.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, commit 25d68c0, unrefereed, files read, no `sorry`), the only source. Field: combinatorics. The forms for every constant C and 4.1 are the roadmap's own, routed in full. Fit: finite involutions and sums, in Mathlib.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). One small correction and one format note, neither blocking. All nine remarks of round 1 are repaired at this head and no repair introduced an error. The full pass was run again: every section of the README and all 33 declarations of `Suggested.lean` were read; the supplier sections were opened at the suppliers' current heads; all 213 library declarations named in the Locator lines were found in the files named, and the statements behind the headline theorems were read there; the exhaustive Checks of 1.2 (two vertices) and 5.1 were recomputed independently and reproduce the README's numbers exactly.

Source independence: 11 passages compared with 1 source (docstrings and definitions of eight files of OAI26lib), none shared beyond a four-word phrase forced by a structure's fields; largest share OAI26lib, 25 of 25 locator lines; contents compared with OAI26lib's file list: independent (one file is split over Layers 1–2, two are merged in Layer 7, 4.1 has no counterpart; the order of Layers 4–7 is forced by the needs of 5.3, 6.1 and 7.1).

Research link: The classes (NS), (PC) and (CS) are the local-certificate inputs of the failure of the patch rule in OpenAI's formal library (OAI26lib, 2026), through which NoPatchRuleByDiagonalization reaches the divisor-class and Ш statements of the README's Summary. Rests on the README's Summary and on the library files read; no refereed article is cited.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, commit 25d68c0, unrefereed, files read, no `sorry`), the only source. Field: combinatorics. The forms for every constant C and 4.1 are the roadmap's own, routed in full. Fit: finite involutions and sums, in Mathlib.

## Round 1 remarks at this head

Round 1 had no finding; its small corrections and format notes are checked here one by one.

| round 1 remark | repaired passage at this head | state |
| --- | --- | --- |
| pass a C01, pass b C01 (Summary listed the panel criterion as a headline; 4.4 absent from it) | Summary, *Panels*: "The test works by reading at radius one an intermediate criterion of the build: …"; the bullet *A deterministic merging rule* now ends "any 4096b merging steps with constant 1024, applied in turn starting from distinct names, end in a partition into connected blocks with all the properties of the separator's keys" | repaired; the Summary, the paragraph *Formal statements* (2.2, 2.3, 3.4, 4.4, 5.3(a), 7.3, 7.4) and the module docstring now list the same seven |
| pass a C02, pass b C02 (4.2(o), the comparison of 5.3(a) and the exponents 5, 7, 126 not listed as written here) | *Reading the library*: "Written here are: the forms for every constant C in 4.2 and Layer 5; 4.2(o), with its comparison with the merging rounds of EdgeSeparatorsOfMinorSparseGraphs, and the same comparison in the last sentence of 5.3(a); the sharper exponents 7 of 2.1(d) and 2.2, 5 of 2.3 and 126 of 3.4(a); and 4.1" | repaired; checked against the library: `row_card` concludes X^10 (OAI26lib SeparatorTree line 375), `PanelChecker.card` (M+b+2)^1000 (OAI26lib DiskPanel line 189), `Step` has 1024 fixed (OAI26lib SeparatorProgress lines 97–100) |
| pass a C03, pass b C03 (4.1 said to belong beside NoPatchRuleByDiagonalization §2.2) | 4.1: "This section belongs in NoPatchRuleByDiagonalizationPartII, Layer 4 (sparse minors), beside its §4.3 …"; Scope and ownership: "(4.1), which belongs in NoPatchRuleByDiagonalizationPartII, Layer 4" | repaired; that roadmap has "Layer 4: Sparse minors", its §4.3 carries the Comparison named, and it stands after both suppliers of 4.1 in the merge order |
| pass a C04 (first half of 4.1(d) not cited to its owner) | Route of 4.1(d): "these are the edges of the simple graph on the nonempty blocks of s = T⁺ in NoPatchRuleByDiagonalization §2.2(b)"; *Needs:* of 4.1 now ends "NoPatchRuleByDiagonalization §2.2" | repaired; §2.2(b) there states the bound 100·(#s + k) for a finite set s of blocks of a partition into connected blocks |
| pass a C05 ("assumed as stated there") | Supplier contracts: "the statements (c), (d) and (e), taken as worded there, whose routes are 2.4, 3.4 and 7.4" | repaired |
| pass a C06 (5.2 did not name its case C = 1024) | 5.2: "At C = 1024 these are the picks of the library." | repaired; the library's `Pick` takes `q : Trial → Fin M` with `Trial := Fin 1024` (OAI26lib SeparatorDecision lines 29, 119) |
| pass a N01 (suppliers listed as consumers) | Downstream consumers: "*NoPatchRuleByDiagonalization*, a supplier whose named statements receive their routes here"; "statements of a supplier whose routes are written here" | repaired |
| pass a N02 ("for #s ≤ 6") | Checks of 4.3 and 7.3: "the joined ordered pairs of blocks of s lie among its m ≤ 6 nonempty blocks, so there are at most m(m − 1) ≤ 200·m ≤ 200·#s" | repaired; m = 6, #s = 9: 30 ≤ 1200 ≤ 1800 |
| pass b N01 (`SparseUpTo` over every type of labels) | docstring of `PortMap.SparseUpTo`: "The labels range over every type `I`, where the README takes `I` finite; for a finite `V` the two agree, since passing to the finite set of the values of `p` and the members of `s` keeps the blocks, `s` and the arcs" | repaired; the corestriction argument is correct, and the library's `Sparse` itself asks `[Finite I]` (OAI26lib SeparatorSpec lines 46–48) |

New errors introduced by the repairs: none. The added Summary sentences were compared clause by clause with 4.2, 4.4 and the Lean declarations; the new citation of NoPatchRuleByDiagonalization §2.2 in 4.1 is in the form the tools read and creates no upward edge.

## C01 — The bullet on NoPatchRuleByDiagonalizationPartVIII says that roadmap uses 2.4, 3.4 and 7.4, while it cites them for comparison only

In Downstream consumers (README line 723) the third bullet reads as if Part VIII rested on these three sections. At its current head that roadmap says the opposite in so many words: its own list of related roadmaps names "the routes of (NS), (PC) and (CS) (§§2.4, 3.4 and 7.4), with the separator constant of (CS) (§7.4), a comparison only" (its README line 957), and its scope paragraph says that no statement there discharges a class and that its sections take the classes as hypotheses (line 963). What it does take from here is the value of the constant at shrink 12a, in one Check (line 873), which agrees with the bullet's K = 1025^(393216a)·(96a + 1). A wording such as "takes the classes (NS), (PC) and (CS) as hypotheses of its compression round and compares with 2.4, 3.4 and 7.4, using the constant of 7.4 at shrink 12a" would say what that roadmap says. No statement changes.

## N01 — The Check "Connectedness is needed" of 3.2 uses #V − E + F₀ without saying where it comes from

The count of 3.2 is written with roots and keys; the quantity #V − E + F₀ (README line 279) is the form of NoPatchRuleByDiagonalizationPartII §2.3, which the section does not otherwise use. Half a sentence ("in the form of NoPatchRuleByDiagonalizationPartII §2.3"), marked as used by the Check only, would let a reader match the two counts.

## Declarations of Suggested.lean (33 read, each compared with its elaborated type and its README statement)

| declaration | context | compared with | instance and values | result |
| --- | --- | --- | --- | --- |
| `PortMap`, `PortMap.Connected`, `PortMap.env`, `PortMap.IsFlow`, `wedge`, `area`, `totalArea`, `PortMap.IsDisk` | `V : Type*`; `[Fintype V]` carried by `totalArea` and `IsDisk` | Conventions; NoPatchRuleByDiagonalization §2.1; the same eight definitions in that roadmap's Lean file, word for word (other namespace) | one vertex, four stubs, b = ((v, 0)): the three other stubs force u = 0 there, the vertex sum forces u(v, 0) = 0, so 0 = 0, a disk. Three leaves on a centre in port order: both sides wedge(x₀, x₁) + wedge(x₀, x₂) + wedge(x₁, x₂); with two leaves exchanged the total area is −A against A, not a disk | agree |
| `PortMap.IsPanel` | `[Fintype V]`, `{b : ℕ}` | NoPatchRuleByDiagonalization §2.1; library `Panel` (OAI26lib Disk lines 79–84) | b = 0 allowed by the definition; every use has b ≥ 1 (`exists_panelCertificate` has `hb`) | agree |
| `PortMap.IsConnectedPartition`, `PortMap.SparseUpTo` | `I : Type*`, resp. `I : Type` | Conventions; PlanarPricesInPositiveCharacteristic §2.2; library `Sparse` | empty map: no arc, sparse up to every k; constant 200 on ordered pairs | agree (finite V) |
| `PortMap.IsCut` | `[Fintype V]`, `I : Type*` | NoPatchRuleByDiagonalization §2.3; library `Cut` (OAI26lib SeparatorSpec lines 74–78) | four clauses one by one; empty map: all vacuous, 0 ≤ 0 + K·k | agree |
| `NameScheme`, `SumScheme`, `PanelCertificate`, `SeparatorScheme` | structures, `Letter : Type`, finite | PlanarPricesInPositiveCharacteristic §2.2(c)–(e); library structures (OAI26lib SeparatorSpec lines 80–137, DiskSpec lines 37–52) | M = 0: `Fin 0` names force an empty alphabet; "exactly one root" or "exactly one terminal 0" forces V nonempty, so every clause is vacuous; rootedness in the form "nonempty and no root ⇒ no passing labelling" equals the library's "a vertex and a passing labelling ⇒ a root" | agree |
| `exists_sumScheme` | M, B | 2.2 | M = B = 1: 16 ≤ 4^7; M = 0: empty alphabet | agrees |
| `exists_nameScheme` | M | 2.3 | M = 1: 8 ≤ 3^5; M = 0: 0 ≤ 32 | agrees |
| `exists_panelCertificate` | M, `hb : 1 ≤ b` | 3.4(a) | b = 0 would be false for M ≥ 1 (the vertex with four stubs is a panel with no terminal, and rootedness forbids every labelling); `hb` is in the signature | agrees |
| `vol`, `PortMap.wt`, `PortMap.degree`, `PortMap.load`, `PortMap.IsMergingStep` | `[Fintype V]`, `[Fintype I]` for the last three | 4.2; library (OAI26lib SeparatorProgress lines 67–100) | path a – b – c, Q = 1: loads 2, 3, 2; all ↦ 1 is a step at C = 4 (2 < 4), not at C = 2 (2 < 2 fails); the identity is one at C = 2 (2·1·1 ≤ 2) | agree |
| `PortMap.isCut_of_mergingSteps` | all hypotheses explicit | 4.4; library `iterates` (OAI26lib SeparatorProgress lines 393–398) | b = 0: 4Q ≤ 1 gives Q = a = 0, no step, K ≥ 1, singletons; Q = 0 with b > 0: `IsMergingStep 1024 0` forces f = id | agrees |
| `below`, `Hit`, `Picked` | `Fin M`, `Fin C` | 5.1, 5.2; library `Hit`, `Pick` | w = (1, 3), C = 4: trials 0, 1, 2, 3 give x = 0, 1, 1, 1 | agree |
| `PortMap.Precedes`, `PortMap.FollowsRule`, `PortMap.existsUnique_followsRule` | `[Fintype V]`, `hC : 1 ≤ C` | 5.3(a); library `Before`, `Ok`, `Rule` (OAI26lib SeparatorDecision lines 135–153) | `Precedes Q p j i` is load(i) < load(j), or equal and j < i, the library's `Before j i`; M = 0: one map; the quantile list q in `FollowsRule` is unique by 5.1(a), so the existential adds no freedom | agree |
| `exists_separatorScheme` | hypotheses on (a, Q, b, K) explicit | 7.3 | exponent 4096b + 1 + 93248·4096b = 1 + 93249·4096b; M = 0: V empty, one empty labelling | agrees |
| `exists_separatorScheme_shrink` | a, M | 7.4 | a = 0: K = 1, e = 1; 93249·32768 = 3,055,583,232 | agrees |

No `def` or `instance` lost a binder its statement needs. No sorry'd datum, no `set_option`, no `lemma`, no placeholder. Imports: three Mathlib modules, each present at the pin.

## README targets (25 sections read): the adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 | I = ℕ with r(i + 1, i); A empty | two constant solutions; no f | hypotheses needed, as the Checks say | none |
| 1.2 | every map on ≤ 2 vertices, M = #V, every root set (recomputed by exhaustive search) | 775 maps, 3,077 cases, 0 cases with two valid labellings; 1,338 connected one-root cases, each with exactly one valid labelling; 0 valid labellings on disconnected one-root cases | holds, numbers as in the README | none |
| 1.2 counts for three vertices | involutions of 12 darts; disconnected ones | 140,152; 1,000 + 3·10·664 = 20,920; connected 119,232; ·3 = 357,696; 140,152·8 = 1,121,216 | as stated | none |
| 1.3 | path r – u – w, weights 1; one edge summed over all peers | 3, 2, 1; 2·s(r) + s(u) + 1 = 0 has no solution | holds | none |
| 1.4 | star with leaves at ports 1 and 3 | 0, 1, 1 + s(leaf 1) = 2; case count 10 + 664·2 + 119,232·3 = 359,034 | holds | none |
| 2.1 | one vertex, four stubs; (d) at X = 2 | rows ((0, 0), w, w) and ((0, 0), 1, 0); 4·2·4·4 = 128 = 2^7 | holds, (d) sharp at X = 2 | none |
| 2.2 | M = 0; weight B + 1; counts of the Check | empty alphabet; σ = B + 1 ∉ [B + 1]; cases 1 + 60 + 27,504 = 27,565; (a) applies in 20 + 664·2·4 = 5,332; passing with one root 10·2 + 664·2·6 = 7,988 (weight pairs with sum ≤ 2: six) | holds, counts as stated | none |
| 2.3 | M = 1 on two vertices; count | depth 1 ∉ [1]: none passes, 764·2 = 1,528 cases; 4M²(M + 1) ≤ (M + 2)^5 at M = 0, 1: 0 ≤ 32, 8 ≤ 243 | holds | none |
| 2.4 | sizes at M = B = 1 | 16 ≤ 4^7; 8 ≤ 3^5 | holds | none |
| 3.1 | M = b = 1; largest key | 0, 5, 6, 7; 4(M − 1) + 3 + 4M = 8M − 1 | holds | none |
| 3.2 | the two-vertex non-panel of the Check, recomputed | φ-cycle (0,0), (0,2), (1,1), (1,0), (0,3), (1,3), (1,2) and fixed (0,1); keys 0, 9, 10, 11 and 4, 13, 14, 15; roots (0,0), (1,0), (0,1); 3 + 2 = 4 + 1; marks 1 and 0 after the two terminals: ordered; (0,0) paired, no panel | Check correct | none |
| 3.2 | disconnected pair of the Check | roots 1 + 1, #V = 2, right side 1 + 2 + 1 = 4 = 2 + 2 | Check correct | N01 |
| 3.2 case counts | one and two vertices, b ≤ 2; M = 3, b ≤ 3 | 10·2 = 20; 664·(2 + 4) = 3,984; 664·6·(2 + 4 + 6) = 47,808 | as stated | none |
| 3.3 | one vertex, terminal 0 | left = 2, right = 1, 2 = 1 + 1; left ≤ 5, right ≤ 4 | holds | none |
| 3.4 | count with u = M + b + 2 ≥ 3; M = 0 | 8M ≤ u^4 and M + 7 ≤ u^4 for u ≥ M + 3; 10 + 36 + 2·40 = 126; (8·8·2)^4 = 2^28 ≤ 4^36 | holds | none |
| 4.1 | loop; two parallel edges | no non-loop incidence; e = 2, cross = 4 = 2·2; ordered arcs 2, one joined pair ≤ 100·2 | holds | none |
| 4.2 | Q = 0; C = 0; path at C = 2, 4; non-idempotent map | load < 0 impossible, so f = id; merged load 3 ≤ 5·3; block named 1 is {a}, without a vertex named 1 | holds | none |
| 4.3 | constants | 2^20 − 1024 + 200 = 2^20 − 824; /256 = 4092.78125 = 130969/32; 100/128 = 25/32; identity step: x ≤ #V + m·k | holds | none |
| 4.4 | b = 0; a = 1, Q = 2, b = 3; decay | Q = a = 0; R = 12,288; λ^4096 = exp(4096·ln(1 − 824/2^20)) = 0.03995, ·16 = 0.639 < 1; (1/2 + 25/206) < 1 | holds | none |
| 5.1 | every weight vector on ≤ 4 names with entries ≤ 3, C ∈ {1, 2, 3, 4, 1024}, every fallback and trial (recomputed by exhaustive search) | 340 vectors, 1,294,568 cases, 0 without exactly one quantile, 0 heavy names missed | holds, numbers as in the README | none |
| 5.2 | P true at 0 and 1; P false everywhere | q(0); i | holds | none |
| 5.3 | path, C = 4 and C = 2; C = 1; Q = 0 | targets of b: 0, 0, 2, 2 (intervals [0, 4), ∅, [4, 8)); f = (1, 1, 1); identity at C = 2; load < Q·wt impossible at C = 1 | holds | none |
| 6.1 | two joined singletons, weights 1, 2 | masked totals 1, 2; unmasked τ would be 1 and 2 across one edge | holds | none |
| 6.2 | χ(1, ·, ·) false, block 1 absent | no solution, yet a labelling passes | "if some solution exists" needed, as the Check says | none |
| 7.1 | absent block; a target equal to i | header (i, 0, 0, (i, …, i)); the weight counts only peers in other blocks, so z(eligible) = 0 and the predicate load < 0 fails | holds | none |
| 7.2 | count | 1 + 1 + 2 + 1024 = 1028; M + 6 ≤ (M + 2)³ at M = 0: 6 ≤ 8; 1028 + 30·3074 = 93,248 | holds | none |
| 7.3, 7.4 | a = 0; a = 1; shrink 12a | K = 1, e = 1; log₂(9·1025^32768) = 327,729.3; 4·24a = 96a ≤ 2^(96a), 4096·96a = 393,216a | holds | C01 |

## Supplier citations

Each roadmap was opened at the head of the open pull request that adds it; none is on main, all four precede this roadmap in the merge order.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2, 2.2, 2.3, 2.4, 3.4, 4.1, 4.2, 4.3, 6.1, 7.3, 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | tests and environments, connected partitions, arcs with 200(#s + k), crossing number; (c) with the three clauses and the bounds ^10; (d) b ≥ 1, ^1000; (e) K ≥ 1, (M + 2)^e, K = 1025^(32768a)·(8a + 1) |
| 3.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | panels with b terminals as disks along ((r_i, 0))_i |
| 4.1 | NoPatchRuleByDiagonalization §2.2 | yes | yes | (b): at most 100·(#s + k) edges of the simple graph on the nonempty blocks of s |
| 4.4, 7.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | the four clauses of a cut; names and keys in any set |
| 2.4, 3.4, 7.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (NS), (PC) given (NS), (CS) with K > 0, each assigned to this part |
| 3.1, 3.2, 3.3 | NoPatchRuleByDiagonalizationPartII §2.4 | yes | yes | run structures, roots, labels and their check, (a)–(c), orderedness |
| 3.2 | NoPatchRuleByDiagonalizationPartII §2.5 | yes | yes | the criterion by labels for a boundary net (defined in the opening of that Layer 2) |
| 4.1 | EdgeSeparatorsOfMinorSparseGraphs §1.1 | yes | yes | connected labelled partitions, T⁺, the labelled form and its converse |
| 4.1, 4.2, 5.3 | EdgeSeparatorsOfMinorSparseGraphs §8.1 | yes | yes | e(P), ℓ(i), rounds with C, Q ≥ 1, (L) for distinct centres, the greedy round (a) |
| 4.2 | EdgeSeparatorsOfMinorSparseGraphs §8.2 | yes | yes | (b) connectivity; (c) (C + 1)·ℓ(i) at centres, no connectivity assumed |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §8.3 | yes | yes | C²·y ≤ (C² − C + 2c)·x + c(n + M·k) for a (c, k)-sparse labelled partition |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §9.1 | yes | yes | p₀ the labelling by vertices, K = (C + 1)^R·(QΔ + 1), the bound on e(P_R), C > 2c |

The package adds nothing to a supplier: its one record names 4.1 as a section of this roadmap, with the sentence saying where it belongs. No gap and no "must provide" line occurs. Pinned declarations named in the supplier contracts, opened at the pins: `Graph` (`Mathlib/Combinatorics/Graph/Basic.lean`), `Graph.induce` (`Mathlib/Combinatorics/Graph/Delete.lean`), `Graph.edgeCut` (`Mathlib/Combinatorics/Graph/Connected/EdgeCut.lean`), `Finite.wellFounded_of_trans_of_irrefl` (`Mathlib/Data/Fintype/Card.lean`), `Finset.min'`, `Nat.div_lt_iff_lt_mul`, `Nat.lt_two_pow_self`; `Graph.nonloopIncidenceCount` (`TauCeti/Combinatorics/Graph/Incidence/Basic.lean`), `Graph.Connected` and `Graph.connected_iff_toSimpleGraph_connected` (`TauCeti/Combinatorics/Graph/Connectivity/Component.lean`). All exist where cited.

Dependency check:

```
depcheck: 91 roadmaps, 376 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
sections: 0 finding(s) against fbf06d0681bc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Headline theorems and padding

Headlines of the README: the sum scheme (2.2) and the name scheme (2.3), together (NS); the panel certificate (3.4), giving (PC); iteration (4.4); the C-rule (5.3(a)); the certified separator (7.3) and (CS) with its constants (7.4). All seven are statable at the pins and stated; none goes through a stand-in. The 26 definitions are each used by a stated theorem. `exists_separatorScheme_shrink` is 7.3 at Q = 2a and b = 8a, and is the class (CS) as the filed §10 and PlanarPricesInPositiveCharacteristic §2.2(e) state it, so it is a headline and not padding. No `example`, no boundary-case theorem, no mirror of a Check.

## Ownership

Searched by object (name and sum schemes, panel certificates, separator schemes, merging steps and rounds, masked environments, parent labels, subtree totals, preorder numbers, the multigraph of a port map) on main and in the open roadmaps whose heads were given: the only owners are the four suppliers, which the roadmap cites, and nothing on main or in the pinned libraries states these objects. LocalCertificationOfGraphProperties, NoPatchRuleByDiagonalizationPartIX and NoPatchRuleByDiagonalizationPartX exist on the board as filed targets only, so "planned" is right. The restated definitions of `Suggested.lean` share no fully qualified name with another roadmap's file (the supplier's are in its own namespace).

## Beyond the filed text

Checked as additions: the forms for every constant C (4.2, 5.1–5.3), 4.2(o), section 4.1, the sharper exponents 5, 7 and 126, and the Summary sentences added by the repair. Each is true (tables above) and routed in full or computed.

## Verified sound

- 33 declarations read; 25 README sections read with every Check (53 Checks evaluated; the exhaustive runs of 1.2 on at most two vertices and of 5.1 recomputed in full, the case counts of 1.2, 1.4, 2.2, 2.3 and 3.2 recounted, the count 7,988 of 2.2 derived by hand).
- Locators: 25 locator lines, 213 declaration names, all found in the twelve files named; statements read against the text for `Parent.Test`, `row_card`, `Totals.root_val`, `Totals.bound`, `Prefix.numbering`, `exists_valid`, `Valid.preconn` (OAI26lib SeparatorTree lines 52–56, 92, 122, 234, 266, 343, 373); `Sparse`, `Cut`, `SepScheme`, `HasSeparator`, `NameScheme`, `SumScheme` (OAI26lib SeparatorSpec lines 46–141); `PanelCert` (OAI26lib DiskSpec lines 37–57); `Panel` (OAI26lib Disk lines 79–84); `criterion`, `left`, `right`, `Verify`, `card` (OAI26lib DiskPanel lines 69–72, 122–130, 189); `vol`, `wt`, `Step`, `load_singleton`, `Step.load_le`, `Step.progress`, `iterates` (OAI26lib SeparatorProgress lines 67–100, 194, 235, 324–329, 393–398); `Hit`, `Pick`, `Before`, `Ok`, `Rule`, `heavy_quantile`, `Rule.step` (OAI26lib SeparatorDecision lines 33–35, 96, 119–153, 214); `card`, `HasSeparator.assemblyStep` (OAI26lib SeparatorConstruction lines 87–102). None of the twelve files contains `sorry` or `axiom`.
- Sibling citations: 12 checked (table above), all found and stating what is used; one consumer's citations read (C01).
- Policy: no pull-request number, process narrative, machine path, `lemma`, `set_option` or gap in the README or the Lean file; every section has a locator and a *Needs:* line; the change touches only the package folder.
- Filed text: 10 sections compared; departures: none. The filed citations of LocalCertificationOfGraphProperties (filed §§1–3 and 8(a), board issue 40844) name a roadmap that has no text; their statements stand in this roadmap with routes in full, as the package's record says. The filed constants 1024 of §§6–7 stay beside the forms for every C (4.2, 5.1, 5.2, 5.3(b)); the filed bounds ^10 and ^1000 stay beside the sharper ones; the filed section numbers of the cited roadmaps follow those texts to their present ids.

## Not verifiable

- The outcomes of the Checks on random maps (4.2, 4.3, 5.3, 7.1, 7.3) cannot be reproduced without their seeds; each is an instance of a statement checked above.
- The exhaustive runs on three vertices (1.2, 1.4) and those of 2.3 and 3.2 were not re-run in this pass; their case counts were recounted and the statements checked by the routes.
- The library was read as text and nothing was built; `Suggested.lean` was not elaborated in this pass (the elaborated types supplied with the package were read).

## Source issues

- **Error** in OAI26lib at D/SeparatorSpec.lean, module docstring (OAI26lib SeparatorSpec lines 17–18): the source says the block size K is polynomial in the shrink parameter; it should be exponential, the proved constant being 1025^(32768a)·(8a + 1); affects nothing.

## For the human reviewers

- **Licence.** `NameScheme`, `SumScheme`, `SeparatorScheme`, `Hit`, `below`, `wt`, `vol`, `degree`, `load` in `Suggested.lean` agree in name and statement with openai/math, `lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/SeparatorSpec.lean`, `SeparatorProgress.lean`, `SeparatorDecision.lean` (Apache-2.0, no copyright line).
- **Licence.** The module docstring of OAI26lib D/SeparatorSpec.lean names an unpublished write-up as the model of the separator; the README does not cite it and states nothing from it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "85235f747e4762acb1c97c9d9d067ec28a95ed25", "job": "RT-NoPatchRuleByDiagonalizationPartIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
