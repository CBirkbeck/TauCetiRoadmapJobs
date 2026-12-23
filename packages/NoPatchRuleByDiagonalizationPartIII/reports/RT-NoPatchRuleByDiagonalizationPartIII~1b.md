<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43657#issuecomment-7985233835 -->
Red team round 1 pass b (claude) of e7a89e0

Verdict: accepted

**Source independence:** 9 passages compared with 1 source (the docstrings and definitions of D/SeparatorTree, SeparatorSpec, DiskSpec, SeparatorProgress, SeparatorDecision, SeparatorRound, DiskPanel, SeparatorConstruction), none shared beyond four words; largest share OAI26lib, 25 of 25 locators; contents compared with OAI26lib's files: independent (one file is split over Layers 1–2, two are merged in Layer 7, 4.1 has no counterpart, and the order is forced by the needs of 2.1, 3.4, 5.3, 6.1 and 7.1).

**Research link:** The classes (NS), (PC) and (CS) are inputs of the failure of the patch rule in NoPatchRuleByDiagonalization, which the formal development of OpenAI (2026) uses for its statements on divisor classes and on Ш; rests on the README's Summary and on the library files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib, the unrefereed OpenAI collection, whose files carry every headline (declarations opened). Field: combinatorics, mathematics. Fit: uses Mathlib's `Graph` and Tau Ceti's graph connectivity directly.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding (P1 or P2). Three small corrections and one format note, none blocking. Every statement of the README and all 33 declarations of `Suggested.lean` were read; the constants, the counts of the exhaustive Checks that can be counted by hand, the worked examples and the panel criterion on all maps with at most two vertices were recomputed and agree; every supplier citation resolves at the cited roadmap's open head and states what is used; all 213 library declarations named in the Locator lines exist in the files named.

## Findings

None.

## C01 — The Summary lists the panel criterion among the headline theorems, while the Conventions and the Lean file do not count it as one

The second sentence of the Summary's bullet "Panels" (line 8) states the criterion of 3.2 under the heading "The headline theorems". The paragraph "Formal statements" of the Conventions (line 33) gives the headline theorems as 2.2, 2.3, 3.4, 4.4, 5.3(a), 7.3 and 7.4, and the module docstring of `Suggested.lean` says that every headline theorem of the README is statable and lists "the panel criterion … of 3.1–3.3" among the targets that stay in the README. A reader who takes the Summary's list as the acceptance test looks for the criterion in the Lean file and does not find it. The criterion is statable at the pins with a handful of definitions with real bodies (the face permutation, the marks and keys of 3.1, "d has the least key of its forward step orbit" for the roots, and the order condition), so either choice is open: state 3.2 in `Suggested.lean` beside `exists_panelCertificate`, or word the sentence of the Summary as a description of how the certificate works (for instance "Its test reads at radius one the criterion of 3.2: …" outside the list of headline theorems). Conversely 4.4, which the Lean file states, is not in the Summary's list; one sentence there would make the two lists agree.

## C02 — The sharper exponents 5, 7 and 126 are the roadmap's own, not the library's

The paragraph "Reading the library" (line 31) says that where a locator names declarations the statement is proved in the library by those declarations, and lists what is written here instead (the forms for every C in 4.2 and Layer 5, and 4.1). The bounds (M + 2)^5 of 2.3, (M + B + 2)^7 of 2.2 and (M + b + 2)^126 of 3.4(a) are not in that list, and the library's declarations conclude with the exponents 10, 10 and 1000 only: `row_card` concludes X^10 (OAI26lib, D/SeparatorTree.lean, line 375 of the extraction; X^7 occurs inside its proof), `nameScheme` and `sumScheme` use it, and `PanelChecker.card` concludes (M + b + 2)^1000 (D/DiskPanel.lean, line 189 of the extraction). The routes of 2.1(d), 2.3 and 3.4 prove the sharper bounds in full, so nothing is unsupported; add "the exponents 5, 7 and 126 of 2.2, 2.3 and 3.4" to the list of what is written here.

## C03 — Section 4.1 could not stand beside NoPatchRuleByDiagonalization §2.2 as written

Section 4.1 (line 361) and the Scope (line 731) say that 4.1 "belongs beside NoPatchRuleByDiagonalization §2.2". Parts (b), (c) and (d) of 4.1 are stated in the vocabulary of EdgeSeparatorsOfMinorSparseGraphs §§1.1 and 8.1 (e(P), connected labelled partitions, (100, k)-minor-sparseness), and the `*Needs:*` line of 4.1 cites those sections. EdgeSeparatorsOfMinorSparseGraphs comes after NoPatchRuleByDiagonalization in the merge order (lines 557 and 529 of `merge-order/ORDER.txt`), and the README of NoPatchRuleByDiagonalization at its head does not cite it. Moved there as it stands, 4.1 would give that roadmap a supplier later than itself. The statement is correctly placed here; only the sentence about where it belongs needs a qualification, for instance "(a) and the first half of (c) belong beside NoPatchRuleByDiagonalization §2.2; (b)–(d) compare with EdgeSeparatorsOfMinorSparseGraphs and belong after it".

