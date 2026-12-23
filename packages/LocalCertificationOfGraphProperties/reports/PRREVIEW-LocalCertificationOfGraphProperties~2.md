# Review of LocalCertificationOfGraphProperties (pull request #8407 at 9cd1e7d)
**Verdict:** accepted

**Summary.** Accepted, with no findings: every Lean statement, every sampled target and every headline was recomputed by hand and read against its source at the locator, and all hold as written; the build and the automatic checks pass. The head is the one the earlier review read, so its two small corrections (the k ≥ 1 assumption that 4.8 does not need for a general sum scheme; one sentence of the description) and its format note stand and are repeated here; none blocks. Three questions are left to the human reviewers: the licence of the Lean definitions modelled on the OpenAI library, the core key, and that no roadmap yet consumes the k-port forms.

## C01 — The statements of 4.8 for an arbitrary sum scheme do not need k ≥ 1, which the section and its four Lean theorems assume

A reader takes 4.8(a) and the two statements after (c) to be unproved for maps without ports. The section opens "a port map with k ≥ 1 ports" (line 649), and `existsUnique_blockSum`, `blockSum_total`, `BlockSystem.headers_of_test` and `BlockSystem.existsUnique_test` each carry `[NeZero k]`, taken from the variables of the `Blocks` section of `Suggested.lean` (line 413; the elaborated types show the binder). The route never reads a port: it applies (U) and (S) of the sum scheme block by block, and `SumScheme`, `maskEnv` and `BlockSystem.Test` are defined for every k. The case k = 0 is not empty: a connected map without ports has at most one vertex, and labels A with the test "root bit 1 and label = weight" and the identity as total satisfy (U) and (S) there.

Only the instance "S the rows of 4.5" needs k ≥ 1. The smallest repair: open 4.8 with "a port map with k ports", write "for k ≥ 1, with S the rows of 4.5 …" in the sentence after (c), and drop `[NeZero k]` from the `Blocks` section.

## C02 — The description calls every roadmap named in the README that is not on main a consumer, and BooleanCircuitsAndBitArithmetic is not one

The description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The README names BooleanCircuitsAndBitArithmetic §3.1 once, under Scope and ownership (line 696), as the case for gates of the triangular lemma. That roadmap is not on main and uses nothing from this one; its own consumer list names this roadmap, the reverse direction. ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2 (line 698) are likewise named as owners of the four-port objects, not as consumers. Text that would be right: "… everything else named in the README is an end goal, or a roadmap named for comparison or as the owner of the four-port forms (BooleanCircuitsAndBitArithmetic, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic); none is a prerequisite."

## N01 — A sentence of the description ends in a colon that introduces nothing

"It was written for arithmetic end goals, which are stated given named inputs:" is followed by the paragraph on the folder. End it with a full stop, or name the end goals there as the summary block does.

## Verified sound

