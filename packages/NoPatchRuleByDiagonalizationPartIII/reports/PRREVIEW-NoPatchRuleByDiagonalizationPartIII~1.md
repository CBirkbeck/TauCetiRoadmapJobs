# Review of NoPatchRuleByDiagonalizationPartIII (pull request #8230 at 8427a1f)
**Verdict:** accepted

**Summary.** Accepted, with no findings. Every target I recomputed holds as stated:
- every locator in the sampled sections names declarations that exist in the formal library at commit 25d68c0 and prove what the README says;
- every supplier section cited exists at the head of its pull request and states what is used;
- the computed Check of 3.2 (4 and 406 panels, 138 non-panels that pass the count and the order without the stub clause) and the uniqueness of the rule of 5.3 were reproduced by exhaustive enumeration;
- `Suggested.lean` elaborates with `sorry` as its only warning, and its theorems give (NS) and (CS) in the form the suppliers state them.

There are no small corrections and no format notes. One licence fact is left for the human reviewers: several Lean declarations share their names and the shape of their statements with the source's Apache-2.0 files.

## Verified sound

| statement | instances tried | values computed (README side / check side) | result | change |
|---|---|---|---|---|
| 1.1 triangular recursion | I = ℕ with r(j, i) ⇔ j = i + 1, A = {0, 1}; I = {0}, A = ∅ | not well-founded: two constant fixed points; A empty: no f; library `triangular` has the same hypotheses | holds, Checks true | none |
| 1.2 parent labels | parallel edges r–v; path r–u–w with M = 2; enumeration counts | (1,0) and (1,1) both satisfy δ = δ_π + 1, the least port keeps (1,0); w needs depth 2 ∉ [2]; 775, 3,077, 1,338, 140,152 recomputed | holds | none |
| 1.3 subtree totals (sample) | path r–u–w, weight 1; one edge with all peers summed | totals 3, 2, 1; all-peer version gives 2s(r) + s(u) + 1 = 0, no solution in ℕ | holds | none |
| 1.4 preorder numberings (sample) | star with leaves at ports 1, 3; case count | numbers 0, 1, 2; 10 + 664·2 + 119,232·3 = 359,034; library gives injective with values < #V, which is the bijection | holds | none |
| 2.1 rows and count | X = 2, M = 2, t + 1 = u = 4; one vertex as root | 4·2·4·4 = 128 = 2^7; passing rows ((0,0), w, w) and ((0,0), 1, 0) | holds | none |
| 2.2 sum scheme (sample, headline) | M = 0; M = 1 with weight B + 1; M = B = 1 | 0 letters, vacuous; σ = B + 1 ∉ [B + 1]; 16 ≤ 4^7; case counts 27,565 and 5,332 recomputed | holds | none |
| 2.3 name scheme (headline) | M = 1 on two vertices; M = 0 | M = 1: depths all 0, a non-root needs δ ≥ 1, none passes; M = 0: names in Fin 0, vacuous; 4M²(M + 1) ≤ (M + 2)^5 | holds | none |
| 2.4 the class (NS) (sample, headline) | Lean probe | (∀ M, Nonempty NameScheme) ∧ (∀ M B, Nonempty SumScheme) elaborates from `exists_nameScheme`, `exists_sumScheme` | holds | none |
| 3.1 marks and keys (sample) | M = b = 1, one vertex; no shift, names 1 and 0 | keys 0, 5, 6, 7; without the shift the marked key 4 exceeds the unmarked key 0 | holds | none |
| 3.2 panel criterion (sample) | all connected 1- and 2-vertex maps, b ≤ 2 (script); the stub example | 20 and 3,984 cases, 4 and 406 panels, criterion equals the disk identity in every case, 138 stub counterexamples; example 5 = 5, ordered | holds | none |
| 3.3 data of radius one (sample) | one vertex, four stubs, terminal 0 | left 2, right 1, 2 = 1 + 1; library `verify` has the same hypotheses | holds | none |
| 3.4 panel certificate (sample, headline) | count with u = M + b + 2; M = b = 1 | u^10·u^36·u^80 = u^126; tags (8·8·2)^4 = 2^28 ≤ 4^36; library `card` takes the same route to 1000 | holds | none |
| 4.1 multigraph (sample) | two parallel edges; one loop | e(P_u, P_w) = 2, cross = 4 = 2·2; loop has no non-loop incidence | holds | none |
| 4.2 merging steps | path a–b–c, Q = 1, C = 4 and 2; non-idempotent map | loads 2, 3, 2; f = (1,1,1), merged load 3 ≤ 15; 2 < 2 fails; block named 1 is {a}, with no vertex named 1 | holds | none |
| 4.3 progress (sample) | constants of ES §8.3 at C = 1024, c = 100 | (2^20 − 824)/256 = 4092.78 ≤ 4095, 100/128 = 25/32 ≤ 1; C²y ≤ (C² − C + 2c)x + c(n + Mk) rederived | holds | none |
| 4.4 iteration (sample, headline) | b = 0 (so Q = a = 0); λ = 1 − 824/2^20 | the keys are n, K ≥ 1; λ^4096 ≈ 0.03996, 16λ^4096 ≈ 0.639; 1/2 + 25/206 < 1 | holds | none |
| 5.1 quantiles | w = (1, 3), C = 4; closed intervals | trials give 0, 1, 1, 1; heavy only x = 1 (4 < 12); closed intervals put k = 1 in both | holds | none |
| 5.2 picks (sample) | q = (2, 3), P true at both / nowhere | pick 2 / fallback i | holds | none |
| 5.3 the C-rule (headline) | path a–b–c; 400 random maps (≤ 3 vertices, M ≤ 4), Q ≤ 2, C ∈ {0,1,2,3,5,1024} (script) | targets of b at C = 4 are 0, 0, 2, 2, f = (1,1,1); 7,200 cases: exactly one f each, always a merging step, identity at C = 0 | holds | none |
| 6.1 block sums (sample) | two joined singleton blocks, weights 1, 2 | masked totals 1, 2; unmasked τ(u) = 1 ≠ 2 = τ(v), nothing passes | holds | none |
| 6.2 systems (sample) | M = 2, absent block with χ false | a labelling passes although no solution exists, so the hypothesis is needed | holds | none |
| 7.1 round system | absent block; statistic count | header (i, 0, 0, (i, …, i)); 1 + 1 + 3·1024 = 3074 | holds | none |
| 7.2 certified round | header and letter bounds at M = 0 | 4M + 1 ≤ (M + 2)²; 6 ≤ 2³ for (M + 6)^10 ≤ (M + 2)^30; 1028 + 30·3074 = 93248 | holds | none |
| 7.3 certified separator (sample, headline) | b = 0; shrink 12a | b = 0: label = name, at most (M + 2)^1 letters; 4096·96a = 393216a, K = 1025^(393216a)·(96a + 1) | holds | none |
| 7.4 the class (CS) (headline) | a = 0, a = 1; Lean probe | K = 1, e = 1; 93249·32768 = 3,055,583,232; K(1) ≈ 2^327729; the form of PlanarPricesInPositiveCharacteristic §2.2(e) elaborates | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | PlanarPricesInPositiveCharacteristic §2.2 | yes, head of its pull request | yes | port maps, tests, connected partitions, sparse up to k with 200(#s + k), crossing number, statements (c)–(e) |
| Conventions | NoPatchRuleByDiagonalization Layer 2, §§2.1, 2.3, 4.1 | yes | yes | panels for every b; cuts for any names; the classes as named statements |
| Conventions | NoPatchRuleByDiagonalizationPartII Conventions, §2.4 | yes | yes | φ = rot ∘ flip with the same witness; run structures, labels, orderedness |
| 1.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments and tests |
| 2.2, 2.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | clauses of (c) |
| 2.4 | NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (NS) is §2.2(c) |
| 3.1 | NoPatchRuleByDiagonalizationPartII §2.4 | yes | yes | injective keys; marked keys at most every unmarked key |
| 3.2 | NoPatchRuleByDiagonalizationPartII §§2.4, 2.5 | yes | yes | 2.4(c) each mark once; 2.5 criterion for boundary nets (connected, distinct stubs, b ≥ 1) |
| 3.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | panels with b terminals |
| 3.3 | NoPatchRuleByDiagonalizationPartII §2.4 | yes | yes | 2.4(a) a root exactly when the first entry is its key; 2.4(b) unique labels |
| 3.4 | NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (PC) is §2.2(d) |
| 4.1 | EdgeSeparatorsOfMinorSparseGraphs §§1.1, 8.1 | yes | yes | labelled form and its converse; e(P) |
| 4.1 | NoPatchRuleByDiagonalization §2.2; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | §2.2(b): at most 100(#s + k) edges on the nonempty blocks of s |
| 4.2 | EdgeSeparatorsOfMinorSparseGraphs §§8.1, 8.2 | yes | yes | rounds for C, Q ≥ 1; 8.2(c) carries no connectivity hypothesis |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | port maps; connected partitions, for "led by" and (a) |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §8.3 | yes | yes | C²y ≤ (C² − C + 2c)x + c(n + Mk) |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | connected partitions; sparse up to k, at most 200(#s + k) arcs; crossing number for x and y |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §9.1; NoPatchRuleByDiagonalization §2.3 | yes | yes | K = (C + 1)^R(QΔ + 1); bound on e(P_R); cuts |
| 5.3 | EdgeSeparatorsOfMinorSparseGraphs §8.1 | yes | yes | rounds and the greedy round of 8.1(a) |
| 6.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | sum schemes |
| 7.3 | NoPatchRuleByDiagonalization §2.3; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | cuts; separator clauses |
| 7.4 | NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (CS) is §2.2(e), with K = 1025^(32768a)·(8a + 1) |

- Source locators: all 25 Locator lines (the 15 sampled sections and the other 10) checked against OAI26lib at 25d68c0, in 12 files: SeparatorTree, SeparatorSpec, Map, Disk, DiskSpec, DiskPanel, DiskEuler, SeparatorProgress, SeparatorDecision, SeparatorBlock, SeparatorRound and SeparatorConstruction. Every declaration named exists and gives the README's statement at the library's constants (for example `iterates`, `Rule.step`, `criterion`, `verify`, `certificate`, `HasSeparator.assemblyStep`).
- Library declarations checked by `#check` at the pins:
  - Mathlib: `Graph.induce` (Combinatorics/Graph/Delete.lean), `Graph.edgeCut` (Combinatorics/Graph/Connected/EdgeCut.lean), `Finite.wellFounded_of_trans_of_irrefl` (Data/Fintype/Card.lean), `Finset.min'` (Data/Finset/Max.lean), `Nat.div_lt_iff_lt_mul`, `Nat.lt_two_pow_self`.
  - Lean core: `WellFounded.fix`, `WellFounded.fix_eq`, `WellFounded.induction` (Init/WF.lean).
  - Tau Ceti: `Graph.nonloopIncidenceCount` (Combinatorics/Graph/Incidence/Basic.lean), `Graph.Connected` and `Graph.connected_iff_toSimpleGraph_connected` (Combinatorics/Graph/Connectivity/Component.lean).
- Cross-roadmap citations: 22 rows above, all resolved at the heads the section check names. The consumer claims were checked against their texts: NoPatchRuleByDiagonalizationPartVIII (its Check at shrink 12a and its list of what it takes from this roadmap), EdgeSeparatorsOfMinorSparseGraphs and NoPatchRuleByDiagonalizationPartII (Downstream consumers), and the filed texts of Parts IX and X.
- Automatic checks: all passed at this head. My own runs gave "depcheck: 92 roadmaps, 388 edges, 0 problem(s)" and "sections: 0 finding(s)". The pull request changes nothing outside the folder. `metadata.toml` has math.CO with `core = true`.
- Elaboration: `lake env lean` on `Suggested.lean` warns only `declaration uses sorry` (7 theorems). The elaborated types of all 33 declarations were compared with their README statements, and no binder is dropped. A probe file elaborates three derivations: (NS) as ∀ M, Nonempty NameScheme with ∀ M B, Nonempty SumScheme; (CS) as ∀ a, ∃ K e, 0 < K ∧ ∀ M, ∃ S, card ≤ (M + 2)^e; and 7.4 from 7.3. None of the seven theorems closes with a single tactic, and none restates a definition.
- Duplication by object: Mathlib and Tau Ceti have no port maps, local certificates or merging rounds at the pins (searched by object, no hits). PlanarPricesInPositiveCharacteristic and NoPatchRuleByDiagonalization state the classes but declare no scheme in their Lean files.
- Overlap check: read NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartVII, NoPatchRuleByDiagonalizationPartVIII, NoPatchRuleByDiagonalization, EdgeSeparatorsOfMinorSparseGraphs and GraphConnectivityAndFlows. Nothing is shared: the classes are stated by PlanarPricesInPositiveCharacteristic §2.2 and named by NoPatchRuleByDiagonalization §4.1, with their routes here; merging rounds belong to EdgeSeparatorsOfMinorSparseGraphs, read here on port maps; 4.1 is stated here with the sentence placing it in NoPatchRuleByDiagonalizationPartII Layer 4, which is still a pull request.
- Filed text: 15 sections compared (scope, statuses, notions, conventions, §§1–10, "not in this part"), with the end goal of "Why it matters". Departures: none. The statements of §§6–7 are carried at 1024 as instances of the forms for every C. The citations of LocalCertificationOfGraphProperties, a board target with no text, are replaced by routes written in full.
- Downstream use: (CS), PlanarPricesInPositiveCharacteristic §2.2(e), 6 clauses:
  - port maps → NoPatchRuleByDiagonalization Layer 2 / `PortMap`;
  - tests → PlanarPricesInPositiveCharacteristic §2.2 / `PortMap.env`;
  - injective names → `SeparatorScheme.valid`;
  - cuts → NoPatchRuleByDiagonalization §2.3 / `PortMap.IsCut`;
  - sparseness → PlanarPricesInPositiveCharacteristic §2.2 / `PortMap.SparseUpTo`;
  - K > 0 and e → 7.4 / `exists_separatorScheme_shrink`.
- Downstream use: (PC), §2.2(d), 5 clauses:
  - panels → NoPatchRuleByDiagonalization §2.1 / `PortMap.IsPanel`;
  - b ≥ 1 → `hb`;
  - validity, soundness and rootedness → `PanelCertificate`;
  - letter bound → `exists_panelCertificate`;
  - (NS) → 2.4.
- Downstream use: (NS), §2.2(c), 4 clauses:
  - name schemes → 2.3 / `exists_nameScheme`;
  - sum schemes → 2.2 / `exists_sumScheme`;
  - root bits and weights → the `test` fields;
  - the class form → the probe.

Source independence: 14 passages compared with 1 source (the docstrings and definitions behind 1.1, 1.2, 2.1, 3.1, 3.3, 4.2, 5.1, 5.3, 6.1, 7.1, 7.3, 7.4 and two module headers), none shared beyond formulas and the five condition names the README declares; largest share OAI26lib, 25 of 25 locators; contents compared with the library's files: independent. D/SeparatorTree.lean feeds Layers 1 and 2, Layer 7 takes two files, and 4.1 has no file. The *Needs:* lines force 1 before 2 before 3, 4 before 5 and 6, and 7 last.

Research link: the classes (NS), (PC) and (CS) are the local-certificate inputs of the diagonal argument of NoPatchRuleByDiagonalization. That argument serves the formal development of OpenAI (2026) on divisor classes over finite fields and on Ш. Layer 4 specialises the merging rounds of EdgeSeparatorsOfMinorSparseGraphs. This line rests on the README's Summary and on OAI26lib D/SeparatorSpec.lean and D/SeparatorConstruction.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"). It meets the tests of published mathematics and of importance and fit for OAI26lib (openai/math, commit 25d68c0, unrefereed, read), whose files carry every headline with no `sorry`. Field: combinatorics. No cited author or owner is the pull request's author. Lowest rung: Mathlib's `Graph` and well-founded recursion.

## Not verifiable

- The random-sample counts in the Checks of 4.2 (770 steps), 4.3 (369 steps), 5.3 (600 cases, 157 with a merge), 7.1 (5,728 evaluations) and 7.3 (200 and 100 maps), and the 7,988 passing labellings of 2.2, were not recomputed, because their samples are not given. The statements they illustrate were checked by the enumerations above.

## Source issues

- **Error** in OAI26lib at D/SeparatorSpec.lean, module docstring: the source says the block size K is polynomial in the shrink parameter; it should say exponential, since the constant built in D/SeparatorConstruction.lean (HasSeparator.assemblyStep) is 1025^(32768a)·(8a + 1); affects nothing.

## For the human reviewers

- **Licence.** `wedge`, `area`, `totalArea`, `below`, `Hit`, `vol`, `wt`, `degree`, `load`, `NameScheme` and `SumScheme` in `Suggested.lean` share their names and the shape of their statements with openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal: Disk.lean, SeparatorDecision.lean, SeparatorProgress.lean and SeparatorSpec.lean. The licence there is Apache-2.0, and the files carry no copyright line.