## N01 — `PortMap.SparseUpTo` quantifies over every type of labels, the README over finite ones

The Conventions (line 20) define k-sparse with "I finite"; `PortMap.SparseUpTo` quantifies over every `I : Type`. On a finite V the two agree (replace I by the range of p, which is finite, keeps the blocks and only shrinks s), and the definition is used only inside `PortMap.IsCut`, where V is finite. A half sentence in the docstring would say so.

## Verified sound

Counts: 33 declarations read (21 definitions, 5 structures, 7 theorems); 25 numbered sections read, with 4 Summary bullets; 213 library declaration names in 25 Locator lines checked against 12 files; 53 Checks read, 37 recomputed by hand or by program (the rest are listed under "Not verifiable"); 22 rows of supplier citations checked.

The headline theorems of the README (by its Conventions): 2.2, 2.3, 3.4, 4.4, 5.3(a), 7.3, 7.4. Each is stated in `Suggested.lean` (`exists_sumScheme`, `exists_nameScheme`, `exists_panelCertificate`, `PortMap.isCut_of_mergingSteps`, `PortMap.existsUnique_followsRule`, `exists_separatorScheme`, `exists_separatorScheme_shrink`), at the README's generality, with every binder explicit (the elaborated signatures were compared with the README statements one by one; none lost a hypothesis). No declaration is padding by the one-tactic probe: the definitions are those the seven theorems mention, and `exists_separatorScheme_shrink`, although a short corollary of `exists_separatorScheme`, is the class (CS) itself. No `sorry` in a definition, no `set_option`, no `lemma`, no pull-request number, no machine path. The package changes only its own folder; its one addition record (`additions.json`) is section 4.1 of this roadmap, which says where it belongs (C03).

Dependency check (output): `depcheck: 90 roadmaps, 369 edges, 0 problem(s)`.

Section check (output): `sections: 0 finding(s)`; the citations of the four roadmaps not on main were read against the heads of the open pull requests that add them (PlanarPricesInPositiveCharacteristic, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, EdgeSeparatorsOfMinorSparseGraphs).

Ownership: no other roadmap on main or at an open head states the parent test, the sum and name schemes with these alphabets, merging steps on port maps, the 3074 statistics or the constant 93248 (searched by object in the READMEs). The Lean names live in this roadmap's namespace; NoPatchRuleByDiagonalization declares `PortMap`, `PortMap.Connected`, `PortMap.IsFlow`, `wedge`, `area`, `totalArea` and `PortMap.IsDisk` in its own namespace with the same bodies, so no fully qualified name is declared twice. NoPatchRuleByDiagonalizationPartVIII at its head cites this roadmap's §§2.4, 3.4 and 7.4 with the constants the consumers paragraph gives (1025^(393216a)·(96a + 1) at shrink 12a).