| target | instances tried | values: README / computed | locator at the text | result |
| --- | --- | --- | --- | --- |
| 1.3 | two isolated vertices; path a–b–c; k = 4, L = 2 | B(u,0) = {u}, `dist`-ball {u,w} / same; view at a has edge ab only; 2·8⁴ = 8192 / 8192 | GS 2.1 pp. 5–6 (GoosSuomela2016 lines 169–177); F Sect. 3 p. 5 (line 203); OAI Map.lean `Env`, `env`, `env_map`, `Env.card` | holds |
| 1.6 | K₂ with ids 3, 8, verifier "label = larger id of my star" | ((8,8,x),(8,8,x)) rejected at 3; ((8,3,x),(8,8,x)) accepted; forged id 3 at vertex 8 gives no star of F / same | GS 3.1 p. 8 (lines 257–274: hidden local data added to proofs); F Defs. 2–6 pp. 6–7 | holds |
| 1.7 | C₆ → C₃ with one input 1; the empty map | environments equal, 2 marks against 1 / same; empty map: no mark, empty labelling accepted, so soundness fails | GS 7.1 p. 26 (lines 1013–1022) | holds |
| 2.1 (headline) | K₃ with T a path; two components; one vertex; four-vertex count | 3 labellings; accepted on two components; ℓ = (id, 0), T = ⊥; 128+240+192+64 = 624, 38 graphs / same | F 4.2 pp. 8–9 (Feuilloley2021 lines 323–347); GS 5.1 p. 11 (lines 392–397) | holds; Lean iff = (a) with (b) |
| 2.2 | triangle with two marks and no condition 1; cycle of pointer edges | accepted as claimed; a vertex of largest d would own two edges, contradiction / same | F 4.2 p. 9 (lines 349–353), F Sect. 2 p. 4 (lines 164–166); GS 5.1 p. 11 (lines 398–401) | holds |
| 2.3 | root with children a, b, w = (1,2,4); ray with w = 0 | s = (7,2,4), root sum 7 = Σw; every constant s solves on the ray / same | OAI SeparatorTree.lean `Totals`, `totals`, `Totals.root_val`, `Totals.bound` (k = 4, ℕ); GraphSearchStructure §1.1 | holds |
| 2.4 | r with children a < b, a′ under a; s = 0 on two children | c = (4,2,1,1), start(b) = 3, ν = (0,1,3,2); sibling count gives ν(b) = ν(a′) = 2; s = 0 gives (0,1,1) / same | OAI SeparatorTree.lean `start`, `Prefix`, `prefix_exists`, `Prefix.unique`, `Prefix.window`, `Prefix.numbering` | holds |
| 2.5 | root + child; path of 3; root + 2 children; the three identities of the route | (0,3),(1,2); (0,5),(1,4),(2,3); (0,5),(1,2),(3,4); pre(u₁) = pre(v)+1, pre(u_(j+1)) = post(u_j)+1, post(u_m)+1 = post(v) / same | GS Thm 7.2 pp. 26–27 (lines 1063–1067); GraphSearchStructure §1.2 (D1)–(D6), §2.1 | holds |
| 3.1 | path 1–2 with D = path ⊔ {7}, Q = "≥ 3 vertices"; count of pairs | accepted without the connectivity clause; 265 instances × 1449 descriptions = 383,985 / 383,985 | GS Sect. 6 p. 17 (lines 682–685); F 4.1 pp. 7–8 (lines 288–300) | holds |
| 3.2 | triangle vs C₆ with alternating (0,0)/(1,1); C₄ with symmetric ports | back port at 0: 1 on the triangle, 0 on C₆; identity covering takes P out of P / same | GS Thm 7.1 with proof p. 26 (lines 1023–1035) | holds |
| 3.3 | n = 3, 4, 5, 6; i = 1 excluded; j + 1 = n | indices {2}, {2}, {2}, {2,5}: ⌊n/3⌋; v₁ has port 0 forward, so i ≥ 2 needed; v_n has port 0 back / same | F 4.3, Fig. 4 p. 11 (lines 430–442) | holds |
| 3.4 | n = 1, 2, 3, 4; the quadratic | 1, 3.24, 6, 9.21 and 1.5, 4.24, 7.79, 12; root of e² − ne − n²(n−1) is (n/2)(1+√(4n−3)) / same | FS Thm 3.2, (3.4), p. 25 (FurediSimonovits2013 lines 935–944); Mathlib `zarankiewicz` (K₂,₂-free, sides n) | holds |
| 3.5 (headline) | r = 0, n = 3, 36, 2^20 + 1; n = 4r + 3; far-side distance | 4 > 4 false at 36; 682.67 between 4⁴ and 4⁵; ⌊n/2⌋ = 2r+1, b[last] unrecorded; n−t > r / same | GS Thm 5.1 p. 12, 5.3 p. 13 (lines 421–484: blocks, C(a,b), the tuple, the colouring) | holds; four Lean forms match clause by clause |
| 3.6 (headline) | bridges of the joining path; splice at path position r + 1; count | sides k+j and 2k−j, inside a copy < k; ≥ 2^(k(k−1)/2)/(4·k!); ε < 1/(18(2r+1)) suffices / same | GS Thm 6.1 p. 17, proof pp. 17–18 (lines 693–726); GraphSymmetryAndCayleyGraphs §9.2 | holds |
| 4.3 (headline) | triangle δ = (0,1,2); C₄; k stubs; rootless ray; stub at π | (P1) fails at b; two π without the least-port clause; (0,0) valid; none on the ray; δ = δ+1 impossible / same | OAI SeparatorTree.lean `Parent.Test` (same three clauses, k = 4, depths in [M]), `Valid.unique`, `exists_valid` | holds |
| 4.4 | path r–a–b with the stated ports; two parallel darts r–a | r receives a at 0, a receives b at 1; with parallel darts only port π(a) = 0 is read once / same | OAI SeparatorTree.lean `Parent.child`, `Valid.child_lt`, `Valid.topDown` | holds |
| 4.5 (headline) | path u–r–v; one root with a stub; row counts | σ = (1,3,1), τ = (1,0,2); row ((0,0),w,w); Mk(MB+1)² ≤ k(M+B+2)^5, 4M²(M+1) ≤ (M+2)^5 / same | OAI SeparatorTree.lean `Row`, `read`, `Check`, `CountCheck`, `NameCheck`, `count`; SeparatorSpec.lean `SumScheme`, `NameScheme` | holds |
| 4.7 | p constant; p injective; peer in another block | environment unchanged; loops kept, other ports stubs; entry (a(v), i) = stub of the induced map / same | OAI SeparatorBlock.lean `mask`, `masked`, `Checks`, `onFiber`, `checks_iff` | holds |
| 4.8 (headline; C01) | parity system, block sizes 1 and 2; absent block; St empty; k = 0 | Hd = 1, 0, 0 on absent names; z_i = 0 keeps χ of Hd₀; headers alone decide; route reads no port / same | OAI SeparatorBlock.lean `System`, `Solution`, `Test`, `Valid.solution`, `compile`; SeparatorProgress.lean `Led` | holds; k ≥ 1 unused (C01) |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | ExpanderGraphs §5.1 | main | yes: surjective, bijective on neighbourhoods | Tau Ceti `SimpleGraph.Hom.IsCovering` is that definition |
| 2.3 | GraphSearchStructure §1.1 | main | yes: `IsAncestor parent`, closure of `parent b = some a` | Desc(v) = {u : IsAncestor par v u}, direction checked |
| 2.5 | GraphSearchStructure §1.2 | main | yes: (D1)–(D6) | all six hold for (pre, post, par); (D5) by definition of the relation |
| 2.5 | GraphSearchStructure §2.1 | main | yes: `IsDFSForest.isAncestor_iff` | |
| 3.2 | ExpanderGraphs §5.1 | main | yes | |
| 3.6 | GraphSymmetryAndCayleyGraphs §9.2 | main | yes: proportion of classes with a nontrivial automorphism → 0 | gives half the classes asymmetric for large k |
| 4.3 (Comparison) | SpanningTreesAndShortestPaths §§3.4, 3.6 | main | yes: `IsBellman.isDist` on finite V with positive closed walks; `exists_shortestPathTree` | y = δ + 1 satisfies both clauses of `IsBellman`; on no *Needs:* line |
| Scope | NoPatchRuleByDiagonalizationPartIII §1.1 | open head | yes: well-founded r, nonempty A, same Φ | on no *Needs:* line |
| Scope | NoPatchRuleByDiagonalizationPartIII §§1.2–1.4, 2.1–2.3, 6.1, 6.2 | open head | yes: four ports, depths and names in [M], ℕ | the same tests at k = 4 (1.2, 2.1, 6.1, 6.2 read) |
| Scope | BooleanCircuitsAndBitArithmetic §3.1 | open head | yes: one solution of the gate equations | comparison only (C02) |
| Scope | ArithmeticTensorPricesPartII §8.1 | open head | yes: maps with four darts and an involution | |
| Scope | PlanarPricesInPositiveCharacteristic §2.2 | open head | yes: environments, tests, clause (c) | |
| Contracts | ExpanderConstructions §§1.1–1.2 | main | yes: `adjCount` symmetric for an involutive R | comparison only |

