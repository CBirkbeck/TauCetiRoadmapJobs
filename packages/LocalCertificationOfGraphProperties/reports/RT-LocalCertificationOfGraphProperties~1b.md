<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44001#issuecomment-8002347750 -->
Red team round 1 pass b (claude) of 8e29085

Verdict: needs_changes

**Source independence:** 13 passages compared with 3 sources, none shared beyond formulas (2.1 test and route against Feuilloley2021 lines 331–347; 2.2 and 2.6 against lines 349–360 and GoosSuomela2016 lines 398–412; 1.5 against GoosSuomela2016 lines 159–194 and Feuilloley2021 lines 243–270; 1.4 and 1.7 against GoosSuomela2016 lines 1013–1022; 1.8 against lines 238–241 and Feuilloley2021 lines 304–308; 3.1 against Feuilloley2021 lines 289–296 and GoosSuomela2016 lines 682–685; 3.2 against GoosSuomela2016 lines 1023–1035; 3.3 against Feuilloley2021 lines 436–442; 3.6 route against GoosSuomela2016 lines 694–726, same steps, own sentences; docstrings of `ParentTest` and `maskEnv` against the library's); largest share GoosSuomela2016, 21 of 43 source mentions on the locator lines; contents compared with GoosSuomela2016 (Sections 2–7): independent, the four layers do not follow its sections (Layer 1 draws on its Sections 2, 3 and 7.1, Layer 3 on 5.2–5.4, 6 and 7.1, Layers 2 and 4 mostly on none).

**Research link:** Layers 1–3 state the local certification theory of Göös and Suomela (2016) and Feuilloley (2021): spanning-tree schemes, universal schemes and the logarithmic and quadratic lower bounds. Layer 4 gives the uniquely accepted labellings that the diagonal argument of the OpenAI formal library uses on four-port maps; README Summary and the three sources.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for Layer 4 and 2.3–2.4, which OAI26lib carries at four ports and values in ℕ (the k-port and monoid forms generalise them). Layers 1–3 pass alone: Theory of Computing 12 (2016) and DMTCS 23:3 (2021), read from the articles' headers. Field: graph theory; no author matches.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The fourth Check of 3.5 says that with X empty every verifier is a scheme for (i) on F, which fails when F contains the instance on the empty vertex set

   A reader who takes the Check at its word concludes that an empty input set always makes the hypotheses of 3.5 vacuous, and that is not so for every class F the section allows. In the fourth Check of 3.5 (`packages/LocalCertificationOfGraphProperties/README.md` line 487) F is the class of the section: any class that contains the cycles, which with X empty contains no cycle and may or may not contain the one instance with no vertex. If it does, that instance has n = 0 vertices, so it is not in the property "n is odd"; its only labelling, the empty one, is accepted at every vertex because there is no vertex (the README says exactly this of the empty map in the second Check of 4.5, line 605). Soundness therefore fails for every verifier, and no verifier is a scheme for (i) on that F: the opposite of the sentence. The sentence is true only for a class F without the empty instance, for example the class of cycles alone, which is empty when X is.

   The conclusion of the Check (the input sets must be nonempty) stands, and so does the `[Nonempty X]` of the Lean statements: with X empty no instance satisfies `IsCycleWithIds`, both hypotheses hold vacuously and the conclusion fails at r = 0, β = 0, n = 37 (4 > (2/3)√37 ≈ 4.055 is false).

   Smallest repair, in that Check only: "With X empty no instance has a vertex. On a class F without the instance on the empty vertex set (the cycles alone, an empty class), every verifier is vacuously a scheme for (i) with s(n) = 0, and at r = 0 the inequality 4 > (2/3)√n fails for every n ≥ 36. (A class F containing the empty instance has no scheme for (i): its empty labelling is accepted and 0 is even.)" Tested on both instances: F = ∅ gives a scheme with s ≡ 0 and the failing inequality; F = {the empty instance} is no longer claimed to have one.

**Summary.** One finding (P2): a Check of 3.5 asserts something that is false for an admissible class F. Three small corrections and two format notes, none blocking. Every stated result I recomputed holds as stated and as typed in `Suggested.lean`; every supplier citation resolves; no departure from the filed text.

## C01 — The route of 3.6 gives no reason why a nontrivial automorphism of the glued graph exchanges the two copies

The route of 3.6 (line 497) is declared an outline, and this parenthesis is the one step its source also leaves unjustified ([GS] proof of Theorem 6.1, p. 17, "by the construction"; GoosSuomela2016 line 707). An implementer needs an argument, since the copies G₁, G₂ are arbitrary asymmetric connected graphs and may themselves contain long paths of vertices of degree 2. One that works, which I checked: an edge of the joining path splits the graph on 3k vertices into sides of k + j and 2k − j vertices (0 ≤ j ≤ k), both at least k, while a bridge inside a copy has a side with fewer than k vertices. So an automorphism permutes the k + 1 path edges, hence maps the path to itself, as the identity or reversed. In the first case it fixes k + 1 and 2k + 1, preserves each copy, and is the identity on each (asymmetric); in the second it exchanges the copies and G₁ ≅ G₂. A clause to this effect in the route would close the step; the statement of 3.6 is unaffected.

## C02 — "Exact supplier contracts" lists NoPatchRuleByDiagonalizationPartIII §1.1 although no section needs it

The entry (lines 734–736) says itself that §1.1 is "cited in Scope and ownership" only, and no `*Needs:*` line names it: 2.3 and 2.4 prove their uniqueness by induction on #Desc(v) and on h, and 4.5 through 2.3. A reader of the contracts takes it for a supplier, and the edge puts this roadmap after an open pull request for a lemma it does not use. Would the author either say in that entry "not used by any route; named for comparison", as the Mathlib list already does for `Prefunctor.IsCovering` (line 713), or move the sentence to Scope and ownership alone. No stated result depends on the choice.

## C03 — 3.2 does not say whether its instances carry inputs

3.2 (line 419) takes F to be "the finite connected anonymous graphs with port numbers", which by 1.1 (line 41) have vertex and edge inputs, while the descriptions D are bare graphs and "H covers G" is a graph covering with no condition on inputs. Read literally the hypothesis still gives a true theorem (the identity is a covering, so P cannot depend on inputs or ports, as line 419 notes for ports), but a reader cannot tell whether inputs are meant to be absent, as in [GS] Theorem 7.1, or ignored. One clause ("without inputs", or "P then does not depend on the inputs either") settles it.

## N01 — Layer 4 begins at 4.2

There is no section 4.1 (the first heading of Layer 4 is "### 4.2", line 516), so a reader looks for a missing section. The filed triangular lemma that would stand there is cited from NoPatchRuleByDiagonalizationPartIII §1.1; a half-sentence in the layer's opening paragraph saying so, or a renumbering before the roadmap reaches main, would remove the question. Offered, not required.

## N02 — 3.4 names no source for a classical bound

The locator of 3.4 (line 460) says only that the route is written here. The inequality is the classical upper bound for the Zarankiewicz number z(n; 2, 2), and a textbook locator would let a reader check the constant against print. I opened no source for it, so this is a suggestion only.

## Verified sound

Counts: 45 declarations of `Suggested.lean` read (17 theorems, 28 definitions, structures and abbreviations, all with real bodies; 17 `sorry`, all in theorem bodies; no `set_option`, `lemma`, `#eval`, `#check`, axiom); 27 numbered sections of the README read in full, each with a `*Needs:*` line and a locator line; every printed locator of the two articles opened and found at its page (the 27 locator lines and the References); every declaration name of the formal library that the README cites found in the five cited files; every Check that can be done by hand recomputed (table below; the random-sample counts excepted); 5 supplier citations on `*Needs:*` lines and 14 further cross-roadmap citations opened.

### Suggested.lean: declarations, context and comparison with the README

| declaration | section context | README | compared |
| --- | --- | --- | --- |
| `SpanningTreeTest`, `spanningTreeTest_iff` | none; `V : Type*`, `hG : G.Connected`, `hT : T ≤ G`, `hid` explicit | 2.1(a)–(b) | conditions 1–3 clause by clause; one vertex: ℓ = (id v, 0) accepted, (id v, 5) and (x ≠ id v, 0) rejected, T = ⊥ is a tree; infinite trees: descent and cycle argument use no finiteness |
| `IdInstance`, `IdInstance.IsoViews`, `IdInstance.IsCycleWithIds` | `X Y Λ V V' : Type*` | 1.1, 1.3, 3.5 | balls by `edist`; marked vertex, adjacency (iff), identifiers, inputs, labels, edge inputs on edges only |
| `IdVerifier`, `IdProperty`, `IdVerifier.HasRadius`, `SoundOnCycles`, `CompleteOnCycles` | vertex types in `Type` (disclosed in 1.5) | 1.5, 3.5 | soundness at every m, completeness at n with β |
| `cycle_lowerBound_odd`, `_not_bipartite`, `_uniqueMark`, `_spanningTree` | `[Nonempty X] [Nonempty Y]` in each signature (Bool where bits) | 3.5 working form | q = 1, 1, 2, 1; `hodd` in the first two only; glued 2n-cycle has identifiers ≤ n² ≤ (2n)² |
| `symmetry_lowerBound` | inputs `Unit` | 3.6 working form | ε after A; instance on n = 3k vertices |
| `PortMap`, `Env`, `Env.map`, `PortMap.graph`, `PortMap.env`, `PortMap.IsConnectedPartition` | `k : ℕ`, `V : Type*` | 1.2, 1.3 | `fromRel` adjacency = "some dart of u partnered with a dart of w", u ≠ w; empty block preconnected |
| `ParentTest`, `parentTest_depth`, `parentTest_unique`, `exists_parentTest_iff` | `[NeZero k]`, `V : Type*`, no finiteness | 4.3(b)–(c) | no root, V nonempty: hypothesis unsatisfiable, infimum ⊤, consistent; V empty: both sides of the iff true |
| `Row`, `Sends`, `read`, `RowCheck`, `SumCheck`, `NameCheck` | `[AddCommMonoid A]`, `[NeZero k]` where used | 4.5 | a stub or loop never sends in a valid labelling (δ = δ + 1) |
| `sumCheck_sound`, `existsUnique_sumCheck`, `nameCheck_sound`, `existsUnique_nameCheck` | `[NeZero k] [Fintype V]` in scope and used by the types | 4.5(a)–(b) | path u – r – v: σ = (1, 3, 1), τ = (1, 0, 2) |
| `SumScheme` | `V : Type`, `Label : Type` (disclosed in 4.6) | 4.6 (U), (S) | M = 1, weight B + 1: no passing bounded row, (S) vacuous |
| `maskEnv`, `BlockSystem`, `.IsSolution`, `.Test` | `[AddCommMonoid A]` | 4.7, 4.8(b)–(c) | p constant: mask is the identity; absent block: z_i = 0 |
| `existsUnique_blockSum`, `blockSum_total`, `BlockSystem.headers_of_test`, `BlockSystem.existsUnique_test` | `V : Type`, `[Fintype V]`, `hn`, `hp`, `hled`, `hM`, `hw`/`hω` explicit | 4.8 | `blockSum_total` rightly has neither `hp` nor `hM`; `headers_of_test` has `hp` (headers constant on a block) and no `hM` |

Read against the signatures as written, every hypothesis a statement needs is an explicit binder or an instance its type mentions; no declaration depends on a section variable its type omits. No padding found: every theorem is one of the headline statements listed in the Summary, and every definition is used by one. Headline theorems (spanning trees 2.1; lower bounds 3.5 and 3.6; unique labellings 4.3 and 4.5; block systems 4.8) are all stated; none is missing or forced through a stand-in.

### Adversarial table

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 1.2 from port numberings / back to graphs | loop at one vertex, k = 2; two vertices with two parallel edges | loop: no edge, connected; parallel: underlying K₂ has degree 1, two non-stub ports | converse needs both exclusions, as stated |
| 1.3 count of environments | k = 4, L = 2 | 2·8⁴ = 8192 | holds |
| 1.3 smaller views | ball B(v, r′) inside the graph induced on B(v, r) | shortest paths to vertices at distance ≤ r′ stay in B(v, r′) | holds |
| 1.4 graph coverings | C₂ₘ → Cₘ; P₃ → K₂ | flip_H(u, port) maps to flip_G; middle vertex of P₃ has two neighbours with one image | holds; negative control right |
| 1.5 counting fact | L = 3 | fewer than 2¹ strings of length 0, so one of length ≥ 1 = log₂ 4 − 1 | holds |
| 1.6(a)–(c) | K₂ with identifiers 3, 8 | ((8,8,x),(8,8,x)) rejected at vertex 3; ((8,3,x),(8,8,x)) accepted | holds |
| 1.7 | k = 2, 1, 0 | k = 2: C₆ covers C₃ with two marks; k = 1: two joined vertices cover one stub vertex; k = 0: empty map accepted with no mark | claim (k ≥ 2) true |
| 1.8 | triangle, hexagon with [2] | 0 and 2 proper colourings | holds |
| 2.1 Check | four labelled vertices | 16 + 15 + 6 + 1 = 38 connected graphs; 16·8 + 15·16 + 6·32 + 64 = 624 | holds |
| 2.2(b) | triangle, two marks, no condition 1 | accepted, as the Check says | condition 1 needed |
| 2.3(a) | ray with w = 0; root with children weights (1, 2, 4) | every constant solves on the ray; s = (7, 2, 4) | holds; finiteness of Desc needed |
| 2.4 | root, children a < b, child a′ of a; s = 0 | c = (4, 2, 1, 1), ν = (0, 1, 3, 2); sibling count gives ν(b) = ν(a′) = 2; s = 0 gives (0, 1, 1) | holds |
| 2.5 | one child; path of 3; two children | (0,3),(1,2); (0,5),(1,4),(2,3); (0,5),(1,2),(3,4); pre = 2ν − h counts ν discoveries and ν − h finishes | holds; (D1)–(D6) as in GraphSearchStructure §1.2 |
| 2.6 | path u – r – v; k = 0 and k = 1 in (c); a loop whose own pointer is its back port | σ = (1, 3, 1), ν = (1, 0, 2); k = 0 has no label; loop excluded by d = d − 1 | holds |
| 3.1 Check | identifiers in [5], ≤ 3 vertices | 5 + 20 + 240 = 265 instances, 1450 − 1 = 1449 descriptions, 265·1449 = 383,985 | count right |
| 3.2 | triangle and 6-cycle with the two numberings; 4-cycle with equal ports | back port at 0 is 1 on the triangle, 0 on the 6-cycle | Checks right |
| 3.3 | n = 3, 5, 6; indices i ≡ 2 (mod 3) in [2, n − 1] | 1, 1, 2 = ⌊n/3⌋; ports at v_(i+1), v_j after crossing equal those before (i ≥ 2, j ≤ n − 1) | holds |
| 3.4 | n = 1, 2, 3, 4 | bounds 1, 3.24, 6, 9.21 against 1, 3, 6, 9; e ≤ (n + √(4n³ − 3n²))/2 | holds |
| 3.5 | n = 4r + 3 (blocks 2r + 1 and 2r + 2); n even in (iii), (iv); r = 0, n = 3; n = 2²⁰ + 1 | balls of a[t], t ≤ r lie in a[1..2r] ∪ b[1..r]; a[r+1] at distance r + 1 from b[1]; colours < (q·2^(β+1))^(4r+2); (2/3)·1024.0005 ≈ 682.7, 4⁴ < 682.7 < 4⁵ | holds; first three Checks right, fourth is R01 |
| 3.6 | bridges of the glued graph | path edges have sides k + j, 2k − j ≥ k; inner bridges a side < k | holds (C01) |
| 4.3 | triangle with δ = (0, 1, 2); 4-cycle; ray without root; no roots | (P1) fails at b; two choices of π without the least-port clause; none valid | holds |
| 4.4 | path r – a – b | port 0 of r receives a, port 1 of a receives b | holds |
| 4.5 counts | general k; k = 4 | Mk(MB + 1)² ≤ k(M + B + 2)⁵; kM²(M + 1) ≤ k(M + 2)³; 4 ≤ (M + B + 2)² | holds |
| 4.6 | M = 0; M = 1 with weight B + 1 | no map with ≤ 0 vertices and one root; σ = B + 1 > MB | holds |
| 4.7 | p constant; p injective | identity; map induced on one vertex, loops kept | holds |
| 4.8 | absent names; singleton blocks; parity example with blocks of sizes 1 and 2 | z_i = 0 on absent blocks; rows ((0, 0), w, w); unique solution 1, 0, 0, … | holds |

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | ExpanderGraphs §5.1 | on main, "### 5.1 Coverings" | yes | surjective homomorphism, bijective on neighbourhoods; `SimpleGraph.Hom.IsCovering`, `isCovering_iff`, `IsCovering.bijOn_neighborSet`, `IsCovering.comp` in the pinned Tau Ceti, `TauCeti/Combinatorics/SimpleGraph/Covering.lean` |
| 2.3 | GraphSearchStructure §1.1 | on main, "### 1.1 Ancestors" | yes | `IsAncestor parent`, closure of `parent b = some a` |
| 2.5 | GraphSearchStructure §§1.2 and 2.1 | on main, "### 1.2 The axioms", "### 2.1 The parenthesis theorem" | yes | (D1)–(D6) as 2.5 uses them; `IsDFSForest.isAncestor_iff` |
| 3.2 | ExpanderGraphs §5.1 | on main | yes | as for 1.4 |
| 3.6 | GraphSymmetryAndCayleyGraphs §9.2 | on main, "### 9.2 Asymmetry" | yes | `tendsto_card_nontrivialAut_div_card_isoClasses`; "at least half for large k" follows from the limit 0 |

Also opened, outside `*Needs:*` lines: SpanningTreesAndShortestPaths §§3.4 and 3.6 on main (`IsBellman.isDist`: finite V, closed walks of positive weight; δ + 1 with y(s) = 0 satisfies its equations for the arrow family of the Comparison of 4.3); ExpanderConstructions Layer 1, 1.1–1.2 on main (involutive rotation maps, `TauCeti.adjCount`, `TauCeti.isSymm_adjCount` at the pin, `TauCeti/Combinatorics/Expanders/RotationMap/Basic.lean`); NoPatchRuleByDiagonalizationPartIII §§1.1–1.4, 2.1–2.3, 6.1, 6.2 at its open head (§1.1 has the hypotheses and conclusion of the filed triangular lemma; the others are the four-port, ℕ-valued forms the Scope paragraph says); BooleanCircuitsAndBitArithmetic §3.1, ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2 with its clause (c) at their open heads. All of these roadmaps are on main or earlier in the merge order. No cycle: NoPatchRuleByDiagonalizationPartIII names this roadmap only as planned, in its scope paragraph.

Dependency check, output: `depcheck: 97 roadmaps, 409 edges, 0 problem(s)`. Section check, output: `sections: 0 finding(s) against 1c3609c54a85 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Library at the pins: `SimpleGraph.zarankiewicz` is defined in `Mathlib/Combinatorics/SimpleGraph/Extremal/Zarankiewicz.lean` as the largest edge count of a `completeBipartiteGraph (Fin s) (Fin t)`-free subgraph of the complete bipartite graph, and that file has no numerical bound for s = t = 2, so 3.4 duplicates nothing; `SimpleGraph.Connected.exists_isTree_le`, `isTree_iff_existsUnique_path`, `dist_eq_zero_of_not_reachable`, `sq_sum_le_card_mul_sum_sq`, `SimpleGraph.IsBipartite` (= `Colorable 2`), `Prefunctor.IsCovering` exist where cited. Neither pinned library has port maps, environments, verifiers or the schemes.

Ownership: searched the roadmaps on main and the open heads for port numberings, proof-labelling and locally checkable proofs, subtree totals, interval and preorder numberings and the four-cycle bound. The only other statements are the four-port, ℕ-valued forms of NoPatchRuleByDiagonalizationPartIII and PlanarPricesInPositiveCharacteristic §2.2(c), which the Scope paragraph names; this roadmap states the general forms and no declaration shares a fully qualified name with theirs (different namespaces). Additions to suppliers: none made, none needed. Policy: only the package folder changes; no pull-request number, process narrative or machine path in the README or the Lean file.

Filed text: 13 sections compared; departures: none. (§10(a) is carried as the citation of NoPatchRuleByDiagonalizationPartIII §1.1, which states it with the same hypotheses and conclusion; the three rows the package report marks corrected, §5(c), §7(c) and the Check of §8, agree with the k ≥ 1 and pulled-back-numbering instances I recomputed in 2.6 and 3.2; status T2 of §9(c) is carried in 3.6 and the Conventions.)

Source independence: 13 passages compared with 3 sources, none shared beyond formulas (2.1 test and route against Feuilloley2021 lines 331–347; 2.2 and 2.6 against lines 349–360 and GoosSuomela2016 lines 398–412; 1.5 against GoosSuomela2016 lines 159–194 and Feuilloley2021 lines 243–270; 1.4 and 1.7 against GoosSuomela2016 lines 1013–1022; 1.8 against lines 238–241 and Feuilloley2021 lines 304–308; 3.1 against Feuilloley2021 lines 289–296 and GoosSuomela2016 lines 682–685; 3.2 against GoosSuomela2016 lines 1023–1035; 3.3 against Feuilloley2021 lines 436–442; 3.6 route against GoosSuomela2016 lines 694–726, same steps, own sentences; docstrings of `ParentTest` and `maskEnv` against the library's); largest share GoosSuomela2016, 21 of 43 source mentions on the locator lines; contents compared with GoosSuomela2016 (Sections 2–7): independent, the four layers do not follow its sections (Layer 1 draws on its Sections 2, 3 and 7.1, Layer 3 on 5.2–5.4, 6 and 7.1, Layers 2 and 4 mostly on none).

Research link: Layers 1–3 state the local certification theory of Göös and Suomela (2016) and Feuilloley (2021): spanning-tree schemes, universal schemes and the logarithmic and quadratic lower bounds. Layer 4 gives the uniquely accepted labellings that the diagonal argument of the OpenAI formal library uses on four-port maps; README Summary and the three sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for Layer 4 and 2.3–2.4, which OAI26lib carries at four ports and values in ℕ (the k-port and monoid forms generalise them). Layers 1–3 pass alone: Theory of Computing 12 (2016) and DMTCS 23:3 (2021), read from the articles' headers. Field: graph theory; no author matches.

## Not verifiable

- The random-sample counts of the Checks (540 cases in 2.3; 480 and 320 in 2.4–2.5; 103,156 coincidences in 3.3; 720 and 504 in 4.3–4.5; 168 in 4.5; 1,982 with its split 884/571/527/115 in 4.8): the samples are not given, so the counts cannot be reproduced. The statements they illustrate were checked by hand on the small instances in the table.
- That the cited declarations of the formal library compile and prove what their names suggest: the five files were read as text only; I confirmed the names and the shapes of the definitions, not the proofs.
- The edge-input and exhaustive Checks of 2.2 on "all connected graphs with at most three vertices": not rerun; the statement was checked by the argument.

## Source issues

- **Gap** in GoosSuomela2016 at Theorem 6.1, proof, p. 17: the source says a nontrivial automorphism of the glued graph must swap the two copies, by construction; it should be argued, for instance from the bridges of the joining path having at least k vertices on each side; affects the proof.
- **Misprint** in Feuilloley2021 at Section 4.2, p. 9: the source says the distances in the spanning-tree certificates lie between 1 and n; it should be between 0 and n − 1, the root having distance 0; affects nothing.

## For the human reviewers

- **Licence.** The definitions `PortMap`, `Env`, `ParentTest`, `read`, `NameCheck`, `SumScheme`, `maskEnv`, `BlockSystem.Test` of `Suggested.lean` follow, with k ports and a monoid, those of openai/math `lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/` (Map.lean, SeparatorTree.lean, SeparatorSpec.lean, SeparatorBlock.lean; Apache-2.0 as the manifest records).
- **Licence.** I did not open the repository's licence file; the manifest records the folder with the class author-page.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8e2908549951e972f2eb19cf795008781d6b737d", "job": "RT-LocalCertificationOfGraphProperties~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