Pinned declarations opened: `Finite.wellFounded_of_trans_of_irrefl` (`Mathlib/Data/Fintype/Card.lean`), `Graph` (`Mathlib/Combinatorics/Graph/Basic.lean`), `Graph.induce` (`Mathlib/Combinatorics/Graph/Delete.lean`), `Graph.edgeCut` (`Mathlib/Combinatorics/Graph/Connected/EdgeCut.lean`), `Nat.div_lt_iff_lt_mul`, `Nat.lt_two_pow_self`; Tau Ceti `Graph.nonloopIncidenceCount` (`TauCeti/Combinatorics/Graph/Incidence/Basic.lean`), `Graph.Connected` and `Graph.connected_iff_toSimpleGraph_connected` (`TauCeti/Combinatorics/Graph/Connectivity/Component.lean`). All exist with the meaning used.

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | port maps, environments, tests |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (c), the clauses of a sum scheme, bound (M + B + 2)^10 |
| 2.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (c), the three clauses of a name scheme, bound (M + 2)^10 |
| 2.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (NS) named there as §2.2(c) of the planar roadmap |
| 2.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (c) |
| 3.1 | NoPatchRuleByDiagonalizationPartII §2.4 | yes | yes | run structures, priority of marked keys, labels in [M]²×marks |
| 3.2 | NoPatchRuleByDiagonalizationPartII §§2.4 and 2.5 | yes | yes | §2.4(c) each mark once; §2.5 the count and orderedness for a boundary net (defined in the opening of its Layer 2) |
| 3.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | panels with b terminals, disks along a list |
| 3.3 | NoPatchRuleByDiagonalizationPartII §2.4 | yes | yes | (a) roots, (b) unique local checks |
| 3.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (PC), b ≥ 1 |
| 3.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (d), bound (M + b + 2)^1000 |
| 4.1 | EdgeSeparatorsOfMinorSparseGraphs §§1.1 and 8.1 | yes | yes | labelled partitions with empty parts, (c, k)-sparse with T⁺, the converse of the labelled form; e(P) |
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | sparse up to k with the constant 200 on ordered pairs |
| 4.2 | EdgeSeparatorsOfMinorSparseGraphs §§8.1 and 8.2 | yes | yes | rounds (H), (L) for C, Q ≥ 1; 8.2(b); 8.2(c) with no connectivity hypothesis |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | connected partitions |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §8.3 | yes | yes | C²y ≤ (C² − C + 2c)x + c(n + Mk) for a (c, k)-sparse labelled partition |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | sparse up to k, crossing number |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §9.1 | yes | yes | K = (C + 1)^R(QΔ + 1), the bound on e(P_R), C > 2c |
| 4.4, 7.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts for names and keys in any set |
| 5.3 | EdgeSeparatorsOfMinorSparseGraphs §8.1 | yes | yes | rounds; (a) the greedy round of the Comparison |
| 6.1, 7.3, 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | sum schemes; (e) with K = 1025^(32768a)(8a + 1) |
| 7.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (CS): K > 0 and e for every a |

### The adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 | r(j, i) iff j = i + 1 on ℕ, A = {0, 1}; I = {0}, A = ∅ | two constant fixed points; no function | hypotheses needed, as the Checks say | none |
| 1.2 | path r–u–w with M = 2; two parallel edges; numbers of maps | w needs depth 2 ∉ [2]; labels (1, 0), (1, 1) both pass without the last clause; involutions of 0, 4, 8, 12 darts: 1, 10, 764, 140152; cases 1 + 20 + 3056 = 3077; 140152·8 = 1121216; connected 10, 664, 119232 (140152 − 1000 − 3·6640); one root 10 + 1328 = 1338 and 357696 | agree | none |
| 1.3 | path with weights 1; one edge summed over all peers | totals 3, 2, 1; 2s(r) + s(u) + 1 = 0 | agree | none |
| 1.4 | star at ports 1, 3; count of cases | numbers 0, 1, 2; 10 + 1328 + 357696 = 359034 | agree | none |
| 2.1(d) | X = 2, M = 2, t + 1 = u = 4 | 4·2·4·4 = 128 = 2^7 | sharp, holds | none |
| 2.2 | M = 0; M = B = 1; weight B + 1; counts | empty alphabet, clauses vacuous; 16 ≤ 4^7; σ = B + 1 ∉ [B + 1]; 1 + 60 + 27504 = 27565; 20 + 5312 = 5332 | agree | none |
| 2.3 | M = 1 on two vertices; M = 1 size | non-root needs depth ≥ 1 ∉ [1]; 8 ≤ 3^5; 764·2 = 1528 | agree | none |
| 3.1 | M = b = 1 one vertex; names 1 and 0 without the shift | keys 0, 5, 6, 7; 4 > 0 | agree | none |
| 3.2 | all connected maps on 1 and 2 vertices, b ∈ {1, 2}, by program (exact rational linear algebra for the area identity) | 20 cases, 4 panels; 3984 cases, 406 panels; criterion ≠ panel in 0 cases; 138 non-panels pass count and order without the stub clause; the worked example: face cycle of 7 and one fixed dart, roots 3, 3 + 2 = 4 + 1; torus vertex: area 2·wedge(x, y) against boundary 0 | agree with every number of the Checks | none |
| 3.3 | one vertex, b = M = 1 | left 2, right 1, 2 = 1 + 1 | agree | none |
| 3.4 | count at u = M + b + 2 ≥ 3; M = b = 1 | 8M ≤ u^4, M + 7 ≤ u^4, 10 + 36 + 80 = 126; 2^28 ≤ 2^72 | agree | none |
| 4.1 | loop; two parallel edges | no non-loop incidence; e = 2, cross = 4 | agree | none |
| 4.2 | Q = 0, C = 0; path a–b–c at C = 4 and 2; non-idempotent map | only the identity; loads 2, 3, 2, merged load 3 ≤ 15; block named 1 is {a}, named 0 | agree; (b): Σ_{f(j)=i} load(j) ≤ load(i) + C·Q·degree(i) | none |
| 4.3 | constants; identity step; Q = 0 | (2^20 − 824)/256 = 4092.78125 ≤ 4095, 100/128 ≤ 1; x ≤ #V + mk; 0 ≤ #V + mk | agree | none |
| 4.4 | b = 0; Q = 0; a = 1, Q = 2, b = 3; decay | Q = a = 0, K ≥ 1, singletons; λ^4096 = exp(−3.22001…) = 0.03995, ×16 = 0.639; 4a·16^(−b) ≤ 1/2, 25/206 < 1/2 | agree | none |
| 5.1 | w = (1, 3), C = 4; closed intervals; count | trials 0 ↦ 0 and 1, 2, 3 ↦ 1; k = 1 hits both; 1252·1034 = 1294568, 340 vectors | agree | none |
| 5.3 | path at C = 4 and C = 2; C = 1; Q = 0; M = 0 | targets of b: 0, 0, 2, 2; f = (1, 1, 1); identity; identity; empty map | agree | none |
| 6.1, 6.2 | two joined singleton blocks unmasked; absent block with χ false | τ = 1 ≠ 2 across the edge; passes without a solution | agree | none |
| 7.1, 7.2 | absent block; counts | header (i, 0, 0, (i, …)); 1 + 1 + 3·1024 = 3074; 1028 + 30·3074 = 93248; M(M + 1)(4M + 1)M^1024 ≤ (M + 2)^1028; M + 6 ≤ (M + 2)^3 | agree | none |
| 7.3, 7.4 | a = 0; a = 1; shrink 12a | K = 1, e = 1; log₂(9·1025^32768) = 327729.3; 93249·32768 = 3055583232; 4096·96 = 393216 | agree | none |
| `Suggested.lean` structures | M = 0; b = 0; V empty; C = 0; Q = 0 | `valid` vacuous (no root on an empty type); `PanelCertificate.sound` vacuous at b = 0 and the theorem asks 1 ≤ b; `IsPanel` false on empty V for b ≥ 1; `existsUnique_followsRule` asks 1 ≤ C; at Q = 0 the rule is the identity and the three clauses hold | true as typed | none |