Downstream use: 4.5(a) `sumCheck_sound` and `existsUnique_sumCheck` (the form the diagonal argument uses at k = 4, ℕ), 7 clauses: port map with k ≥ 1 ports → 1.2 `PortMap`, `NeZero`; finite V → `Fintype`; one root → `∃!`; weights → `AddCommMonoid`; connectivity → `PortMap.graph`, `Preconnected`; environment → 1.3 `PortMap.env`; check → 4.5 `SumCheck` over 4.3 `ParentTest`.

Downstream use: 4.8 `BlockSystem.existsUnique_test`, 8 clauses: port map → `PortMap`; injective names → `Function.Injective`; connected blocks → `PortMap.IsConnectedPartition`; leaders → hypothesis `hled`; sum scheme → 4.6 `SumScheme`; #V ≤ M and ω ∈ W → hypotheses; system and solution → `BlockSystem`, `BlockSystem.IsSolution`; compiled test → `BlockSystem.Test` on 4.7 `maskEnv`.

Downstream use: 4.3 `parentTest_unique`, `exists_parentTest_iff`, 5 clauses: port map → `PortMap`; roots → `Bool`; environment → `PortMap.env`; test → `ParentTest`; distance and reachability → Mathlib `SimpleGraph.edist`, `SimpleGraph.Reachable` on `PortMap.graph`.

