# Review of NoPatchRuleByDiagonalizationPartIII (pull request #8230 at 8427a1f)
**Verdict:** accepted

**Summary.** Accepted, with no findings: this second full review, at the same head as the first, recomputed the mathematics independently and found every statement, Check and constant to hold. The enumerated Checks of 1.2, 2.2, 2.3, 3.2 and 5.1 reproduce to the last digit (for example 7,988 passing labellings in 2.2, and 4, 406 and 138 in 3.2), the rule of 5.3 has exactly one solution in 184,440 further cases, all 213 library declarations named in the locators exist and state what the README says, and every supplier section cited exists at its head and covers the use. There are no small corrections and no format notes. One licence fact is left for the human reviewers: the Lean file shares names and statement shapes with the Apache-2.0 source.

## Verified sound

| statement | instances tried | values computed (README side / check side) | result | change |
|---|---|---|---|---|
| 1.2 parent labels | all port maps on ≤ 3 vertices counted; path r–u–w, M = 2; parallel edges | 1, 10, 764, 140,152 maps; 775; 3,077; 1,121,216 cases; 1,338 = 10 + 2·664; w needs depth 2 ∉ [2] | holds | none |
| 1.3 subtree totals (sample) | path r–u–w, weight 1; one edge summed over all peers | totals 3, 2, 1; all-peer sum forces 2s(r) + s(u) + 1 = 0; library `totals`, `root_val`, `bound` match | holds | none |
| 1.4 preorder numberings | star at ports 1, 3; case count | numbers 0, 1, 2; connected maps 10, 664, 119,232 (enumerated); 10 + 2·664 + 3·119,232 = 359,034 | holds | none |
| 2.1 rows and checks (sample) | one root with four stubs; X = 2 | rows ((0,0), w, w) and ((0,0), 1, 0); 4M(t+1)u ≤ X·X²·X²·X² = X^7; library `row_card` proves X^10 by the same product | holds | none |
| 2.2 sum scheme (sample, headline) | exhaustive: ≤ 1 vertex at M = B = 1; two vertices at M = 2, B = 1 | 27,565 cases; 5,332 where (a) applies, each with exactly one labelling carrying Σw; 7,988 one-root passing labellings, all with τ = Σw | holds | none |
| 2.3 name scheme (sample, headline) | exhaustive: 764 two-vertex maps, M = 2 and M = 1 | 1,528 one-root cases: 1,328 connected, each one labelling, names distinct; 200 disconnected, none; no root: none; M = 1: none | holds | none |
| 2.4 class (NS) (sample, headline) | sizes at M = B = 1; Lean derivation | 16 ≤ 4^7, 8 ≤ 3^5; ∀ M, Nonempty NameScheme and ∀ M B, Nonempty SumScheme elaborate from the two theorems | holds | none |
| 3.1 marks and keys (sample) | M = b = 1 one vertex; no shift, names 1 and 0 | keys 0, 5, 6, 7; unshifted marked key 4 > unmarked key 0; library `key` has the same formula | holds | none |
| 3.2 panel criterion | exhaustive one and two vertices, b ≤ 2 and M = 3, b ≤ 3; both counterexamples | 20 / 4, 3,984 / 406, 47,808 / 2,436 cases / panels, criterion = area identity in all; 138 pass without stub clause; stub example 5 = 5, ordered, no panel | holds | none |
| 3.3 data of radius one (sample) | one vertex, four stubs, terminal 0; sums of left and right | left 2, right 1, 2 = 1 + 1; Σ left = #V + #roots; library `left` is count + 1, `Verify` as stated | holds | none |
| 3.4 panel certificate, (PC) (sample, headline) | count at u = M + b + 2 ≥ 3; M = 0 | M + 7 ≤ u⁴, 8M ≤ u⁴; 10 + 36 + 40 + 40 = 126; M = 0: empty alphabet, clauses vacuous; library proves 1000 by the same product | holds | none |
| 4.1 multigraph of a port map | loop; two parallel edges; k-sparse to (100, k) | no non-loop incidence; e = 2, cross = 4; 200(#T⁺ + k) ordered pairs give 100(#T⁺ + k) unordered | holds | none |
| 4.2 merging steps (sample) | path a–b–c, Q = 1, C = 4, 2; C = 0 or Q = 0; non-idempotent map | loads 2, 3, 2; 2 < 4, merged load 3 ≤ 15; 2 < 2 fails; identity only; merged load ≤ (C + 1)·load in 184,440 cases | holds | none |
| 4.3 progress | constants C = 1024, c = 100 | (2^20 − 824)/256 = 4092.78125 ≤ 4095; 100/128 = 25/32 ≤ 1; identity step reads x ≤ #V + mk | holds | none |
| 4.4 iteration (sample, headline) | Q = 0; b = 0 with Q ≥ 1; λ = 1 − 824/2^20 | Q = 0 forces a = 0, K ≥ 1; 4Q ≤ 1 impossible; λ^4096 = 0.0399544, ·16 = 0.63927; 1/2 + 25/206 = 0.6214 < 1 | holds | none |
| 5.1 quantiles (sample) | exhaustive, ≤ 4 names, entries ≤ 3, C ∈ {1, 2, 3, 4, 1024}; w = (1, 3) | 340 vectors, 1,294,568 cases: one quantile each, every heavy name hit; trials give 0, 1, 1, 1 | holds | none |
| 5.2 picks (sample) | q = (2, 3), P true at both and nowhere | pick 2, fallback i; library `Pick` agrees | holds | none |
| 5.3 the C-rule (sample, headline) | all two-vertex maps, M ≤ 3, Q ≤ 2, C ∈ {0, 1, 2, 3, 5}; 3,000 random maps, C up to 1024; path | 160,440 + 24,000 cases: exactly one f, always a merging step, identity at C = 0 or Q = 0; path targets of b: 0, 0, 2, 2 | holds | none |
| 6.2 systems in block totals | absent block with χ false; absent block with two headers | a labelling passes with no solution; unchecked absent headers would give 0 or ≥ 2 solutions | holds | none |
| 7.1 round system | absent block; eligible statistic against the rule's predicate | header (i, 0, 0, (i, …, i)); z(eligible) = 0 makes load < 0 false, matching "not preceding or not a centre" | holds | none |
| 7.2 certified round (sample) | counts at M = 0 and general M | 4M + 1 ≤ (M + 2)²; 6 ≤ 8; 1 + 1 + 2 + 1024 = 1028; 1028 + 30·3074 = 93248; library `expn` the same | holds | none |
| 7.3 certified separator (headline) | count; shrink 12a | M^(t+1)·(M + 2)^(93248t) ≤ (M + 2)^(93249t + 1); 4096·96a = 393216a, 4·24a ≤ 2^(96a) | holds | none |
| 7.4 class (CS) (sample, headline) | a = 0, a = 1; Lean derivations | K = 1, e = 1; 93249·32768 = 3,055,583,232; log₂ K(1) = 327,729.31; (CS) in the supplier's form and 7.4 from 7.3 both elaborate | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | PlanarPricesInPositiveCharacteristic §2.2 | yes, at its head | yes | tests, connected partitions, sparse up to k with 200(#s + k), crossing number, statements (c)–(e) |
| Conventions | NoPatchRuleByDiagonalization Layer 2, §§2.1, 2.3, 4.1 | yes | yes | finite port maps; panels for every b; cuts for any names; the classes |
| Conventions | NoPatchRuleByDiagonalizationPartII Conventions, §2.4 | yes | yes | φ = rot ∘ flip with the same witness; run structures, labels, check, orderedness |
| 1.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments and tests |
| 2.2, 2.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | the clauses of (c) |
| 2.4 | NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (NS) is §2.2(c) |
| 3.1 | NoPatchRuleByDiagonalizationPartII §2.4 | yes | yes | injective keys, marked keys at most unmarked ones |
| 3.2 | NoPatchRuleByDiagonalizationPartII §§2.4, 2.5; NoPatchRuleByDiagonalization §2.1 | yes | yes | 2.4(c); 2.5 for boundary nets (connected, distinct stubs, b ≥ 1); panels |
| 3.3 | NoPatchRuleByDiagonalizationPartII §2.4 | yes | yes | 2.4(a) roots by first entry; 2.4(b) unique labels |
| 3.4 | NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (PC) is §2.2(d), b ≥ 1 |
| 4.1 | EdgeSeparatorsOfMinorSparseGraphs §§1.1, 8.1 | yes | yes | labelled form with its converse; e(P) |
| 4.1 | NoPatchRuleByDiagonalization §2.2; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | §2.2(b): blocks are branch sets, at most 100(#s + k) edges |
| 4.2 | EdgeSeparatorsOfMinorSparseGraphs §§8.1, 8.2; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | rounds for C, Q ≥ 1 with (L) on distinct centres; 8.2(c) without connectivity |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §8.3; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | C²y ≤ (C² − C + 2c)x + c(n + Mk) for (c, k)-sparse partitions |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §9.1; NoPatchRuleByDiagonalization §2.3 | yes | yes | K = (C + 1)^R(QΔ + 1); e(P_R) ≤ λ^R e(G) + c(n + Kk)/(Q(C − 2c)); cuts |
| 5.3 | EdgeSeparatorsOfMinorSparseGraphs §8.1 | yes | yes | rounds and the greedy round of 8.1(a); its path example agrees |
| 6.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | sum schemes, induced maps |
| 7.3 | NoPatchRuleByDiagonalization §2.3; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | cuts; the separator clauses of (e) |
| 7.4 | NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (CS) is §2.2(e), K ≥ 1, with K = 1025^(32768a)·(8a + 1) recorded there |

- Previous review: it raised no finding, no small correction and no format note, and the folder is unchanged since the head it read, so there was nothing to repair.
- Source locators: all 25 Locator lines checked against OAI26lib at 25d68c0 in its 12 files; 213 declaration names found, no `sorry` in any file. Statements opened and compared for the sampled sections, among them the parent `Test` (SeparatorTree line 52), `Step` (SeparatorProgress line 97), `iterates` (line 393), `Hit` and `Pick` (SeparatorDecision lines 33, 119), `Rule.step` (line 214), `PanelChecker.card` (DiskPanel line 189), `Round.expn` (SeparatorRound line 188), `certificate` and `HasSeparator.assemblyStep` (SeparatorConstruction lines 34, 97).
- Library declarations opened at the pins: Mathlib `Graph.induce` (Combinatorics/Graph/Delete.lean), `Graph.edgeCut` (Combinatorics/Graph/Connected/EdgeCut.lean), `Finite.wellFounded_of_trans_of_irrefl` (Data/Fintype/Card.lean), `Finset.min'` (Data/Finset/Max.lean); Lean core `Nat.div_lt_iff_lt_mul`, `Nat.lt_two_pow_self`; Tau Ceti `Graph.nonloopIncidenceCount` (Combinatorics/Graph/Incidence/Basic.lean), `Graph.Connected` and `Graph.connected_iff_toSimpleGraph_connected` (Combinatorics/Graph/Connectivity/Component.lean). Neither library has port maps, name or sum schemes, separator schemes or merging steps (searched by object).
- Cross-roadmap citations: the 19 rows above, each read at the head of the pull request that adds the supplier. Consumer sentences checked against NoPatchRuleByDiagonalizationPartVIII (comparison only; K = 1025^(393216a)·(96a + 1) at shrink 12a), EdgeSeparatorsOfMinorSparseGraphs and NoPatchRuleByDiagonalizationPartII (their Downstream consumers), and the filed targets of Parts IX and X. LocalCertificationOfGraphProperties and Parts IX and X have filed targets and no text, so "planned" is accurate.
- Automatic checks: all passed at this head. Own runs: "depcheck: 92 roadmaps, 388 edges, 0 problem(s)"; "sections: 0 finding(s)", the four suppliers read at the heads of their pull requests. Nothing changes outside the folder. `metadata.toml`: math.CO, `core = true`.
- Elaboration: `Suggested.lean` elaborates with `declaration uses sorry` (7 theorems) as its only warning. The 33 elaborated types were compared with the README statements; no binder is lost. None of the seven theorems closes under `rfl`, `simp`, `infer_instance`, `decide`, `omega` or `trivial`. A probe file derives (NS), (PC), (CS) in the form of PlanarPricesInPositiveCharacteristic §2.2(e), 7.4 from 7.3, and 5.3(b) from `PortMap.existsUnique_followsRule`, all without error.
- Overlap check: read NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartVII, NoPatchRuleByDiagonalizationPartVIII, NoPatchRuleByDiagonalization, EdgeSeparatorsOfMinorSparseGraphs, GraphConnectivityAndFlows; nothing shared. The classes are stated by PlanarPricesInPositiveCharacteristic §2.2 and named by NoPatchRuleByDiagonalization §4.1, their routes are here; merging rounds are EdgeSeparatorsOfMinorSparseGraphs', read here on port maps; 4.1 is stated here with the sentence placing it in NoPatchRuleByDiagonalizationPartII Layer 4, whose §4.3 has the same fact as a comparison only.
- Filed text: 15 sections compared (scope, statuses, notions, conventions, §§1–10, "not in this part"); departures: none. The filed statements at 1024 are kept as the named instances of the forms for every C (4.2, 5.1, 5.2, 5.3(b)); the citations of the filed sections of EdgeSeparatorsOfMinorSparseGraphs and of Parts I and II follow those texts to their present numbers; the citations of LocalCertificationOfGraphProperties, which has no text, are carried as routes written in full with the sentence in Scope and ownership saying where the general theory belongs. The end goal of the filed "Why it matters" is the Summary's opening.
- Downstream use: (CS), 6 clauses: port maps → NoPatchRuleByDiagonalization Layer 2 / `PortMap`; tests → PlanarPricesInPositiveCharacteristic §2.2 / `PortMap.env`; distinct names and unique labelling → 7.3(a) / `SeparatorScheme.valid`; cuts → NoPatchRuleByDiagonalization §2.3 / `PortMap.IsCut`; sparseness → PlanarPricesInPositiveCharacteristic §2.2 / `PortMap.SparseUpTo`; K ≥ 1 and e → 7.4 / `exists_separatorScheme_shrink`.
- Downstream use: (PC), 5 clauses: panels → NoPatchRuleByDiagonalization §2.1 / `PortMap.IsPanel`; b ≥ 1 → `hb`; validity, soundness, rootedness → 3.4(a) / `PanelCertificate`; letter bound → 3.4 count / `exists_panelCertificate`; (NS) → 2.4. (NS), 4 clauses: name schemes → 2.3 / `exists_nameScheme`; sum schemes → 2.2 / `exists_sumScheme`; root bits and weights → the `test` fields; the class form → the probe.

Source independence: 17 passages compared with 1 source (the 9 docstrings of its definitions and headers, and the definitions behind 1.2, 2.1, 3.1, 3.3, 3.4, 4.2, 5.1, 5.2 and 7.3), none shared beyond formulas and the five condition names the README declares; largest share OAI26lib, 25 of 25 locators; contents compared with the library's files: independent. Pairs: Layers 1–2 ↔ SeparatorTree, Layer 3 ↔ DiskPanel with part of DiskEuler, Layer 4 ↔ SeparatorProgress plus 4.1 (no file), Layer 5 ↔ SeparatorDecision, Layer 6 ↔ SeparatorBlock, Layer 7 ↔ SeparatorRound and SeparatorConstruction. The *Needs:* lines force 1 < 2 < 3, 4 < 5, 4 < 6 and 7 last.

Research link: (NS), (PC) and (CS) are the local-certificate inputs of the diagonal argument of NoPatchRuleByDiagonalization, which serves OpenAI's formal development (2026) on divisor classes over finite fields and on Ш; Layer 4 specialises the merging rounds of EdgeSeparatorsOfMinorSparseGraphs. Rests on the README's Summary and on OAI26lib D/SeparatorSpec.lean and D/SeparatorConstruction.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit for OAI26lib (openai/math at 25d68c0, unrefereed, read), whose files carry every headline; the every-C forms and exponents 7, 5, 126 parametrise them. Field: combinatorics. No cited author is the pull request's author. Lowest rung: Mathlib's `Graph`.

## Not verifiable

- The random-sample counts in the Checks of 4.2 (770 steps), 4.3 (369 steps), 5.3 (600 cases, 157 with a merge), 7.1 (5,728 evaluations) and 7.3 (200 and 100 maps): the samples are not given. The statements they illustrate were checked on the enumerations in the table.
- The exhaustive runs on three vertices in the Checks of 1.2 and 1.4 were not rerun as searches over labellings; their counts of maps and cases (140,152; 1,121,216; 357,696; 119,232; 359,034) were recomputed.

## Source issues

- **Error** in OAI26lib at D/SeparatorSpec.lean, module docstring: the source says the block size K is polynomial in the shrink parameter; it should be exponential, the constant built in D/SeparatorConstruction.lean (HasSeparator.assemblyStep) being 1025^(32768a)·(8a + 1); affects nothing.

## For the human reviewers

- **Licence.** In `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIII/Suggested.lean`, `wedge`, `area`, `totalArea`, `below`, `Hit`, `vol`, `wt`, `degree`, `load`, `NameScheme`, `SumScheme` and the arc filter of `SparseUpTo` share names and statement shapes with openai/math, folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal (Disk, SeparatorDecision, SeparatorProgress, SeparatorSpec); the README gives its licence as Apache-2.0.