Filed text: 10 sections compared (with the scope, statuses, notions and conventions paragraphs); departures: none. The citations of LocalCertificationOfGraphProperties in the filed routes of §§1–3 and 8(a) (board issue 40844) name a roadmap that is neither on main nor an open pull request; the package states those statements here with routes in full, which is how such a citation is to be carried. The filed ids of Part I, Part II and of EdgeSeparatorsOfMinorSparseGraphs follow those texts to their present ids. The statements of §§6 and 7 for the constant 1024 are kept (4.2 "a merging step", 5.3(b)) beside the forms for every C.

## Not verifiable

- The counts of the Checks on random maps (4.2, 4.3, 5.3, 7.1, 7.3) and the count 7,988 of passing labellings in 2.2: not recomputed; the statements they test were checked by the routes.
- The exhaustive run on three vertices in 1.2 and 1.4: the numbers of maps and cases were recounted, the runs themselves not repeated.
- That the library's declarations compile: the files were read as text; none contains `sorry`.

## Source issues

- none

Source independence: 9 passages compared with 1 source (the docstrings and definitions of D/SeparatorTree, SeparatorSpec, DiskSpec, SeparatorProgress, SeparatorDecision, SeparatorRound, DiskPanel, SeparatorConstruction), none shared beyond four words; largest share OAI26lib, 25 of 25 locators; contents compared with OAI26lib's files: independent (one file is split over Layers 1–2, two are merged in Layer 7, 4.1 has no counterpart, and the order is forced by the needs of 2.1, 3.4, 5.3, 6.1 and 7.1).
Research link: The classes (NS), (PC) and (CS) are inputs of the failure of the patch rule in NoPatchRuleByDiagonalization, which the formal development of OpenAI (2026) uses for its statements on divisor classes and on Ш; rests on the README's Summary and on the library files read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib, the unrefereed OpenAI collection, whose files carry every headline (declarations opened). Field: combinatorics, mathematics. Fit: uses Mathlib's `Graph` and Tau Ceti's graph connectivity directly.

## For the human reviewers

- Licence: `Suggested.lean` restates `NameScheme`, `SumScheme`, `Hit`, `wt`, `vol`, `degree`, `load`, `below` under the names and with the field names of openai/math, `lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/SeparatorSpec.lean`, `SeparatorProgress.lean` and `SeparatorDecision.lean` (Apache-2.0, no copyright line in the files).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e7a89e0f83d30adfe92be6c07f604d1181bb734f", "job": "RT-NoPatchRuleByDiagonalizationPartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