Overlap check: read NoPatchRuleByDiagonalizationPartIII, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartVIII, EdgeSeparatorsOfMinorSparseGraphs (open), GraphSearchStructure, SpanningTreesAndShortestPaths, ExpanderConstructions (main). Shared: the triangular lemma and the four-port, ℕ-valued parent labels, totals, preorder numbers, rows, masked environments and block systems, owner NoPatchRuleByDiagonalizationPartIII (which names this roadmap as the planned owner of the general forms, owned here for k ports and any commutative monoid); four-port maps, owner ArithmeticTensorPricesPartII §8.1; rotation maps on finite sets, owner ExpanderConstructions §1.1; depth-first forests, owner GraphSearchStructure; Bellman equations, owner SpanningTreesAndShortestPaths §3.4. Nothing else shared.

- Filed text: 13 sections compared (board issue 40836); departures: none. §10(a) is carried as the citation of NoPatchRuleByDiagonalizationPartIII §1.1, the filed BooleanCircuitsAndBitArithmetic §3(a) follows that text to §3.1, §13 is stated for any sum scheme with the filed form said to follow, and the rows corrected for §5(c), §7(c) and the Check of §8 agree with their findings.
- Source locators read at the text: 13 of GS, 6 of F, 1 of FS, and all five OAI26lib files, in which each of the about 60 declarations the README names was found with the form the locator says.
- Library declarations opened at the pins: Mathlib `SimpleGraph.zarankiewicz` (file Extremal/Zarankiewicz.lean), Tau Ceti `SimpleGraph.Hom.IsCovering`, `isCovering_iff`, `IsCovering.bijOn_neighborSet` (Combinatorics/SimpleGraph/Covering.lean), `TauCeti.adjCount`, `TauCeti.isSymm_adjCount` (Combinatorics/Expanders/RotationMap/Basic.lean); no same-name or same-statement declaration for any of the 45.
- Cross-roadmap citations resolved: 13 rows above (7 on main, 6 at open heads), each section opened.
- Automatic checks rerun and passing: the dependency check ("depcheck: 102 roadmaps, 445 edges, 0 problem(s)"), the section check ("sections: 0 finding(s)"), no supplier gap, nothing changed outside the folder.
- Elaboration: `Suggested.lean` gives 17 `sorry` warnings and nothing else; a one-tactic probe (`rfl`, `trivial`, `simp`, `infer_instance`, `simp_all`) closes none of the 17; the elaborated types keep every binder, the `Blocks` section adding `[NeZero k]` (C01).
- Earlier review: it had no finding to repair; the head is unchanged, so its C01, C02 and N01 stand and are repeated above.
- `metadata.toml`: topic math.CO, no core key (see the human reviewers' section).

Source independence: 13 passages compared with 4 sources, none shared beyond formulas and the clauses of a test (longest common run under six words, in the description of the cycles C(a, b) of 3.5); largest share GoosSuomela2016, 30 of 56 locators; contents compared with GoosSuomela2016: independent (its Sects. 2, 3, 7.1 feed Layer 1; 5.1 and 7.2 Layer 2; 6, 7.1, 5.2–5.4, 6.1 Layer 3 in another order; Layer 4 has no counterpart).

Research link: Layers 1–3 state the locally checkable proofs of Göös and Suomela (2016) and Feuilloley's survey (2021): spanning-tree certificates, universal schemes, Ω(log n) and Ω(n²) lower bounds. Layer 4 generalises the uniquely accepted four-port labellings of the OpenAI formal library (2026) used by the NoPatchRuleByDiagonalization roadmaps; rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the headlines of 4.3, 4.5 and 4.8, which OAI26lib (openai/math, Tensor/Diagonal) carries at four ports and values in ℕ; the k-port, monoid forms generalise them. Headlines 2.1, 3.5, 3.6 pass alone: Theory of Computing 12 (2016) art. 19, DMTCS 23:3 (2021) #9, read on first pages. Field: graph theory/TCS; no author matches.

## Not verifiable

- The counts of the computed Checks (the random cases of 2.3–2.5, 3.3, 4.3–4.5 and 4.8) were not rerun; every hand case and the count 383,985 of 3.1 were recomputed.
- GS Sect. 5.4 (pp. 14–16) was not read line by line: the route of 3.5 is the roadmap's own and was checked directly, against GS only for the construction of p. 13.
- The published version of [FS] was not opened; the README cites the arXiv v2 page, which was read.

## Source issues

- **Misprint** in GoosSuomela2016 at Sect. 5.3, p. 13: the source says the recorded tuple holds what lies within distance 2r + 1 of a[1] or b[1]; it should be distance 2r of the nearer one, as the tuple stops at a[2r + 1] and b[2r + 1]; affects nothing.
- **Misprint** in Feuilloley2021 at Sect. 4.2, p. 9: the source says the distances of the spanning-tree certificate lie between 1 and n; it should be between 0 and n − 1, the root having distance 0; affects nothing.

## For the human reviewers

- Licence: in `Suggested.lean`, `ParentTest`, `Row`, `read`, `NameCheck`, `SumScheme`, `maskEnv` and `BlockSystem.Test` follow clause by clause `Parent.Test`, `Row`, `read`, `NameCheck`, `SumScheme`, `Block.mask`, `Block.Test` of openai/math (Apache 2.0, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal), generalised to k ports and monoids.
- Core key: `metadata.toml` has topic math.CO and no `core = true`. The sources are distributed-computing theory (Theory of Computing, DMTCS); the README calls the roadmap general graph theory, and Layers 2.3–2.5, 3.4 and 4 are combinatorics of graphs.
- Use: no roadmap on main or in an open pull request cites this one on a *Needs:* line; NoPatchRuleByDiagonalizationPartIII states the four-port, ℕ-valued cases itself and names this roadmap as the planned owner of the general forms.
